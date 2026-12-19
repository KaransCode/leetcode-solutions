class Solution:
    def scoreValidator(self, events: list[str]) -> list[int]:
        score = counter = 0
        scores = {"0", "1", "2", "3", "4", "6"}
        counters = {"WD","NB"}
        for event in events:
            if event in scores:
                score += int(event)
            elif event in counters:
                score += 1
            elif event == "W":
                counter += 1
                if counter == 10:
                    return [score, counter]
        return [score, counter]