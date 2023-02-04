A for statement iterates over an [expression](Expressions), 
which is typically an array,

This is an example of a ``for`` loop over an array.

#### Example 1
```
<b>a</b>
<b>b</b>
<b>c</b>
```

You can write out the data in a more formatted kind of way, thanks to some
built-in special variables that are used during a ``for`` loop.

To the variable that is looping over the array contents an additional dictionary
of the same name with a <b>'#'</b> appended is created. In the example above
that would be **item#** then. This dictionary contains values that are
calculated for each loop step. They are:

Name                | Description
--------------------|----------------------------
`header`            | see below
`footer`            | see below
`division`          | see below
`modulo`            | see below
                    |
`i`                 | the loop count
`previ`             | the loop count - 1
`nexti`             | the loop count + 1
                    |
`isFirst`           | will be set YES, if it's the first loop iteration
`isEven`            | will be set YES, if the loop count is even  (0,2,4 ...)
`isLast`            | will be set YES, if it's the last loop iteration
`evenOdd`           | the contents of the `MulleScionEven` variable if `isEven` is true, otherwise the contents of `MulleScionOdd`


There are a few predefined variables that are used in for loops to allow easier
formatting of common output, like lists with parentheses and commas. Here
**item#** will refer to the iterator dictionary of the for loop.

Name                       | Description
---------------------------|----------------------------
`MulleScionForOpener`	   | The value for item#.header for the first loop iteration
`MulleScionForSeparator`   | The value for item#.footer for all but the last loop iterations
`MulleScionForCloser`      | The value for item#.footer for the last loop iteration

#### Example 2
```
[1/2/3]```

#### Example 3
```

i=0, header=OPEN, footer=SEPA, division=0, modulo=0, isEven=YES, isFirst=YES, isLast=NO, evenOdd=even
i=1, header=, footer=SEPA, division=1, modulo=0, isEven=NO, isFirst=NO, isLast=NO, evenOdd=odd
i=2, header=, footer=CLOS, division=2, modulo=0, isEven=YES, isFirst=NO, isLast=YES, evenOdd=even
```

There are a few other variables, that can be helpful dealing with row coloring
for example:

Name                             | Description
---------------------------------|----------------------------
`MulleScionEven`                 |  The value to be used for **item#.evenOdd** on even loop iterations
`MulleScionOdd`                  |  The value to be used for **item#.evenOdd** on odd loop iterations
`MulleScionForSubdivisionLength` |  Divides the loop into subdivisions, setting the **item#.modulo** and the **item.#subdivision** values.                             If the value is > 1, then **MulleScionForSubdivisionOpener** and **MulleScionForSubdivisionCloser** will be used.
`MulleScionForSubdivisionOpener` | Will be the value of **item.#header** whenever the modulo is 0 (vulgo: the start of a subdivision :) but not on the very first line.
`MulleScionForSubdivisionCloser` | Will be the value of **item.#footer** whenever the modulo is **MulleScionForSubdivisionLength - 1** (vulgo: the end of a subdivision :) but not on the very last line.


#### Example 4
```
-[[1,2]-[3,4]]```

If the array over which to iterate in the `for` loop is empty, you can detect
this by using `elsefor`. Here is a more complex example, that lists the
available NSTimeZones, also using `elsefor` in case none are available.


#### Example 5
```
Sorry, no timezone info available.
```


