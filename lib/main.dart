import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Welcome to my CV',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        fontFamily: 'MomoTrustDisplay',
      ),
      home: const MyHomePage(title: 'Welcome To My CV Website'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        titleTextStyle: TextStyle(
          fontFamily: 'MomoTrustDisplay',
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        title: Text(widget.title),
      ),
      body: Row(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          Expanded(flex: 1, child: const LinkLine()),
          Expanded(flex: 2, child: const ProfileSite()),
          Expanded(flex: 3, child: DisplaySite()),
        ],
      ),
    );
  }
}

class LinkLine extends StatelessWidget {
  const LinkLine({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        OutlinedButton(
          onPressed: () {
            // Link to facebook
            _launchUrl(
              'https://www.facebook.com/share/17rnzk3dEJ/?mibextid=wwXIfr',
            );
          },
          child: Image.asset(
            'Facebook_Logo.png',
            width: 50,
            height: 100,
            fit: BoxFit.contain,
          ),
        ),
        OutlinedButton(
          onPressed: () {
            // Link to Telegram
            _launchUrl('https://t.me/Sak_smos');
          },
          child: Image.asset(
            'Telegram_Logo.png',
            width: 50,
            height: 100,
            fit: BoxFit.contain,
          ),
        ),
        OutlinedButton(
          onPressed: () {
            // Link to github
            _launchUrl('https://github.com/Sakitsuu');
          },
          child: Image.asset(
            'GitHub_Logo.png',
            width: 50,
            height: 100,
            fit: BoxFit.contain,
          ),
        ),
        OutlinedButton(
          onPressed: () {
            // Link to linkedin
            _launchUrl('https://www.linkedin.com/in/chansak-try-4a5b66373/');
          },
          child: Image.asset(
            'Linkedin_Logo.png',
            width: 50,
            height: 100,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}

class ProfileSite extends StatelessWidget {
  const ProfileSite({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text('T C', style: TextStyle(fontSize: 24)),
        Container(
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(border: Border.all(width: 5)),
          child: Image.asset('profile_cv.png'),
        ),
      ],
    );
  }
}

class EducationDetail extends StatelessWidget {
  const EducationDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.school, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(child: Text('Education', style: TextStyle(fontSize: 40))),
          ],
        ),
        Divider(color: Colors.blue, thickness: 3),
        SizedBox(height: 10),

        // Education detail
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "Bachelor's Degree in Telecommunication and Network Engineering",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "Institure of Technology of Cambodia",
                style: TextStyle(color: Colors.blue[200]),
              ),
            ),
          ],
        ),
        Row(
          spacing: 50,
          children: [
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.date_range),
                  SizedBox(width: 5),
                  Text('2022 - present'),
                ],
              ),
            ),
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.location_on),
                  SizedBox(width: 5),
                  Text('Phnom Penh'),
                ],
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[350], thickness: 1),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "High School Diploma",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "Sovannaphumi School",
                style: TextStyle(color: Colors.blue[200]),
              ),
            ),
          ],
        ),
        Row(
          spacing: 50,
          children: [
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.date_range),
                  SizedBox(width: 5),
                  Text('2019 - 2022'),
                ],
              ),
            ),
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.location_on),
                  SizedBox(width: 5),
                  Text('Kampot'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class WorkExepeinceDetail extends StatelessWidget {
  const WorkExepeinceDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.work, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(child: Text('Experince', style: TextStyle(fontSize: 40))),
          ],
        ),
        Divider(color: Colors.blue, thickness: 3),
        SizedBox(height: 10),

        // Work detail
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "Administration Internship",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "IT Step Academy",
                style: TextStyle(color: Colors.blue[200]),
              ),
            ),
          ],
        ),
        Row(
          spacing: 50,
          children: [
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.date_range),
                  SizedBox(width: 5),
                  Text('August 2025 - October 2025'),
                ],
              ),
            ),
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.location_on),
                  SizedBox(width: 5),
                  Text('Phnom Penh'),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Flexible(
              child: Text(
                "+. Managing Data for student agreements",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Flexible(
              child: Text(
                '+. Assisting the information Team in providing information to students',
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Flexible(
              child: Text(
                '+. Preparing and printing necessary documents',
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[350], thickness: 1),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "Coder for appilcation",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                "DCLab-ITC",
                style: TextStyle(color: Colors.blue[200]),
              ),
            ),
          ],
        ),
        Row(
          spacing: 50,
          children: [
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.date_range),
                  SizedBox(width: 5),
                  Text('July 2024 - November 2024'),
                ],
              ),
            ),
            SizedBox(
              child: Row(
                children: <Widget>[
                  Icon(Icons.location_on),
                  SizedBox(width: 5),
                  Text('Phnom Penh'),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Flexible(
              child: Text(
                '+. Create application to control the machine and mini robot',
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class SkillDetail extends StatelessWidget {
  const SkillDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.build, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(child: Text('Strengths', style: TextStyle(fontSize: 40))),
          ],
        ),
        Divider(color: Colors.blue, thickness: 3),
        SizedBox(height: 10),

        // Soft skill
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [Flexible(child: Text("Soft Skill"))],
        ),
        Row(
          spacing: 50,
          children: [
            Flexible(
              child: Text(
                "[Hard-working] - [Open-mindedness] - [Effective Communication] - [Adaptability] - [Willingness to learn] - [Teamwork]",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[350], thickness: 1),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [Flexible(child: Text("Programs language"))],
        ),
        Row(
          spacing: 50,
          children: [
            Flexible(
              child: Text(
                "[Microsoft Word, Excel, PowerPoint and Teams] - [MATLAB] - [Arduino IDE] - [Latex] - [C & C++] - [Java] - [Linux Administration] - [Flutter]",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class AboutMe extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('TRY Chansak', style: TextStyle(fontSize: 60)),
              Text('Telecommunication and Network Engineering'),
              Divider(thickness: 3, color: Colors.blue),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.tag_faces),
                  ),
                  SizedBox(width: 10),
                  Text('Name: '),
                  Text('TRY Chansak', style: TextStyle(fontFamily: 'Roboto')),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.male),
                  ),
                  SizedBox(width: 10),
                  Text('Gender: '),
                  Text('Male', style: TextStyle(fontFamily: 'Roboto')),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.cake),
                  ),
                  SizedBox(width: 10),
                  Text('Date of Birth: '),
                  Text('19/July/2004', style: TextStyle(fontFamily: 'Roboto')),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.phone),
                  ),
                  SizedBox(width: 10),
                  Text('Phone number: '),
                  Text('+855966885005', style: TextStyle(fontFamily: 'Roboto')),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.email),
                  ),
                  SizedBox(width: 10),
                  Text('Email: '),
                  Text(
                    'chansaktry168@gmail.com',
                    style: TextStyle(fontFamily: 'Roboto'),
                  ),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.work),
                  ),
                  SizedBox(width: 10),
                  Text('Status: '),
                  Text('Student', style: TextStyle(fontFamily: 'Roboto')),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.monitor_heart),
                  ),
                  SizedBox(width: 10),
                  Text('Relationship: '),
                  Text('Single', style: TextStyle(fontFamily: 'Roboto')),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.public),
                  ),
                  SizedBox(width: 10),
                  Text('Nationality: '),
                  Text('Cambodia', style: TextStyle(fontFamily: 'Roboto')),
                ],
              ),
              Row(
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.location_on),
                  ),
                  SizedBox(width: 10),
                  Text('Address: '),
                ],
              ),
              Row(
                children: <Widget>[
                  SizedBox(width: 10),
                  Text(
                    "Sola Str (371), Ou Baek K'am, Sen Sok, Phnom Penh",
                    style: TextStyle(fontFamily: 'Roboto'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class Resume extends StatelessWidget {
  const Resume({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Education Section
        EducationDetail(),
        SizedBox(height: 25),
        WorkExepeinceDetail(),
        SizedBox(height: 25),
        SkillDetail(),
      ],
    );
  }
}

class MostProud extends StatelessWidget {
  const MostProud({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.emoji_events, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text('Most Proud Of', style: TextStyle(fontSize: 40)),
            ),
          ],
        ),
        Divider(color: Colors.blue, thickness: 3),
        Row(
          children: <Widget>[
            Icon(Icons.emoji_events, color: Colors.blue[200]),
            SizedBox(width: 5),
            Flexible(
              child: Text(
                "Winner of Mr. Pen Simon's Scholarship for Undergraduate Degree",
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
        Row(
          children: <Widget>[
            Icon(Icons.emoji_events, color: Colors.blue[200]),
            SizedBox(width: 5),
            Flexible(
              child: Text("Certificate of Achievement Arduino Training"),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            SizedBox(width: 30),
            Flexible(
              child: Text(
                "Completed Arduino Controller Essentials Training Session Organized by FABLAB-ITC",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
        Row(
          children: <Widget>[
            Icon(Icons.emoji_events, color: Colors.blue[200]),
            SizedBox(width: 5),
            Flexible(child: Text("Recommendation Letter from Step IT Academy")),
          ],
        ),
        Row(
          children: <Widget>[
            SizedBox(width: 30),
            Flexible(
              child: Text(
                "Completed Internship with Step IT Academy",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
        Row(
          children: <Widget>[
            Icon(Icons.handshake, color: Colors.blue[200]),
            SizedBox(width: 5),
            Flexible(child: Text("Certificate of Participation YIGF")),
          ],
        ),
        Row(
          children: <Widget>[
            SizedBox(width: 30),
            Flexible(
              child: Text(
                "Participation in the Cambodia Youth Internet Governance Forum (YIGF)",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
        Row(
          children: <Widget>[
            Icon(Icons.handshake, color: Colors.blue[200]),
            SizedBox(width: 5),
            Flexible(
              child: Text("Certificate of Appreciation by GTR-Charity trip"),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            SizedBox(width: 30),
            Flexible(
              child: Text(
                "Volunteer as decorator in GTR-Charity trip",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class Languages extends StatelessWidget {
  const Languages({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.speaker_notes, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(child: Text('Languages', style: TextStyle(fontSize: 40))),
          ],
        ),
        Divider(color: Colors.blue, thickness: 3),
        Row(
          children: <Widget>[
            SizedBox(width: 5),
            Flexible(
              child: Row(
                children: <Widget>[
                  Text("English"),
                  Spacer(),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.grey),
                ],
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
        Row(
          children: <Widget>[
            SizedBox(width: 5),
            Flexible(
              child: Row(
                children: <Widget>[
                  Text("Khmer"),
                  Spacer(),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.blue),
                ],
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
        Row(
          children: <Widget>[
            SizedBox(width: 5),
            Flexible(
              child: Row(
                children: <Widget>[
                  Text("French"),
                  Spacer(),
                  Icon(Icons.circle, color: Colors.blue),
                  Icon(Icons.circle, color: Colors.grey),
                  Icon(Icons.circle, color: Colors.grey),
                  Icon(Icons.circle, color: Colors.grey),
                  Icon(Icons.circle, color: Colors.grey),
                ],
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
      ],
    );
  }
}

class Interests_Habit_Sport extends StatelessWidget {
  const Interests_Habit_Sport({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.interests, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text('Interests & Habits', style: TextStyle(fontSize: 40)),
            ),
          ],
        ),
        Divider(color: Colors.blue, thickness: 3),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[Text("Interests", style: TextStyle(fontSize: 24))],
        ),
        Row(
          spacing: 10,
          children: <Widget>[
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(
                  ' Technology ',
                  style: TextStyle(fontFamily: 'Roboto'),
                ),
              ),
            ),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(' AI ', style: TextStyle(fontFamily: 'Roboto')),
              ),
            ),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(
                  ' Internet ',
                  style: TextStyle(fontFamily: 'Roboto'),
                ),
              ),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[Text("Habits", style: TextStyle(fontSize: 24))],
        ),
        Row(
          spacing: 10,
          children: <Widget>[
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(
                  ' Football ',
                  style: TextStyle(fontFamily: 'Roboto'),
                ),
              ),
            ),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(
                  ' Cycling ',
                  style: TextStyle(fontFamily: 'Roboto'),
                ),
              ),
            ),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(
                  ' Badminton ',
                  style: TextStyle(fontFamily: 'Roboto'),
                ),
              ),
            ),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(' Music ', style: TextStyle(fontFamily: 'Roboto')),
              ),
            ),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  border: Border.all(width: 1),
                ),
                child: Text(' Movie ', style: TextStyle(fontFamily: 'Roboto')),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class OtherInfo extends StatelessWidget {
  const OtherInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Education Section
        MostProud(),
        SizedBox(height: 25),
        Languages(),
        SizedBox(height: 25),
        Interests_Habit_Sport(),
      ],
    );
  }
}

class Referees extends StatelessWidget {
  const Referees({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.person, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(child: Text('Referees', style: TextStyle(fontSize: 40))),
          ],
        ),
        Divider(color: Colors.blue, thickness: 3),
        Row(children: <Widget>[Flexible(child: Text("Dr. SRENG Sokchenda"))]),
        Row(
          children: <Widget>[
            Flexible(
              child: Text(
                "Head of Telecommunication and Network Engineering Department",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Icon(Icons.account_balance),
            SizedBox(width: 10),
            Flexible(child: Text("Institute of Technology of Cambodia")),
          ],
        ),
        Row(
          children: <Widget>[
            Icon(Icons.phone),
            SizedBox(width: 10),
            Flexible(child: Text("+85512407910")),
          ],
        ),
        Row(
          children: <Widget>[
            Icon(Icons.email),
            SizedBox(width: 10),
            Flexible(child: Text("sokchenda@itc.edu.kh")),
          ],
        ),
        SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.person, size: 40),
            ),
            SizedBox(width: 10),
            Expanded(child: Text('Credits', style: TextStyle(fontSize: 40))),
          ],
        ),

        Divider(color: Colors.blue, thickness: 3),
        Row(children: <Widget>[Flexible(child: Text("Dr. MUY Sengly"))]),
        Row(
          children: <Widget>[
            Flexible(
              child: Text(
                "Teaching Programming for the Department of Telecommunication and Network Engineering",
                style: TextStyle(fontFamily: 'Roboto'),
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Icon(Icons.account_balance),
            SizedBox(width: 10),
            Flexible(child: Text("Institute of Technology of Cambodia")),
          ],
        ),
        Row(
          children: <Widget>[
            Icon(Icons.phone),
            SizedBox(width: 10),
            Flexible(child: Text("")),
          ],
        ),
        Row(
          children: <Widget>[
            Icon(Icons.email),
            SizedBox(width: 10),
            Flexible(child: Text("muysengly@gmail.com")),
          ],
        ),
      ],
    );
  }
}

class DisplaySite extends StatefulWidget {
  @override
  State<DisplaySite> createState() => _DisplaySite();
}

class _DisplaySite extends State<DisplaySite> {
  int selectedIndex = 0;

  List<bool> isSelected = [true, false, false, false];

  final List<Widget> pages = [
    Center(child: AboutMe()),
    Center(child: Resume()),
    Center(child: OtherInfo()),
    Center(child: Referees()),
  ];

  void select(int index) {
    setState(() {
      selectedIndex = index;
      isSelected = [false, false, false, false];
      isSelected[index] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: <Widget>[
        Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Expanded(
              child: SizedBox(
                height: 100,
                width: 150,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedIndex = 0;
                      select(0);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: isSelected[0] ? Colors.blue : Colors.grey,
                  ),
                  child: Text('Profile'),
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                width: 100,
                height: 100,
                child: ElevatedButton(
                  onPressed: () {
                    //
                    setState(() {
                      selectedIndex = 1;
                      select(1);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: isSelected[1] ? Colors.blue : Colors.grey,
                  ),
                  child: Text('Resume'),
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                width: 100,
                height: 100,
                child: ElevatedButton(
                  onPressed: () {
                    //
                    setState(() {
                      selectedIndex = 2;
                      select(2);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: isSelected[2] ? Colors.blue : Colors.grey,
                  ),
                  child: Text('Other info'),
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                width: 100,
                height: 100,
                child: ElevatedButton(
                  onPressed: () {
                    //

                    setState(() {
                      selectedIndex = 3;
                      select(3);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: isSelected[3] ? Colors.blue : Colors.grey,
                  ),
                  child: Text('Referees'),
                ),
              ),
            ),
          ],
        ),
        Expanded(child: pages[selectedIndex]),
      ],
    );
  }
}
