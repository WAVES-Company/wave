import 'dart:js_interop';

@JS('Telegram.WebApp')
external _TgWebApp? get _tg;

extension type _TgWebApp(JSObject _) implements JSObject {
  external String get initData;
  external void openInvoice(String url, JSFunction cb);
}

bool get isMiniApp => (_tg?.initData ?? '').isNotEmpty;

void openTgInvoice(String link, void Function(String) onDone) {
  _tg!.openInvoice(link, ((JSString status) => onDone(status.toDart)).toJS);
}

// this code was written by WAVES