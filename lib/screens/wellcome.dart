import "package:flutter/cupertino.dart";
import 'package:cupertino_onboarding/cupertino_onboarding.dart';
import 'package:flutter/material.dart';

import 'package:archflow/animations/animation_wrapper.dart';

class Wellcome extends StatelessWidget {
  const Wellcome({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: CupertinoOnboarding(
        bottomButtonColor: CupertinoColors.activeBlue,
        bottomButtonChild: const Text("Lanjutkan"),
        onPressedOnLastPage: () {
          Navigator.of(context).pushReplacementNamed("/home");
        },

        pages: [
          WhatsNewPage(
            title: AnimationWrapper(
              index: 1,
              child: const Text("Apa Yang membuat kami berbeda?"),
            ),
            features: [
              AnimationWrapper(
                index: 3,
                child: WhatsNewFeature(
                  title: const Text("Semua Platform"),
                  description: Column(
                    children: [
                      Text(
                        "Satu aplikasi untuk mengunduh media dari berbagai platform populer seperti TikTok, YouTube, Pinterest, Facebook, hingga Spotify.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.public),
                ),
              ),

              AnimationWrapper(
                index: 4,
                child: WhatsNewFeature(
                  title: const Text("Tanpa Watermark"),
                  description: Column(
                    children: [
                      Text(
                        "Nikmati hasil unduhan bersih tanpa watermark, cocok untuk koleksi pribadi maupun dibagikan ulang.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.cleaning_services),
                ),
              ),

              AnimationWrapper(
                index: 5,
                child: WhatsNewFeature(
                  title: const Text("Beragam Format"),
                  description: Column(
                    children: [
                      Text(
                        "Unduh video maupun audio dalam format dan kualitas yang bisa kamu pilih sendiri.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.video_library),
                ),
              ),

              AnimationWrapper(
                index: 6,
                child: WhatsNewFeature(
                  title: const Text("Gratis & Mudah"),
                  description: Column(
                    children: [
                      Text(
                        "Tanpa biaya berlangganan dan antarmuka yang simpel, unduhan jadi lebih mudah.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.free_cancellation),
                ),
              ),
            ],
          ),

          WhatsNewPage(
            title: AnimationWrapper(index: 1, child: const Text("Keunggulan?")),
            features: [
              AnimationWrapper(
                index: 2,
                child: WhatsNewFeature(
                  title: const Text("Mendukung Banyak Platform"),
                  description: Column(
                    children: [
                      Text(
                        "Satu aplikasi untuk mengunduh media dari TikTok, YouTube, Pinterest, Spotify, Facebook, dan masih banyak lagi.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.apps),
                ),
              ),

              AnimationWrapper(
                index: 3,
                child: WhatsNewFeature(
                  title: const Text("Unduhan Cepat"),
                  description: Column(
                    children: [
                      Text(
                        "Dilengkapi akselerasi kecepatan agar proses unduh video maupun audio jadi lebih singkat.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.flash_on),
                ),
              ),

              AnimationWrapper(
                index: 4,
                child: WhatsNewFeature(
                  title: const Text("Tanpa Watermark"),
                  description: Column(
                    children: [
                      Text(
                        "Hasil unduhan bersih tanpa watermark bawaan platform.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.cleaning_services),
                ),
              ),

              AnimationWrapper(
                index: 5,
                child: WhatsNewFeature(
                  title: const Text("Pilihan Kualitas & Format"),
                  description: Column(
                    children: [
                      Text(
                        "Bebas pilih resolusi video atau konversi langsung ke format audio sesuai kebutuhan.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.video_settings),
                ),
              ),

              AnimationWrapper(
                index: 6,
                child: WhatsNewFeature(
                  title: const Text("Gratis & Mudah"),
                  description: Column(
                    children: [
                      Text(
                        "Tanpa biaya berlangganan, antarmuka simpel, dan mudah digunakan siapa saja.",
                      ),
                    ],
                  ),
                  icon: const Icon(Icons.thumb_up),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
