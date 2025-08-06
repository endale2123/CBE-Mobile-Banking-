import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import 'menu.dart'; // Import the drawer file

void main() {
  runApp(const HomeScreen());
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home(),
      routes: {
        '/accounts': (context) => const PlaceholderWidget(title: 'Accounts'),
        '/payments': (context) => const PlaceholderWidget(title: 'Payments'),
        '/transfers': (context) => const PlaceholderWidget(title: 'Transfers'),
        '/settings': (context) => const PlaceholderWidget(title: 'Settings'),
        '/help': (context) => const PlaceholderWidget(title: 'Help'),
      },
    );
  }
}

class PlaceholderWidget extends StatelessWidget {
  final String title;
  const PlaceholderWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title Screen')),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late String _dateTime;
  bool _isVisible = false;
  bool _isEnglish = true;
  bool _showActionMenu = false;

  @override
  void initState() {
    super.initState();
    _updateTime();
    Timer.periodic(const Duration(seconds: 1), (timer) => _updateTime());
  }

  void _updateTime() {
    final now = DateTime.now();
    final formatted = DateFormat('MMM d, yyyy  hh:mm:ss a').format(now);
    setState(() {
      _dateTime = formatted;
    });
  }

  final List<Map<String, dynamic>> services = [
    {
      'icon': '''
        <svg xmlns="http://www.w3.org/2000/svg" fill="#000000" width="800px" height="800px" viewBox="0 0 24 24"><path d="M3.8 9.2c0-.9 1-2.6 2.3-3.1s3.3-.5 6-.5c2.9 0 5.8.5 5.8.5l-2.3-2.3 1-1.9L22 7.4l-5.5 5.5-1-1.9 2.3-2.3s-2.9-.5-5.9-.5c-2.6 0-4.6 0-5.9.5s-2.2 3.7-2.2 3.7V9.2z"></path><path d="M20.2 14.8c0 .9-1 2.6-2.3 3.1s-3.3.5-6 .5c-2.9 0-5.8-.5-5.8-.5l2.3 2.3-1 1.9L2 16.6l5.5-5.5 1 1.9-2.3 2.3s2.9.5 5.9.5c2.6 0 4.6 0 5.9-.5s2.2-3.7 2.2-3.7v3.2z"></path></svg>
      ''',
      'label': 'Transfer',
    },
    {
      'icon': '''
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
          <path d="M17 1.01L7 1c-1.1 0-2 .9-2 2v18c0 1.1.9 2 2 2h10c1.1 0 2-.9 2-2V3c0-1.1-.9-1.99-2-1.99zM17 19H7V5h10v14z" fill="#c70292"/>
        </svg>
      ''',
      'label': 'Top Up',
    },
    {
      'icon': '''
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
          <path d="M9 21c0 .55.45 1 1 1h4c.55 0 1-.45 1-1v-1H9v1zm3-19C8.14 2 5 5.14 5 9c0 2.38 1.19 4.47 3 5.74V17c0 .55.45 1 1 1h6c.55 0 1-.45 1-1v-2.26c1.81-1.27 3-3.36 3-5.74 0-3.86-3.14-7-7-7zm2.85 11.1l-.85.6V16h-4v-2.3l-.85-.6C7.8 12.16 7 10.63 7 9c0-2.76 2.24-5 5-5s5 2.24 5 5c0 1.63-.8 3.16-2.15 4.1z" fill="#c70292"/>
        </svg>
      ''',
      'label': 'Utilities',
    },
    {
      'icon': '''
       <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="100" height="100" viewBox="0 0 24 24">
    <path d="M20,6h-8l-1.414-1.414C10.211,4.211,9.702,4,9.172,4H4C2.9,4,2,4.9,2,6v12c0,1.1,0.9,2,2,2h16c1.1,0,2-0.9,2-2V8 C22,6.9,21.1,6,20,6z"></path>
</svg>
      ''',
      'label': 'Help',
    },
    {
      'icon': '''
        <svg xmlns="http://www.w3.org/2000/svg" width="200" height="200" viewBox="0 0 1920 1792"><path fill="currentColor" d="m960 0l960 384v128h-128q0 26-20.5 45t-48.5 19H197q-28 0-48.5-19T128 512H0V384zM256 640h256v768h128V640h256v768h128V640h256v768h128V640h256v768h59q28 0 48.5 19t20.5 45v64H128v-64q0-26 20.5-45t48.5-19h59V640zm1595 960q28 0 48.5 19t20.5 45v128H0v-128q0-26 20.5-45t48.5-19h1782z"/></svg>
      ''',
      'label': 'Banking',
    },
    {
      'icon': '''
       <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="100" height="100" viewBox="0 0 24 24">
    <path d="M20,6h-8l-1.414-1.414C10.211,4.211,9.702,4,9.172,4H4C2.9,4,2,4.9,2,6v12c0,1.1,0.9,2,2,2h16c1.1,0,2-0.9,2-2V8 C22,6.9,21.1,6,20,6z"></path>
</svg>
      ''',
      'label': 'Events',
    },
    {
      'icon': '''
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
          <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8zm4.59-12.42L10 14.17l-2.59-2.58L6 13l4 4 8-8z" fill="#c70292"/>
        </svg>
      ''',
      'label': 'Utility',
    },
    {
      'icon': '''
       <svg width="800px" height="800px" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
  <title>service-setting-solid</title>
  <g id="Layer_2" data-name="Layer 2">
    <g id="invisible_box" data-name="invisible box">
      <rect width="48" height="48" fill="none"></rect>
      <rect width="48" height="48" fill="none"></rect>
      <rect width="48" height="48" fill="none"></rect>
    </g>
    <g id="icons_Q2" data-name="icons Q2">
      <path d="M28.7,18.8l-1.8,2.9,1.4,1.4,2.9-1.8,1,.4L33,25h2l.8-3.3,1-.4,2.9,1.8,1.4-1.4-1.8-2.9a4.2,4.2,0,0,0,.4-1L43,17V15l-3.3-.8a4.2,4.2,0,0,0-.4-1l1.8-2.9L39.7,8.9l-2.9,1.8-1-.4L35,7H33l-.8,3.3-1,.4L28.3,8.9l-1.4,1.4,1.8,2.9a4.2,4.2,0,0,0-.4,1L25,15v2l3.3.8A4.2,4.2,0,0,0,28.7,18.8ZM34,14a2,2,0,1,1-2,2A2,2,0,0,1,34,14Z"></path>
      <path d="M42.2,28.7a5.2,5.2,0,0,0-4-1.1l-9.9,1.8a4.5,4.5,0,0,0-1.4-3.3L19.8,19H5a2,2,0,0,0-2,2v9a2,2,0,0,0,2,2H8.3l11.2,9.1,20.4-3.7a5,5,0,0,0,2.3-8.7Zm-3,4.8L20.5,36.9,10,28.2V23h8.2l5.9,5.9a.8.8,0,0,1-1.2,1.2l-3.5-3.5a2,2,0,0,0-2.8,2.8l3.5,3.5a4.5,4.5,0,0,0,3.4,1.4,5.7,5.7,0,0,0,1.8-.3h0l13.6-2.4a1.1,1.1,0,0,1,.8.2.9.9,0,0,1,.3.7A1,1,0,0,1,39.2,33.5Z"></path>
    </g>
  </g>
</svg>
      ''',
      'label': 'Government Service',
    },
    {
      'icon': '''
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
          <path d="M21 16v-2l-8-5V3.5c0-.83-.67-1.5-1.5-1.5S10 2.67 10 3.5V9l-8 5v2l8-2.5V19l-2 1.5V22l3.5-1 3.5 1v-1.5L13 19v-5.5l8 2.5z" fill="#c70292"/>
        </svg>
      ''',
      'label': 'Travel',
    },
    {
      'icon': '''
                 <?xml version="1.0" encoding="UTF-8"?>
    <!-- The Best Svg Icon site in the world: iconSvg.co, Visit us! https://iconsvg.co -->
    <svg id="svg" fill="#000000" stroke="#000000" width="200px" height="200px" version="1.1" viewBox="144 144 512 512" xmlns="http://www.w3.org/2000/svg">
    <g id="IconSvg_bgCarrier" stroke-width="0"></g>
    <g id="IconSvg_tracerCarrier" stroke-linecap="round" stroke-linejoin="round" stroke="#CCCCCC"></g>
     <g id="IconSvg_iconCarrier">
      <g xmlns="http://www.w3.org/2000/svg">
  <path d="m456.18 211.08c-60.234 0-109.05 48.828-109.05 109.07 0 60.234 48.828 109.05 109.05 109.05 60.246 0 109.07-48.828 109.07-109.05-0.003906-60.234-48.82-109.07-109.07-109.07zm42.602 147.64c-3.0742 12.344-12.07 25.957-36.062 26.875v13.402h-19.922v-15.488c-20.02-5.582-26.902-22.129-26.66-34.039h24.848c-0.19141 4.2734 1.7422 9.5742 12.02 10.883 17.098 2.1953 21.625-3.5664 21.625-7.6367-0.019531-5.0391-6.418-12.766-24.172-21.371-27.055-13.059-41.141-31.941-36.82-49.281 2.8203-11.305 10.449-23.629 29.172-26.684v-14.066h19.922v14.086c24.758 3.5664 33.031 22.098 32.859 35.164h-24.809c0.17188-4.0117-1.7852-9.3906-12.09-10.672-18.258-2.3086-20.453 3.5977-20.879 8.1914-0.50391 5.6641 4.6562 11.719 23.477 20.828 27.035 13.113 41.773 32.66 37.492 49.809z"/>
  <path d="m530.7 472.73c-33.957 19.668-65.547 26.551-90.504 27.145-6.1953 11.91-18.438 19.527-32.004 19.527-4.9766 0-9.8242-1.0078-14.41-2.9922l-40.961-17.816c-9.2188-4.0117-3.6484-17.098 6.1953-12.828 9.8555 4.2812 40.457 17.574 40.457 17.574 11.094 4.8281 24-0.26172 28.816-11.355s-0.26172-24-11.355-28.816l-58.594-25.461c-31.055-13.602-53-1.9141-75.371 13.262-25.543 17.352-60.246 44.727-60.246 44.727l41.07 66.613s26.492-16.434 33.785-13.695c7.2969 2.7422 81.234 42.914 111.34 40.172 20.012-1.8242 103.93-53.141 152.42-83.633 30.68-19.281 15.203-58.98-30.645-32.422z"/>
 </g>
      ''',
      'label': 'Pay For',
    },
    {
      'icon': '''
        <svg width="800px" height="800px" viewBox="0 0 512 512" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">
    <title>video-file-filled</title>
    <g id="Page-1" stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
        <g id="drop" fill="#000000" transform="translate(42.666667, 106.666667)">
            <path d="M426.666667,4.26325641e-14 L426.666667,298.666667 L3.55271368e-14,298.666667 L3.55271368e-14,4.26325641e-14 L426.666667,4.26325641e-14 Z M85.3333333,234.666667 L42.6666667,234.666667 L42.6666667,256 L85.3333333,256 L85.3333333,234.666667 Z M384,234.666667 L341.333333,234.666667 L341.333333,256 L384,256 L384,234.666667 Z M170.666667,96 L170.666667,202.666667 L266.666667,149.333333 L170.666667,96 Z M85.3333333,170.666667 L42.6666667,170.666667 L42.6666667,192 L85.3333333,192 L85.3333333,170.666667 Z M384,170.666667 L341.333333,170.666667 L341.333333,192 L384,192 L384,170.666667 Z M85.3333333,106.666667 L42.6666667,106.666667 L42.6666667,128 L85.3333333,128 L85.3333333,106.666667 Z M384,106.666667 L341.333333,106.666667 L341.333333,128 L384,128 L384,106.666667 Z M85.3333333,42.6666667 L42.6666667,42.6666667 L42.6666667,64 L85.3333333,64 L85.3333333,42.6666667 Z M384,42.6666667 L341.333333,42.6666667 L341.333333,64 L384,64 L384,42.6666667 Z" id="Combined-Shape">

</path>
        </g>
    </g>
</svg>
      ''',
      'label': 'Entertainment',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(
              Icons.menu,
              color: Color.fromARGB(255, 199, 2, 146),
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: SvgPicture.string(
              '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.89 2 2 2zm6-6v-5c0-3.07-1.64-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.63 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z" fill="#c70292"/></svg>',
              height: 20,
              width: 20,
              color: const Color.fromARGB(255, 199, 2, 146),
            ),
            onPressed: () {},
          ),
          TextButton(
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(48, 48),
            ),
            onPressed: () {
              setState(() {
                _isEnglish = !_isEnglish;
              });
            },
            child: Text(
              _isEnglish ? "ENG" : "አማ",
              style: const TextStyle(
                color: Color.fromARGB(255, 199, 2, 146),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.refresh,
              color: Color.fromARGB(255, 199, 2, 146),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main content
          LayoutBuilder(
            builder: (context, constraints) {
              double screenWidth = constraints.maxWidth;
              double screenHeight = constraints.maxHeight;

              return SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: screenWidth,
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(179, 245, 237, 237),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              'images/world.png',
                              width: screenWidth * 0.90,
                              height: screenHeight * 0.35,
                              fit: BoxFit.cover,
                            ),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(
                                sigmaX: 1.2,
                                sigmaY: 1.2,
                              ),
                              child: Container(
                                width: screenWidth * 0.90,
                                height: screenHeight * 0.35,
                                color: Colors.black.withOpacity(0.1),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'images/CBE_Logo1.png',
                                    width: 50,
                                    height: 50,
                                  ),
                                  const SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: const [
                                      Text(
                                        'Commercial Bank of Ethiopia',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: Color.fromARGB(
                                            255,
                                            250,
                                            250,
                                            76,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        'The Bank you can always Rely on!',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Color.fromARGB(
                                            255,
                                            241,
                                            244,
                                            70,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              const Text(
                                'Balance',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _isVisible ? '1,200,000.487' : '******',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'Br.',
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: Icon(
                                      _isVisible
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      color: Colors.white70,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _isVisible = !_isVisible;
                                      });
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Saving - ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 236, 242, 57),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _isVisible
                                        ? '1000324754648'
                                        : '1000*****4648',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 222, 240, 57),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                _dateTime,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Service',
                          style: TextStyle(
                            color: Color.fromARGB(255, 199, 2, 146),
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: Wrap(
                        spacing: 20,
                        runSpacing: 20,
                        children: services.map((service) {
                          return Container(
                            width: 150,
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 10,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.string(
                                  service['icon'],
                                  height: 28,
                                  width: 28,
                                  color: const Color.fromARGB(255, 199, 2, 146),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  service['label'],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Color.fromARGB(255, 199, 2, 146),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              );
            },
          ),

          // Semi-transparent overlay when menu is open
          if (_showActionMenu)
            GestureDetector(
              onTap: () {
                setState(() {
                  _showActionMenu = false;
                });
              },
              child: Container(
                color: const Color.fromARGB(
                  179,
                  155,
                  148,
                  148,
                ).withOpacity(0.7),
              ),
            ),

          // Floating Action Button with Menu (stays on bottom)
          Positioned(
            right: 10,
            bottom: 10,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (_showActionMenu) ...[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Verify Receipt',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 12, 12, 12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.receipt_long_outlined,
                            color: const Color.fromARGB(255, 10, 10, 10),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Scan QR',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 10, 10, 10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.qr_code_scanner,
                            color: const Color.fromARGB(255, 14, 13, 13),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Receive Money',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 11, 11, 11),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.attach_money,
                            color: const Color.fromARGB(255, 9, 9, 9),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
                // Floating Action Button
                GestureDetector(
                  onTap: () =>
                      setState(() => _showActionMenu = !_showActionMenu),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 199, 2, 146),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 6,
                          spreadRadius: 1,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.qr_code,
                      color: Color.fromARGB(255, 15, 1, 1),
                      size: 30,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        color: const Color.fromARGB(255, 199, 2, 146),
        height: 65,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 1.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.string(
                    '''
                   <svg fill="#000000" width="128" height="128" viewBox="0 0 16 16" xmlns="http://www.w3.org/2000/svg">
<g>
<path d="M2,14H5V11H2Zm9,0h3V11H11ZM2,5H5V2H2Zm9-3V5h3V2ZM6.5,5h3V2h-3Zm0,9h3V11h-3ZM11,9.5h3v-3H11Zm-4.5,0h3v-3h-3ZM2,9.5H5v-3H2Z"></path>
</g>
</svg>''',
                    height: 25,
                    color: Colors.white70,
                  ),
                  const Text(
                    "Home",
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ],
              ),
              SvgPicture.string(
                '''
               <?xml version="1.0" encoding="UTF-8"?>
    <svg id="svg" fill="#000000" stroke="#000000" width="200px" height="200px" version="1.1" viewBox="144 144 512 512" xmlns="http://www.w3.org/2000/svg">
    <g id="IconSvg_bgCarrier" stroke-width="0"></g>
    <g id="IconSvg_tracerCarrier" stroke-linecap="round" stroke-linejoin="round" stroke="#CCCCCC"></g>
     <g id="IconSvg_iconCarrier">
      <g xmlns="http://www.w3.org/2000/svg">
  <path d="m456.18 211.08c-60.234 0-109.05 48.828-109.05 109.07 0 60.234 48.828 109.05 109.05 109.05 60.246 0 109.07-48.828 109.07-109.05-0.003906-60.234-48.82-109.07-109.07-109.07zm42.602 147.64c-3.0742 12.344-12.07 25.957-36.062 26.875v13.402h-19.922v-15.488c-20.02-5.582-26.902-22.129-26.66-34.039h24.848c-0.19141 4.2734 1.7422 9.5742 12.02 10.883 17.098 2.1953 21.625-3.5664 21.625-7.6367-0.019531-5.0391-6.418-12.766-24.172-21.371-27.055-13.059-41.141-31.941-36.82-49.281 2.8203-11.305 10.449-23.629 29.172-26.684v-14.066h19.922v14.086c24.758 3.5664 33.031 22.098 32.859 35.164h-24.809c0.17188-4.0117-1.7852-9.3906-12.09-10.672-18.258-2.3086-20.453 3.5977-20.879 8.1914-0.50391 5.6641 4.6562 11.719 23.477 20.828 27.035 13.113 41.773 32.66 37.492 49.809z"/>
  <path d="m530.7 472.73c-33.957 19.668-65.547 26.551-90.504 27.145-6.1953 11.91-18.438 19.527-32.004 19.527-4.9766 0-9.8242-1.0078-14.41-2.9922l-40.961-17.816c-9.2188-4.0117-3.6484-17.098 6.1953-12.828 9.8555 4.2812 40.457 17.574 40.457 17.574 11.094 4.8281 24-0.26172 28.816-11.355s-0.26172-24-11.355-28.816l-58.594-25.461c-31.055-13.602-53-1.9141-75.371 13.262-25.543 17.352-60.246 44.727-60.246 44.727l41.07 66.613s26.492-16.434 33.785-13.695c7.2969 2.7422 81.234 42.914 111.34 40.172 20.012-1.8242 103.93-53.141 152.42-83.633 30.68-19.281 15.203-58.98-30.645-32.422z"/>
 </g>
      </g>
      </svg>
                ''',
                height: 40,
                color: Colors.white70,
              ),
              SvgPicture.string(
                '''
                       <svg xmlns="http://www.w3.org/2000/svg" width="200" height="200" viewBox="0 0 1920 1792"><path fill="currentColor" d="m960 0l960 384v128h-128q0 26-20.5 45t-48.5 19H197q-28 0-48.5-19T128 512H0V384zM256 640h256v768h128V640h256v768h128V640h256v768h128V640h256v768h59q28 0 48.5 19t20.5 45v64H128v-64q0-26 20.5-45t48.5-19h59V640zm1595 960q28 0 48.5 19t20.5 45v128H0v-128q0-26 20.5-45t48.5-19h1782z"/></svg>
                ''',
                height: 25,
                color: Colors.white70,
              ),
              SvgPicture.string(
                '''
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                  <path d="M13 3c-4.97 0-9 4.03-9 9H1l3.89 3.89.07.14L9 12H6c0-3.87 3.13-7 7-7s7 3.13 7 7-3.13 7-7 7c-1.93 0-3.68-.79-4.94-2.06l-1.42 1.42C8.27 19.99 10.51 21 13 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm-1 5v5l4.28 2.54.72-1.21-3.5-2.08V8H12z" fill="white"/>
                </svg>
                ''',
                height: 30,
                color: Colors.white70,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
