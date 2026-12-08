# PCS Definitions XML

*Last Updated: 6 June 2011*

The reference section consists of four parts: 

   * Definitions
   * Body Part Key
   * Device Key
   * Device Aggregation Table
   
Since the Body Part Key and the Device Key are merely reverse sorts of the Body
Part and Device Definitions respectively, they are not explicitly represented in
the XML file, as that would be repeating content already provided in the
definition section.

The XML file contains definitions in `<section>` tags, and the device
aggregation table in a `<deviceAggregation>` tag.

The meaning of different axes of classification in a PCS code depend on which
section the code is found in. Definitions of terms must therefore depend on
section, so the top level tag for definitions is the `<section>` tag, with a
`<code="">` attribute to identify what value is found in the first character of a
code to denote the section, and a `<title>` sub-tag to provide the standard name
of the section.

```xml
<section code="0">
    <title>Medical and Surgical</title>
    <axis pos="3">
      <title>Operation</title>
      <terms>
        <title>Alteration</title>
        <definition>Modifying the anatomic structure of a body part without affecting the function of the body part</definition>
        <explanation>Principal purpose is to improve appearance</explanation>
        <includes>Face lift, breast augmentation</includes>
      </terms>
      <terms>
```

Within a section, for each axis of classification with definitions, an `<axis>`
tag introduces the axis. It's `<pos="">` attribute defines its place in the code
structure (a number between 1 & 7) and it's `<title="">` sub-tag gives its standard
name. 

Each defined term then follows within a `<term>` tag. The `<title>` sub-tag of
the term gives its PCS label, which may then be followed by `<definition>`,
`<explanation>` and/or `<includes>` tags. 

The `<definition>` gives the precise PCS definition of the term. The
`<explanation>` provides further elaboration, and `<includes>` gives a common
terminology synonym that the coder may encounter in the medical record. Note
that a term may have more than one `<includes>`.

The `<deviceAggregation>` section serves to identify the relationships between a
specific devices (as used by *insertion* and other operations) and their general
counterparts (as used by *removal* and other operations). 

Each such relationship is specified by an `<aggregate>` tag. The specific
devices in the aggregate are identified by `<device>`, `<operation>` and
`<bodySys>`, which list the specific device name, the operation or operations in
which it may be specified, and the body systems it may be used with,
respectively.

The associated general device is given by the `<parent>` tag, whose `<value="">`
attribute gives the PCS sixth-character value to use and whose text gives the
general device name.

```xml
<deviceAggregation>
    <aggregate>
      <device>Autologous Arterial Tissue</device>
      <operation>All applicable</operation>
      <bodySys>Heart and Great Vessels</bodySys>
      <bodySys>Lower Arteries</bodySys>
      <bodySys>Lower Veins</bodySys>
      <bodySys>Upper Arteries</bodySys>
      <bodySys>Upper Veins</bodySys>
      <parent value="7">Autologous Tissue Substitute</parent>
    </aggregate>
    <aggregate>
      <device>Internal Fixation Device, Rigid Plate</device>
      <operation>Insertion</operation>
      <bodySys>Upper Bones</bodySys>
      <parent value="4">Internal Fixation Device</parent>
    </aggregate>
```
