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

## Tags

A "tab" tag contains the three-character identification of a PCS table.

A "codes" tag starts with the three-character identification of a PCS table and
may contain further restrictions on the codes related to the term.

Documents which do not wish to direct the user any deeper than the table may
display only the first three characters and thereby treat the "codes" tag the
same as a "tab" tag.

The "code" tag refers to a single, complete, valid PCS code.

The "see" tag refers at least to a main term, and possibly (after commas) to
terms at lower levels.

A "use" tag refers to synonyms used in the index, but which are not themselves
main terms.

Not all terms will have one of these references. Terms with or without
references may contain subterms.
