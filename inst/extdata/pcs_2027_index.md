# PCS Index

*Last Updated: 6 June 2011*

The PCS index is a tree of **terms** with references to:

   * Other terms
   * PCS code Tables
   * Codes within a PCS code Table
   * Individual PCS codes
   
The tree begins with up to 26 branches, one for each letter of the alphabet,
identified with `<letter>` tags.

Within each `<letter>`, the the terms are identified as `<mainTerm>` (generally
displayed in bold in the PDF document).

```xml
<ICD10PCS.index>
  <version>2027</version>
  <title>2027 ICD-10-PCS Index</title>
  <letter>
   <title>3</title>
   <mainTerm>
     <title>3f (Aortic) Bioprosthesis valve</title>
     <use>Zooplastic Tissue in Heart and Great Vessels</use>
   </mainTerm>
   <mainTerm>
     <title>3M(tm) V.A.C.(R) Therapy System</title>
     <see>Activities of Daily Living Treatment, Rehabilitation<tab>F08</tab></see>
   </mainTerm>
 </letter>
```
## Subterms

Main terms may have subterms, which in turn may have further subterms. The
current maximum depth is **nine levels**. The terms are generally in alphabetical
order at each level, but there are may be exceptions.

Subterms under the main term or under each other are identified by `<term>`
tags, with a `<level>` attribute.

A `<mainTerm>` or a `<term>` will contain a `<title>` representing the term
text. It may then refer to other information in the document.

```xml
<mainTerm>
      <title>Assistance</title>
      <term level="1">
        <title>Cardiac</title>
        <term level="2">
          <title>Continuous</title>
          <term level="3">
            <title>Output</title>
            <term level="4">
              <title>Balloon Pump</title>
              <code>5A02210</code>
            </term>
            <term level="4">
              <title>Blood Flow Modulator</title>
              <code>5A0221E</code>
            </term>
            <term level="4">
              <title>Impeller Pump</title>
              <code>5A0221D</code>
            </term>
            <term level="4">
              <title>Other Pump</title>
              <code>5A02216</code>
            </term>
            <term level="4">
              <title>Pulsatile Compression</title>
              <code>5A02215</code>
            </term>
          </term>
        </term>
```

## Tags

### Tab

A `<tab>` tag contains the three-character identification of a PCS table.

```xml
<mainTerm>
  <title>Associating liver partition and portal vein ligation (ALPPS)</title>
   <term level="1">
    <see>Division, Hepatobiliary System and Pancreas<tab>0F8</tab></see>
   </term>
   <term level="1">
    <see>Resection, Hepatobiliary System and Pancreas<tab>0FT</tab></see>
   </term>
</mainTerm>
```
### Codes

A `<codes>` tag starts with the three-character identification of a PCS table and
may contain further restrictions on the codes related to the term.

```xml
<mainTerm>
  <title>Atmospheric Control</title>
  <codes>6A0Z</codes>
</mainTerm>
```

Documents which do not wish to direct the user any deeper than the table may
display only the first three characters and thereby treat the `<codes>` tag the
same as a `<tab>` tag.

```xml
<term level="2">
  <title>Upper</title>
  <codes>DW1KBB</codes>
</term>
```
### Code

The `<code>` tag refers to a single, complete, valid PCS code.

```xml
<mainTerm>
  <title>ASTar(R)</title>
  <code>XXE5X2A</code>
</mainTerm>
```
### See

The `<see>` tag refers at least to a main term, and possibly (after commas) to
terms at lower levels.

```xml
<mainTerm>
  <title>Atezolizumab Antineoplastic</title>
  <see>Introduction of substance in or on, Physiological Systems and Anatomical Regions<tab>3E0</tab></see>
</mainTerm>
```
### Use

A `<use>` tag refers to synonyms used in the index, but which are not themselves
main terms.

```xml
<mainTerm>
  <title>Assurant (Cobalt) stent</title>
  <use>Intraluminal Device</use>
</mainTerm>
```

Not all terms will have one of these references. Terms with or without
references may contain subterms.
