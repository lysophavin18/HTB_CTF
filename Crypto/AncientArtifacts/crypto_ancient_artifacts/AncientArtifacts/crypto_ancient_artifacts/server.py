import zlib
import functools
import secrets
import signal

signal.alarm(30)
def apply_rune(rune, *nums):
    return rune("".join(str(num) for num in nums).encode())

num = secrets.randbits(128)
h = apply_rune(zlib.adler32, num)

my_salt = secrets.randbits(128)
your_salt = int(input("your salt: "))
assert your_salt.bit_length() >= 128
salted = apply_rune(zlib.adler32, my_salt, num, your_salt)
print(f"{my_salt = }")
print(f"{salted = }")


MENU = '''Options:
1. Give number
2. Stop
3. Exit
'''

nums = []
while True:
    try:
        option = int(input(MENU))
        if option == 2:
            break
        elif option == 1:
            your_num = int(input("n: "))
            assert your_num not in nums
            assert apply_rune(zlib.adler32, your_num) == h
            nums.append(your_num)
        else:
            exit("bye")
    except:
        exit("bye")

assert apply_rune(zlib.crc32, *nums) == h
assert functools.reduce(lambda a, b: a ^ b, [apply_rune(zlib.crc32, num) for num in nums]) == h
print(open("flag.txt").read())