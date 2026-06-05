import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/main.dart';

void main() {
  testWidgets('APP能正常启动并显示标题', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // 验证标题文字存在
    expect(find.text('📋 我的待办事项'), findsOneWidget);
    expect(find.text('暂无待办事项'), findsOneWidget);
  });

  testWidgets('可以添加待办事项', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // 输入文字
    await tester.enterText(find.byType(TextField), '测试任务');
    await tester.testTextInput.receiveAction(TextInputAction.done);

    await tester.pump();

    // 验证列表中出现新任务
    expect(find.text('测试任务'), findsOneWidget);
    expect(find.text('共 1 项'), findsOneWidget);
  });

  testWidgets('可以标记任务为完成', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    await tester.enterText(find.byType(TextField), '测试任务');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    // 点击复选框
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    // 验证已完成数量
    expect(find.text('已完成 1 项'), findsOneWidget);
  });

  testWidgets('可以删除任务', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    await tester.enterText(find.byType(TextField), '测试任务');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    // 点击删除按钮
    await tester.tap(find.byType(IconButton).last);
    await tester.pump();

    // 验证列表为空
    expect(find.text('暂无待办事项'), findsOneWidget);
  });
}
