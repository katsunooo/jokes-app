import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jokesapp/design/colors.dart';
import 'package:jokesapp/design/svg.dart';
import 'package:jokesapp/design/theme.dart';
import 'package:jokesapp/roposit/joke.dart';
import 'package:jokesapp/roposit/rep.dart';

class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {
  String _selectedCategory = 'Any';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text('Jokes', style: labelAppBarStyle),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(6),
                    height: 290,
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _cat(context, 'Misc', smileSvg, darkColor),

                            _cat(context, 'Pun', frownSvg, darkColor),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _cat(context, 'Dark', skullSvg, darkColor),
                            _cat(context, 'Programming', robotSvg, darkColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                  FutureBuilder<Joke>(
                    future: fetchJoke(_selectedCategory),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(color: primaryColor),
                        );
                      } else if (snapshot.hasError) {
                        return Center(
                          child: Container(
                            margin: EdgeInsets.all(20),
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: darkColor,
                                  size: 40,
                                ),
                                const SizedBox(height: 10),
                                Center(
                                  child: Text(
                                    'Ошибка: ${snapshot.error}',
                                    style: errorStyle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      } else {
                        return Column(
                          children: [
                            Center(
                              child: Column(
                                children: [
                                  Text(
                                    snapshot.data!.category,
                                    style: titleCategoryStyle,
                                  ),
                                  const SizedBox(height: 10),
                                  Container(
                                    padding: EdgeInsets.all(14),
                                    margin: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: primaryColor,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      snapshot.data!.joke,
                                      style: textJokeStyle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cat(
    BuildContext context,
    final String name,
    SvgPicture image,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = name;
        });
      },
      child: Container(
        padding: EdgeInsets.all(5),
        margin: EdgeInsets.all(5),
        height: 120,
        width: 120,
        decoration: BoxDecoration(
          color: _selectedCategory == name ? tapColor : whiteColor,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: image,
              ),
              const SizedBox(height: 2),
              Text(
                name,
                style: TextStyle(
                  color: _selectedCategory == name ? whiteColor : darkColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
