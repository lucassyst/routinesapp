import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/widgets/elevated_button/elevated_button_widget.dart';

class UnauthenticatedWidget extends StatefulWidget {
  final Function? onTryAgain;
  final bool isLoading;

  const UnauthenticatedWidget(
      {super.key, this.onTryAgain, this.isLoading = false});

  @override
  State<UnauthenticatedWidget> createState() => _NoInternetWidgetState();
}

class _NoInternetWidgetState extends State<UnauthenticatedWidget> {
  bool get isLoading => widget.isLoading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.account_circle, size: 100, color: Colors.red),
              const SizedBox(height: 20),
              const Text(
                'Você não está autenticado.',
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
