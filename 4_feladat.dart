import 'dart:io';

// 1. feladat – fájl létrehozása (csak ellenőrzés)
void createFile(String fileName) {
  File file = File(fileName);

  if (file.existsSync()) {
    print('$fileName már létezik.');
  } else {
    file.createSync();
    print('$fileName létrehozása sikeres.');
  }
}

// 2. feladat – fájl törlése
void deleteFile(String fileName) {
  File file = File(fileName);

  if (file.existsSync()) {
    file.deleteSync();
    print('$fileName törlése sikeres.');
  } else {
    print('$fileName nem létezik, törlés sikertelen.');
  }
}

// 3. feladat – fájl beolvasása
List<String> readFile(String fileName) {
  File file = File(fileName);

  if (!file.existsSync()) {
    print('$fileName nem található.');
    return [];
  }

  return file.readAsLinesSync();
}

// 3. feladat – employees.txt kiírása
void printContent(List<String> content) {
  List<String> women = [];
  List<String> men = [];

  for (var line in content) {
    if (line.toLowerCase().contains('female')) {
      women.add(line);
    } else if (line.toLowerCase().contains('male')) {
      men.add(line);
    }
  }

  print('Nők:');
  for (var w in women) {
    print(w);
  }

  print('\nFérfiak:');
  for (var m in men) {
    print(m);
  }
}


// 4. feladat – számok hozzáadása numbers.txt-hez
void addNumbers(String fileName, List<int> numbers) {
  File file = File(fileName);

  String line = numbers.join(', ');
  file.writeAsStringSync('\n$line', mode: FileMode.append);

  print('Számok hozzáadva a $fileName fájlhoz.');
}

// 4. feladat – számok feldolgozása és kiírása
void printNumbers(List<String> content) {
  List<int> numbers = [];

  for (var line in content) {
    List<String> parts = line.split(',');
    for (var p in parts) {
      numbers.add(int.parse(p.trim()));
    }
  }

  numbers.sort();

  print('Számok növekvő sorrendben:');
  for (var n in numbers) {
    print(n);
  }
}


void main() {

  // 1. feladat
  createFile('players.txt');
  createFile('cars.txt');

  // 2. feladat
  deleteFile('players.txt');

  // 3. feladat
  List<String> employees = readFile('employees.txt');
  printContent(employees);

  // 4. feladat
  addNumbers('numbers.txt', [8, 0, 5, 1, 3, 2, 11, 19, 1]);
  List<String> numbersContent = readFile('numbers.txt');
  printNumbers(numbersContent);
}
