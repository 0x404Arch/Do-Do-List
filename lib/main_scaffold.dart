import 'package:do_do_list/providers/bottom_nav_provider.dart';
import 'package:do_do_list/providers/theme_provider.dart';
import 'package:do_do_list/screens/notes_screen.dart';
import 'package:do_do_list/screens/todos_screen.dart';
import 'package:do_do_list/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainScaffold extends StatelessWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    final titles = ["To-Do", "Notes"];

    return Consumer2<BottomNavProvider, ThemeProvider>(
      builder: (context, navProvider, themeProvider, child) => Scaffold(
        appBar: AppBar(
          title: Text(titles[navProvider.currentIndex]),
          scrolledUnderElevation: 0,
          actions: <Widget>[
            IconButton(
              onPressed: () {
                context.read<ThemeProvider>().toggleMode();
              },
              icon: context.watch<ThemeProvider>().toggleDarkMode
                  ? Icon(Icons.wb_sunny_outlined)
                  : Icon(Icons.nightlight_outlined),
            ),
          ],
        ),
        body: IndexedStack(
          index: navProvider.currentIndex,
          children: const [TodosScreen(), NotesScreen()],
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.borderColor, width: 1),
            ),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: navProvider.currentIndex,
            onTap: (index) {
              context.read<BottomNavProvider>().setIndex(index);
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.check), label: "ToDo"),
              BottomNavigationBarItem(
                icon: Icon(Icons.note_alt),
                label: "Notes",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
