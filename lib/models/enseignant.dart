import 'package:app1/models/personne.dart';

class Enseignant extends Personne {
  final String matiere;
  final double note;
  Enseignant({
    required super.prenom,
    required super.nom,
    required super.age,
    required this.matiere,
    required this.note,
  });

  @override
  String evaluer() {
    return "Votre note est : $note";
  }

  @override
  String toString() {
    return "${this.nom.toUpperCase()} $prenom a ${this.age} ans et enseigne la matiere $matiere.";
  }
}
