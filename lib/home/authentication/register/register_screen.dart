import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/dialog_utils.dart';
import 'package:to_do/firebase_utils.dart';
import 'package:to_do/home/app_colors.dart';
import 'package:to_do/home/authentication/custom_text_form_field.dart';
import 'package:to_do/providers/user_provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../HomeScreen.dart';
import '../../model/my_user.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = 'register_screen';
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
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
          title: Text(AppLocalizations.of(context)!.register_screen_title),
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
                  CustomTextFormField(label: AppLocalizations.of(context)!.user_name,
                      controller: nameController, validator: (text){
                    if(text == null || text.trim().isEmpty){
                      return 'Please enter User Name';
                    }
                    return null;
                    },),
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
                  CustomTextFormField(label: AppLocalizations.of(context)!.confirm_password,
                    controller: confirmPasswordController, keybordType: TextInputType.phone,
                    obscureText: true,
                    validator: (text){
                      if(text == null || text.trim().isEmpty){
                        return 'Please enter Confirm Password';
                      }
                      if(text != passwordController.text){
                        return 'Confirm Password does not match';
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
                child: ElevatedButton(onPressed: (){register(context);}, child: Text('Create Account')),
              ),
            ],
          ),
        ),
      )
    ],
    );
  }
  void register (BuildContext context) async{
    if (formKey.currentState?.validate() == true){
      /// show loading
      DialogUtils.showLoading(context: context, message: 'Loading...');
      try {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        MyUser myUser = MyUser(
            id: credential.user?.uid ?? '',
            name: nameController.text,
            email: emailController.text
        );
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(myUser);
        await FirebaseUtils.addUserToFireStore(myUser);
        /// hide loading
        DialogUtils.hideLoading(context);
        /// show message
        DialogUtils.showMessage(context: context, content: 'register successfully',
        title: 'success',positiveActionName: 'OK',
        positiveAction: (){
          Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
        });
        print('register successfully');
        print(credential.user?.uid??'');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {//network-request-failed
          /// hide loading
          DialogUtils.hideLoading(context);
          /// show message
          DialogUtils.showMessage(context: context, content: 'The password provided is too weak.',
              title: 'error',positiveActionName: 'OK');
          print('The password provided is too weak.');
        } else if (e.code == 'email-already-in-use') {
          /// hide loading
          DialogUtils.hideLoading(context);
          /// show message
          DialogUtils.showMessage(context: context, content: 'The account already exists for that email.',
              title: 'error',positiveActionName: 'OK');
          print('The account already exists for that email.');
        }
        else if (e.code == 'network-request-failed') {
          /// hide loading
          DialogUtils.hideLoading(context);
          /// show message
          DialogUtils.showMessage(context: context, content: 'A network error timeout.',
              title: 'error',positiveActionName: 'OK');
          print('The account already exists for that email.');
        }
      } catch (e) {
        /// hide loading
        DialogUtils.hideLoading(context);
        /// show message
        DialogUtils.showMessage(context: context, content: e.toString(),
            title: 'error',positiveActionName: 'OK');
        print(e);
      }
      // var crediential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      //     email: emailController.text,
      //     password: passwordController.text);
    }
  }
}
