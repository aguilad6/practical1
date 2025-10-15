Practical 1: Factoring Numbers

Here is a simple method for finding the smallest prime factor of a positive
integer:



> factorFrom :: Integer -> Integer -> (Integer, Integer)
> factorFrom m n | r == 0    = (m,q)
>                | otherwise = factorFrom (m+1) n
>    where (q,r) = n `divMod` m
> factor :: Integer -> (Integer, Integer)
> factor n = factorFrom 2 n

Exercise3

> factorFrom1 :: Integer -> Integer -> (Integer, Integer)
> factorFrom1 m n | n<= m*m   = (n,1)
>                 | r == 0    = (m,q)
>                 | otherwise = factorFrom1 (m+1) n
>      where (q,r) = n `divMod` m
> factor1 :: Integer -> (Integer, Integer)
> factor1 n = factorFrom1 2 n


Exercise4

> factor2 :: Integer -> (Integer, Integer)
> factor2 n = factorFrom2 2 n
> factorFrom2 :: Integer -> Integer -> (Integer,Integer)
> factorFrom2 m n | q <m      = (n,1)
>                 | r == 0    = (m,q)
>                 | otherwise = factorFrom2 (m+1) n
>      where (q,r) = n `divMod` m


Exercise5

> factorFrom3 :: Integer -> Integer -> (Integer,Integer)
> factorFrom3 m n | q <m      = (n,1)
>                 | r == 0    = (m,q)
>                 | otherwise = factorFrom3 (m+2) n
>      where (q,r) = n `divMod` m
> factor3 :: Integer -> (Integer, Integer)
> factor3 n | r == 0 = (2,q)
>           | otherwise = factorFrom3 3 n
>      where (q,r) = n `divMod` 2

Exercise7 

> factorFrom4 :: Integer -> Integer -> Integer -> (Integer,Integer)
> factorFrom4 m n s| q <m      = (n,1)
>                  | r == 0    = (m,q)
>                  | otherwise = factorFrom4 (m+s) n (6-s)
>      where (q,r) = n `divMod` m
> factor4 :: Integer -> (Integer, Integer)
> factor4 n | mod n 2 == 0 = (2,div n 2)
>           | mod n 3 == 0 = (3,div n 3)
>           | otherwise = factorFrom4 5 n 2
>      






for example

*Main> factor 7654321
(19,402859)

because 

*Main> 19 * 402859
7654321

Repeatedly extracting the smallest factor will return a list
of prime factors:

> factors :: Integer -> [Integer]
> factors n = factorsFrom 2 n

> factorsFrom :: Integer -> Integer -> [Integer]
> factorsFrom m n | n == 1    = []
>                 | otherwise = p:factorsFrom p q
>    where (p,q) = factorFrom m n

for example

*Main> factor 123456789
(3,41152263)
*Main> factors 123456789
[3,3,3607,3803]


