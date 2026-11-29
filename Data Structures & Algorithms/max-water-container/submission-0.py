class Solution:
    def maxArea(self, heights: List[int]) -> int:
        left=0
        right=len(heights)-1
      
        most=0
       
        while left<right:
            target=(right-left)*min(heights[left],heights[right])
            if target>most:
                most=target

            if heights[right]>heights[left]:
                left+=1
            else:
                right-=1
        return most