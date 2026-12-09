class Solution:
    def maxSubArray(self, nums: list[int]) -> int:
        if (len(nums)==0): return 0
        left, right, cursum, maxsum=0,1,nums[0],nums[0]
        while right in range(1, len(nums)):
            while (cursum<0):
                cursum-= nums[left]
                print(cursum)
                left+=1
            cursum+=nums[right]
            maxsum=max(cursum, maxsum)
            right+=1
        return maxsum
