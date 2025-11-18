import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/counter/counter_provider.dart';
import 'package:provider_example/other_counter/other_counter_provider.dart';

class OtherCounterPage extends StatelessWidget {
  final CounterProvider counterProvider;
  const OtherCounterPage({super.key, required this.counterProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: counterProvider),
        ChangeNotifierProvider(
          create: (_) => OtherCounterProvider(),
        ),
      ],
      child: const _OtherCounterView(),
    );
  }
}

class _OtherCounterView extends StatefulWidget {
  const _OtherCounterView();

  @override
  State<_OtherCounterView> createState() => _OtherCounterViewState();
}

class _OtherCounterViewState extends State<_OtherCounterView> {
  @override
  Widget build(BuildContext context) {
    final counterProvider = context.watch<CounterProvider>();

    final otherCounterProvider = Provider.of<OtherCounterProvider>(context);

    final name = context.select<CounterProvider, String>(
      (provider) => provider.name,
    );

    final otherName = context.select<OtherCounterProvider, String>(
      (provider) => provider.otherName,
    );

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('OtherCounterPage')),
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Consumer2<CounterProvider, OtherCounterProvider>(
              builder: (context, provider, otherCounterProvider, _) {
                final counter = provider.counter;
                final name = provider.name;
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    '$counter  $name',
                    key: ValueKey(counter),
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),

            Selector<CounterProvider, int>(
              selector: (_, provider) => provider.counter,
              builder: (context, counter, _) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    '$counter',
                    key: ValueKey(counter),
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),

            Selector<CounterProvider, String>(
              selector: (_, provider) => provider.name,
              builder: (context, name, _) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    name,
                    key: UniqueKey(),
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                name,
                key: UniqueKey(),
                style: const TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Divider(),

            Consumer<OtherCounterProvider>(
              builder: (context, otherCounterProvider, _) {
                final counter = otherCounterProvider.otherCounter;
                final name = otherCounterProvider.otherName;
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    '$counter  $name',
                    key: ValueKey(counter),
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),

            Selector<OtherCounterProvider, int>(
              selector: (_, provider) => provider.otherCounter,
              builder: (context, counter, _) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    '$counter',
                    key: ValueKey(counter),
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),

            Selector<OtherCounterProvider, String>(
              selector: (_, provider) => provider.otherName,
              builder: (context, name, _) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    name,
                    key: UniqueKey(),
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                otherName,
                key: UniqueKey(),
                style: const TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          FloatingActionButton.extended(
            onPressed: () {
              counterProvider.increment();
            },
            heroTag: 'increment_counter_page1',
            label: const Text('Oshirish'),
          ),
          FloatingActionButton.extended(
            onPressed: () {
              counterProvider.decrement();
            },
            heroTag: 'decrement_counter_page2',
            label: const Text('Kamaytirish'),
          ),

          FloatingActionButton.extended(
            onPressed: () {
              otherCounterProvider.increment();
            },
            heroTag: 'increment_other_counter_page',
            label: const Text('Other Oshirish'),
          ),
          FloatingActionButton.extended(
            onPressed: () {
              otherCounterProvider.decrement();
            },
            heroTag: 'decrement_other_counter_page',
            label: const Text('Other Kamaytirish'),
          ),
        ],
      ),
    );
  }
}
