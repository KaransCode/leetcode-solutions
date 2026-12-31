class Solution:
    def sumOfTheDigitsOfHarshadNumber(self, x: int) -> int:
        originalNumber = x
        lastDigit = SumOfDigit = 0
        while x > 0 :
            lastDigit = x % 10
            SumOfDigit += lastDigit
            x //= 10
        
        if originalNumber % SumOfDigit == 0:
            return SumOfDigit
        return -1

