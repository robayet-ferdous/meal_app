import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_app/provider/favourite_provider.dart';
import 'package:meal_app/provider/filters_provider.dart';
import 'package:meal_app/screens/catagories_screen.dart';
import 'package:meal_app/screens/filters_screen.dart';
import 'package:meal_app/screens/meals_Screen.dart';
import 'package:meal_app/widgets/main_drawer.dart';

class TabScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<TabScreen> createState() {
    return _TabScreen();
  }
}

class _TabScreen extends ConsumerState<TabScreen> {
  int selectedpageIndex = 0;
  void selectPage(int ind) {
    setState(() {
      selectedpageIndex = ind;
    });
  }

  void setDrawerScreen(String indentifier) {
    if (indentifier == 'filters') {
      Navigator.of(context).push<Map<Filter, bool>>(
        MaterialPageRoute(
          builder: (context) => const FiltersScreen(),
        ),
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final availablePage = ref.watch(FilteredMealsProvider);

    Widget activePage = CategoriesScreen(
      availableMeal: availablePage,
    );
    String activePageTitle = "Categories";

    if (selectedpageIndex == 1) {
      final FavouriteMeals = ref.watch(FavouriteMealProvider);
      activePage = MealScreen(
        meals: FavouriteMeals,
      );
      activePageTitle = 'Your Favourite';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer: MainDrawer(onSelectFilterScreen: setDrawerScreen),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedpageIndex,
        onTap: selectPage,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.set_meal), label: "Categories"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favourite")
        ],
      ),
    );
  }
}
