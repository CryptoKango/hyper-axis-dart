import 'dart:convert';
import 'dart:io';

import 'package:decimal/decimal.dart';

import 'transport.dart';

/// One price level in the incremental feed. Diffs carry no order count.
typedef HyperAxisL2Level = ({Decimal price, String size});

/// Immutable view of one side-sorted order book at an exchange timestamp.
typedef HyperAxisL2Snapshot = ({
  String coin,
  int time,
  List<HyperAxisL2Level> bids,
  List<HyperAxisL2Level> asks,
});

/// Host-side state for one official l2 subscription on one connection.
final class HyperAxisL2Book {
  /// Creates an empty book with optional server-side price aggregation.
  HyperAxisL2Book(this.coin, {this.significantFigures, this.mantissa});

  /// Full market symbol, including the DEX prefix.
  final String coin;

  /// Number of significant figures used for price aggregation.
  final int? significantFigures;

  /// Mantissa for server-side aggregation.
  final int? mantissa;

  HyperAxisL2Snapshot? _previous;

  /// Starts a fresh snapshot epoch, including after reconnecting.
  Map<String, Object?> subscribe() {
    _previous = null;
    return {
      'method': 'subscribe',
      'subscription': {
        'type': 'l2',
        'c': coin,
        's': ?significantFigures,
        'm': ?mantissa,
      },
    };
  }

  /// Applies a snapshot or ordered diff. Ignore other channels and symbols.
  /// After a malformed update the caller must resubscribe for a new snapshot.
  HyperAxisL2Snapshot? apply(HyperAxisWebSocketMessage message) {
    if (message.channel != 'l2') return null;
    final previous = _previous;
    // A malformed update must never leave a usable, stale base.
    _previous = null;
    final payload = message.data;
    final Object? diff;
    if (payload case {
      's': {
        'coin': final String symbol,
        'time': final int time,
        'levels': [final List<Object?> bids, final List<Object?> asks],
      },
    }) {
      if (symbol != coin) {
        _previous = previous;
        return null;
      }
      return _previous = (
        coin: coin,
        time: time,
        bids: _snapshotSide(bids),
        asks: _snapshotSide(asks),
      );
    } else if (payload case {'c': final String compressed}) {
      diff = jsonDecode(
        utf8.decode(ZLibDecoder(raw: true).convert(base64Decode(compressed))),
      );
    } else if (payload case {'u': final Object uncompressed}) {
      diff = uncompressed;
    } else {
      throw const FormatException('Invalid l2 message');
    }
    if (diff case {
      'c': final String symbol,
      't': final int time,
      'r': [final List<Object?> bidRemovals, final List<Object?> askRemovals],
      'l': [final List<Object?> bids, final List<Object?> asks],
    }) {
      if (symbol != coin || previous == null) {
        _previous = previous;
        return null;
      }
      // The exchange can replay the same block immediately after the snapshot.
      // Its removal indexes refer to the book BEFORE that block.
      if (time == previous.time) {
        _previous = previous;
        return null;
      }
      if (time < previous.time) {
        throw const FormatException('Out-of-order l2 diff');
      }
      return _previous = (
        coin: coin,
        time: time,
        bids: _merge(previous.bids, bidRemovals, bids, descending: true),
        asks: _merge(previous.asks, askRemovals, asks, descending: false),
      );
    }
    throw const FormatException('Invalid l2 diff');
  }

  static List<HyperAxisL2Level> _snapshotSide(List<Object?> rows) =>
      List.unmodifiable(
        rows.map((row) {
          if (row case {'px': final String px, 'sz': final String sz}) {
            return (price: Decimal.parse(px), size: sz);
          }
          throw const FormatException('Invalid l2 snapshot level');
        }),
      );

  static List<HyperAxisL2Level> _merge(
    List<HyperAxisL2Level> previous,
    List<Object?> removals,
    List<Object?> updates, {
    required bool descending,
  }) {
    if (removals.isEmpty && updates.isEmpty) return previous;
    final levels = {for (final row in previous) row.price: row};
    for (final index in removals) {
      if (index is! int || index < 0 || index >= previous.length) {
        throw const FormatException('Invalid l2 removal index');
      }
      levels.remove(previous[index].price);
    }
    for (final row in updates) {
      if (row case {'p': final String px, 's': final String sz}) {
        final price = Decimal.parse(px);
        levels[price] = (price: price, size: sz);
      } else {
        throw const FormatException('Invalid l2 update level');
      }
    }
    final sorted = levels.values.toList()
      ..sort(
        (a, b) => descending
            ? b.price.compareTo(a.price)
            : a.price.compareTo(b.price),
      );
    return List.unmodifiable(sorted);
  }
}
