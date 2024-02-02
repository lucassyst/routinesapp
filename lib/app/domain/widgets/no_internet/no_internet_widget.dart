import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/widgets/elevated_button/elevated_button_widget.dart';

class NoInternetWidget extends StatefulWidget {
  final Function? onTryAgain;
  final bool isLoading;

  const NoInternetWidget({super.key, this.onTryAgain, this.isLoading = false});

  @override
  State<NoInternetWidget> createState() => _NoInternetWidgetState();
}

class _NoInternetWidgetState extends State<NoInternetWidget> {
  bool get isLoading => widget.isLoading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Sem conexão',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.signal_wifi_off, size: 100, color: Colors.red),
              const SizedBox(height: 20),
              Text(
                'Você está sem conexão à internet.',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButtonWidget(
                onPressed: () {
                  widget.onTryAgain?.call();
                },
                isLoading: isLoading,
                label: 'Tentar novamente',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
