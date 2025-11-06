import 'dart:io';

void printSubArrays(List<int> nums) {
  int total = 0;
  int sum = 0;
  for (int i = 0; i < nums.length; i++) {
    for (int j = i; j < nums.length; j++) {
      for (int k = i; k <= j; k++) {
        stdout.write(nums[k]);
        sum += nums[k];
      }

      total++;
      print("");
    }

    print("Sum of ${nums[i]}- $sum");
    sum = 0;
  }
  print("Total subarrys are $total");
}

void largestSubArrayTotal(List<int> nums) {
  int current = 0;
  int max = 0;
  for (int i = 0; i < nums.length; i++) {
    current = nums[i];
    for (int j = i; j < nums.length; j++) {
      for (int k = i; k <= j; k++) {
        current += nums[k];
      }
      if (max < current) {
        max = current;
      }
      print(current);
    }
  }
  print("Total subarrys are $max");
}

int findFirstTarget(List nums, int key) {
  for (int i = 0; i < nums.length; i++) {
    if (nums[i] == key) {
      return i;
    }
  }
  return -1;
}

List<int> findMultipleTargets(List nums, int key) {
  List<int> index = [];
  for (int i = 0; i < nums.length; i++) {
    if (nums[i] == key) {
      index.add(i);
    }
  }
  return index;
}

//Sum of subarrays using kadane's algorithm
void sumSubArray(List<int> nums) {
  int currentSum = nums[0];
  int maxSum = nums[0];
  for (int i = 1; i < nums.length; i++) {
    currentSum = (nums[i] > currentSum + nums[i])
        ? nums[i]
        : currentSum + nums[i];
    if (currentSum < 0) {
      currentSum = 0;
    }

    if (currentSum > maxSum) {
      maxSum = currentSum;
    }
  }
  print("Max Sum of sub array $maxSum");
}

void findPairs() {
  List<int> nums = [4, -1, 2, 1];
  int sum = 0;
  for (int i = 0; i < nums.length; i++) {
    print("Pair of ${nums[i]}");
    for (int j = i + 1; j < nums.length; j++) {
      print("(${nums[i]},${nums[j]})");
      sum += nums[i] + nums[j];
    }
    print("sum of pairs ${nums[i]} = ${sum}");
  }
}

void findSubArray() {
  List<int> nums = [4, -1, 2, 1];
  int sum = 0;
  List<int> sums = [];
  int maxSum = 0;
  int minSum = 0;

  for (int i = 0; i < nums.length; i++) {
    print("Subarray of = ${nums[i]}");
    for (int j = i; j < nums.length; j++) {
      for (int k = i; k <= j; k++) {
        stdout.write("${nums[k]}");
        sum += nums[k];
      }
      print("");
    }
    print("Sum of index ${nums[i]} = ${sum}");
    sums.add(sum);
    sum = 0;
  }
  for (int i in sums) {
    int current = i;
    if (current > maxSum) {
      maxSum = current;
    } else if (current < maxSum) {
      minSum = current;
    }
  }
  print("Maxsum = $maxSum");
  print("Mixsum = $minSum");
}

void kadaneSubArraySum() {
  List<int> nums = [-4, -4, -2, 1];
  int currentSum = nums[0], maxSum = nums[0];
  for (int i = 1; i < nums.length; i++) {
    currentSum = nums[i] > currentSum + nums[i]
        ? nums[i]
        : currentSum + nums[i];
    if (currentSum < 0) {
      currentSum = 0;
    }
    if (currentSum > maxSum) {
      maxSum = currentSum;
    }
  }
  print(maxSum);
}

//Find largest number using Brute force algo TC -o(N*lon n) SP - O(n)
findLargestElementBFA() {
  List<int> nums = [2, 3, 2, 4, 5, 44, 22];
  nums.sort();
  print(nums[nums.length - 1]);
}
//Find largest number using Recursive method - TC -o(n) SP - O(1)

findLargestElementRM() {
  List<int> nums = [2, 3, 2, 4, 5, 44, 22];
  int max = nums[0];
  int min = nums[0];

  for (int i in nums) {
    if (max < i) {
      max = i;
    } else if (i < min) {
      min = i;
    }
  }
  print('Min = $min & Max = $max ');
}

//Check the given array is sorted or not

bool checkSoreted() {
  List<int> nums = [1, 3, 3, 3, 8];
  int current = nums[0];
  for (int i = 1; i < nums.length; i++) {
    if (current > nums[i]) {
      return false;
    } else if (current < nums[i]) {
      current = nums[i];
    }
  }
  return true;
}

//Second largets number in the array without sorting
// int secondLargest() {
//   List<int> nums = [2, 3, 43, 23];
//   if (nums.isEmpty) {
//     return 0;
//   } else if (nums.length <= 2) {
//     return nums.last;
//   } else {
//     for (int i = 0; i < nums.length; i++) {
//       if (nums[i]) {}
//     }
//   }
// }

//Roate array by 1
void rightRotateArray() {
  List<int> nums = [1, 2, 3, 4, 5];
  int last = nums[nums.length - 1];
  nums.removeLast();

  nums.insert(0, last);
  print(nums);
}

void leftRotateArray(List<int> nums) {
  int start = nums[0];
  for (int i = 1; i < nums.length; i++) {
    nums[i - 1] = nums[i];
  }
  nums[nums.length - 1] = start;
  print(nums);
}

//Short the array
List<int> shortArray(List<int> nums) {
  for (int i = 0; i < nums.length - 1; i++) {
    for (int j = 0; j < nums.length - i - 1; j++) {
      if (nums[j] > nums[j + 1]) {
        int temp = nums[j];
        nums[j] = nums[j + 1];
        nums[j + 1] = temp;
      }
    }
  }
  return nums;
}
