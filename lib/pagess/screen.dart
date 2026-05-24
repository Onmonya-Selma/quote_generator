import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class QuotePages extends StatelessWidget {
  final List<String> author=[
    'William Shakespeare',
    'Ernest Hemingway',
    'George Orwell',
    'Toni Morrison',
    'Mark Twain',
    'J.R.R Tolkien',
    'Harper Lee',
    'Bishop Oyedepo',
    'Emily Dickinson',
    'Ray Bradbury',


  ];
  final List<String> quote=[
    'To be,or not to be',
        'There is no friend as loyal as a book.',
    'In a time of deceit,telling the truth is an act',
    'If there is a book you want to read.....',
    'The secret of getting ahead is getting started',
    'Not all those who wonder are lost',
    'Shoot all the bluejays you want',
    'The scar of every star is sacrifice',
    'Hope is the thing with feathers',
    'You don\'t  have to burn books to destroy a culture',



  ];

   final PageController _pageController=PageController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
           PageView.builder(
            itemCount: author.length,
            controller: _pageController,


            itemBuilder: (context,index){
              return Padding(

                padding: const EdgeInsets.fromLTRB(10,400,10,80),
                child: Column(
                  children: [


                    Center(
                      child: Text('//',
                      style:TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontFamily: 'EduSABeginner',
                      ),),
                    ),
                   /* Center(
                      child: Text('yessssssss',
                        style:TextStyle(
                          fontSize: 20,
                          color: Colors.pink,
                        ),),
                    ),*/

                    SizedBox(height: 6,),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Center(
                        child: Text(quote[index],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                            color: Colors.white,
                            fontFamily: 'EduSABeginner',
                      
                          ),),
                      ),
                    ),
                    SizedBox(height: 10.0,),

                    Center(
                      child: Text('- '+ author[index],

                        style:TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontFamily: 'EduSABeginner',
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            bottom:30,
              left: 0,
              right: 0,
              child: Center(
                child:SmoothPageIndicator(
                  controller: _pageController,
                  count: author.length,

                  effect: WormEffect(
                    dotColor: Colors.white,
                     activeDotColor: Colors.blueAccent,
                    dotHeight: 10,
                    dotWidth: 8,
                    spacing: 5,

                  ),
                ),
              ),)
        ],

      ),
      );

  }
}
