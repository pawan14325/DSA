import 'arrays.dart';
import 'strings.dart';

main() {
  List<int> nums = [1, 3, 2, 3, 4, 2, 1, 5];
  // printSubArrays(nums);
  // largestSubArrayTotal(nums);s
  // List<int> result = findMultipleTargets(nums, 2);
  // print("Target item index : $result");
  // String v = findNonRepeatingFirstChar("madam");
  // print(v);
  // sumSubArray(nums);
  // bool r = checkAnagram("stw", "rts");
  // print(r);
  // Map<String, int> v = checkFrequency("apple");
  // String v = findNonRepeatingFirstChar("pawwann");
  // print(v);\
  List<int> v = shortArray(nums);
  print(v);
}
