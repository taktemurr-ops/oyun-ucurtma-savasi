import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_ucurtma_savasi/oyun_ucurtma_savasi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(ucurtmaConfig.title.length, 33);
    expect(ucurtmaConfig.tagline.length, 33);
    for (final s in ucurtmaConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(ucurtmaRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: ucurtmaId, optionalMechanics: ucurtmaRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(ucurtmaRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
