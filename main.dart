import 'dart:html';
import 'dart:js_util' as js_util;
import 'firebase_service.dart';

final FirebaseService firebase = FirebaseService();

void main() {
  showLogin();
}

void showLogin() {
  document.body!.innerHtml = '''
    <div class="login-page">
      <div class="login-card">
        <h1>مشفى الحياة</h1>
        <p>نظام إدارة المستشفى</p>

        <label>البريد الإلكتروني</label>
        <input id="email" type="email" placeholder="name@example.com">

        <label>كلمة المرور</label>
        <input id="password" type="password" placeholder="كلمة المرور">

        <button id="login-button">تسجيل الدخول</button>
        <p id="login-message"></p>
      </div>
    </div>
  ''';

  document.querySelector('#login-button')!.onClick.listen((event) async {
    final email = (document.querySelector('#email') as InputElement)
        .value!.trim();

    final password =
        (document.querySelector('#password') as InputElement).value!;

    final message = document.querySelector('#login-message')!;

    if (email.isEmpty || password.isEmpty) {
      message.text = 'يرجى إدخال البريد وكلمة المرور';
      return;
    }

    try {
      await firebase.signIn(email, password);
      showHospital();
    } catch (error) {
      message.text = 'تعذر تسجيل الدخول. تحقق من البيانات.';
    }
  });
}

void showHospital() {
  document.body!.innerHtml = '''
    <div class="hospital">
      <aside class="sidebar">
        <h2>مشفى الحياة</h2>
        <p>نظام إدارة المستشفى</p>

        <nav>
          <button class="nav-link" data-page="dashboard">الرئيسية</button>
          <button class="nav-link" data-page="doctors">الأطباء</button>
          <button class="nav-link" data-page="patients">المرضى</button>
          <button class="nav-link" data-page="clinics">العيادات</button>
          <button class="nav-link" data-page="appointments">المواعيد</button>
          <button class="nav-link" data-page="accounting">الحسابات</button>
          <button id="logout-button">تسجيل الخروج</button>
        </nav>
      </aside>

      <main class="content">
        <header>
          <h1 id="page-title">لوحة التحكم</h1>
          <span>أهلاً بك في مشفى الحياة</span>
        </header>

        <section id="page-content">
          <h2>مرحباً بك في مشفى الحياة</h2>
          <p>تم تسجيل الدخول بنجاح.</p>
        </section>
      </main>
    </div>
  ''';

  document.querySelectorAll('.nav-link').forEach((button) {
    button.onClick.listen((event) {
      final page = button.attributes['data-page'];
      if (page != null) showPage(page);
    });
  });

  document.querySelector('#logout-button')!.onClick.listen((event) async {
    try {
      await firebase.logout();
      showLogin();
    } catch (error) {
      window.alert('تعذر تسجيل الخروج');
    }
  });
}

void showPage(String page) {
  final title = document.querySelector('#page-title')!;
  final content = document.querySelector('#page-content')!;

  switch (page) {
    case 'dashboard':
      title.text = 'لوحة التحكم';
      content.innerHtml = '''
        <h2>مرحباً بك في مشفى الحياة</h2>
        <p>نظام إدارة المستشفى الرئيسي.</p>
      ''';
      break;

    case 'doctors':
      title.text = 'إدارة الأطباء';
      content.innerHtml = '<h2>قسم الأطباء</h2>';
      break;

    case 'patients':
      title.text = 'إدارة المرضى';
      content.innerHtml = '<h2>قسم المرضى</h2>';
      break;

    case 'clinics':
      title.text = 'العيادات';
      content.innerHtml = '<h2>قسم العيادات</h2>';
      break;

    case 'appointments':
      title.text = 'المواعيد';
      content.innerHtml = '<h2>المواعيد</h2>';
      break;

    case 'accounting':
      title.text = 'الحسابات';
      content.innerHtml = '<h2>قسم الحسابات</h2>';
      break;
  }
}
