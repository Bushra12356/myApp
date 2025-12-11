import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Textfild(),
    );
  }
}

class Textfild extends StatefulWidget {
  const Textfild({super.key});

  @override
  State<Textfild> createState() => _TextfildState();
}

class _TextfildState extends State<Textfild> {
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  void _login() {
    setState(() {
      _controller2.text = _controller1.text;
    });
  }

  void _Navigator() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Towpage(
          name: _controller1.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الصفحة الرئيسية'),
        backgroundColor: const Color.fromARGB(255, 83, 176, 223),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/image.webp'), 
            fit: BoxFit.cover,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'ادخل النص',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                controller: _controller1,
              ),

              const SizedBox(height: 20),

              TextField(
                decoration: InputDecoration(
                  labelText: 'النص',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                controller: _controller2,
                readOnly: true,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 76, 182, 235),
                ),
                child: const Text("Submit"),
              ),

              ElevatedButton(
                onPressed: _Navigator,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 82, 178, 226),
                ),
                child: const Text("Navigator"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Towpage extends StatelessWidget {
  final String name;

  const Towpage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الصفحة الثانية"),
        backgroundColor: const Color.fromARGB(255, 92, 171, 211),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/image.webp'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Text(
            name,
            style: const TextStyle(fontSize: 25, color: Color.fromARGB(255, 71, 70, 70)),
          ),
        ),
      ),
    );
  }
}
