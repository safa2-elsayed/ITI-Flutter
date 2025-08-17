import 'dart:io';

abstract class TextStrategy {
  String format(String text);
}

class UppercaseStrategy implements TextStrategy {
  @override
  String format(String text) {
    return text.toUpperCase();
  }
}

class LowercaseStrategy implements TextStrategy {
  @override
  String format(String text) {
    return text.toLowerCase();
  }
}

class CapitalizeStrategy implements TextStrategy {
  @override
  String format(String text) {
    return text.split(' ').map((word) =>
            word.isEmpty ? word : word[0].toUpperCase() + word.substring(1).toLowerCase()).join(' ');
  }
}

class TextFormatter {
  TextStrategy? _strategy;

  void setStrategy(TextStrategy strategy) {
    _strategy = strategy;
  }

  String formatText(String text) {
    if (_strategy == null) {
      return text;
    }
    return _strategy!.format(text);
  }
}

void main() {
  TextFormatter formatter = TextFormatter();

  stdout.write("Enter your text: ");
  String input = stdin.readLineSync() ?? "";

  formatter.setStrategy(UppercaseStrategy());
  print("Uppercase: ${formatter.formatText(input)}");

  formatter.setStrategy(LowercaseStrategy());
  print("Lowercase: ${formatter.formatText(input)}");

  formatter.setStrategy(CapitalizeStrategy());
  print("Capitalize: ${formatter.formatText(input)}");
}