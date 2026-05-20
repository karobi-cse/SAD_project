import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final supabase = Supabase.instance.client;

  final TextEditingController habitController =
      TextEditingController();

  List habits = [];

  @override
  void initState() {
    super.initState();
    fetchHabits();
  }

  Future fetchHabits() async {

    final user = supabase.auth.currentUser;

    final data = await supabase
        .from('habits')
        .select()
        .eq('user_id', user!.id);

    setState(() {
      habits = data;
    });
  }

  Future addHabit() async {

    final user = supabase.auth.currentUser;

    await supabase.from('habits').insert({
      'title': habitController.text,
      'user_id': user!.id,
    });

    habitController.clear();

    fetchHabits();
  }

  Future deleteHabit(int id) async {

    await supabase
        .from('habits')
        .delete()
        .eq('id', id);

    fetchHabits();
  }

  Future toggleHabit(bool value, int id) async{
    await supabase
    .from('habits')
    .update({'is_completed': value,})
    .eq('id', id);

  fetchHabits();
  }

  Future editHabit(int id, String newTitle) async {

  await supabase
      .from('habits')
      .update({'title': newTitle,})
      .eq('id', id);

  fetchHabits();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color.fromARGB(78, 43, 127, 172),

      appBar: AppBar(

        backgroundColor: const Color.fromARGB(5, 0, 0, 0),
        elevation: 0,

        title: const Text(
          "HabitFlow",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),

        actions: [

          IconButton(

            onPressed: () async {

              await supabase.auth.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder:(_)=>LoginScreen(),
                )
              );
            },

            icon: const Icon(
             Icons.logout,
             color: Colors.black,
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 147, 174, 135),

        elevation:8,

        onPressed: () {

          showDialog(
            context: context,

            builder: (_) {

              return AlertDialog(

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                title: const Text("Add Habit",
                 style: TextStyle(
                  fontWeight: FontWeight.bold,
                 ),
                ),

                content: TextField(
                  controller: habitController,
                  decoration: InputDecoration(
                    hintText: "Enter habit",
                    filled: true,
                    fillColor: const Color.fromARGB(255, 138, 162, 186),

                    border:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none
                    )
                  ),
                ),

                actions: [

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 123, 111, 158),
                    ),
                    onPressed: ()async{
                      await addHabit();
                      Navigator.pop(context);
                    },

                    child:const Text(
                     "ADD",
                     style:TextStyle(
                      color:Colors.white,
                     ),
                    ),

                  ),
                ],
              );
            },
          );
        },

        child: const Icon(Icons.add,
         color: Colors.white,
        ),
      ),

      body: Column(

        children: [

          Padding(

            padding: const EdgeInsets.all(20),

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const Text(

                  "Hey there, Welcome Back!",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),  
                ),

                const SizedBox(height: 8),

                Text(

                  "Track your daily habits",

                  style: TextStyle(
                    color: const Color.fromARGB(255, 65, 41, 198),
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 20),

                Container(

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(

                    color: Colors.deepPurple,

                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      const Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(
                            "Today's Progress",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),    

                          SizedBox(height: 10),

                          Text(
                            "Keep Going!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      CircleAvatar(

                        radius: 35,
                        backgroundColor: Colors.white,

                        child: Text(

                          "${habits.where((h) => h['is_completed'] == true).length}/${habits.length}",

                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        
          Expanded(

            child: habits.isEmpty

            ? const Center(

              child: Text(

                "No habits yet.",

                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey,
                ),
              ),
            )

            : ListView.builder(

              itemCount: habits.length,

              itemBuilder: (context, index) {

                final habit = habits[index];

                return Card(

                  elevation: 4,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),

                  child: ListTile(

                    contentPadding: const EdgeInsets.all(10),

                    leading: Checkbox(

                      activeColor: Colors.deepPurple,

                      value: habit['is_completed'],

                      onChanged: (value) {

                        toggleHabit(value!, habit['id']);
                      },
                    ),

                    title: Text(

                      habit['title'],

                      style: TextStyle(

                        fontSize: 18,
                        fontWeight: FontWeight.w600,

                        decoration: habit['is_completed']
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                      ),
                    ),

                    trailing: Row(

                      mainAxisSize: MainAxisSize.min,

                      children: [

                        IconButton(

                          icon: const Icon(
                            Icons.edit,
                            color: Colors.blue,
                          ),

                          onPressed: () {

                            habitController.text =
                              habit['title'];

                            showDialog(

                              context: context,

                              builder: (_) {

                                return AlertDialog(

                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(20),
                                  ),

                                  title:
                                    const Text("Edit Habit"),

                                  content: TextField(
                                    controller: habitController,
                                  ),

                                  actions: [

                                    ElevatedButton(

                                      style:
                                        ElevatedButton.styleFrom(
                                          backgroundColor: Colors.deepPurple,
                                        ),

                                      onPressed: () async {

                                          await editHabit(

                                            habit['id'],
                                            habitController.text,
                                          );

                                           Navigator.pop(context);
                                      },

                                      child: const Text(

                                        "Update",

                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                    

                        IconButton(

                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),

                          onPressed: () {

                            deleteHabit(habit['id']);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}