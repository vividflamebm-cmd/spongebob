import 'package:flutter_test/flutter_test.dart';

import 'package:spongebob/features/capture/live_read_state.dart';
import 'package:spongebob/models/sensor_channel.dart';

void main() {
  group('LiveReadState', () {
    test('matches the concept at 23 seconds', () {
      final state = LiveReadState.at(23);

      expect(state.timerLabel, '00:23');
      expect(state.windowSeconds, 14);
      expect(state.lockedCount, 2);
      expect(state.isComplete, isFalse);
    });

    test('channels lock in order as the read runs', () {
      expect(
        LiveReadState.at(23).channels.last.status,
        ChannelStatus.queued,
      );
      expect(
        LiveReadState.at(35).channels[2].status,
        ChannelStatus.locked,
      );
      expect(LiveReadState.at(44).lockedCount, 4);
    });

    test('completes at 45 seconds', () {
      expect(LiveReadState.at(44).isComplete, isFalse);
      expect(LiveReadState.at(45).isComplete, isTrue);
      expect(LiveReadState.at(45).secondsLeft, 0);
    });
  });
}
