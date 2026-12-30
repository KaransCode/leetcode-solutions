class Solution:
    def minimumBoxes(self, apple: List[int], capacity: List[int]) -> int:
        capacity.sort(reverse=True)
        apples = sum(apple)
        count = 0
        check = 0
        for box in capacity:
            count += 1
            check += box
            if check >= apples:
                return count