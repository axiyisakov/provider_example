import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/counter/counter_provider.dart';
import 'package:provider_example/other_counter/other_counter_page.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // return ChangeNotifierProvider(
    //   create: (_) => CounterProvider(),
    //   child: const _CounterView(),
    // );
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => CounterProvider())],
      child: const _CounterView(),
    );
  }
}

class _CounterView extends StatefulWidget {
  const _CounterView();

  @override
  State<_CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<_CounterView> {
  // late final CounterProvider _counterProvider;

  // @override
  // void initState() {
  //   _counterProvider = context.read<CounterProvider>();
  //   super.initState();
  // }

  // @override
  // void dispose() {
  //   _counterProvider.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    final counterProvider = context.watch<CounterProvider>();

    final name = context.select<CounterProvider, String>(
      (provider) => provider.name,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('CounterPage'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      OtherCounterPage(counterProvider: counterProvider),
                ),
              );
            },
            child: const Text('other'),
          ),
        ],
      ),
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Consumer<CounterProvider>(
              builder: (context, provider, _) {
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
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          FloatingActionButton.extended(
            onPressed: () {
              counterProvider.increment();
            },
            heroTag: 'increment_counter_page',
            label: const Text('Oshirish'),
          ),
          FloatingActionButton.extended(
            onPressed: () {
              counterProvider.decrement();
            },
            heroTag: 'decrement_counter_page',
            label: const Text('Kamaytirish'),
          ),
        ],
      ),
    );
  }
}
