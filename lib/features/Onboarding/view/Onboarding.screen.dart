
import 'package:flutter/material.dart';
import 'package:joumana/features/Log%20in/view/login.screen.dart';
import 'package:joumana/features/Onboarding/view-model/onboarding.view-model.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routName = 'homescreen';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ob = Provider.of<onboardingviewmodel>(context);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: pageController,
              onPageChanged: ob.changePage,
              itemCount: ob.pages.length,
              itemBuilder: (context, index) {
                final page = ob.pages[index];
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(height: 80),
                      Text(
                        page.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20,),
                      Image.asset(
                        ob.pages[ob.currentPage].imagePath,
                        height: 230,
                        width:double.infinity,
                        fit:BoxFit.cover
                      ),
                      const SizedBox(height: 100),
                      Text(
                        page.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Row(
                children: [
                  if (ob.currentPage != ob.pages.length - 1)
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => loginscreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.amber,
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                        )
                    ),
      ),
                   SizedBox(width: 10),
                  TextButton(
                    onPressed: () {
                      if (ob.currentPage == ob.pages.length - 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => loginscreen(),
                          ),
                        );
                      } else {
                        pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    child: Text(
                      ob.currentPage == ob.pages.length - 1
                          ? "Get Started"
                          : "Next",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.amber,
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                       shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                  ),],
              ),
            ),
            Positioned(
              bottom: 150,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  ob.pages.length,
                      (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: ob.currentPage == index ? 12 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: ob.currentPage == index
                          ? Colors.amber
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}