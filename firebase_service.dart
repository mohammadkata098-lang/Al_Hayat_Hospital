import 'dart:js_util' as js_util;
import 'dart:html' as html;

class FirebaseService {
  dynamic get _firebase {ss
    final value = js_util.getProperty(
      html.window,
      'hospitalFirebase',
    );

    if (value == null) {
      throw Exception('Firebase لم يتم تحميله من index.html');
    }

    return value;
  }

  bool get isConnected => _firebase != null;

  Future<dynamic> signIn(String email, String password) async {
    final promise = js_util.callMethod(
      _firebase,
      'signIn',
      [email, password],
    );

    return await js_util.promiseToFuture(promise);
  }

  Future<dynamic> signUp(String email, String password) async {
    final promise = js_util.callMethod(
      _firebase,
      'signUp',
      [email, password],
    );

    return await js_util.promiseToFuture(promise);
  }

  Future<void> logout() async {
    final promise = js_util.callMethod(
      _firebase,
      'logout',
      [],
    );

    await js_util.promiseToFuture(promise);
  }

  Future<dynamic> addRecord(
    String table,
    Map<String, dynamic> data,
  ) async {
    final promise = js_util.callMethod(
      _firebase,
      'addRecord',
      [table, js_util.jsify(data)],
    );

    return await js_util.promiseToFuture(promise);
  }

  Future<List<Map<String, dynamic>>> getRecords(
    String table,
  ) async {
    final promise = js_util.callMethod(
      _firebase,
      'getRecords',
      [table],
    );

    final result = await js_util.promiseToFuture(promise);
    final records = js_util.dartify(result) as List;

    return records
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  Future<void> updateRecord(
    String table,
    String id,
    Map<String, dynamic> data,
  ) async {
    final promise = js_util.callMethod(
      _firebase,
      'updateRecord',
      [table, id, js_util.jsify(data)],
    );

    await js_util.promiseToFuture(promise);
  }

  Future<void> deleteRecord(
    String table,
    String id,
  ) async {
    final promise = js_util.callMethod(
      _firebase,
      'deleteRecord',
      [table, id],
    );

    await js_util.promiseToFuture(promise);
  }
}
