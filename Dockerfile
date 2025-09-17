FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n: int) -> bool:\n\
    if n < 1 or n >= 2**31:\n\
        return False\n\
    num_set = set()\n\
    while n != 1 and n not in num_set:\n\
        num_set.add(n)\n\
        n = sum(int(digit)**2 for digit in str(n))\n\
    return n == 1\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\
"]
