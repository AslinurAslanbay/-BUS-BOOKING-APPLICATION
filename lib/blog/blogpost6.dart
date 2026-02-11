import 'package:flutter/material.dart';

class BlogPost6 extends StatelessWidget {
  const BlogPost6({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Activities for a productive holiday with your child'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.0),
              Text(
                'Lessons were taught, exams were held and report cards were taken. Now it is time for the break holiday, one of the favorite periods of children. If you are going to stay in the city where you live with your child this holiday and dream of a semester full of activities, you are in the right place. Thanks to the content I have prepared, I will talk about all the alternatives you can evaluate to spend a full holiday.',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                'Explore museums in your city',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset(
                'web/icons/b6-1.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                'What else could be the right choice for you to have an enjoyable and instructive experience with your child other than the museums in your city? Museums are places where children and adults enjoy visiting and learn new information after their visit. As such, choosing among the museums in your city will be ideal for your child to have a productive holiday. First of all, as we all know, unfortunately, the pandemic is still not over. In other words, you need to pay attention to social distance and whether your masks are worn during your museum tour. In addition, before your visit to the museum, you should inform your child not to touch any of the exhibits, and warn him not to shout. Of course, you can add to your warnings that you will not eat in the museum and that you should read the cards in front of the works in order to have more information.',
                style: TextStyle(fontSize: 18.0),
              ),
              SizedBox(height: 16.0),
              Text(
                'Have fun at theme parks',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset(
                'web/icons/b6-2.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                'What kid doesnot get excited when the word amusement park is mentioned? Im sure your kid likes to ride merry-go-rounds or look out over the city from the Ferris wheel. You can change your route to one of the theme parks or amusement parks in the city you live in for a day full of activities that you will both enjoy and feel very good about thanks to the happiness on your little ones face.When you go to the park, you should choose the toys you will ride, taking into account his age and wishes. After that, you will have lots of fun, enjoy the holiday and start looking forward to your next theme park visit. :)',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                'Go ice skating',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset(
                'web/icons/b6-3.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                'One of the activities that is always attractive and exciting to children is undoubtedly ice skating. Almost all the little ones say that they want to have this experience when they see an ice rink in a shopping mall. If you want to make your child happy this holiday, you can go to an ice rink near your house with him. If you wish, you can choose one of the ice rinks in the shopping centers or the open-air ice rinks that are set up periodically. After choosing the place to take your child, all you have to do is watch how much he enjoys the experience!',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                'Go to the theater',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset(
                'web/icons/b6-4.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                'Children is theaters both attract the attention of children and are written in a fiction that will enable them to leave the theater with new information. As such, one of the best activity alternatives for a half-holiday is to search for theater events in your city and attend one of these events with your child. If there are too many options, you can read the comments of the parents who watched the games beforehand and make your choice for the most liked one.',
                style: TextStyle(fontSize: 18.0),
              ),
              Text(
                'Have a pleasant day at the pool',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Image.asset(
                'web/icons/b6-5.png', // Change this to your image file name
                height: 200.0,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16.0),
              Text(
                'The most enjoyable daily activities of summer holidays are undoubtedly going to the sea or swimming in the pool in one of the aquaparks. But as you know, the half-holiday season is coming to winter. Donnot worry, this is definitely not a situation that will prevent you from swimming with your child. To enter the pool on vacation, all you have to do is search for indoor pools in the city you live in. Afterwards, you can have the chance to spend a pleasant day by choosing one of the options that suits your budget and is close to your home.',
                style: TextStyle(fontSize: 18.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
