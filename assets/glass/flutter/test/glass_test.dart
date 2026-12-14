import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:craft_glass/craft_glass.dart';

void main() {
  for (final reduce in [true, false]) {
    testWidgets('interaction reduce=$reduce', (t) async {
      int index = 0;
      bool flag = false;
      String query = '';
      bool? result;
      await t.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (ctx) => MediaQuery(
              data: MediaQuery.of(ctx).copyWith(disableAnimations: reduce),
              child: Scaffold(
                body: Column(
                  children: [
                    CraftGlass.button('打开', () async {
                      result = await CraftGlass.confirm(ctx, '确定吗？');
                    }),
                    CraftGlass.tabs(['日', '月'], 0, (v) => index = v),
                    CraftGlass.toggle('通知', false, (v) => flag = v),
                    CraftGlass.search('查找', (v) => query = v),
                    CraftGlass.input('备注', (_) {}),
                    CraftGlass.nav(
                      const [
                        NavigationDestination(
                          icon: Icon(Icons.home),
                          label: '首页',
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.person),
                          label: '我的',
                        ),
                      ],
                      0,
                      (v) => index = v + 1,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      expect(find.byType(BackdropFilter), reduce ? findsNothing : findsWidgets);
      await t.tap(find.text('月'));
      expect(index, 1);
      await t.tap(find.text('我的'));
      expect(index, 2);
      await t.tap(find.text('通知'));
      expect(flag, true);
      await t.enterText(find.byType(TextField).first, '测试');
      expect(query, '测试');
      for (final ok in [false, true]) {
        await t.tap(find.text('打开'));
        await t.pumpAndSettle();
        await t.tap(find.text(ok ? '确认' : '取消'));
        await t.pumpAndSettle();
        expect(result, ok);
      }
    });
  }
}
