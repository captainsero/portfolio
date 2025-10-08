import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/ima.dart';
import 'package:portfolio/core/constants/screen_size.dart';
import 'package:portfolio/core/constants/urls.dart';
import 'package:portfolio/presentation/widgets/info_button.dart';
import 'package:portfolio/presentation/widgets/info_card.dart';
import 'package:url_launcher/url_launcher.dart';

class GetInTouchContainer extends StatelessWidget {
  const GetInTouchContainer({super.key, required this.isDesktop});
  final bool isDesktop;

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSize.width,
      decoration: BoxDecoration(color: Col.background.withOpacity(0.8)),
      child: isDesktop
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Text(
                  "Get In Touch",
                  style: TextStyle(
                    fontSize: isDesktop
                        ? ScreenSize.width / 25
                        : ScreenSize.width / 15,
                    color: Col.accent,
                    fontWeight: FontWeight.w200,
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              "Let's Work Together",
                              style: TextStyle(
                                color: Col.text.withOpacity(0.9),
                                fontSize: ScreenSize.width / 50,
                                height: 1.6,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: ScreenSize.width / 2,
                            child: Text(
                              "I'm always interested in new opportunities and exciting projects. Whether you have a project in mind or just want to connect, feel free to reach out!",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                color: Col.text.withOpacity(0.9),
                                fontSize: ScreenSize.width / 50,
                                height: 1.6,
                              ),
                            ),
                          ),
                          SizedBox(height: 30),

                          InfoCard(
                            isDesktop: isDesktop,
                            icon: Icons.email,
                            connection: 'Email',
                            info: 'yasoo976098@gmail.com',
                          ),
                          InfoCard(
                            isDesktop: isDesktop,
                            icon: FontAwesomeIcons.phone,
                            connection: 'Phone Number',
                            info: '+201206861702',
                          ),
                          InfoCard(
                            isDesktop: isDesktop,
                            icon: Icons.location_on_outlined,
                            connection: 'Location',
                            info: 'Available Worldwide',
                          ),
                        ],
                      ),

                      Spacer(),

                      Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF00ADB5), Color(0xFF393E46)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFF00ADB5,
                                  ).withOpacity(0.6),
                                  blurRadius: 25,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              backgroundImage: AssetImage(Ima.logo),
                              radius: ScreenSize.width / 7,
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                          SizedBox(height: 70),
                          Row(
                            spacing: 10,
                            children: [
                              InfoButton(
                                onPressed: () async {
                                  await openUrl(Urls.gitHub);
                                },
                                icon: FontAwesomeIcons.github,
                                isDesktop: isDesktop,
                              ),
                              InfoButton(
                                onPressed: () => openUrl(Urls.linkedIn),
                                icon: FontAwesomeIcons.linkedin,
                                isDesktop: isDesktop,
                              ),
                              InfoButton(
                                onPressed: () => openUrl(Urls.facebook),
                                icon: FontAwesomeIcons.facebook,
                                isDesktop: isDesktop,
                              ),
                              InfoButton(
                                onPressed: () => openUrl(Urls.instgram),
                                icon: FontAwesomeIcons.instagram,
                                isDesktop: isDesktop,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Text(
                  "Get In Touch",
                  style: TextStyle(
                    fontSize: isDesktop
                        ? ScreenSize.width / 25
                        : ScreenSize.width / 15,
                    color: Col.accent,
                    fontWeight: FontWeight.w200,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00ADB5), Color(0xFF393E46)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00ADB5).withOpacity(0.6),
                        blurRadius: 25,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    backgroundImage: AssetImage(Ima.logo),
                    radius: ScreenSize.width / 3.5,
                    backgroundColor: Colors.transparent,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: SizedBox(
                    width: ScreenSize.width / 1.1,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Let's Work Together",
                        style: TextStyle(
                          color: Col.text.withOpacity(0.9),
                          fontSize: ScreenSize.width / 25,
                          height: 1.6,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: ScreenSize.width / 1.1,
                  child: Text(
                    "I'm always interested in new opportunities and exciting projects. Whether you have a project in mind or just want to connect, feel free to reach out!",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: Col.text.withOpacity(0.9),
                      fontSize: ScreenSize.width / 30,
                      height: 1.6,
                    ),
                  ),
                ),
                SizedBox(height: 30),

                InfoCard(
                  isDesktop: isDesktop,
                  icon: Icons.email,
                  connection: 'Email',
                  info: 'yasoo976098@gmail.com',
                ),
                InfoCard(
                  isDesktop: isDesktop,
                  icon: FontAwesomeIcons.phone,
                  connection: 'Phone Number',
                  info: '+201206861702',
                ),
                InfoCard(
                  isDesktop: isDesktop,
                  icon: Icons.location_on_outlined,
                  connection: 'Location',
                  info: 'Available Worldwide',
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    InfoButton(
                      onPressed: () async {
                        await openUrl(Urls.gitHub);
                      },
                      icon: FontAwesomeIcons.github,
                      isDesktop: isDesktop,
                    ),
                    InfoButton(
                      onPressed: () => openUrl(Urls.linkedIn),
                      icon: FontAwesomeIcons.linkedin,
                      isDesktop: isDesktop,
                    ),
                    InfoButton(
                      onPressed: () => openUrl(Urls.facebook),
                      icon: FontAwesomeIcons.facebook,
                      isDesktop: isDesktop,
                    ),
                    InfoButton(
                      onPressed: () => openUrl(Urls.instgram),
                      icon: FontAwesomeIcons.instagram,
                      isDesktop: isDesktop,
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
    );
  }
}
