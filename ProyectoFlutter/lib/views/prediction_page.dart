import 'package:flutter/material.dart';
import '../controllers/prediction_controller.dart';

class PredictionPage extends StatefulWidget {
  const PredictionPage({super.key, required this.title});

  final String title;

  @override
  State<PredictionPage> createState() => _PredictionPageState();
}

class _PredictionPageState extends State<PredictionPage> {
  final PredictionController _controller = PredictionController();
  final TextEditingController _celsiusController = TextEditingController();
  String _result = '';
  bool _loading = false;


  Future<void> _makePrediction() async {
    final text = _celsiusController.text.trim();
    if (text.isEmpty) {
      setState(() {
        _result = 'Ingrese un valor.';
      });
      return;
    }

    final number = double.tryParse(text);
    if (number == null) {
      setState(() {
        _result = 'Ingrese un número válido.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _result = '';
    });