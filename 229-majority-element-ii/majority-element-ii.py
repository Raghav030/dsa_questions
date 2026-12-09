class Solution:
    def majorityElement(self, nums: list[int]) -> list[int]:
        st= {}
        ans= []
        n= len(nums)
        for i in range (0, len(nums)):
            cur= nums[i]
            if nums[i] not in st:
                st[nums[i]]=1
            else: 
                st[cur]+=1

        for t, frequency in st.items():
            if frequency> n/3:
                ans.append(t)
        return ans