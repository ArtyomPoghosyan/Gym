String capitalize(String word) {
  final String firstLetter = word.substring(0,1).toUpperCase();
  final String convertedWord = firstLetter + word.substring(1, word.length );
  return convertedWord;
}
