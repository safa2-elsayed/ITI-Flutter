import 'dart:io';

//Recipe Class
class Recipe {
  String _name;
  String _description;
  List<String> _ingredients;
  String _instructions;


  Recipe(this._name, this._description, this._ingredients, this._instructions);

  Recipe.withoutIngredients(this._name, this._description, this._instructions) : _ingredients = [];

  String get name => _name;
  String get description => _description;
  List<String> get ingredients => _ingredients;
  String get instructions => _instructions;

  set name(String value) => _name = value;
  set description(String value) => _description = value;
  set instructions(String value) => _instructions = value;
  void setIngredients(List<String> ing) {
    _ingredients = ing;
  }

  void display() {
    print("Name: $_name");
    print("Description: $_description");
    print("Ingredients: ${_ingredients.join(', ')}");
    print("Instructions: $_instructions");
  }
}

// Subclasses of Recipe Class
class VegetarianRecipe extends Recipe {
  String itsSeason;

  VegetarianRecipe(String name, String description, List<String> ingredients, String instructions,{this.itsSeason = "Summer"})
        : super(name, description, ingredients, instructions);

  @override
  void display() {
    super.display();
    print("The $name Season is : ${itsSeason }");
  }
}

class DessertRecipe extends Recipe {
  bool containsNuts; 

  DessertRecipe(String name, String description, List<String> ingredients, String instructions,{this.containsNuts =false})
      : super(name, description, ingredients, instructions);

  @override
  void display() {
    super.display();
    print("Does it contain Nuts ? $containsNuts ? 'YES : 'No'}");
  }
}

// recipe manager
class RecipeManager {
  List<Recipe> _recipes = [];

  void addRecipe(Recipe recipe) {
    _recipes.add(recipe);
    print("Recipe added successfully!");
  }

  void viewRecipes() {
    if (_recipes.isEmpty) {
      print("No recipes available.");
      return;
    }
    for (int i = 0; i < _recipes.length; i++) {
      print("${i + 1}. ${_recipes[i].name} - ${_recipes[i].description}");
    }
  }

  Recipe? searchRecipe(String name) {
    for (var recipe in _recipes) {
      if (recipe.name.toLowerCase() == name.toLowerCase()) {
        return recipe;
      }
    }
    return null;
  }

  void updateRecipe(String name) {
    Recipe? recipe = searchRecipe(name);
    if (recipe == null) {
      print("Recipe not found!");
      return;
    }

    while (true) {
      print("\n1.Update Description");
      print("2.Update Ingredients");
      print("3.Update Instructions");
      print("4.Back");
      stdout.write("Enter your choice: ");
      int? choice =int.parse(stdin.readLineSync()!);
     
     switch(choice){
      case 1 :
        stdout.write("Enter new description: ");
        recipe.description = stdin.readLineSync()!;
        print("Description updated successfully!");
      case 2 :
        stdout.write("Enter new ingredients (comma-separated): ");
        recipe.setIngredients(stdin.readLineSync()!.split(',').map((e) => e.trim()).toList());
        print("Ingredients updated successfully!");
      case 3 :
        stdout.write("Enter new instructions: ");
        recipe.instructions = stdin.readLineSync()!;
        print("Instructions updated successfully!");
      case 4 :
        return;
      default :
        print("Invalid choice!");
      }
     }
    }
  

  void deleteRecipe(String name) {
    Recipe? recipe =searchRecipe(name);
    if (recipe == null) {
      print("Recipe not found!");
      return;
    }
    _recipes.remove(recipe);
    print("Recipe deleted successfully!");
  }
}

//THe App
class RecipeManagerApplication {
 RecipeManager manager = RecipeManager();

  void run() {
    while (true) {
      print("\nWelcome to Recipe Manager System!");
      print("1.Add Recipe");
      print("2.View Recipes");
      print("3.Update Recipe");
      print("4.Delete Recipe");
      print("5.Search Recipe");
      print("6.Exit");
      stdout.write("Enter your choice: ");
      int choice = int.parse(stdin.readLineSync()!);

     switch (choice) {
      case 1 :
        _addRecipe();
      case 2 :
        manager.viewRecipes();
      case 3 :
        stdout.write("Enter name to update: ");
        String name = stdin.readLineSync()!;
        manager.updateRecipe(name);
      case 4 :
        stdout.write("Enter name to delete: ");
        String name = stdin.readLineSync()!;
        manager.deleteRecipe(name);
      case 5 :
        stdout.write("Enter name to search: ");
        String name = stdin.readLineSync()!;
        Recipe? recipe = manager.searchRecipe(name);
        if (recipe != null) {
          recipe.display();
        } else {
          print("Recipe not found!");
        }
      case 6 :
        print("Exiting Recipe Manager System. Goodbye!");
        exit(0);
      default :
        print("Invalid choice!");
      }
    }
  }

  void _addRecipe() {
    stdout.write("Enter recipe name: ");
    String name = stdin.readLineSync()!;
    stdout.write("Enter recipe description: ");
    String description = stdin.readLineSync()!;
    stdout.write("Enter ingredients (comma-separated): ");
    List<String> ingredients = stdin.readLineSync()!.split(',').map((e) => e.trim()).toList();
    stdout.write("Enter cooking instructions: ");
    String instructions = stdin.readLineSync()!;

    manager.addRecipe(Recipe(name, description, ingredients, instructions));
  }

}

void main(){
   RecipeManagerApplication  test= RecipeManagerApplication();
   test.run();
}