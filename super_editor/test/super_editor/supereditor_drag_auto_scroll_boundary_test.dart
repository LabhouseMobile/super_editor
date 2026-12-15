import "package:flutter_test/flutter_test.dart";
import "package:flutter_test_runners/flutter_test_runners.dart";
import "package:flutter/material.dart";
import "package:super_editor/super_editor.dart";

void main() {
  group("SuperEditor > dragAutoScrollBoundary >", () {
    testWidgetsOnIos("defaults to 54 on each side", (tester) async {
      await _pumpEditor(tester, gestureMode: DocumentGestureMode.iOS);

      final interactor = tester.widget<IosDocumentTouchInteractor>(find.byType(IosDocumentTouchInteractor));
      expect(interactor.dragAutoScrollBoundary.leading, 54);
      expect(interactor.dragAutoScrollBoundary.trailing, 54);
    });

    testWidgetsOnIos("is passed to the iOS touch interactor", (tester) async {
      await _pumpEditor(
        tester,
        gestureMode: DocumentGestureMode.iOS,
        boundary: const AxisOffset(leading: 20, trailing: 120),
      );

      final interactor = tester.widget<IosDocumentTouchInteractor>(find.byType(IosDocumentTouchInteractor));
      expect(interactor.dragAutoScrollBoundary.leading, 20);
      expect(interactor.dragAutoScrollBoundary.trailing, 120);
    });

    testWidgetsOnAndroid("is passed to the Android touch interactor", (tester) async {
      await _pumpEditor(
        tester,
        gestureMode: DocumentGestureMode.android,
        boundary: const AxisOffset(leading: 20, trailing: 120),
      );

      final interactor = tester.widget<AndroidDocumentTouchInteractor>(find.byType(AndroidDocumentTouchInteractor));
      expect(interactor.dragAutoScrollBoundary.leading, 20);
      expect(interactor.dragAutoScrollBoundary.trailing, 120);
    });
  });
}

Future<void> _pumpEditor(WidgetTester tester, {required DocumentGestureMode gestureMode, AxisOffset? boundary}) async {
  final document = MutableDocument(
    nodes: [ParagraphNode(id: "1", text: AttributedText("Hello"))],
  );
  final composer = MutableDocumentComposer();
  final editor = createDefaultDocumentEditor(document: document, composer: composer);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: boundary == null
            ? SuperEditor(editor: editor, gestureMode: gestureMode)
            : SuperEditor(editor: editor, gestureMode: gestureMode, dragAutoScrollBoundary: boundary),
      ),
    ),
  );
}
