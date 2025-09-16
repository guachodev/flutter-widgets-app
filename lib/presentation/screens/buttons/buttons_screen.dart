import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonScreen extends StatelessWidget {
  static const name = 'buttons_screen';
  const ButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Buttons Screen')),
      body: _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pop();
        },
        child: Icon(Icons.arrow_back_ios_new_rounded),
      ),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: SizedBox(
          child: Wrap(
            spacing: 10,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(onPressed: () {}, child: Text('Elevated')),
              ElevatedButton(onPressed: null, child: Text('Elevated Disabled')),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.access_alarm_rounded),
                label: Text('Elevated Icon'),
              ),
              FilledButton(onPressed: () {}, child: Text('Filled')),
              FilledButton.icon(
                onPressed: () {},
                icon: Icon(Icons.accessibility_new),
                label: Text('Filled Icon'),
              ),
              OutlinedButton(onPressed: () {}, child: Text('Outline')),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.terminal),
                label: Text('Outline Icon'),
              ),
              TextButton(onPressed: () {}, child: Text('Text')),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.account_box_rounded),
                label: Text('Text Icon'),
              ),

              //TODO: custom button
              CustomButton(),

              IconButton(
                onPressed: () {},
                icon: Icon(Icons.app_registration_rounded),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.app_registration_rounded),
                style: ButtonStyle(
                  backgroundColor: WidgetStateColor.fromMap({
                    WidgetState.any: colors.primary,
                  }),
                  iconColor: WidgetStateColor.fromMap({
                    WidgetState.any: Colors.white,
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: colors.primary,
        child: InkWell(
          onTap: (){},
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
            child: const Text('Hola mundo', style: TextStyle(color: Colors.white),)),
        ),
      ),
    );
  }
}
