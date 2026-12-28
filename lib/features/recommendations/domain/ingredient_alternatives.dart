import '../../../core/utils/ids.dart';

/// Curated swaps between foods of the bundled database.
class IngredientAlternative {
  const IngredientAlternative(this.fromKey, this.toKeys, this.reason, this.removes);

  final String fromKey;
  final List<String> toKeys;
  final String reason;

  /// Factor key the swap reduces, see `MealFactor.key`.
  final String removes;

  String get fromId => seedFoodId(fromKey);
  List<String> get toIds => toKeys.map(seedFoodId).toList();
}

const ingredientAlternatives = [
  IngredientAlternative('cibula', ['fenikel', 'mrkva', 'zeler'], 'Základ jedla bez cibule.', 'trait:onion'),
  IngredientAlternative('cesnak', ['tymian', 'bazalka', 'petrzlen_vnat'], 'Aróma z byliniek bez cesnaku.', 'trait:garlic'),
  IngredientAlternative('chilli', ['paprika_mleta', 'kurkuma'], 'Farba a chuť bez pálivosti.', 'trait:spicy'),
  IngredientAlternative('cierne_korenie', ['majoran', 'tymian'], 'Dochutenie bez štipľavosti.', 'trait:spicy'),
  IngredientAlternative('paradajky_konzerva', ['tekvica', 'mrkva'], 'Krémová omáčka s nižšou kyslosťou.', 'trait:acidic'),
  IngredientAlternative('paradajkovy_pretlak', ['tekvica', 'mrkva'], 'Omáčka s nižšou kyslosťou.', 'trait:acidic'),
  IngredientAlternative('dzus_pomarancovy', ['voda', 'caj_harmancek'], 'Nápoj bez kyslej šťavy.', 'trait:acidic'),
  IngredientAlternative('kava', ['kava_bezkofeinova', 'caj_harmancek'], 'Teplý nápoj takmer bez kofeínu.', 'trait:caffeine'),
  IngredientAlternative('kava_mlieko', ['kava_bezkofeinova', 'ovseny_napoj'], 'Teplý nápoj takmer bez kofeínu.', 'trait:caffeine'),
  IngredientAlternative('kola', ['voda', 'caj_feniklovy'], 'Nápoj bez bubliniek a kofeínu.', 'trait:carbonated'),
  IngredientAlternative('mineralka_perliva', ['voda'], 'Rovnaká tekutina bez bubliniek.', 'trait:carbonated'),
  IngredientAlternative('caj_matovy', ['caj_harmancek', 'caj_feniklovy'], 'Bylinkový čaj bez mäty.', 'trait:mint'),
  IngredientAlternative('cokolada_mliecna', ['banan', 'datle'], 'Sladká chuť bez kakaa.', 'trait:chocolate'),
  IngredientAlternative('cokolada_horka', ['banan', 'datle'], 'Sladká chuť bez kakaa.', 'trait:chocolate'),
  IngredientAlternative('klobasa', ['morcacie_prsia', 'sunka'], 'Mäso s podstatne nižším obsahom tuku.', 'fat'),
  IngredientAlternative('slanina', ['sunka', 'morcacie_prsia'], 'Mäso s podstatne nižším obsahom tuku.', 'fat'),
  IngredientAlternative('smotana_kysla', ['jogurt_biely', 'tvaroh_polotucny'], 'Krémovosť s menej tukom.', 'fat'),
  IngredientAlternative('majoneza', ['jogurt_biely', 'avokado'], 'Nátierka s nižším obsahom tuku.', 'fat'),
  IngredientAlternative('hranolky', ['zemiaky', 'bataty'], 'Pečené namiesto vyprážaných.', 'fat'),
  IngredientAlternative('hovadzie_mlete', ['morcacie_prsia', 'kuracie_prsia'], 'Chudšie mleté mäso.', 'fat'),
];
