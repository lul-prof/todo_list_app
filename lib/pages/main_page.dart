import 'package:flutter/material.dart';
import 'package:todo_list_app/pages/add_page.dart';
import 'package:todo_list_app/pages/todos_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TODO LIST APP',
          style: TextStyle(
            letterSpacing: 8.0
          ),
          ),
      ),
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: FloatingActionButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return AddPage();
                    },));
                  },
                  child: Icon(Icons.add),
                  ),
              ))
          ],
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.blueGrey,
        width: 250,
        child: ListView(
          children: [
            DrawerHeader(
              curve: TreeSliver.defaultAnimationCurve,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/chat_1.png'))),
              child: Text(''),
              ),

              ListTile(
                title: Text('Add Todo'),
                leading:IconButton(
                  onPressed: (){

                  }, 
                  icon: Icon(Icons.add_task_sharp),),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return AddPage();
                    },),);
                  },
              ),


              ListTile(
                title: Text('View Todos'),
                leading:IconButton(
                  onPressed: (){

                  }, 
                  icon: Icon(Icons.task),),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return TodosPage();
                    },),);
                  },
              ),

              SizedBox(height: 20.0,),
              TextButton(onPressed: (){
                Navigator.pop(context);
              }, 
              child: Text('Close')
              ),
          ],
        ),
      ),
    );
  }
}