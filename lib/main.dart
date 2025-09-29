import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const Whatsapp(),
    );
  }
}

class Whatsapp extends StatefulWidget {
  const Whatsapp({super.key});

  @override
  State<Whatsapp> createState() => _WhatsappState();
}

class _WhatsappState extends State<Whatsapp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Add contact');
        },
        backgroundColor: Colors.green,
        tooltip: 'Start Chat',
        child: const Icon(
          Icons.add_box_rounded,
          color: Colors.white,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
          elevation: 0,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.grey.shade700,
          unselectedItemColor: Colors.grey.shade700,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.chat,
                  color: Colors.black,
                ),
                label: 'Chats'),
            BottomNavigationBarItem(
                icon: Icon(Icons.update, color: Colors.black),
                label: 'Updates'),
            BottomNavigationBarItem(
                icon: Icon(Icons.group, color: Colors.black),
                label: 'Communities'),
            BottomNavigationBarItem(
                icon: Icon(Icons.call, color: Colors.black), label: 'Calls'),
          ]),
      backgroundColor: Colors.white,
      appBar: AppBar(
        // surfaceTintColor: Colors.transparent,
        leadingWidth: 120,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            'WhatsApp',
            style: TextStyle(
              color: Colors.green,
              fontSize: 20.0,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        actions: [
          const Icon(Icons.camera_alt_outlined,
              color: Color.fromARGB(255, 39, 32, 32)),
          const SizedBox(width: 15.0),
          Icon(Icons.more_vert, color: Colors.grey.shade800),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search bar
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
              padding:
                  const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10.0),
                  Text('Ask Meta AI or Search',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              padding:
                  const EdgeInsets.symmetric(vertical: 12.0, horizontal: 15.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: const Row(
                children: [
                  Icon(Icons.archive_outlined),
                  SizedBox(width: 10.0),
                  Text(
                    'Archived',
                    style:
                        TextStyle(fontSize: 15.0, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),

            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                      backgroundImage: NetworkImage(
                          'data:image/jpeg;base64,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')),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CODEANT TECHNOLOGY',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text('Good morning developers.......',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("09:00",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'data:image/jpeg;base64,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'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CPN GROUP',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text('Good morning Ladies and Gentlemen....',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("09:05",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQu4jXKkR4WzfN3dhVV6e1XBFP-iiKr5LJeMA&s'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('HOW TO MAKE 10 MILLION IN 2 DAYS',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text('Good morning Importers and Exporters....',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("09:10",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'data:image/png;base64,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'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('HOW TO JAPA TO CANADA BY ROAD ',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text('Good morning illegal immigrants....',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("09:20",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0o82Kpc1lAcpTNdGCOCPEVDq28Et9FnI6yw&s'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MR CHIDI',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text('Rememeber to bring your photo passport....',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("09:25",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
           
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'data:image/png;base64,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'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MOBILE APP DEVELOPMENT',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text('Build a Whatsapp User Interface',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("09:50",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHn53VWnyrrS7dPHGpathgnUN6pOG7rgM4OQ&s'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CTH X BEDROCK Learners',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text(
                            'Our Address is numnber 12 Eni Njoku Street Iknenegbu',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("10:00",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'data:image/jpeg;base64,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'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MIS IDEAS',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text('Developers',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("10:20",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
             Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'data:image/jpeg;base64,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'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Chidimma Mobile Developer',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text(
                            'Information from above, you are to be at Codeant Technology.....',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("09:45",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: const Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                        'data:image/jpeg;base64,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'),
                  ),
                  SizedBox(width: 15.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MOBILE APP DEV (A & B)',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        SizedBox(height: 4.0),
                        Text(
                            'Your Username is the email you submitted during CPN NSQ registration...',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  Text("10:40",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
