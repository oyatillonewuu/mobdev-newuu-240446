# Part 1

```
1. Run peek.dart twice. Are the three people the same?
   Remove seed and run it twice more. What changed, and why
   does a seed matter for paging and for tests?

Running twice with seed:

  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Douglas: int
  Ibralina: int
    ایلیا: int
  Preset Seed: lab12
  {seed: lab12, results: 3, page: 1, version: 1.4}
  
  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Douglas: int
  Ibralina: int
  ایلیا: int
  Preset Seed: lab12
  {seed: lab12, results: 3, page: 1, version: 1.4}

Are the people same: yes.

Running without preset seed:

  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Rosalyn: int
  Chiara: int
  Ellie: String
  Preset Seed: null
  {seed: 96211e7a2ab0cbc3, results: 3, page: 1, version: 1.4}
  
  ❯ dart run ../bin/peek.dart
  Running build hooks...
  فاطمه زهرا: int
  Tamira: String
  Elizabeth: String
  Preset Seed: null
  {seed: 84a2e28d477d5fc6, results: 3, page: 1, version: 1.4}

Are the people same: No.

What changed: 
  The seed is auto-set on server-side if we don't fix
  the seed ourselves. So, for each different seed, we get
  different result.

  In paging, this is important because if we don't set
  our seed, we can't get the same result for the same
  page on executing loading more than once.

  For testing, setting constant seed is important
  because testing requires determinism for them to
  be reliable.

2. In people.json , find an object nested two levels 
   deep, a number that is sent as a string, and a value 
   you could use as a unique id for a person.

Object nested two-levels deep: `location`.
Number sent as string: `latitude` & `longitude` in `coordinates`.
Number for unique id: `uuid` under `login`.

3. Request results=20 with nat=us,gb,nl and print the 
   runtimeType of every postcode . Which types do you see?

  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Esat: String, NL
  Jennifer: String, GB
  Mason: String, GB
  Ellie: String, GB
  Kayla: String, GB
  Lucas: int, US
  Marie: String, GB
  Gordon: String, GB
  Connor: String, GB
  Michéle: String, NL
  Billy: String, GB
  Gavin: int, US
  Martha: String, GB
  Elja: String, NL
  Cecil: int, US
  Wesley: String, GB
  Brian: String, NL
  Caleb: int, US
  Jesse: String, GB
  Wilma: int, US
  Preset Seed: lab12
  {seed: lab12, results: 20, page: 1, version: 1.4}

Types: String & int. 

4. Add gender=female to the seeded request. Is the 
   filter respected together with a seed? Record what you saw.

  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Esat: String, NL, male
  Jennifer: String, GB, female
  Mason: String, GB, male
  
  Preset Seed: lab12
  Preset gender: female
  {seed: lab12, results: 3, page: 1, version: 1.4}
  
  lab12/people_book/lib on  main [?] via 🎯 v3.13.5
  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Esat: String, NL, male
  Jennifer: String, GB, female
  Mason: String, GB, male
  
  Preset Seed: lab12
  Preset gender: female
  {seed: lab12, results: 3, page: 1, version: 1.4}

Does seed respect gender filter: it looks like no.
Here is the result for unseeded request with the filter
on:

  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Sofia: String, GB, female
  Annie: int, US, female
  Mex: String, NL, female
  
  Preset Seed: null
  Preset gender: female
  {seed: 7148496ce5a1b827, results: 3, page: 1, version: 1.4}
  
  lab12/people_book/lib on  main [?] via 🎯 v3.13.5
  ❯ dart run ../bin/peek.dart
  Running build hooks...
  Sonia: int, US, female
  Sijtske: String, NL, female
  Deborah: String, GB, female
  
  Preset Seed: null
  Preset gender: female
  {seed: c2798ca770a17749, results: 3, page: 1, version: 1.4}

5. Look at info . There is no total . What does that 
   mean for a Load more button?

   It looks like the server always generates and
   never runs of data. Thus, total is infinite.
   It means load button is always pressable.
```
