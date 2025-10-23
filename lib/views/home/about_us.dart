import '../../consts/colors.dart';
import '../../views/widgets.dart';
import 'package:flutter/material.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarBack(context, 'About AccNetClub'),
      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ACC NET CLUB is a digital membership platform developed by AC CONSULTANCY, offering a unique combination of essential household services, wellness access, and travel subscription benefits — all from the convenience of a mobile/web application.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Text(
              'Our mission is to simplify everyday living and empower individuals through digital access, savings, and referrals.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            const Text(
              '💼 What We Offer:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            infoRow('🛒', 'Monthly Household Essentials – Access household products through subscription-based delivery.'),
            infoRow('🧪', 'Wellness & Health Checkups – Includes periodic QMRA health checkups and wellness service support.'),
            infoRow('✈', 'Exclusive Travel Packages – Get access to specially curated tour packages under subscription plans.'),
            infoRow('🔁', 'Referral-Based Earning (Optional) – Participate in a simple 3-matrix 10 Level referral system to earn rewards.'),
            const SizedBox(height: 24),
            const Text(
              '🎯 How It Works:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            bulletText('Pay a one-time registration fee of ₹750 (incl. GST) to activate your app access for 1 year.'),
            bulletText('Choose your monthly or quarterly subscription plan (minimum ₹1,000).'),
            bulletText('Optionally invite others and build a referral network for bonus benefits.'),
            const SizedBox(height: 24),
            const Text(
              '⚠ Important Notice:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.redAccent),
            ),
            bulletText('We are NOT an investment company, chit fund, or MLM scheme.'),
            bulletText('Referral participation is optional and based purely on individual effort. No guaranteed returns.'),
            bulletText('Misuse or misrepresentation of our model as a "get-rich scheme" will lead to account termination.'),
            const SizedBox(height: 24),
            const Text(
              '🏢 Company Information:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'AC CONSULTANCY\nRegd. Address: No.23/18, Govindaraj Street, Cholapuram, Ambattur, Chennai – 600053\nGSTIN: 33CWAPS9283H1Z4\nSupport: 📞 8610269534 | 📧 acconsult23@gmail.com',
              style: TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 24),
            const Text(
              '🔐 Disclaimer:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'ACC NET CLUB is a subscription-based utility app. It exists to provide value-driven services and benefits to registered users. All operations follow applicable Indian laws. Participation is voluntary, transparent, and designed for ethical digital entrepreneurship.',
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String emoji, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }

  Widget bulletText(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
