# PCS Tables File

*Last updated: 5 June 2011*

## Axes of Classification

The seven characters of a PCS code (called **Axes of Classification** in the PCS
literature) have a consistent meaning, depending on the first character (called
the Section).

There will be a PCS table for each different combination of the first three
characters, and each PCS table will be included in a `<pcsTable>` tag.

The XML root section, after the `<version>` and `<title>` tags, will just
consist of `<pcsTable>` sections.

```xml
<ICD10PCS.tabular>
  <version>2027</version>
  <title>2027 ICD-10-PCS Tables</title>
  <pcsTable>
```

A PCS table will display the three values for the first three axes at the top,
as they are by definition the same for all the codes represented by the table.

In XML, these will be represented by `<axis>` tags, with `<pos="_">` attributes
`1`, `2` and `3`:

```xml
  <pcsTable> 
    <axis pos="1" values="1">
      <title>Section</title>
      <label code="0">Medical and Surgical</label>
    </axis>
    <axis pos="2" values="1">
      <title>Body System</title>
      <label code="0">Central Nervous System and Cranial Nerves</label>
    </axis>
    <axis pos="3" values="1">
      <title>Operation</title>
      <label code="1">Bypass</label>
      <definition>Altering the route of passage of the contents of a tubular body part</definition>
    </axis>
```

Each `<axis>` contains a `<title>` with the meaning of the axis in the
section and a `<label>` which gives the PCS value in its `<code="_">` attribute
and the standard description of the value between the `<label>` brackets.

> The 3rd axis, **Operation**, has a `<definition>` tag with the formal PCS
definition of the value shown in its label.

## Rows

After the 3 `<axis>` tags that define the table, there will be one or more lists
of combinations of the other four axes that comprise valid PCS codes. Each such
list is enclosed in a `<pcsRow>` tag:

```xml
 <pcsRow codes="99">
      <axis pos="4" values="1">
        <title>Body Part</title>
        <label code="6">Cerebral Ventricle</label>
      </axis>
      <axis pos="5" values="3">
        <title>Approach</title>
        <label code="0">Open</label>
        <label code="3">Percutaneous</label>
        <label code="4">Percutaneous Endoscopic</label>
      </axis>
      <axis pos="6" values="3">
        <title>Device</title>
        <label code="7">Autologous Tissue Substitute</label>
        <label code="J">Synthetic Substitute</label>
        <label code="K">Nonautologous Tissue Substitute</label>
      </axis>
      <axis pos="7" values="11">
        <title>Qualifier</title>
        <label code="0">Nasopharynx</label>
        <label code="1">Mastoid Sinus</label>
        <label code="2">Atrium</label>
        <label code="3">Blood Vessel</label>
        <label code="4">Pleural Cavity</label>
        <label code="5">Intestine</label>
        <label code="6">Peritoneal Cavity</label>
        <label code="7">Urinary Tract</label>
        <label code="8">Bone Marrow</label>
        <label code="A">Subgaleal Space</label>
        <label code="B">Cerebral Cisterns</label>
      </axis>
    </pcsRow>
```

Each `<pcsRow>` entry will have four `<axis>` tags, with `<pos="_">` `4`, `5`,
`6` and `7` respectively.

Each `<axis>` will have a title, which corresponds to the column headings in the
PDF (**Body Part**, **Approach**, **Device** and **Qualifier** for Section "0").

Each `<axis>` will have one or more `<label>` tags, giving the PCS value in the
its `<code="_">` attribute and the standard description of the PCS value in its
text portion.

All combination of labels, one for each axis, in a `<pcsRow>` section, are valid
PCS codes.
