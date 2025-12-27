abstract class Personne {
  final String prenom;
  final String nom;
  final int age;
  Personne({required this.prenom, required this.nom, required this.age});

  @override
  String toString() {
    return "$prenom $nom a $age ans.";
  }

  String evaluer();
}
