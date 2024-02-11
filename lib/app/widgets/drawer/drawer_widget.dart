import 'package:flutter/material.dart';


class DrawerWidget extends StatelessWidget {
  final String username;
  final String email;
  final List<Widget> actions;

  const DrawerWidget(
      {super.key,
      required this.username,
      required this.email,
      required this.actions});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Column(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        height: 75.0,
                        width: 75.0,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 50.0,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Text(username,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  color: Colors.white,
                                  overflow: TextOverflow.ellipsis)),
                      const SizedBox(height: 5.0),
                      Text(
                        email,
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall!
                            .copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              ...actions
            ],
          ),
          Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                color: Theme.of(context).colorScheme.primary,
                margin: const EdgeInsets.only(top: 0),
              ),
            ],
          )
        ],
      ),
    );
  }
}
