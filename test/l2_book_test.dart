import 'dart:convert';
import 'dart:io';

import 'package:hyper_axis/hyper_axis.dart';
import 'package:test/test.dart';

void main() {
  const coin = 'xyz:NVDA';
  final snapshot = {
    's': {
      'coin': coin,
      'time': 10,
      'levels': [
        [
          for (final px in ['10', '9', '8', '7']) {'px': px, 'sz': '1', 'n': 2},
        ],
        [
          {'px': '11', 'sz': '3', 'n': 1},
        ],
      ],
    },
  };
  final diff = {
    'c': coin,
    't': 11,
    'r': [
      [1, 2],
      <int>[],
    ],
    'l': [
      [
        {'p': '10.0', 's': '4'},
        {'p': '9.5', 's': '6'},
      ],
      [
        {'p': '10.9', 's': '2'},
      ],
    ],
  };
  HyperAxisWebSocketMessage frame(Object data) =>
      HyperAxisWebSocketMessage.decodeHost({'channel': 'l2', 'data': data});

  for (final compressed in [false, true]) {
    test(
      'applies old indexes before price updates, compressed=$compressed',
      () {
        final feed = HyperAxisL2Book(coin, significantFigures: 5, mantissa: 2);
        expect(feed.subscribe()['subscription'], {
          'type': 'l2',
          'c': coin,
          's': 5,
          'm': 2,
        });
        final initial = feed.apply(frame(snapshot))!;
        final data = compressed
            ? {
                'c': base64Encode(
                  ZLibEncoder(raw: true).convert(utf8.encode(jsonEncode(diff))),
                ),
              }
            : {'u': diff};
        final next = feed.apply(frame(data))!;
        expect(next.bids.map((l) => l.price.toString()), ['10', '9.5', '7']);
        expect(next.bids.map((l) => l.size), ['4', '6', '1']);
        expect(next.asks.map((l) => l.price.toString()), ['10.9', '11']);
        expect(feed.apply(frame(data)), isNull);
        expect(initial.bids.length, 4);
        expect(initial.bids.first.size, '1');
        expect(next.time, 11);
        feed.subscribe();
        expect(feed.apply(frame(data)), isNull);
        expect(feed.apply(frame(snapshot))!.bids.length, 4);
      },
    );
  }
  test(
    'ignores foreign coin and requires a new snapshot after corrupt diff',
    () {
      final feed = HyperAxisL2Book(coin);
      expect(feed.subscribe()['subscription'], {'type': 'l2', 'c': coin});
      feed.apply(frame(snapshot));
      expect(
        feed.apply(
          frame({
            'u': {...diff, 'c': 'para:NVDA'},
          }),
        ),
        isNull,
      );
      expect(feed.apply(frame({'u': diff})), isNotNull);
      expect(
        () => feed.apply(
          frame({
            'u': {
              ...diff,
              't': 12,
              'r': [
                [20],
                <int>[],
              ],
            },
          }),
        ),
        throwsFormatException,
      );
      expect(feed.apply(frame({'u': diff})), isNull);
      expect(feed.apply(frame(snapshot))!.time, 10);
    },
  );
}
