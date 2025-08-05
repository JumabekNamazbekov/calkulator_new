import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();

  double bmiResult = 0.0;

  void calculateBMI() {
    if (weightController.text.isNotEmpty && heightController.text.isNotEmpty) {
      setState(() {
        double weight = double.parse(weightController.text);
        double height = double.parse(heightController.text);
        bmiResult = weight / (height * height);
      });
    }
  }

  String giveCategory() {
    if (bmiResult < 1) {
      return '';
    } else if (bmiResult < 18.5) {
      return "недостаточный вес";
    } else if (bmiResult < 24.9) {
      return "нормальный вес";
    } else if (bmiResult < 29.9) {
      return "избыточный вес";
    } else if (bmiResult < 34.9) {
      return "ожирение 1-го класса";
    } else if (bmiResult < 39.9) {
      return "ожирение 2-го класса";
    } else if (bmiResult < 41.9) {
      return "ожирение 3-го класса";
    }
    return "Слишком жирный";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[400],
        centerTitle: true,
        title: const Text(
          "Калькулятор массы тела",
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Вес: (kg)",
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Рост: (м)",
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () {
                  calculateBMI();
                },
                child: const Text(
                  "Счёт",
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              bmiResult > 0.0
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          const Text("Результат"),
                          const SizedBox(
                            height: 12,
                          ),
                          Text(
                            bmiResult.toString(),
                            style: const TextStyle(
                              fontSize: 40,
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Text(
                            giveCategory(),
                            style: const TextStyle(
                              fontSize: 40,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),
              const SizedBox(
                height: 22,
              ),
              bmiResult > 0.0
                  ? ElevatedButton(
                      onPressed: () {
                        setState(() {
                          weightController.clear();
                          heightController.clear();
                          bmiResult = 0.0;
                        });
                      },
                      child: const Text("Очистить"),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
