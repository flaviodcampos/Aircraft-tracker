import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:tracker/api/login/loginapi_response.dart';
import 'package:tracker/api/login/login_api.dart';
import 'package:tracker/models/user.dart';
import 'package:tracker/routes/app_routes.dart';

class LoginView extends StatefulWidget {
  LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _storage = const FlutterSecureStorage();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fazer o Login"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: _body(context),
      ),
    );
  }

  _body(BuildContext context) {
    return Form(
        key: _formKey,
        child: ListView(
          children: <Widget>[
            textFormFieldEmail(),
            textFormFieldSenha(),
            containerButton(context)
          ],
        ));
  }

  TextFormField textFormFieldEmail() {
    return TextFormField(
        controller: _emailController,
        validator: (value) {
          if (value!.isEmpty) {
            return 'Campo não pode ser deixado em branco.';
          }
        },
        keyboardType: TextInputType.emailAddress,
        style: TextStyle(color: Colors.black),
        decoration: InputDecoration(
            labelText: "Login",
            labelStyle: TextStyle(fontSize: 20.0, color: Colors.black),
            hintText: "Informe o login"),
        autofillHints: [AutofillHints.email]);
  }

  TextFormField textFormFieldSenha() {
    return TextFormField(
        controller: _passwordController,
        validator: (value) {
          if (value!.isEmpty) {
            return 'Campo não pode ser deixado em branco.';
          }
        },
        obscureText: true,
        keyboardType: TextInputType.text,
        style: TextStyle(color: Colors.black),
        decoration: InputDecoration(
            labelText: "Senha",
            labelStyle: TextStyle(fontSize: 20.0, color: Colors.black),
            hintText: "Informe a senha"),
        autofillHints: [AutofillHints.password],
        onEditingComplete: () => TextInput.finishAutofillContext());
  }

  Container containerButton(BuildContext context) {
    return Container(
      height: 40.0,
      margin: EdgeInsets.only(top: 10.0),
      child: ElevatedButton(
        child: Text("Login",
            style: TextStyle(color: Colors.white, fontSize: 20.0)),
        onPressed: () {
          _login(context);
        },
      ),
    );
  }

  alert(BuildContext context, String msg) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return WillPopScope(
              onWillPop: () async => false,
              child: AlertDialog(
                title: Text("Login"),
                content: Text(msg),
                actions: <Widget>[
                  TextButton(
                      child: Text("Ok"),
                      onPressed: () {
                        Navigator.pop(context);
                      })
                ],
              ));
        });
  }

  _login(BuildContext context) async {
    final email = _emailController.text;
    final password = _passwordController.text;

    if (!_formKey.currentState!.validate()) {
      return;
    }
    LoginApiResponse response = await LoginApi.login(email, password);
    if (response.ok) {
      await _storage.write(key: 'email', value: email);
      await _storage.write(key: 'password', value: password);
      User userAPI = response.getUserAPI();
      Navigator.of(context)
          .pushReplacementNamed(AppRoutes.MISSIONLIST_VIEW, arguments: userAPI);
    } else {
      alert(context, "Usuário ou senha inválidos");
    }
  }

  Future<void> _getData() async {
    _emailController.text = (await _storage.read(key: 'email'))!;
    _passwordController.text = (await _storage.read(key: 'password'))!;

    if (_emailController.text != '') {
      _login(context);
    }
  }
}
