import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/firebase_utils.dart';
import 'package:to_do/home/app_colors.dart';
import 'package:to_do/home/authentication/custom_text_form_field.dart';
import 'package:to_do/home/authentication/register/register_screen.dart';

import '../../../dialog_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/user_provider.dart';
import '../../HomeScreen.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = 'login_screen';

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
        color: AppColors.backgroundLightColor,
        child: Image.asset('assets/images/background.png',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
      ),
      Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.login_screen_title),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: MediaQuery.of(context).size.height*0.2,),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(AppLocalizations.of(context)!.login_greet,
                        style: Theme.of(context).textTheme.titleMedium,),
                      ),

                      CustomTextFormField(label: AppLocalizations.of(context)!.email,
                        controller: emailController,keybordType: TextInputType.emailAddress,
                        validator: (text){
                          if(text == null || text.trim().isEmpty){
                            return 'Please enter Email';
                          }
                          final bool emailValid =
                          RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                              .hasMatch(text);
                          if(!emailValid){
                            return 'Please Valid Email.';
                          }

                          // final bool emailValid =
                          //     RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.5%*(1)-]+[a-zA-Z0-9]+[a-zA-Z]+").hasMatch(text)
                          // return null;
                        },),
                      CustomTextFormField(label: AppLocalizations.of(context)!.password,
                        controller: passwordController, keybordType: TextInputType.phone,
                        obscureText: true,
                        validator: (text){
                          if(text == null || text.trim().isEmpty){
                            return 'Please enter Password';
                          }
                          if(text.length < 6){
                            return 'password should be 6 chars. at least';
                          }
                          return null;
                        },),


                      // TextFormField(
                      //   decoration: InputDecoration(
                      //     labelText: AppLocalizations.of(context)!.user_name
                      //   ),
                      // )
                    ],
                  )
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){login(context);}, child: Text('Login')),
              ),
              TextButton(onPressed: (){
                Navigator.of(context).pushNamed(RegisterScreen.routeName);
              }, child: Text(AppLocalizations.of(context)!.create_new_account)),
            ],
          ),
        ),
      )
    ],
    );
  }
  void login (BuildContext context) async{
    if (formKey.currentState?.validate() == true){
      /// show loading
      DialogUtils.showLoading(context: context, message: 'Waiting...');
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );
        var user = await FirebaseUtils.readFromFireStore(credential.user?.uid??'');
        if(user == null){
          return;
        }
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(user);
        /// hide loading
        DialogUtils.hideLoading(context);
        /// show message
        DialogUtils.showMessage(context: context, content: 'login successfully',
            title: 'success',positiveActionName: 'OK',
            positiveAction: (){
              Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
            });
        print('login successfully');
        print(credential.user?.uid??'');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          /// hide loading
          DialogUtils.hideLoading(context);
          /// show message
          DialogUtils.showMessage(context: context, content: 'The supplied auth credential is incorrect, malformed or has expired',
              title: 'error',positiveActionName: 'OK');
          print('The supplied auth credential is incorrect, malformed or has expired');
        // } else if (e.code == 'wrong-password') {
        //   print('Wrong password provided for that user.');
        }
        else if (e.code == 'network-request-failed') {
          /// hide loading
          DialogUtils.hideLoading(context);
          /// show message
          DialogUtils.showMessage(context: context, content: 'A network error timeout.',
              title: 'error',positiveActionName: 'OK');
          print('The account already exists for that email.');
        }
      }catch(e){
        /// hide loading
        DialogUtils.hideLoading(context);
        /// show message
        DialogUtils.showMessage(context: context, content: e.toString(),
            title: 'error',positiveActionName: 'OK');
        print(e);
      }
    }
  }
}
