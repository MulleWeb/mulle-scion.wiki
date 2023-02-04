A ``macro`` is a little bit like a ``block``, but it can't be overridden. On the
positive side you can give a macro parameters. Blocks are evaluated much later
than macros.

A macro is a compile time construct like a ``define``. **MulleScion** deviates
again from TWIG in that there is no *imports* facility.


#### Example 1
```
```

#### Example 2
```
This value (
    "0 (value)",
    "1 (value)"
) is from the properties file
```

#### Example 3
```
<table border="1" cellpadding="10">
   <tr><td >VfL</td></tr>
   <tr><td >Bochum</td></tr>
   <tr><td >1848</td></tr>
</table>

```

#### Example 4
```
And (
    "0 (value)",
    "1 (value)"
) should now be as before the macro expansion
```

It can be helpful to understand the technical background, how MulleScion does
macros. The parser creates objects for commands and expressions. A macro is
such a chain, that gets copy/pasted into the current parse situation whenever
a macro is called. The parameters are then used to replace identifier values.

Can macro/endmacro be used in multi-line statements ? Preferably not.
