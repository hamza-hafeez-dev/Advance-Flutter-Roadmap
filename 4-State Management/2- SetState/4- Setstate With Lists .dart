// setState() With Lists :-


// In Flutter, We Can Use setState() To Manage List Data.
//
// Whenever We Add, Remove Or Update An Item In A List,
// We Use setState() To Refresh The UI.
//
// It Is Useful For Managing Dynamic Lists Such As :-
//
// - Todo Lists
// - Shopping Cart
// - Contact Lists
// - Favorite Items
// - Notes Applications



// 1. CREATING A LIST :-


// We Can Create A List Inside The State Class.


List<String> fruits = ['Apple', 'Banana', 'Mango'];


// Each Item Represents A Value Inside The List.
//
// We Can Add, Remove Or Update These Items.



// 2. ADDING ITEMS TO A LIST :-


// We Use add() To Insert A New Item.
//
// SYNTAX :-


setState(() {
  fruits.add('Orange');
});


// The New Item Is Added To The List.
// setState() Rebuilds The Widget To Show Updated Data.



// 3. REMOVING ITEMS FROM A LIST :-


// We Use remove() To Delete An Item.
//
// EXAMPLE :-


setState(() {
  fruits.remove('Banana');
});


// Banana Will Be Removed From The List.



// 4. UPDATING LIST ITEMS :-


// We Can Update An Item Using Its Index.
//
// EXAMPLE :-


setState(() {
  fruits[0] = 'Pineapple';
});


// The First Item Will Be Replaced With Pineapple.
//
// List Index Starts From 0.



// 5. COMPLETE LIST EXAMPLE :-


// In This Example, We Will Create A Simple Todo List.
//
// We Can Add New Tasks And Remove Existing Tasks.


import 'package:flutter/material.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {

  // Creating A List Of Tasks.

  List<String> tasks = [
    'Learn Dart',
    'Learn Flutter',
    'Practice Coding',
  ];


  // Controller For New Task.

  final TextEditingController taskController =
      TextEditingController();


  // Adding A New Task.

  void addTask() {

    String task = taskController.text.trim();

    if (task.isEmpty) return;

    setState(() {
      tasks.add(task);
    });

    taskController.clear();

  }


  // Removing A Task.

  void removeTask(int index) {

    setState(() {
      tasks.removeAt(index);
    });

  }


  @override
  void dispose() {

    // Releasing Controller Resources.

    taskController.dispose();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Todo List'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // Input Field And Add Button.

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: const InputDecoration(
                      hintText: 'Enter Task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: addTask,
                  child: const Text('Add'),
                ),

              ],
            ),

            const SizedBox(height: 20),

            // Displaying Tasks.

            Expanded(
              child: ListView.builder(

                itemCount: tasks.length,

                itemBuilder: (context, index) {

                  return ListTile(

                    title: Text(tasks[index]),

                    // Removing Selected Task.

                    trailing: IconButton(
                      onPressed: () {
                        removeTask(index);
                      },
                      icon: const Icon(Icons.delete),
                    ),

                  );

                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}



// 6. UPDATING A LIST ITEM WITH setState() :-


// We Can Also Update Existing Items.
//
// EXAMPLE :-


void updateTask(int index, String newTask) {

  setState(() {
    tasks[index] = newTask;
  });

}


// The Item At The Given Index Will Be Updated.
//
// Make Sure The Index Exists Before Updating It.



// 7. UPDATING LISTS WITH BOOLEAN VALUES :-


// Sometimes We Need To Track The Status Of Each Item.
//
// For Example, A Todo Task Can Be Completed Or Pending.
//
// We Can Use A Boolean List.


List<bool> isCompleted = [false, false, false];


// Updating Completion Status :-


void toggleTask(int index) {

  setState(() {
    isCompleted[index] = !isCompleted[index];
  });

}


// Every Time We Call This Function,
// The Selected Task Changes Its Completion Status.
//
// Keep The Boolean List In Sync With The Task List.



// 8. IMPORTANT RULES :-


// - Use setState() When List Changes Need To Update The UI.
//
// - Use add() To Insert New Items.
//
// - Use remove() To Remove An Item By Value.
//
// - Use removeAt() To Remove An Item By Index.
//
// - Use The Index To Update Existing Items.
//
// - Always Check The Index Before Updating Or Removing.
//
// - Use ListView.builder() For Displaying Dynamic Lists.
//
// - Call dispose() For Controllers When They Are No Longer Needed.



// SUMMARY :-


// setState() Helps Us Manage Dynamic Lists In Flutter.
//
// We Can Add, Remove And Update List Items.
//
// Whenever The List Changes, setState() Notifies Flutter
// To Rebuild The Widget.
//
// It Is Useful For Simple Lists And Local State Management.
