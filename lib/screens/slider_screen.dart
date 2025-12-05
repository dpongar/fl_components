import 'package:fl_components/theme/app_theme.dart';
import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({Key? key}) : super(key: key);

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  double _sliderValue = 35;
  bool _checkboxValue = true;
  bool _switchValue = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //Una barra que se desplaza
        title: Text('Slider & Checks'),
      ),
      body: Column(
        children: [
          //con el adaptive, hace que en el iphone/android se muestra de la forma correspondiente
          Slider.adaptive(
            activeColor: AppTheme.primary,
            //valor minimo y maximo
            min: 18,
            max: 99,
            value: _sliderValue,

            //cuando haya un cambio...
            //Evalua el checkbox, si es true hace el onChange si es false devuelve null. (Para que cuando se active se pueda desplazar y cuando no pues no se desplaza)
            onChanged: (_checkboxValue && _switchValue)
                ? (value) {
                    print(value);
                    _sliderValue = value;
                    setState(() {});
                  }
                : null,
          ),

          //Se envuelve en un row para un mensaje
          Row(
            children: [
              Checkbox(
                value: _checkboxValue, //false -> vacio
                onChanged: (value) {
                  //en el value, por defecto (??) va a ser true
                  _checkboxValue = value ?? true;
                  setState(() {});
                },
              ),
              Text('Soy mayorcito'),
            ],
          ),
          Row(
            children: [
              Transform.scale(
                scale: 0.5,

                child: Switch(
                  value: _switchValue,
                  onChanged: (value) {
                    _switchValue = value;
                    setState(() {});
                  },
                ),
              ),
              Text('Soy mayor'),
            ],
          ),
        ],
      ),
    );
  }
}
