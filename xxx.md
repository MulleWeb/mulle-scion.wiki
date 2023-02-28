|     |     |
| --- | --- |
| [![](http://www.mulle-kybernetik.com/images/mulle-logo-white-256x256.png)](http://www.mulle-kybernetik.com) | # MulleScion |

|     |     |     |     |
| --- | --- | --- | --- |
| [Introduction](%21_Introduction.html) | [#!](%23%21.html) | [Environment Variables](Environment_Variables.html) | [Expressions](Expressions.html) |
| [Formatting Options](Formatting_Options.html) | [Global Variables](Global_Variables.html) | [NSMakeRange](NSMakeRange.html) | [[]](%5b%5d.html) |
| [block](block.html) | [define](define.html) | [.](dot.html) | [exists](exists.html) |
| [extends](extends.html) | [filter](filter.html) | [for](for.html) | [if](if.html) |
| [includes](includes.html) | [log](log.html) | [macro](macro.html) | [requires](requires.html) |
| [self](self.html) | [set](set.html) | [verbatim](verbatim.html) | [while](while.html) |
| [\|](%7c.html) |

* * *

## verbatim

#### Example

```
[{% verbatim %}[
This just grabs all data between "{% verbatim %}" and "{% endverbatim %}" and
doesn't interpret it.

{% if egal  %}

]{% endverbatim %}]
Back to business: {{ name }}

```

Can verbatim/endverbatim be used in multi-line statements ? Preferably not.

## Results

> This is the output **MulleScion** generates from the examples above.

#### Example

```
[[
This just grabs all data between "{% verbatim %}" and "{% endverbatim %}" and
doesn't interpret it.

{% if egal  %}

]]
Back to business: VfL Bochum 1848

```

* * *

Powered by MulleScion....

