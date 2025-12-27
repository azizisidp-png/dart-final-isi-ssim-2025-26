import 'dart:ffi';

class Etudiant {
  // late String nom;
  // late String prenom;
  // late int age;
  final String nom;
  final String prenom;
  final int age;
  // late : recevra une valeur avant son utilisation
  final double moyenne; // _ : private

  // constructeur avec paramètres positionnels
  // Etudiant(this.nom, this.prenom, this.age);
  // const annee = 2026

  // constructeur avec paramètres nommés
  const Etudiant({
    required this.nom,
    required this.prenom,
    required this.age,
    required this.moyenne,
  });

  @override
  String toString() {
    return "${this.nom.toUpperCase()} $prenom a ${this.age} ans.";
  }

  // // getter
  // double get moyenne {
  //   return this._moyenne;
  // }

  // // setter
  // set moyenne(double note) {
  //   if (note >= 0 && note <= 20) {
  //     this._moyenne = note;
  //   }
  // }

  static Etudiant fromJson(Map<String, dynamic> json) {
    return Etudiant(
      nom: json["nom"],
      prenom: json["prenom"],
      age: json["age"],
      moyenne: double.parse( json["moyenne"].toString()) ,
    );
  }
}
