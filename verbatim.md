#### Example

```
[{% verbatim %}[
This just grabs all data between "{% verbatim %}" and "{% endverbatim %}" and
doesn't interpret it.

{% if egal  %}

]{% endverbatim %}]
Back to business: {{ name }}
```

Output:

```
[[
This just grabs all data between "{% verbatim %}" and "{% endverbatim %}" and
doesn't interpret it.

{% if egal  %}

]]
Back to business: VfL Bochum 1848
```

Can verbatim/endverbatim be used in multi-line statements ? Preferably not.
