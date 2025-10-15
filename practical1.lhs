> square :: Num a => a->a
> square x = x*x

Exercise 1

when we first go into factor 0 we go to 
factorFrom 2 0 so then we need to first 
of all computer (q,r) which is 0 `divMod` 
2, here the the q = floor of (0/m) so I'd 
assume 0
q = 0
and r =n-qxm which is the remainder which
is r = 0-0x2 = 0
therefore (q,r) is (0,0)

then as r == 0 it returns
(m,q) which is (2,0)

so it will 
return (2,0)

for factor 1

q = floor(1/2) = 0
r = n-qm = 1-0m = 1
as r = 1 it checks

factorForm 3 1 
and etc it will go on forever?


Exercise 2
I ran my tests
for factor 0 I get (2,0)


for factor 1 I think I'm right too
because I don't get an output from my 
terminal for factor 1

Exercise 3
assume there exists the smallest factor of
n that is between sqrt(n) and n
let this factor be b

that means that b x (n/b) = n

this means that (n/b)>b because b is the
smallest factor
this only holds if n>b^2
which only holds if sqrt(n)>b
which contradicts what we said previously
in our assumption
Hence the smallest factor of n cannot be 
both bigger than sqrt(n) and smaller than
n

the smallest factor cannot be larger than
n simply because n doesn't have factors
that are larger than itself

if n has a factor larger than itself a
this means a*n/a = n
here 0<n/a<1 therefore it isn't an integer
so not a factor
so if n has a factor a that factor must
be smaller than a 

now in the worst case sqrt(n) recursive calls are needed, 
and as m starts at 2 it would be sqrt(n)-2 where O is the worst 
case of recursive calls O(sqrt(n))

I would firstly assume that it does matter because checking r to be
zero first could waste more time because you have to do an extra operation
but the same could be said for n<=m*m as this is checked each time
so I don't think it matter?



Exercise 4
q has to be computed regardless so using q
as a comparison would be more sensible
rather than computing m*m
the condition q<m implements the same
function as n<=m*m as q = floor(n/m)
so either q = n/m when n/m is an integer
or q is less than n/m
so when n<=m*m
it is guaranteed that
n/m<m
q<m
so it is equivalent

Exercise 5
I would expect this version to be twice as efficient
as we are not checking the even numbers that 
aren't 2, e.g. not checking 4,6,8 etc which
makes it twice as fast 

when doing factor2 749368449953
(0.62 secs, 353,261,920 bytes)

when doing factor3 749368449953
(0.33 secs, 176,667,576 bytes)

exercise 7
when doing factor4 749368449953
i got 
(0.24 secs, 138,578,520 bytes)
