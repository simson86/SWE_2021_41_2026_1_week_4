FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
  data = set()\n\
  while (True) :\n\
    total=0\n\
    while (n>0) :\n\
      total += (n%10)**2\n\
      n = n//10\n\
    if (total in data) :\n\
      return False\n\
    if (total==1) :\n\
      return True\n\
    else :\n\
      data.add(total)\n\
      n = total\n\
\n\   
print(isHappy(19))\n\
print(isHappy(2))\n\ 
"]
