import 'package:flutter/material.dart';
import 'package:flutter_application_supabase/pages/sign_up_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {

  //final _formKey = GlobalKey<FormState>;
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;

  _signIn() async{
    setState(() {
      _loading = true;
    });

    try{
      await Supabase.instance.client.auth.signInWithPassword(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text
        );
    } on AuthException catch (e){
      _showSnack(e.message);
    } catch (_) {
      _showSnack ("Erro inesperado, tente novamente!");
    } finally {
      if(mounted){
        setState(() {
          _loading = false;
        });
      }
    }
  }

  _showSnack(String msg){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Entrar",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                    ),
                  ),
                  SizedBox(height: 24),
                  Form(
                    //key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) => (value == null || value.contains('@')) ? 
                          'Informe um email válido' : null,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Email",
                          ),
                        ),
                        SizedBox(height: 12),
                        TextFormField(
                          controller: _passCtrl,
                          obscureText: true,
                          validator: (value) => (value == null || value.length < 6) ? 
                          'Informe ums senha válida (min. 6 caractéres)' : null,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Senha",
                          ),
                        ),
                        SizedBox(height: 16),
                        FilledButton(
                          onPressed: _loading ? null : _signIn, 
                          child: _loading ? SizedBox(
                            width: 20, 
                            height: 20, 
                            child: CircularProgressIndicator(strokeWidth: 2),
                            ) : Text("Entrar"),
                          ),
                        SizedBox(height: 12),
                        TextButton( onPressed: (){
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => SignUpPage()),
                          );
                        },
                        child: Text("Criar uma conta"),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        )
      )
    );
  }
}