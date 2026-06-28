import 'package:flutter/material.dart';

class FAQPage extends StatelessWidget{
  final List<Map<String, String>> faqs = [
    {
      "question": " What is this app used for?",
      "answer": "This app is designed to assess mental health by analyzing user responses to a structured questionnaire."
          " Based on the answers, it generates a personalized mental health report, providing insights into potential mental health conditions such as stress, anxiety, or depression. "
          "The app aims to raise awareness, offer self-assessment tools, and guide users toward seeking professional help if needed. "
          "While it does not replace a medical diagnosis "
          "It serves as an early screening tool for mental well-being."
    },
    {
      "question": "How does the mental health detection work?",
      "answer": "The mental health detection in this app works by analyzing responses to a structured questionnaire based on scientific screening tools like PHQ-9 (for depression), GAD-7 (for anxiety), and other psychological assessments."
                "Users answer questions related to mood, stress, sleep, daily activities, and emotions. The system then processes these responses using AI-based analysis or predefined scoring methods to generate a mental health report. "
                "The report provides insights into potential mental health conditions, categorizing results into normal, mild, moderate, or severe risk levels."
                "While this tool helps in self-assessment, it does not replace professional diagnosis. If high-risk symptoms are detected, the app may suggest seeking professional help."
    },
    {
      "question": "How is my mental health report generated?",
      "answer": "Your mental health report is generated based on your responses to a structured questionnaire that evaluates key aspects like mood, stress, anxiety, sleep patterns, and emotional well-being."
                "The app uses a scoring algorithm (based on frameworks like PHQ-9 for depression, GAD-7 for anxiety, or AI-driven analysis) to assess your mental health status. Each response contributes to an overall mental health score, which categorizes your results into different risk levels: Normal, Mild, Moderate, or Severe."
                "Once processed, the app generates a personalized report with insights, possible risk indicators, and general recommendations. While the report provides guidance, it is not a medical diagnosis, and seeking professional help is advised if needed."
    },
    {
      "question": "What does my mental health score mean?",
      "answer": "Your mental health score is an evaluation based on your responses to a structured questionnaire assessing factors like mood, anxiety, stress levels, sleep patterns, and emotional well-being."
                "The score is categorized into different levels:"
                  "1. Normal (Low Risk): Your responses indicate good mental well-being with no significant signs of stress, anxiety, or depression."
                  "2.  Mild (Moderate Risk): You may experience occasional stress or mood changes, but they are manageable. Practicing self-care and mindfulness can help."
                  "3.Moderate (High Risk): Your responses suggest symptoms of mental health challenges like anxiety or depression. It is recommended to seek support from a counselor or therapist."
                  "4.Severe (Critical Risk): Your answers indicate strong signs of emotional distress or mental health struggles. Professional intervention is strongly advised to ensure well-being."

    },
    {
      "question": "Is my data secure?",
      "answer": "Yes, your data is secure and protected. Our app follows strict privacy policies and uses encryption techniques to ensure that your personal information and mental health responses remain confidential."
    "We do not share your data with third parties without consent, and all stored information is safeguarded using secure databases (e.g., Firebase, encrypted storage)."
    "Your privacy is our priority, and you can control or delete your data at any time through the app settings"
    },
    {
      "question": "Do I need to create an account to take the questionnaire?",
      "answer": "No, creating an account is not required to take the mental health questionnaire. You can access the questionnaire anonymously to ensure privacy and confidentiality."

    "However, creating an account allows you to:"
     "Save your progress and access past reports."
     "Receive personalized insights and recommendations."
     "Securely store your data for future reference."
     "Your privacy is our priority, and even with an account, your data remains secure and confidential. "
    },
    {
      "question": "Can I delete my data?",
      "answer": "Yes, you have full control over your data. You can delete your personal information and mental health reports at any time through the app settings or privacy section."
    "Once deleted, your data will be permanently removed from our system and cannot be recovered. If you need assistance, you can also contact our support team for help."
    },
    {
      "question": "What Should I Do If My Report Indicates a High Risk?",
      "answer": "If your mental health report indicates a high risk, it’s important to take action:"
      "Reach out for professional help – Consider consulting a therapist, counselor, or mental health professional for guidance."
      "Talk to someone you trust – Sharing your feelings with a friend, family member, or support group can be helpful."
      "Practice self-care – Engage in activities like exercise, meditation, journaling, or deep breathing to manage stress."
      "Use crisis support services – If you are in immediate distress, reach out to a mental health helpline or emergency services in your area."
    },

    {
      "question": "Can I talk to a therapist through this app?",
      "answer": "the app includes only booking the appointments service, you may be able to connect with licensed therapists directly scheduled appointments. May  other features like talk therapists through video calls , chat etc in next version "
    },
  ];

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("FAQs")),
      body: ListView.builder(
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            initiallyExpanded: true,
            title: Text(faqs[index]["question"]!, style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19,fontFamily: "Times new roman" )),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child:
                Text(faqs[index]["answer"]!, textAlign:TextAlign.justify,style: TextStyle(fontSize: 17,fontFamily: "Times new roman",)),
              ),
            ],
          );
        },
      ),
    );
  }
}
