import 'package:fl_components/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class InputsScreen extends StatelessWidget {
  const InputsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final myFormKey = GlobalKey<FormState>();

    final Map<String, String> formValues = {
      'nombre': 'Tony',
      'apellidos': 'Stark',
      'email': 'tony@gmail.com',
      'password': '123456',
      'role': 'usuario',
    };

    return Scaffold(
      //Para ir hacia atras
      appBar: AppBar(title: Text("Forms: Inputs")),
      //Scroll
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Form(
          key: myFormKey,
          child: Column(
            children: [
              CustomTextFormField(
                hintText: 'Nombre',
                labelText: 'Nombre',
                helperText: 'Solo letras',
                icon: Icons.assignment_ind_outlined,
                suffixIcon: Icons.supervised_user_circle,
                formProperty: 'nombre',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              CustomTextFormField(
                hintText: 'Apellidos',
                labelText: 'Apellidos',
                icon: Icons.supervised_user_circle_rounded,
                formProperty: 'apellidos',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              CustomTextFormField(
                hintText: 'E-mail',
                labelText: 'E-mail',
                icon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
                formProperty: 'email',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              CustomTextFormField(
                hintText: 'Contraseña',
                labelText: 'Contraseña del usuario',
                icon: Icons.password_rounded,
                keyboardType: TextInputType.emailAddress,
                obscureText: true,
                formProperty: 'password',
                formValues: formValues,
              ),
              SizedBox(height: 25),
              //Para que salga una lista desplegable qu te deje seleccionar que tipo de rol es
              DropdownButtonFormField(
                items: [
                  DropdownMenuItem(child: Text('Usuario'), value: 'usuario'),
                  DropdownMenuItem(child: Text('Editor'), value: 'editor'),
                  DropdownMenuItem(
                    child: Text('Programador'),
                    value: 'programador',
                  ),
                  DropdownMenuItem(
                    child: Text('Administrador'),
                    value: 'administrador',
                  ),
                ],
                onChanged: ((value) {
                  //Por defecto, si lo dejo blanco, me sale usuario
                  formValues['role'] = value ?? 'usuario';
                }),
              ),
              SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  //Para que se quite el teclado una vez que le das a enviar el formulario.sds
                  FocusScope.of(context).requestFocus(FocusNode());
                  //Me dice si los datos del formulario son validos o no
                  if (!myFormKey.currentState!.validate()) {
                    print('Formulario no valido');
                    return;
                  }
                  //si todo va bien -->
                  print(formValues);
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Center(child: Text('Enviar')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
