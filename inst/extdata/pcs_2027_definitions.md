# PCS Definitions File

*Last Updated: 6 June 2011*

The Reference section consists of four parts: 

   1. Definitions
   2. Body Part Key
   3. Device Key
   4. Device Aggregation Table
   
Since the **Body Part Key** and the **Device Key** are merely reverse sorts of
the Body Part and Device Definitions respectively, they are not explicitly
represented in the XML file.

The XML file contains definitions in `<section>` tags, and the device
aggregation table in a `<deviceAggregation>` tag.

## Definitions

The meaning of the different *axes of classification* in a PCS code depends on
the Section the code is found in. Therefore, definitions of terms must also
depend on the code's Section.

As such, the top level **tag** for definitions is the `<section>` tag. This tag
has a `<code="_">` **attribute** containing the first character of the code, and
a `<title>` **sub-tag** providing the standard name of the Section.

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

Within a `<section>`, for each *axis of classification* with definitions, an
`<axis>` tag introduces the axis. It's `<pos="_">` attribute defines its place
in the code structure (an integer between 1 & 7), while its `<title>` sub-tag
gives its standard name.

Each defined term then follows within a `<terms>` tag. The `<title>` sub-tag of
the term gives its PCS **label**, which may then be followed by a `<definition>`,
`<explanation>` and/or `<includes>` tag. 

   * `<definition>` gives the precise PCS definition of the term
   * `<explanation>` provides further elaboration
   * `<includes>` gives a common terminology synonym a coder may encounter in the medical record
   
> Note: A term may have more than one `<includes>`.

## Device Aggregation

The `<deviceAggregation>` section serves to identify the relationships between
specific devices (as used by *Insertion* and other Operations) and their general
counterparts (as used by *Removal* and other Operations).

Each such relationship is specified by an `<aggregate>` tag. The specific
devices in the aggregate are identified by `<device>`, `<operation>` and
`<bodySys>` tags, which list the specific device name, the operation(s) in which
it may be specified, and the body systems it may be used with, respectively.

The associated general device is given by the `<parent>` tag, whose
`<value="_">` attribute gives the PCS sixth-character value to use and whose
text gives the general device name.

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
