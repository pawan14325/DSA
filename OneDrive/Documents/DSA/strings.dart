bool isPalindrome(String str) {
  int start = 0;
  int end = str.length - 1;
  while (start < end) {
    if (str[start] != str[end]) {
      return false;
    } else {
      start++;
      end--;
    }
  }
  return true;
}

String findNonRepeatingFirstChar(String str) {
  Map<String, int> chars = {};
  for (var char in str.split("")) {
    chars[char] = (chars[char] ?? 0) + 1;
  }

  for (var char in str.split("")) {
    if (chars[char] == 1) {
      return char;
    }
  }
  return 'not found';
}

bool checkAnagram(String str1, String str2) {
  if (str1.length != str2.length) {
    return false;
  }
  List<String> r1 = str1.split("").toList()..sort();
  List<String> r2 = str2.split("").toList()..sort();

  print("Sorted array ${r1}, $r2");

  if (r1.join('') == r2.join()) {
    return true;
  }
  return false;
}

Map<String, int> checkFrequency(String str) {
  Map<String, int> freq = {};
  int maxCount = 0;
  String maxChar = "";
  for (String char in str.split("")) {
    freq[char] = (freq[char] ?? 0) + 1;
  }
  freq.forEach((char, count) {
    if (count > maxCount) {
      maxCount = count;
      maxChar = char;
    }
  });
  print("Max repeated char ${maxChar}");

  return freq;
}

//Two pointers swap approach from both ends moving inward.
String reverseString(String str) {
  List<String> chars = str.split('');
  int start = 0;
  int end = str.length - 1;
  while (start <= end) {
    String temp = chars[start];
    chars[start] = chars[end];
    chars[end] = temp;
    start++;
    end--;
  }
  return chars.join("");
}
