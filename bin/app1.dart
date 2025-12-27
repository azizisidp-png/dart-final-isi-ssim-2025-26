import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiant.dart';
import 'package:app1/services/api_services.dart';

Future<void> main() async {
  print("Bonjour le monde !");

  Etudiant et = const Etudiant(
    nom: "Awale",
    moyenne: 18.75,
    prenom: "Ayoub",
    age: 22,
  );

  print(et.prenom);
  print(et.nom);
  print(et.age);

  Etudiant et1 = const Etudiant(
    nom: "Daniel",
    prenom: "Yvan",
    age: 23,
    moyenne: 19.5,
  );

  print("${et1.prenom} ${et1.nom.toUpperCase()} a ${et1.age} ans.");

  print("-" * 100);

  print(et.toString()); // == print(et);

  print("-" * 100);

  print(et);

  // et.age = 25;

  print("-" * 100);

  print(et);

  // et.moyenne = 24;

  print("-" * 100);

  print("La mayenne de ${et.prenom} est ${et.moyenne}");

  print("-" * 100);

  Map<String, dynamic> etudiant = {
    "prenom": "Yahaya",
    "nom": "Hassan",
    "age": 22,
    "moyenne": 20,
  };

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["age"]);
  print(etudiant["moyenne"]);

  print("-" * 100);

  List<Map<String, dynamic>> etudiants = [
    {"prenom": "Yahaya", "nom": "Hassan", "age": 22, "moyenne": 18},
    {"prenom": "Ayoub", "nom": "Awalé", "age": 21, "moyenne": 17},
    {"prenom": "Daniel", "nom": "Yvan", "age": 20, "moyenne": 19},
  ];

  print("-" * 100);

  etudiants.forEach((et) {
    print(
      "${et["prenom"]} ${et["nom"]} a ${et["age"]} ans et a une moyenne de ${et["moyenne"]}.",
    );
  });

  print("-" * 100);

  var x; // le type de x est dynamique
  x = 10;

  print("Utilisation de for in");
  for (var et in etudiants) {
    print(
      "${et["prenom"]} ${et["nom"]} a ${et["age"]} ans et a une moyenne de ${et["moyenne"]}.",
    );
  }

  // Conversion de etudiant en instance
  Etudiant et3 = Etudiant.fromJson(etudiant);

  print("-" * 100);
  // et3.moyenne = 18.5;
  print(
    "${et3.prenom} ${et3.nom.toUpperCase()} a ${et3.age} ans et a une moyenne de ${et3.moyenne}.",
  );

  print("|" * 100);

  for (var element in etudiants) {
    Etudiant et4 = Etudiant.fromJson(element);
    print(
      "${et4.prenom} ${et4.nom.toUpperCase()} a ${et4.age} ans et a une moyenne de ${et4.moyenne}.",
    );
  }

  print("|" * 100);

  Etudiant et4 = const Etudiant(
    age: 20,
    moyenne: 19.5,
    prenom: "Daniel",
    nom: "Yvan",
  );
  Etudiant et5 = const Etudiant(
    age: 20,
    moyenne: 19.5,
    prenom: "Daniel",
    nom: "Yvan",
  );

  print(et4 == et5);

  print("|" * 100);

  print(identical(et4, et5));

  print("|" * 100);

  var resultat = await ApiServices.getData(
    "https://jsonplaceholder.typicode.com/users",
  );
  print(resultat);

  print("|" * 100);

  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(resultat);

  for (var element in value) {
    print(element["name"]);
    print(element["email"]);
    print(element["username"]);
  }

  print("|" * 100);

  Enseignant en = Enseignant(
    prenom: "Moustapha",
    nom: "DER",
    age: 45,
    matiere: "IA",
    note: 19,
  );

  print(en.evaluer());

  print("|" * 100);

  print(en.toString());

  print("|" * 100);


}
