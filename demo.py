"""Simple prime numbers demo."""


def is_prime(n):
    """Return True if n is a prime number, otherwise False."""
    if n < 2:
        return False
    if n < 4:
        return True
    if n % 2 == 0:
        return False
    i = 3
    while i * i <= n:
        if n % i == 0:
            return False
        i += 2
    return True


def primes_upto(n):
    """Return a list of all prime numbers less than or equal to n."""
    return [x for x in range(2, n + 1) if is_prime(x)]


def main():
    """Print the first 10 prime numbers."""
    primes = primes_upto(30)[:10]
    print("First 10 primes:", primes)


if __name__ == "__main__":
    main()