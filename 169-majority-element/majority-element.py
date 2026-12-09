class Solution:
    def majorityElement(self, nums: list[int]) -> int:
        num= 0
        majority_element=-1e9
        for i in range(0, len(nums)):
            print(majority_element)
            if (nums[i]==majority_element):
                num+=1
            elif (nums[i] != majority_element) and num >0:
                num-=1
            else:
                majority_element =nums[i]
                num+=1
            print(majority_element, num)
        return majority_element

