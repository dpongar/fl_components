import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final IconData? icon;
  final IconData? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String formProperty;
  final Map<String, String> formValues;

  const CustomTextFormField({
    super.key,
    this.hintText,
    this.labelText,
    this.helperText,
    this.icon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    required this.formProperty,
    required this.formValues,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      //Para que el campo salga ya para escribir(como si lo hubiera pinchado)
      autofocus: true,
      //Valor inicial que sale ya escrito
      // initialValue: 'Da',
      //Para que cada vez que pongo un espacio, me lo ponga a mayus
      textCapitalization: TextCapitalization.words,
      //Facilita el tipo de teclado segun lo que pida(tfno, correo, etc)
      keyboardType: keyboardType,

      //Para que salga los puntitos de la contraseña
      obscureText: obscureText,

      //Cada vez que se hace un cambio sale por consola.
      onChanged: (value) => formValues[formProperty] = value,
      validator: (value) {
        //El nombre como minimo tiene que tener 5 caracteres
        if (value!.length < 5) {
          return 'Minimo 5 caracteres';
        }
      },
      //Para que salga el mensaje de error en rojo de 5 caracteres
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: hintText,
        //Muestra el nombre del campo
        labelText: labelText,
        //Indicacion de lo que tiene que hacer el usuario
        helperText: helperText,
        //suffix --> derecha y prefix --> izquierda
        //prefixIcon: Icon(Icons.verified_outlined),
        //No se mete en el texto
        icon: Icon(icon),
        suffixIcon: Icon(suffixIcon),
        border: OutlineInputBorder(),
      ),
    );
  }
}
