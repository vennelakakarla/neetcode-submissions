class Solution:
    def isValid(self, s: str) -> bool:
        
        ma={
            '[':']',
            '(':')',
            '{':'}'
        }
        stack=[]
        for i in s:
            if i in '({[':
                stack.append(i)
            else:
                if stack and stack[-1] in ma and ma[stack[-1]] == i:
                    stack.pop()
                else:
                    return False
        return len(stack)==0
