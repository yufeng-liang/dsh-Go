import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

void main() {
  test('session records keep an outer surfaceOp on their event', () {
    final event = SessionLogEvent.fromJson(
      {
        'seq': 4,
        'time': 4,
        'type': 'tool/result',
        'data': {
          'turn': 1,
          'step': 1,
          'message': {
            'id': 'message-3',
            'role': 'tool',
            'parts': <Object?>[],
            'source': {'kind': 'tool'},
            'toolCallId': 'call-1',
          },
        },
      },
      surfaceOp: const {'op': 'replace', 'startSeq': 1, 'endSeq': 2},
    );
    expect(event, isA<ToolResultEvent>());
    expect((event as ToolResultEvent).surfaceOp, isNotNull);
  });
}
