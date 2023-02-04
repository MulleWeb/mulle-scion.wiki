``if`` <expr> 
  ...
``else`` 
   ...
``endif`` 

is  your standard conditional statement.

The [expression](Expressions.scion) `expr` is evaluated and
if the return value is YES or non-zero or non-nil, the code block after 
the ``if`` statement is executed until either an ``else`` or ``endif`` 
is found. 
If the return value is NO or zero or nil, the code block after ``else`` (if
any) until ``endif is executed. Normal execution resumes after ``endif``.

#### Example 1

```
t
```

The boolean operations are limited to ``not`` ``and`` ``or``. Read from left to
right as there is no precedence. If you need precedence use parentheses.

#### Example 2

```
f
```

#### Example 3

```
f
```

#### Example 4

```
yes/no
```
