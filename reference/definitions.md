# PCS Code Addenda

PCS Code Addenda

## Usage

``` r
definitions(section = NULL, pos = NULL, code = NULL, label = NULL)

includes(section = NULL, pos = NULL, code = NULL, label = NULL)

explanations(section = NULL, pos = NULL, code = NULL, label = NULL)
```

## Arguments

- section:

  `<chr>` PCS section

- pos:

  `<int>` PCS axis

- code:

  `<chr>` PCS axis

- label:

  `<chr>` PCS term

## Value

a [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
containing the results

## Examples

``` r
definitions(label = "drain")
#> # A data frame: 218 × 8
#>     entry section   pos title          label                   field value code 
#>   * <int> <chr>   <int> <chr>          <chr>                   <chr> <chr> <chr>
#>   1   493 0           5 Approach       External                Defi… Proc… X    
#>   2   494 0           5 Approach       Open                    Defi… Cutt… 0    
#>   3   495 0           5 Approach       Percutaneous            Defi… Entr… 3    
#>   4   496 0           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>   5   497 0           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>   6   498 0           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>   7   499 0           5 Approach       Via Natural or Artific… Defi… Entr… F    
#>   8   659 1           5 Approach       External                Defi… Proc… X    
#>   9   660 1           5 Approach       Open                    Defi… Cutt… 0    
#>  10   661 1           5 Approach       Percutaneous            Defi… Entr… 3    
#>  11   662 1           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  12   663 1           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  13   664 1           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  14   672 2           5 Approach       External                Defi… Proc… X    
#>  15   676 3           5 Approach       External                Defi… Proc… X    
#>  16   677 3           5 Approach       Open                    Defi… Cutt… 0    
#>  17   678 3           5 Approach       Percutaneous            Defi… Entr… 3    
#>  18   679 3           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  19   680 3           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  20   681 3           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  21   704 4           5 Approach       External                Defi… Proc… X    
#>  22   705 4           5 Approach       Open                    Defi… Cutt… 0    
#>  23   706 4           5 Approach       Percutaneous            Defi… Entr… 3    
#>  24   707 4           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  25   708 4           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  26   709 4           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  27   725 7           5 Approach       External                Defi… Proc… X    
#>  28   727 8           5 Approach       External                Defi… Proc… X    
#>  29   728 8           5 Approach       Percutaneous            Defi… Entr… 3    
#>  30   729 8           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  31   730 8           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  32   731 8           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  33   733 9           5 Approach       External                Defi… Proc… X    
#>  34   761 F           5 Type Qualifier Acoustic Reflex Decay   Defi… Meas… J    
#>  35   761 F           5 Type Qualifier Acoustic Reflex Decay   Incl… Incl… J    
#>  36   762 F           5 Type Qualifier Acoustic Reflex Patter… Defi… Defi… G    
#>  37   763 F           5 Type Qualifier Acoustic Reflex Thresh… Defi… Dete… H    
#>  38   764 F           5 Type Qualifier Aerobic Capacity and E… Defi… Meas… 7    
#>  39   765 F           5 Type Qualifier Alternate Binaural or … Defi… Dete… 7    
#>  40   765 F           5 Type Qualifier Alternate Binaural or … Incl… Soun… 7    
#>  41   766 F           5 Type Qualifier Anthropometric Charact… Defi… Meas… 8    
#>  42   767 F           5 Type Qualifier Aphasia (Assessment)    Defi… Meas… NA   
#>  43   768 F           5 Type Qualifier Aphasia (Treatment)     Defi… Appl… NA   
#>  44   769 F           5 Type Qualifier Articulation/Phonology… Defi… Meas… NA   
#>  45   770 F           5 Type Qualifier Articulation/Phonology… Defi… Appl… NA   
#>  46   771 F           5 Type Qualifier Assistive Listening De… Defi… Assi… 5    
#>  47   772 F           5 Type Qualifier Assistive Listening Sy… Defi… Meas… 4    
#>  48   773 F           5 Type Qualifier Assistive, Adaptive, S… Expl… Devi… 9    
#>  49   774 F           5 Type Qualifier Auditory Evoked Potent… Defi… Meas… L    
#>  50   775 F           5 Type Qualifier Auditory Processing (A… Defi… Eval… NA   
#>  51   776 F           5 Type Qualifier Auditory Processing (T… Defi… Appl… NA   
#>  52   777 F           5 Type Qualifier Augmentative/Alternati… Defi… Dete… NA   
#>  53   777 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  54   778 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  55   779 F           5 Type Qualifier Aural Rehabilitation    Defi… Appl… 5    
#>  56   780 F           5 Type Qualifier Aural Rehabilitation S… Defi… Meas… P    
#>  57   781 F           5 Type Qualifier Bathing/Showering       Incl… Incl… 0    
#>  58   782 F           5 Type Qualifier Bathing/Showering Tech… Defi… Acti… 0    
#>  59   783 F           5 Type Qualifier Bed Mobility (Assessme… Defi… Tran… NA   
#>  60   784 F           5 Type Qualifier Bed Mobility (Treatmen… Defi… Exer… NA   
#>  61   785 F           5 Type Qualifier Bedside Swallowing and… Incl… Beds… H    
#>  62   786 F           5 Type Qualifier Bekesy Audiometry       Defi… Uses… 3    
#>  63   787 F           5 Type Qualifier Binaural Electroacoust… Defi… Dete… 6    
#>  64   788 F           5 Type Qualifier Binaural Hearing Aid (… Defi… Meas… NA   
#>  65   788 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Meas… NA   
#>  66   789 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Assi… NA   
#>  67   790 F           5 Type Qualifier Bithermal, Binaural Ca… Defi… Meas… 0    
#>  68   791 F           5 Type Qualifier Bithermal, Monaural Ca… Defi… Meas… 1    
#>  69   792 F           5 Type Qualifier Brief Tone Stimuli      Defi… Meas… R    
#>  70   793 F           5 Type Qualifier Cerumen Management      Defi… Incl… 3    
#>  71   794 F           5 Type Qualifier Cochlear Implant        Defi… Meas… 0    
#>  72   795 F           5 Type Qualifier Cochlear Implant Rehab… Defi… Appl… 0    
#>  73   796 F           5 Type Qualifier Communicative/Cognitiv… Defi… Meas… NA   
#>  74   796 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  75   797 F           5 Type Qualifier Communicative/Cognitiv… Defi… Acti… NA   
#>  76   797 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  77   798 F           5 Type Qualifier Computerized Dynamic P… Defi… Meas… 6    
#>  78   799 F           5 Type Qualifier Conditioned Play Audio… Defi… Beha… 4    
#>  79   799 F           5 Type Qualifier Conditioned Play Audio… Expl… Obta… 4    
#>  80   800 F           5 Type Qualifier Coordination/Dexterity… Defi… Meas… NA   
#>  81   800 F           5 Type Qualifier Coordination/Dexterity… Expl… Dext… NA   
#>  82   801 F           5 Type Qualifier Coordination/Dexterity… Defi… Exer… NA   
#>  83   802 F           5 Type Qualifier Cranial Nerve Integrity Defi… Meas… 9    
#>  84   803 F           5 Type Qualifier Dichotic Stimuli        Defi… Meas… T    
#>  85   804 F           5 Type Qualifier Distorted Speech        Defi… Meas… S    
#>  86   805 F           5 Type Qualifier Dix-Hallpike Dynamic    Defi… Meas… 5    
#>  87   806 F           5 Type Qualifier Dressing                Incl… Incl… 1    
#>  88   807 F           5 Type Qualifier Dressing Techniques     Defi… Acti… 1    
#>  89   808 F           5 Type Qualifier Dynamic Orthosis        Incl… Incl… 6    
#>  90   809 F           5 Type Qualifier Ear Canal Probe Microp… Defi… Real… 1    
#>  91   810 F           5 Type Qualifier Ear Protector Attentua… Defi… Meas… 7    
#>  92   811 F           5 Type Qualifier Electrocochleography    Defi… Meas… K    
#>  93   812 F           5 Type Qualifier Environmental, Home an… Defi… Meas… B    
#>  94   813 F           5 Type Qualifier Ergonomics and Body Me… Defi… Ergo… C    
#>  95   814 F           5 Type Qualifier Eustachian Tube Functi… Defi… Meas… F    
#>  96   815 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… N    
#>  97   816 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… M    
#>  98   817 F           5 Type Qualifier Facial Nerve Function   Defi… Meas… 7    
#>  99   818 F           5 Type Qualifier Feeding/Eating (Assess… Incl… Incl… NA   
#> 100   819 F           5 Type Qualifier Feeding/Eating (Treatm… Defi… Exer… NA   
#> 101   820 F           5 Type Qualifier Filtered Speech         Defi… Uses… 0    
#> 102   821 F           5 Type Qualifier Fluency (Assessment)    Defi… Meas… NA   
#> 103   822 F           5 Type Qualifier Fluency (Treatment)     Defi… Appl… NA   
#> 104   823 F           5 Type Qualifier Gait and/or Balance     Defi… Meas… D    
#> 105   824 F           5 Type Qualifier Gait Training/Function… Defi… Exer… 9    
#> 106   825 F           5 Type Qualifier Grooming/Personal Hygi… Incl… Incl… NA   
#> 107   826 F           5 Type Qualifier Grooming/Personal Hygi… Defi… Acti… NA   
#> 108   827 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 0    
#> 109   827 F           5 Type Qualifier Hearing and Related Di… Incl… Incl… 0    
#> 110   828 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 1    
#> 111   829 F           5 Type Qualifier Hearing Screening       Defi… Pass… 0    
#> 112   830 F           5 Type Qualifier Home Management (Asses… Defi… Obta… NA   
#> 113   830 F           5 Type Qualifier Home Management (Asses… Incl… Incl… NA   
#> 114   831 F           5 Type Qualifier Home Management (Treat… Defi… Acti… NA   
#> 115   831 F           5 Type Qualifier Home Management (Treat… Incl… Incl… NA   
#> 116   832 F           5 Type Qualifier Instrumental Swallowin… Defi… Meas… J    
#> 117   832 F           5 Type Qualifier Instrumental Swallowin… Expl… Meth… J    
#> 118   833 F           5 Type Qualifier Integumentary Integrity Incl… Incl… 1    
#> 119   834 F           5 Type Qualifier Manual Therapy Techniq… Defi… Tech… 7    
#> 120   834 F           5 Type Qualifier Manual Therapy Techniq… Incl… Incl… 7    
#> 121   835 F           5 Type Qualifier Masking Patterns        Defi… Meas… W    
#> 122   836 F           5 Type Qualifier Monaural Electroacoust… Defi… Dete… 8    
#> 123   837 F           5 Type Qualifier Monaural Hearing Aid (… Defi… Meas… NA   
#> 124   837 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Meas… NA   
#> 125   838 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Assi… NA   
#> 126   839 F           5 Type Qualifier Motor Function (Assess… Defi… Meas… NA   
#> 127   839 F           5 Type Qualifier Motor Function (Assess… Incl… Incl… NA   
#> 128   840 F           5 Type Qualifier Motor Function (Treatm… Defi… Exer… NA   
#> 129   841 F           5 Type Qualifier Motor Speech (Assessme… Defi… Meas… NA   
#> 130   842 F           5 Type Qualifier Motor Speech (Treatmen… Defi… Appl… NA   
#> 131   843 F           5 Type Qualifier Muscle Performance (As… Defi… Meas… NA   
#> 132   843 F           5 Type Qualifier Muscle Performance (As… Expl… Musc… NA   
#> 133   844 F           5 Type Qualifier Muscle Performance (Tr… Defi… Exer… NA   
#> 134   844 F           5 Type Qualifier Muscle Performance (Tr… Expl… Musc… NA   
#> 135   845 F           5 Type Qualifier Neuromotor Development  Defi… Meas… D    
#> 136   846 F           5 Type Qualifier Non-invasive Instrumen… Defi… Inst… N    
#> 137   847 F           5 Type Qualifier Nonspoken Language (As… Defi… Meas… NA   
#> 138   848 F           5 Type Qualifier Nonspoken Language (Tr… Defi… Appl… NA   
#> 139   849 F           5 Type Qualifier Oral Peripheral Mechan… Defi… Stru… P    
#> 140   850 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Meas… NA   
#> 141   851 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Appl… NA   
#> 142   852 F           5 Type Qualifier Oscillating Tracking    Defi… Meas… 3    
#> 143   853 F           5 Type Qualifier Other Therapy Techniqu… Defi… Tech… Y    
#> 144   854 F           5 Type Qualifier Pain                    Defi… Meas… F    
#> 145   854 F           5 Type Qualifier Pain                    Incl… Incl… F    
#> 146   855 F           5 Type Qualifier Perceptual Processing … Defi… Meas… NA   
#> 147   856 F           5 Type Qualifier Perceptual Processing … Defi… Exer… NA   
#> 148   856 F           5 Type Qualifier Perceptual Processing … Expl… Incl… NA   
#> 149   856 F           5 Type Qualifier Perceptual Processing … Incl… Incl… NA   
#> 150   857 F           5 Type Qualifier Performance Intensity … Defi… Meas… Q    
#> 151   858 F           5 Type Qualifier Postural Control        Defi… Exer… 3    
#> 152   859 F           5 Type Qualifier Prosthesis              Defi… Arti… 8    
#> 153   859 F           5 Type Qualifier Prosthesis              Incl… Limb… 8    
#> 154   860 F           5 Type Qualifier Psychosocial Skills (A… Defi… The … NA   
#> 155   860 F           5 Type Qualifier Psychosocial Skills (A… Incl… Incl… NA   
#> 156   861 F           5 Type Qualifier Psychosocial Skills (T… Defi… The … NA   
#> 157   861 F           5 Type Qualifier Psychosocial Skills (T… Incl… Incl… NA   
#> 158   862 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 1    
#> 159   863 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 2    
#> 160   864 F           5 Type Qualifier Pure Tone Stenger       Defi… Meas… C    
#> 161   865 F           5 Type Qualifier Range of Motion and Jo… Defi… Meas… 5    
#> 162   865 F           5 Type Qualifier Range of Motion and Jo… Expl… Rang… 5    
#> 163   866 F           5 Type Qualifier Range of Motion and Jo… Defi… Exer… 0    
#> 164   867 F           5 Type Qualifier Receptive/Expressive L… Defi… Meas… NA   
#> 165   868 F           5 Type Qualifier Receptive/Expressive L… Defi… Appl… NA   
#> 166   869 F           5 Type Qualifier Reflex Integrity        Defi… Meas… G    
#> 167   870 F           5 Type Qualifier Select Picture Audiome… Defi… Esta… 5    
#> 168   871 F           5 Type Qualifier Sensorineural Acuity L… Defi… Meas… 4    
#> 169   872 F           5 Type Qualifier Sensory Aids            Defi… Dete… 5    
#> 170   873 F           5 Type Qualifier Sensory Awareness/Proc… Incl… Incl… 6    
#> 171   874 F           5 Type Qualifier Short Increment Sensit… Defi… Meas… 9    
#> 172   875 F           5 Type Qualifier Sinusoidal Vertical Ax… Defi… Meas… 4    
#> 173   876 F           5 Type Qualifier Somatosensory Evoked P… Defi… Meas… 9    
#> 174   877 F           5 Type Qualifier Speech and/or Language… Defi… Iden… 6    
#> 175   878 F           5 Type Qualifier Speech Threshold        Defi… Meas… 1    
#> 176   879 F           5 Type Qualifier Speech-Language Pathol… Defi… Prov… 1    
#> 177   880 F           5 Type Qualifier Speech-Language Pathol… Defi… Appl… 2    
#> 178   881 F           5 Type Qualifier Speech/Word Recognition Defi… Meas… 2    
#> 179   882 F           5 Type Qualifier Staggered Spondaic Word Defi… Meas… 3    
#> 180   883 F           5 Type Qualifier Static Orthosis         Incl… Incl… 7    
#> 181   884 F           5 Type Qualifier Stenger                 Defi… Meas… B    
#> 182   885 F           5 Type Qualifier Swallowing Dysfunction  Defi… Acti… D    
#> 183   885 F           5 Type Qualifier Swallowing Dysfunction  Incl… Incl… D    
#> 184   886 F           5 Type Qualifier Synthetic Sentence Ide… Defi… Meas… 5    
#> 185   887 F           5 Type Qualifier Temporal Ordering of S… Defi… Meas… V    
#> 186   888 F           5 Type Qualifier Therapeutic Exercise    Defi… Exer… 6    
#> 187   888 F           5 Type Qualifier Therapeutic Exercise    Incl… Incl… 6    
#> 188   889 F           5 Type Qualifier Tinnitus Masker (Asses… Defi… Dete… NA   
#> 189   890 F           5 Type Qualifier Tinnitus Masker (Treat… Expl… Used… NA   
#> 190   891 F           5 Type Qualifier Tone Decay              Defi… Meas… 8    
#> 191   892 F           5 Type Qualifier Transfer                Defi… Tran… C    
#> 192   893 F           5 Type Qualifier Transfer Training       Defi… Exer… 8    
#> 193   894 F           5 Type Qualifier Tympanometry            Defi… Meas… D    
#> 194   895 F           5 Type Qualifier Unithermal Binaural Sc… Defi… Meas… 2    
#> 195   896 F           5 Type Qualifier Ventilation, Respirati… Defi… Meas… G    
#> 196   896 F           5 Type Qualifier Ventilation, Respirati… Incl… Incl… G    
#> 197   897 F           5 Type Qualifier Vestibular              Defi… Appl… 0    
#> 198   898 F           5 Type Qualifier Visual Motor Integrati… Defi… Coor… NA   
#> 199   899 F           5 Type Qualifier Visual Motor Integrati… Defi… Exer… NA   
#> 200   900 F           5 Type Qualifier Visual Reinforcement A… Defi… Beha… 6    
#> 201   900 F           5 Type Qualifier Visual Reinforcement A… Incl… Incl… 6    
#> 202   901 F           5 Type Qualifier Vocational Activities … Defi… Meas… NA   
#> 203   901 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 204   902 F           5 Type Qualifier Vocational Activities … Defi… Acti… NA   
#> 205   902 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 206   903 F           5 Type Qualifier Voice (Assessment)      Defi… Meas… NA   
#> 207   904 F           5 Type Qualifier Voice (Treatment)       Defi… Appl… NA   
#> 208   905 F           5 Type Qualifier Voice Prosthetic (Asse… Defi… Dete… NA   
#> 209   906 F           5 Type Qualifier Voice Prosthetic (Trea… Incl… Incl… NA   
#> 210   907 F           5 Type Qualifier Wheelchair Mobility (A… Defi… Meas… NA   
#> 211   908 F           5 Type Qualifier Wheelchair Mobility (T… Defi… Mana… NA   
#> 212   909 F           5 Type Qualifier Wound Management        Incl… Incl… 5    
#> 213   963 X           5 Approach       External                Defi… Proc… X    
#> 214   964 X           5 Approach       Open                    Defi… Cutt… 0    
#> 215   965 X           5 Approach       Percutaneous            Defi… Entr… 3    
#> 216   966 X           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#> 217   967 X           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#> 218   968 X           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#> # A data frame: 2 × 6
#>   section   pos code  title     label    definition                             
#>   <chr>   <int> <chr> <chr>     <chr>    <chr>                                  
#> 1 0           3 9     Operation Drainage Taking or letting out fluids and/or ga…
#> 2 1           3 9     Operation Drainage Taking or letting out fluids and/or ga…
includes(label = "drain")
#> # A data frame: 218 × 8
#>     entry section   pos title          label                   field value code 
#>   * <int> <chr>   <int> <chr>          <chr>                   <chr> <chr> <chr>
#>   1   493 0           5 Approach       External                Defi… Proc… X    
#>   2   494 0           5 Approach       Open                    Defi… Cutt… 0    
#>   3   495 0           5 Approach       Percutaneous            Defi… Entr… 3    
#>   4   496 0           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>   5   497 0           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>   6   498 0           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>   7   499 0           5 Approach       Via Natural or Artific… Defi… Entr… F    
#>   8   659 1           5 Approach       External                Defi… Proc… X    
#>   9   660 1           5 Approach       Open                    Defi… Cutt… 0    
#>  10   661 1           5 Approach       Percutaneous            Defi… Entr… 3    
#>  11   662 1           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  12   663 1           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  13   664 1           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  14   672 2           5 Approach       External                Defi… Proc… X    
#>  15   676 3           5 Approach       External                Defi… Proc… X    
#>  16   677 3           5 Approach       Open                    Defi… Cutt… 0    
#>  17   678 3           5 Approach       Percutaneous            Defi… Entr… 3    
#>  18   679 3           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  19   680 3           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  20   681 3           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  21   704 4           5 Approach       External                Defi… Proc… X    
#>  22   705 4           5 Approach       Open                    Defi… Cutt… 0    
#>  23   706 4           5 Approach       Percutaneous            Defi… Entr… 3    
#>  24   707 4           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  25   708 4           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  26   709 4           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  27   725 7           5 Approach       External                Defi… Proc… X    
#>  28   727 8           5 Approach       External                Defi… Proc… X    
#>  29   728 8           5 Approach       Percutaneous            Defi… Entr… 3    
#>  30   729 8           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  31   730 8           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  32   731 8           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  33   733 9           5 Approach       External                Defi… Proc… X    
#>  34   761 F           5 Type Qualifier Acoustic Reflex Decay   Defi… Meas… J    
#>  35   761 F           5 Type Qualifier Acoustic Reflex Decay   Incl… Incl… J    
#>  36   762 F           5 Type Qualifier Acoustic Reflex Patter… Defi… Defi… G    
#>  37   763 F           5 Type Qualifier Acoustic Reflex Thresh… Defi… Dete… H    
#>  38   764 F           5 Type Qualifier Aerobic Capacity and E… Defi… Meas… 7    
#>  39   765 F           5 Type Qualifier Alternate Binaural or … Defi… Dete… 7    
#>  40   765 F           5 Type Qualifier Alternate Binaural or … Incl… Soun… 7    
#>  41   766 F           5 Type Qualifier Anthropometric Charact… Defi… Meas… 8    
#>  42   767 F           5 Type Qualifier Aphasia (Assessment)    Defi… Meas… NA   
#>  43   768 F           5 Type Qualifier Aphasia (Treatment)     Defi… Appl… NA   
#>  44   769 F           5 Type Qualifier Articulation/Phonology… Defi… Meas… NA   
#>  45   770 F           5 Type Qualifier Articulation/Phonology… Defi… Appl… NA   
#>  46   771 F           5 Type Qualifier Assistive Listening De… Defi… Assi… 5    
#>  47   772 F           5 Type Qualifier Assistive Listening Sy… Defi… Meas… 4    
#>  48   773 F           5 Type Qualifier Assistive, Adaptive, S… Expl… Devi… 9    
#>  49   774 F           5 Type Qualifier Auditory Evoked Potent… Defi… Meas… L    
#>  50   775 F           5 Type Qualifier Auditory Processing (A… Defi… Eval… NA   
#>  51   776 F           5 Type Qualifier Auditory Processing (T… Defi… Appl… NA   
#>  52   777 F           5 Type Qualifier Augmentative/Alternati… Defi… Dete… NA   
#>  53   777 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  54   778 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  55   779 F           5 Type Qualifier Aural Rehabilitation    Defi… Appl… 5    
#>  56   780 F           5 Type Qualifier Aural Rehabilitation S… Defi… Meas… P    
#>  57   781 F           5 Type Qualifier Bathing/Showering       Incl… Incl… 0    
#>  58   782 F           5 Type Qualifier Bathing/Showering Tech… Defi… Acti… 0    
#>  59   783 F           5 Type Qualifier Bed Mobility (Assessme… Defi… Tran… NA   
#>  60   784 F           5 Type Qualifier Bed Mobility (Treatmen… Defi… Exer… NA   
#>  61   785 F           5 Type Qualifier Bedside Swallowing and… Incl… Beds… H    
#>  62   786 F           5 Type Qualifier Bekesy Audiometry       Defi… Uses… 3    
#>  63   787 F           5 Type Qualifier Binaural Electroacoust… Defi… Dete… 6    
#>  64   788 F           5 Type Qualifier Binaural Hearing Aid (… Defi… Meas… NA   
#>  65   788 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Meas… NA   
#>  66   789 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Assi… NA   
#>  67   790 F           5 Type Qualifier Bithermal, Binaural Ca… Defi… Meas… 0    
#>  68   791 F           5 Type Qualifier Bithermal, Monaural Ca… Defi… Meas… 1    
#>  69   792 F           5 Type Qualifier Brief Tone Stimuli      Defi… Meas… R    
#>  70   793 F           5 Type Qualifier Cerumen Management      Defi… Incl… 3    
#>  71   794 F           5 Type Qualifier Cochlear Implant        Defi… Meas… 0    
#>  72   795 F           5 Type Qualifier Cochlear Implant Rehab… Defi… Appl… 0    
#>  73   796 F           5 Type Qualifier Communicative/Cognitiv… Defi… Meas… NA   
#>  74   796 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  75   797 F           5 Type Qualifier Communicative/Cognitiv… Defi… Acti… NA   
#>  76   797 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  77   798 F           5 Type Qualifier Computerized Dynamic P… Defi… Meas… 6    
#>  78   799 F           5 Type Qualifier Conditioned Play Audio… Defi… Beha… 4    
#>  79   799 F           5 Type Qualifier Conditioned Play Audio… Expl… Obta… 4    
#>  80   800 F           5 Type Qualifier Coordination/Dexterity… Defi… Meas… NA   
#>  81   800 F           5 Type Qualifier Coordination/Dexterity… Expl… Dext… NA   
#>  82   801 F           5 Type Qualifier Coordination/Dexterity… Defi… Exer… NA   
#>  83   802 F           5 Type Qualifier Cranial Nerve Integrity Defi… Meas… 9    
#>  84   803 F           5 Type Qualifier Dichotic Stimuli        Defi… Meas… T    
#>  85   804 F           5 Type Qualifier Distorted Speech        Defi… Meas… S    
#>  86   805 F           5 Type Qualifier Dix-Hallpike Dynamic    Defi… Meas… 5    
#>  87   806 F           5 Type Qualifier Dressing                Incl… Incl… 1    
#>  88   807 F           5 Type Qualifier Dressing Techniques     Defi… Acti… 1    
#>  89   808 F           5 Type Qualifier Dynamic Orthosis        Incl… Incl… 6    
#>  90   809 F           5 Type Qualifier Ear Canal Probe Microp… Defi… Real… 1    
#>  91   810 F           5 Type Qualifier Ear Protector Attentua… Defi… Meas… 7    
#>  92   811 F           5 Type Qualifier Electrocochleography    Defi… Meas… K    
#>  93   812 F           5 Type Qualifier Environmental, Home an… Defi… Meas… B    
#>  94   813 F           5 Type Qualifier Ergonomics and Body Me… Defi… Ergo… C    
#>  95   814 F           5 Type Qualifier Eustachian Tube Functi… Defi… Meas… F    
#>  96   815 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… N    
#>  97   816 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… M    
#>  98   817 F           5 Type Qualifier Facial Nerve Function   Defi… Meas… 7    
#>  99   818 F           5 Type Qualifier Feeding/Eating (Assess… Incl… Incl… NA   
#> 100   819 F           5 Type Qualifier Feeding/Eating (Treatm… Defi… Exer… NA   
#> 101   820 F           5 Type Qualifier Filtered Speech         Defi… Uses… 0    
#> 102   821 F           5 Type Qualifier Fluency (Assessment)    Defi… Meas… NA   
#> 103   822 F           5 Type Qualifier Fluency (Treatment)     Defi… Appl… NA   
#> 104   823 F           5 Type Qualifier Gait and/or Balance     Defi… Meas… D    
#> 105   824 F           5 Type Qualifier Gait Training/Function… Defi… Exer… 9    
#> 106   825 F           5 Type Qualifier Grooming/Personal Hygi… Incl… Incl… NA   
#> 107   826 F           5 Type Qualifier Grooming/Personal Hygi… Defi… Acti… NA   
#> 108   827 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 0    
#> 109   827 F           5 Type Qualifier Hearing and Related Di… Incl… Incl… 0    
#> 110   828 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 1    
#> 111   829 F           5 Type Qualifier Hearing Screening       Defi… Pass… 0    
#> 112   830 F           5 Type Qualifier Home Management (Asses… Defi… Obta… NA   
#> 113   830 F           5 Type Qualifier Home Management (Asses… Incl… Incl… NA   
#> 114   831 F           5 Type Qualifier Home Management (Treat… Defi… Acti… NA   
#> 115   831 F           5 Type Qualifier Home Management (Treat… Incl… Incl… NA   
#> 116   832 F           5 Type Qualifier Instrumental Swallowin… Defi… Meas… J    
#> 117   832 F           5 Type Qualifier Instrumental Swallowin… Expl… Meth… J    
#> 118   833 F           5 Type Qualifier Integumentary Integrity Incl… Incl… 1    
#> 119   834 F           5 Type Qualifier Manual Therapy Techniq… Defi… Tech… 7    
#> 120   834 F           5 Type Qualifier Manual Therapy Techniq… Incl… Incl… 7    
#> 121   835 F           5 Type Qualifier Masking Patterns        Defi… Meas… W    
#> 122   836 F           5 Type Qualifier Monaural Electroacoust… Defi… Dete… 8    
#> 123   837 F           5 Type Qualifier Monaural Hearing Aid (… Defi… Meas… NA   
#> 124   837 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Meas… NA   
#> 125   838 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Assi… NA   
#> 126   839 F           5 Type Qualifier Motor Function (Assess… Defi… Meas… NA   
#> 127   839 F           5 Type Qualifier Motor Function (Assess… Incl… Incl… NA   
#> 128   840 F           5 Type Qualifier Motor Function (Treatm… Defi… Exer… NA   
#> 129   841 F           5 Type Qualifier Motor Speech (Assessme… Defi… Meas… NA   
#> 130   842 F           5 Type Qualifier Motor Speech (Treatmen… Defi… Appl… NA   
#> 131   843 F           5 Type Qualifier Muscle Performance (As… Defi… Meas… NA   
#> 132   843 F           5 Type Qualifier Muscle Performance (As… Expl… Musc… NA   
#> 133   844 F           5 Type Qualifier Muscle Performance (Tr… Defi… Exer… NA   
#> 134   844 F           5 Type Qualifier Muscle Performance (Tr… Expl… Musc… NA   
#> 135   845 F           5 Type Qualifier Neuromotor Development  Defi… Meas… D    
#> 136   846 F           5 Type Qualifier Non-invasive Instrumen… Defi… Inst… N    
#> 137   847 F           5 Type Qualifier Nonspoken Language (As… Defi… Meas… NA   
#> 138   848 F           5 Type Qualifier Nonspoken Language (Tr… Defi… Appl… NA   
#> 139   849 F           5 Type Qualifier Oral Peripheral Mechan… Defi… Stru… P    
#> 140   850 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Meas… NA   
#> 141   851 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Appl… NA   
#> 142   852 F           5 Type Qualifier Oscillating Tracking    Defi… Meas… 3    
#> 143   853 F           5 Type Qualifier Other Therapy Techniqu… Defi… Tech… Y    
#> 144   854 F           5 Type Qualifier Pain                    Defi… Meas… F    
#> 145   854 F           5 Type Qualifier Pain                    Incl… Incl… F    
#> 146   855 F           5 Type Qualifier Perceptual Processing … Defi… Meas… NA   
#> 147   856 F           5 Type Qualifier Perceptual Processing … Defi… Exer… NA   
#> 148   856 F           5 Type Qualifier Perceptual Processing … Expl… Incl… NA   
#> 149   856 F           5 Type Qualifier Perceptual Processing … Incl… Incl… NA   
#> 150   857 F           5 Type Qualifier Performance Intensity … Defi… Meas… Q    
#> 151   858 F           5 Type Qualifier Postural Control        Defi… Exer… 3    
#> 152   859 F           5 Type Qualifier Prosthesis              Defi… Arti… 8    
#> 153   859 F           5 Type Qualifier Prosthesis              Incl… Limb… 8    
#> 154   860 F           5 Type Qualifier Psychosocial Skills (A… Defi… The … NA   
#> 155   860 F           5 Type Qualifier Psychosocial Skills (A… Incl… Incl… NA   
#> 156   861 F           5 Type Qualifier Psychosocial Skills (T… Defi… The … NA   
#> 157   861 F           5 Type Qualifier Psychosocial Skills (T… Incl… Incl… NA   
#> 158   862 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 1    
#> 159   863 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 2    
#> 160   864 F           5 Type Qualifier Pure Tone Stenger       Defi… Meas… C    
#> 161   865 F           5 Type Qualifier Range of Motion and Jo… Defi… Meas… 5    
#> 162   865 F           5 Type Qualifier Range of Motion and Jo… Expl… Rang… 5    
#> 163   866 F           5 Type Qualifier Range of Motion and Jo… Defi… Exer… 0    
#> 164   867 F           5 Type Qualifier Receptive/Expressive L… Defi… Meas… NA   
#> 165   868 F           5 Type Qualifier Receptive/Expressive L… Defi… Appl… NA   
#> 166   869 F           5 Type Qualifier Reflex Integrity        Defi… Meas… G    
#> 167   870 F           5 Type Qualifier Select Picture Audiome… Defi… Esta… 5    
#> 168   871 F           5 Type Qualifier Sensorineural Acuity L… Defi… Meas… 4    
#> 169   872 F           5 Type Qualifier Sensory Aids            Defi… Dete… 5    
#> 170   873 F           5 Type Qualifier Sensory Awareness/Proc… Incl… Incl… 6    
#> 171   874 F           5 Type Qualifier Short Increment Sensit… Defi… Meas… 9    
#> 172   875 F           5 Type Qualifier Sinusoidal Vertical Ax… Defi… Meas… 4    
#> 173   876 F           5 Type Qualifier Somatosensory Evoked P… Defi… Meas… 9    
#> 174   877 F           5 Type Qualifier Speech and/or Language… Defi… Iden… 6    
#> 175   878 F           5 Type Qualifier Speech Threshold        Defi… Meas… 1    
#> 176   879 F           5 Type Qualifier Speech-Language Pathol… Defi… Prov… 1    
#> 177   880 F           5 Type Qualifier Speech-Language Pathol… Defi… Appl… 2    
#> 178   881 F           5 Type Qualifier Speech/Word Recognition Defi… Meas… 2    
#> 179   882 F           5 Type Qualifier Staggered Spondaic Word Defi… Meas… 3    
#> 180   883 F           5 Type Qualifier Static Orthosis         Incl… Incl… 7    
#> 181   884 F           5 Type Qualifier Stenger                 Defi… Meas… B    
#> 182   885 F           5 Type Qualifier Swallowing Dysfunction  Defi… Acti… D    
#> 183   885 F           5 Type Qualifier Swallowing Dysfunction  Incl… Incl… D    
#> 184   886 F           5 Type Qualifier Synthetic Sentence Ide… Defi… Meas… 5    
#> 185   887 F           5 Type Qualifier Temporal Ordering of S… Defi… Meas… V    
#> 186   888 F           5 Type Qualifier Therapeutic Exercise    Defi… Exer… 6    
#> 187   888 F           5 Type Qualifier Therapeutic Exercise    Incl… Incl… 6    
#> 188   889 F           5 Type Qualifier Tinnitus Masker (Asses… Defi… Dete… NA   
#> 189   890 F           5 Type Qualifier Tinnitus Masker (Treat… Expl… Used… NA   
#> 190   891 F           5 Type Qualifier Tone Decay              Defi… Meas… 8    
#> 191   892 F           5 Type Qualifier Transfer                Defi… Tran… C    
#> 192   893 F           5 Type Qualifier Transfer Training       Defi… Exer… 8    
#> 193   894 F           5 Type Qualifier Tympanometry            Defi… Meas… D    
#> 194   895 F           5 Type Qualifier Unithermal Binaural Sc… Defi… Meas… 2    
#> 195   896 F           5 Type Qualifier Ventilation, Respirati… Defi… Meas… G    
#> 196   896 F           5 Type Qualifier Ventilation, Respirati… Incl… Incl… G    
#> 197   897 F           5 Type Qualifier Vestibular              Defi… Appl… 0    
#> 198   898 F           5 Type Qualifier Visual Motor Integrati… Defi… Coor… NA   
#> 199   899 F           5 Type Qualifier Visual Motor Integrati… Defi… Exer… NA   
#> 200   900 F           5 Type Qualifier Visual Reinforcement A… Defi… Beha… 6    
#> 201   900 F           5 Type Qualifier Visual Reinforcement A… Incl… Incl… 6    
#> 202   901 F           5 Type Qualifier Vocational Activities … Defi… Meas… NA   
#> 203   901 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 204   902 F           5 Type Qualifier Vocational Activities … Defi… Acti… NA   
#> 205   902 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 206   903 F           5 Type Qualifier Voice (Assessment)      Defi… Meas… NA   
#> 207   904 F           5 Type Qualifier Voice (Treatment)       Defi… Appl… NA   
#> 208   905 F           5 Type Qualifier Voice Prosthetic (Asse… Defi… Dete… NA   
#> 209   906 F           5 Type Qualifier Voice Prosthetic (Trea… Incl… Incl… NA   
#> 210   907 F           5 Type Qualifier Wheelchair Mobility (A… Defi… Meas… NA   
#> 211   908 F           5 Type Qualifier Wheelchair Mobility (T… Defi… Mana… NA   
#> 212   909 F           5 Type Qualifier Wound Management        Incl… Incl… 5    
#> 213   963 X           5 Approach       External                Defi… Proc… X    
#> 214   964 X           5 Approach       Open                    Defi… Cutt… 0    
#> 215   965 X           5 Approach       Percutaneous            Defi… Entr… 3    
#> 216   966 X           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#> 217   967 X           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#> 218   968 X           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#> # A data frame: 1 × 6
#>   section   pos code  title     label    includes                            
#>   <chr>   <int> <chr> <chr>     <chr>    <chr>                               
#> 1 0           3 9     Operation Drainage Thoracentesis, incision and drainage
explanations(label = "drain")
#> # A data frame: 218 × 8
#>     entry section   pos title          label                   field value code 
#>   * <int> <chr>   <int> <chr>          <chr>                   <chr> <chr> <chr>
#>   1   493 0           5 Approach       External                Defi… Proc… X    
#>   2   494 0           5 Approach       Open                    Defi… Cutt… 0    
#>   3   495 0           5 Approach       Percutaneous            Defi… Entr… 3    
#>   4   496 0           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>   5   497 0           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>   6   498 0           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>   7   499 0           5 Approach       Via Natural or Artific… Defi… Entr… F    
#>   8   659 1           5 Approach       External                Defi… Proc… X    
#>   9   660 1           5 Approach       Open                    Defi… Cutt… 0    
#>  10   661 1           5 Approach       Percutaneous            Defi… Entr… 3    
#>  11   662 1           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  12   663 1           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  13   664 1           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  14   672 2           5 Approach       External                Defi… Proc… X    
#>  15   676 3           5 Approach       External                Defi… Proc… X    
#>  16   677 3           5 Approach       Open                    Defi… Cutt… 0    
#>  17   678 3           5 Approach       Percutaneous            Defi… Entr… 3    
#>  18   679 3           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  19   680 3           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  20   681 3           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  21   704 4           5 Approach       External                Defi… Proc… X    
#>  22   705 4           5 Approach       Open                    Defi… Cutt… 0    
#>  23   706 4           5 Approach       Percutaneous            Defi… Entr… 3    
#>  24   707 4           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  25   708 4           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  26   709 4           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  27   725 7           5 Approach       External                Defi… Proc… X    
#>  28   727 8           5 Approach       External                Defi… Proc… X    
#>  29   728 8           5 Approach       Percutaneous            Defi… Entr… 3    
#>  30   729 8           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  31   730 8           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  32   731 8           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  33   733 9           5 Approach       External                Defi… Proc… X    
#>  34   761 F           5 Type Qualifier Acoustic Reflex Decay   Defi… Meas… J    
#>  35   761 F           5 Type Qualifier Acoustic Reflex Decay   Incl… Incl… J    
#>  36   762 F           5 Type Qualifier Acoustic Reflex Patter… Defi… Defi… G    
#>  37   763 F           5 Type Qualifier Acoustic Reflex Thresh… Defi… Dete… H    
#>  38   764 F           5 Type Qualifier Aerobic Capacity and E… Defi… Meas… 7    
#>  39   765 F           5 Type Qualifier Alternate Binaural or … Defi… Dete… 7    
#>  40   765 F           5 Type Qualifier Alternate Binaural or … Incl… Soun… 7    
#>  41   766 F           5 Type Qualifier Anthropometric Charact… Defi… Meas… 8    
#>  42   767 F           5 Type Qualifier Aphasia (Assessment)    Defi… Meas… NA   
#>  43   768 F           5 Type Qualifier Aphasia (Treatment)     Defi… Appl… NA   
#>  44   769 F           5 Type Qualifier Articulation/Phonology… Defi… Meas… NA   
#>  45   770 F           5 Type Qualifier Articulation/Phonology… Defi… Appl… NA   
#>  46   771 F           5 Type Qualifier Assistive Listening De… Defi… Assi… 5    
#>  47   772 F           5 Type Qualifier Assistive Listening Sy… Defi… Meas… 4    
#>  48   773 F           5 Type Qualifier Assistive, Adaptive, S… Expl… Devi… 9    
#>  49   774 F           5 Type Qualifier Auditory Evoked Potent… Defi… Meas… L    
#>  50   775 F           5 Type Qualifier Auditory Processing (A… Defi… Eval… NA   
#>  51   776 F           5 Type Qualifier Auditory Processing (T… Defi… Appl… NA   
#>  52   777 F           5 Type Qualifier Augmentative/Alternati… Defi… Dete… NA   
#>  53   777 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  54   778 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  55   779 F           5 Type Qualifier Aural Rehabilitation    Defi… Appl… 5    
#>  56   780 F           5 Type Qualifier Aural Rehabilitation S… Defi… Meas… P    
#>  57   781 F           5 Type Qualifier Bathing/Showering       Incl… Incl… 0    
#>  58   782 F           5 Type Qualifier Bathing/Showering Tech… Defi… Acti… 0    
#>  59   783 F           5 Type Qualifier Bed Mobility (Assessme… Defi… Tran… NA   
#>  60   784 F           5 Type Qualifier Bed Mobility (Treatmen… Defi… Exer… NA   
#>  61   785 F           5 Type Qualifier Bedside Swallowing and… Incl… Beds… H    
#>  62   786 F           5 Type Qualifier Bekesy Audiometry       Defi… Uses… 3    
#>  63   787 F           5 Type Qualifier Binaural Electroacoust… Defi… Dete… 6    
#>  64   788 F           5 Type Qualifier Binaural Hearing Aid (… Defi… Meas… NA   
#>  65   788 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Meas… NA   
#>  66   789 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Assi… NA   
#>  67   790 F           5 Type Qualifier Bithermal, Binaural Ca… Defi… Meas… 0    
#>  68   791 F           5 Type Qualifier Bithermal, Monaural Ca… Defi… Meas… 1    
#>  69   792 F           5 Type Qualifier Brief Tone Stimuli      Defi… Meas… R    
#>  70   793 F           5 Type Qualifier Cerumen Management      Defi… Incl… 3    
#>  71   794 F           5 Type Qualifier Cochlear Implant        Defi… Meas… 0    
#>  72   795 F           5 Type Qualifier Cochlear Implant Rehab… Defi… Appl… 0    
#>  73   796 F           5 Type Qualifier Communicative/Cognitiv… Defi… Meas… NA   
#>  74   796 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  75   797 F           5 Type Qualifier Communicative/Cognitiv… Defi… Acti… NA   
#>  76   797 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  77   798 F           5 Type Qualifier Computerized Dynamic P… Defi… Meas… 6    
#>  78   799 F           5 Type Qualifier Conditioned Play Audio… Defi… Beha… 4    
#>  79   799 F           5 Type Qualifier Conditioned Play Audio… Expl… Obta… 4    
#>  80   800 F           5 Type Qualifier Coordination/Dexterity… Defi… Meas… NA   
#>  81   800 F           5 Type Qualifier Coordination/Dexterity… Expl… Dext… NA   
#>  82   801 F           5 Type Qualifier Coordination/Dexterity… Defi… Exer… NA   
#>  83   802 F           5 Type Qualifier Cranial Nerve Integrity Defi… Meas… 9    
#>  84   803 F           5 Type Qualifier Dichotic Stimuli        Defi… Meas… T    
#>  85   804 F           5 Type Qualifier Distorted Speech        Defi… Meas… S    
#>  86   805 F           5 Type Qualifier Dix-Hallpike Dynamic    Defi… Meas… 5    
#>  87   806 F           5 Type Qualifier Dressing                Incl… Incl… 1    
#>  88   807 F           5 Type Qualifier Dressing Techniques     Defi… Acti… 1    
#>  89   808 F           5 Type Qualifier Dynamic Orthosis        Incl… Incl… 6    
#>  90   809 F           5 Type Qualifier Ear Canal Probe Microp… Defi… Real… 1    
#>  91   810 F           5 Type Qualifier Ear Protector Attentua… Defi… Meas… 7    
#>  92   811 F           5 Type Qualifier Electrocochleography    Defi… Meas… K    
#>  93   812 F           5 Type Qualifier Environmental, Home an… Defi… Meas… B    
#>  94   813 F           5 Type Qualifier Ergonomics and Body Me… Defi… Ergo… C    
#>  95   814 F           5 Type Qualifier Eustachian Tube Functi… Defi… Meas… F    
#>  96   815 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… N    
#>  97   816 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… M    
#>  98   817 F           5 Type Qualifier Facial Nerve Function   Defi… Meas… 7    
#>  99   818 F           5 Type Qualifier Feeding/Eating (Assess… Incl… Incl… NA   
#> 100   819 F           5 Type Qualifier Feeding/Eating (Treatm… Defi… Exer… NA   
#> 101   820 F           5 Type Qualifier Filtered Speech         Defi… Uses… 0    
#> 102   821 F           5 Type Qualifier Fluency (Assessment)    Defi… Meas… NA   
#> 103   822 F           5 Type Qualifier Fluency (Treatment)     Defi… Appl… NA   
#> 104   823 F           5 Type Qualifier Gait and/or Balance     Defi… Meas… D    
#> 105   824 F           5 Type Qualifier Gait Training/Function… Defi… Exer… 9    
#> 106   825 F           5 Type Qualifier Grooming/Personal Hygi… Incl… Incl… NA   
#> 107   826 F           5 Type Qualifier Grooming/Personal Hygi… Defi… Acti… NA   
#> 108   827 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 0    
#> 109   827 F           5 Type Qualifier Hearing and Related Di… Incl… Incl… 0    
#> 110   828 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 1    
#> 111   829 F           5 Type Qualifier Hearing Screening       Defi… Pass… 0    
#> 112   830 F           5 Type Qualifier Home Management (Asses… Defi… Obta… NA   
#> 113   830 F           5 Type Qualifier Home Management (Asses… Incl… Incl… NA   
#> 114   831 F           5 Type Qualifier Home Management (Treat… Defi… Acti… NA   
#> 115   831 F           5 Type Qualifier Home Management (Treat… Incl… Incl… NA   
#> 116   832 F           5 Type Qualifier Instrumental Swallowin… Defi… Meas… J    
#> 117   832 F           5 Type Qualifier Instrumental Swallowin… Expl… Meth… J    
#> 118   833 F           5 Type Qualifier Integumentary Integrity Incl… Incl… 1    
#> 119   834 F           5 Type Qualifier Manual Therapy Techniq… Defi… Tech… 7    
#> 120   834 F           5 Type Qualifier Manual Therapy Techniq… Incl… Incl… 7    
#> 121   835 F           5 Type Qualifier Masking Patterns        Defi… Meas… W    
#> 122   836 F           5 Type Qualifier Monaural Electroacoust… Defi… Dete… 8    
#> 123   837 F           5 Type Qualifier Monaural Hearing Aid (… Defi… Meas… NA   
#> 124   837 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Meas… NA   
#> 125   838 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Assi… NA   
#> 126   839 F           5 Type Qualifier Motor Function (Assess… Defi… Meas… NA   
#> 127   839 F           5 Type Qualifier Motor Function (Assess… Incl… Incl… NA   
#> 128   840 F           5 Type Qualifier Motor Function (Treatm… Defi… Exer… NA   
#> 129   841 F           5 Type Qualifier Motor Speech (Assessme… Defi… Meas… NA   
#> 130   842 F           5 Type Qualifier Motor Speech (Treatmen… Defi… Appl… NA   
#> 131   843 F           5 Type Qualifier Muscle Performance (As… Defi… Meas… NA   
#> 132   843 F           5 Type Qualifier Muscle Performance (As… Expl… Musc… NA   
#> 133   844 F           5 Type Qualifier Muscle Performance (Tr… Defi… Exer… NA   
#> 134   844 F           5 Type Qualifier Muscle Performance (Tr… Expl… Musc… NA   
#> 135   845 F           5 Type Qualifier Neuromotor Development  Defi… Meas… D    
#> 136   846 F           5 Type Qualifier Non-invasive Instrumen… Defi… Inst… N    
#> 137   847 F           5 Type Qualifier Nonspoken Language (As… Defi… Meas… NA   
#> 138   848 F           5 Type Qualifier Nonspoken Language (Tr… Defi… Appl… NA   
#> 139   849 F           5 Type Qualifier Oral Peripheral Mechan… Defi… Stru… P    
#> 140   850 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Meas… NA   
#> 141   851 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Appl… NA   
#> 142   852 F           5 Type Qualifier Oscillating Tracking    Defi… Meas… 3    
#> 143   853 F           5 Type Qualifier Other Therapy Techniqu… Defi… Tech… Y    
#> 144   854 F           5 Type Qualifier Pain                    Defi… Meas… F    
#> 145   854 F           5 Type Qualifier Pain                    Incl… Incl… F    
#> 146   855 F           5 Type Qualifier Perceptual Processing … Defi… Meas… NA   
#> 147   856 F           5 Type Qualifier Perceptual Processing … Defi… Exer… NA   
#> 148   856 F           5 Type Qualifier Perceptual Processing … Expl… Incl… NA   
#> 149   856 F           5 Type Qualifier Perceptual Processing … Incl… Incl… NA   
#> 150   857 F           5 Type Qualifier Performance Intensity … Defi… Meas… Q    
#> 151   858 F           5 Type Qualifier Postural Control        Defi… Exer… 3    
#> 152   859 F           5 Type Qualifier Prosthesis              Defi… Arti… 8    
#> 153   859 F           5 Type Qualifier Prosthesis              Incl… Limb… 8    
#> 154   860 F           5 Type Qualifier Psychosocial Skills (A… Defi… The … NA   
#> 155   860 F           5 Type Qualifier Psychosocial Skills (A… Incl… Incl… NA   
#> 156   861 F           5 Type Qualifier Psychosocial Skills (T… Defi… The … NA   
#> 157   861 F           5 Type Qualifier Psychosocial Skills (T… Incl… Incl… NA   
#> 158   862 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 1    
#> 159   863 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 2    
#> 160   864 F           5 Type Qualifier Pure Tone Stenger       Defi… Meas… C    
#> 161   865 F           5 Type Qualifier Range of Motion and Jo… Defi… Meas… 5    
#> 162   865 F           5 Type Qualifier Range of Motion and Jo… Expl… Rang… 5    
#> 163   866 F           5 Type Qualifier Range of Motion and Jo… Defi… Exer… 0    
#> 164   867 F           5 Type Qualifier Receptive/Expressive L… Defi… Meas… NA   
#> 165   868 F           5 Type Qualifier Receptive/Expressive L… Defi… Appl… NA   
#> 166   869 F           5 Type Qualifier Reflex Integrity        Defi… Meas… G    
#> 167   870 F           5 Type Qualifier Select Picture Audiome… Defi… Esta… 5    
#> 168   871 F           5 Type Qualifier Sensorineural Acuity L… Defi… Meas… 4    
#> 169   872 F           5 Type Qualifier Sensory Aids            Defi… Dete… 5    
#> 170   873 F           5 Type Qualifier Sensory Awareness/Proc… Incl… Incl… 6    
#> 171   874 F           5 Type Qualifier Short Increment Sensit… Defi… Meas… 9    
#> 172   875 F           5 Type Qualifier Sinusoidal Vertical Ax… Defi… Meas… 4    
#> 173   876 F           5 Type Qualifier Somatosensory Evoked P… Defi… Meas… 9    
#> 174   877 F           5 Type Qualifier Speech and/or Language… Defi… Iden… 6    
#> 175   878 F           5 Type Qualifier Speech Threshold        Defi… Meas… 1    
#> 176   879 F           5 Type Qualifier Speech-Language Pathol… Defi… Prov… 1    
#> 177   880 F           5 Type Qualifier Speech-Language Pathol… Defi… Appl… 2    
#> 178   881 F           5 Type Qualifier Speech/Word Recognition Defi… Meas… 2    
#> 179   882 F           5 Type Qualifier Staggered Spondaic Word Defi… Meas… 3    
#> 180   883 F           5 Type Qualifier Static Orthosis         Incl… Incl… 7    
#> 181   884 F           5 Type Qualifier Stenger                 Defi… Meas… B    
#> 182   885 F           5 Type Qualifier Swallowing Dysfunction  Defi… Acti… D    
#> 183   885 F           5 Type Qualifier Swallowing Dysfunction  Incl… Incl… D    
#> 184   886 F           5 Type Qualifier Synthetic Sentence Ide… Defi… Meas… 5    
#> 185   887 F           5 Type Qualifier Temporal Ordering of S… Defi… Meas… V    
#> 186   888 F           5 Type Qualifier Therapeutic Exercise    Defi… Exer… 6    
#> 187   888 F           5 Type Qualifier Therapeutic Exercise    Incl… Incl… 6    
#> 188   889 F           5 Type Qualifier Tinnitus Masker (Asses… Defi… Dete… NA   
#> 189   890 F           5 Type Qualifier Tinnitus Masker (Treat… Expl… Used… NA   
#> 190   891 F           5 Type Qualifier Tone Decay              Defi… Meas… 8    
#> 191   892 F           5 Type Qualifier Transfer                Defi… Tran… C    
#> 192   893 F           5 Type Qualifier Transfer Training       Defi… Exer… 8    
#> 193   894 F           5 Type Qualifier Tympanometry            Defi… Meas… D    
#> 194   895 F           5 Type Qualifier Unithermal Binaural Sc… Defi… Meas… 2    
#> 195   896 F           5 Type Qualifier Ventilation, Respirati… Defi… Meas… G    
#> 196   896 F           5 Type Qualifier Ventilation, Respirati… Incl… Incl… G    
#> 197   897 F           5 Type Qualifier Vestibular              Defi… Appl… 0    
#> 198   898 F           5 Type Qualifier Visual Motor Integrati… Defi… Coor… NA   
#> 199   899 F           5 Type Qualifier Visual Motor Integrati… Defi… Exer… NA   
#> 200   900 F           5 Type Qualifier Visual Reinforcement A… Defi… Beha… 6    
#> 201   900 F           5 Type Qualifier Visual Reinforcement A… Incl… Incl… 6    
#> 202   901 F           5 Type Qualifier Vocational Activities … Defi… Meas… NA   
#> 203   901 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 204   902 F           5 Type Qualifier Vocational Activities … Defi… Acti… NA   
#> 205   902 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 206   903 F           5 Type Qualifier Voice (Assessment)      Defi… Meas… NA   
#> 207   904 F           5 Type Qualifier Voice (Treatment)       Defi… Appl… NA   
#> 208   905 F           5 Type Qualifier Voice Prosthetic (Asse… Defi… Dete… NA   
#> 209   906 F           5 Type Qualifier Voice Prosthetic (Trea… Incl… Incl… NA   
#> 210   907 F           5 Type Qualifier Wheelchair Mobility (A… Defi… Meas… NA   
#> 211   908 F           5 Type Qualifier Wheelchair Mobility (T… Defi… Mana… NA   
#> 212   909 F           5 Type Qualifier Wound Management        Incl… Incl… 5    
#> 213   963 X           5 Approach       External                Defi… Proc… X    
#> 214   964 X           5 Approach       Open                    Defi… Cutt… 0    
#> 215   965 X           5 Approach       Percutaneous            Defi… Entr… 3    
#> 216   966 X           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#> 217   967 X           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#> 218   968 X           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#> # A data frame: 1 × 6
#>   section   pos code  title     label    explanation                            
#>   <chr>   <int> <chr> <chr>     <chr>    <chr>                                  
#> 1 0           3 9     Operation Drainage The qualifier DIAGNOSTIC is used to id…

definitions(section = "0", pos = 5)
#> # A data frame: 218 × 8
#>     entry section   pos title          label                   field value code 
#>   * <int> <chr>   <int> <chr>          <chr>                   <chr> <chr> <chr>
#>   1   493 0           5 Approach       External                Defi… Proc… X    
#>   2   494 0           5 Approach       Open                    Defi… Cutt… 0    
#>   3   495 0           5 Approach       Percutaneous            Defi… Entr… 3    
#>   4   496 0           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>   5   497 0           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>   6   498 0           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>   7   499 0           5 Approach       Via Natural or Artific… Defi… Entr… F    
#>   8   659 1           5 Approach       External                Defi… Proc… X    
#>   9   660 1           5 Approach       Open                    Defi… Cutt… 0    
#>  10   661 1           5 Approach       Percutaneous            Defi… Entr… 3    
#>  11   662 1           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  12   663 1           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  13   664 1           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  14   672 2           5 Approach       External                Defi… Proc… X    
#>  15   676 3           5 Approach       External                Defi… Proc… X    
#>  16   677 3           5 Approach       Open                    Defi… Cutt… 0    
#>  17   678 3           5 Approach       Percutaneous            Defi… Entr… 3    
#>  18   679 3           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  19   680 3           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  20   681 3           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  21   704 4           5 Approach       External                Defi… Proc… X    
#>  22   705 4           5 Approach       Open                    Defi… Cutt… 0    
#>  23   706 4           5 Approach       Percutaneous            Defi… Entr… 3    
#>  24   707 4           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  25   708 4           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  26   709 4           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  27   725 7           5 Approach       External                Defi… Proc… X    
#>  28   727 8           5 Approach       External                Defi… Proc… X    
#>  29   728 8           5 Approach       Percutaneous            Defi… Entr… 3    
#>  30   729 8           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  31   730 8           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  32   731 8           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  33   733 9           5 Approach       External                Defi… Proc… X    
#>  34   761 F           5 Type Qualifier Acoustic Reflex Decay   Defi… Meas… J    
#>  35   761 F           5 Type Qualifier Acoustic Reflex Decay   Incl… Incl… J    
#>  36   762 F           5 Type Qualifier Acoustic Reflex Patter… Defi… Defi… G    
#>  37   763 F           5 Type Qualifier Acoustic Reflex Thresh… Defi… Dete… H    
#>  38   764 F           5 Type Qualifier Aerobic Capacity and E… Defi… Meas… 7    
#>  39   765 F           5 Type Qualifier Alternate Binaural or … Defi… Dete… 7    
#>  40   765 F           5 Type Qualifier Alternate Binaural or … Incl… Soun… 7    
#>  41   766 F           5 Type Qualifier Anthropometric Charact… Defi… Meas… 8    
#>  42   767 F           5 Type Qualifier Aphasia (Assessment)    Defi… Meas… NA   
#>  43   768 F           5 Type Qualifier Aphasia (Treatment)     Defi… Appl… NA   
#>  44   769 F           5 Type Qualifier Articulation/Phonology… Defi… Meas… NA   
#>  45   770 F           5 Type Qualifier Articulation/Phonology… Defi… Appl… NA   
#>  46   771 F           5 Type Qualifier Assistive Listening De… Defi… Assi… 5    
#>  47   772 F           5 Type Qualifier Assistive Listening Sy… Defi… Meas… 4    
#>  48   773 F           5 Type Qualifier Assistive, Adaptive, S… Expl… Devi… 9    
#>  49   774 F           5 Type Qualifier Auditory Evoked Potent… Defi… Meas… L    
#>  50   775 F           5 Type Qualifier Auditory Processing (A… Defi… Eval… NA   
#>  51   776 F           5 Type Qualifier Auditory Processing (T… Defi… Appl… NA   
#>  52   777 F           5 Type Qualifier Augmentative/Alternati… Defi… Dete… NA   
#>  53   777 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  54   778 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  55   779 F           5 Type Qualifier Aural Rehabilitation    Defi… Appl… 5    
#>  56   780 F           5 Type Qualifier Aural Rehabilitation S… Defi… Meas… P    
#>  57   781 F           5 Type Qualifier Bathing/Showering       Incl… Incl… 0    
#>  58   782 F           5 Type Qualifier Bathing/Showering Tech… Defi… Acti… 0    
#>  59   783 F           5 Type Qualifier Bed Mobility (Assessme… Defi… Tran… NA   
#>  60   784 F           5 Type Qualifier Bed Mobility (Treatmen… Defi… Exer… NA   
#>  61   785 F           5 Type Qualifier Bedside Swallowing and… Incl… Beds… H    
#>  62   786 F           5 Type Qualifier Bekesy Audiometry       Defi… Uses… 3    
#>  63   787 F           5 Type Qualifier Binaural Electroacoust… Defi… Dete… 6    
#>  64   788 F           5 Type Qualifier Binaural Hearing Aid (… Defi… Meas… NA   
#>  65   788 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Meas… NA   
#>  66   789 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Assi… NA   
#>  67   790 F           5 Type Qualifier Bithermal, Binaural Ca… Defi… Meas… 0    
#>  68   791 F           5 Type Qualifier Bithermal, Monaural Ca… Defi… Meas… 1    
#>  69   792 F           5 Type Qualifier Brief Tone Stimuli      Defi… Meas… R    
#>  70   793 F           5 Type Qualifier Cerumen Management      Defi… Incl… 3    
#>  71   794 F           5 Type Qualifier Cochlear Implant        Defi… Meas… 0    
#>  72   795 F           5 Type Qualifier Cochlear Implant Rehab… Defi… Appl… 0    
#>  73   796 F           5 Type Qualifier Communicative/Cognitiv… Defi… Meas… NA   
#>  74   796 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  75   797 F           5 Type Qualifier Communicative/Cognitiv… Defi… Acti… NA   
#>  76   797 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  77   798 F           5 Type Qualifier Computerized Dynamic P… Defi… Meas… 6    
#>  78   799 F           5 Type Qualifier Conditioned Play Audio… Defi… Beha… 4    
#>  79   799 F           5 Type Qualifier Conditioned Play Audio… Expl… Obta… 4    
#>  80   800 F           5 Type Qualifier Coordination/Dexterity… Defi… Meas… NA   
#>  81   800 F           5 Type Qualifier Coordination/Dexterity… Expl… Dext… NA   
#>  82   801 F           5 Type Qualifier Coordination/Dexterity… Defi… Exer… NA   
#>  83   802 F           5 Type Qualifier Cranial Nerve Integrity Defi… Meas… 9    
#>  84   803 F           5 Type Qualifier Dichotic Stimuli        Defi… Meas… T    
#>  85   804 F           5 Type Qualifier Distorted Speech        Defi… Meas… S    
#>  86   805 F           5 Type Qualifier Dix-Hallpike Dynamic    Defi… Meas… 5    
#>  87   806 F           5 Type Qualifier Dressing                Incl… Incl… 1    
#>  88   807 F           5 Type Qualifier Dressing Techniques     Defi… Acti… 1    
#>  89   808 F           5 Type Qualifier Dynamic Orthosis        Incl… Incl… 6    
#>  90   809 F           5 Type Qualifier Ear Canal Probe Microp… Defi… Real… 1    
#>  91   810 F           5 Type Qualifier Ear Protector Attentua… Defi… Meas… 7    
#>  92   811 F           5 Type Qualifier Electrocochleography    Defi… Meas… K    
#>  93   812 F           5 Type Qualifier Environmental, Home an… Defi… Meas… B    
#>  94   813 F           5 Type Qualifier Ergonomics and Body Me… Defi… Ergo… C    
#>  95   814 F           5 Type Qualifier Eustachian Tube Functi… Defi… Meas… F    
#>  96   815 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… N    
#>  97   816 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… M    
#>  98   817 F           5 Type Qualifier Facial Nerve Function   Defi… Meas… 7    
#>  99   818 F           5 Type Qualifier Feeding/Eating (Assess… Incl… Incl… NA   
#> 100   819 F           5 Type Qualifier Feeding/Eating (Treatm… Defi… Exer… NA   
#> 101   820 F           5 Type Qualifier Filtered Speech         Defi… Uses… 0    
#> 102   821 F           5 Type Qualifier Fluency (Assessment)    Defi… Meas… NA   
#> 103   822 F           5 Type Qualifier Fluency (Treatment)     Defi… Appl… NA   
#> 104   823 F           5 Type Qualifier Gait and/or Balance     Defi… Meas… D    
#> 105   824 F           5 Type Qualifier Gait Training/Function… Defi… Exer… 9    
#> 106   825 F           5 Type Qualifier Grooming/Personal Hygi… Incl… Incl… NA   
#> 107   826 F           5 Type Qualifier Grooming/Personal Hygi… Defi… Acti… NA   
#> 108   827 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 0    
#> 109   827 F           5 Type Qualifier Hearing and Related Di… Incl… Incl… 0    
#> 110   828 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 1    
#> 111   829 F           5 Type Qualifier Hearing Screening       Defi… Pass… 0    
#> 112   830 F           5 Type Qualifier Home Management (Asses… Defi… Obta… NA   
#> 113   830 F           5 Type Qualifier Home Management (Asses… Incl… Incl… NA   
#> 114   831 F           5 Type Qualifier Home Management (Treat… Defi… Acti… NA   
#> 115   831 F           5 Type Qualifier Home Management (Treat… Incl… Incl… NA   
#> 116   832 F           5 Type Qualifier Instrumental Swallowin… Defi… Meas… J    
#> 117   832 F           5 Type Qualifier Instrumental Swallowin… Expl… Meth… J    
#> 118   833 F           5 Type Qualifier Integumentary Integrity Incl… Incl… 1    
#> 119   834 F           5 Type Qualifier Manual Therapy Techniq… Defi… Tech… 7    
#> 120   834 F           5 Type Qualifier Manual Therapy Techniq… Incl… Incl… 7    
#> 121   835 F           5 Type Qualifier Masking Patterns        Defi… Meas… W    
#> 122   836 F           5 Type Qualifier Monaural Electroacoust… Defi… Dete… 8    
#> 123   837 F           5 Type Qualifier Monaural Hearing Aid (… Defi… Meas… NA   
#> 124   837 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Meas… NA   
#> 125   838 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Assi… NA   
#> 126   839 F           5 Type Qualifier Motor Function (Assess… Defi… Meas… NA   
#> 127   839 F           5 Type Qualifier Motor Function (Assess… Incl… Incl… NA   
#> 128   840 F           5 Type Qualifier Motor Function (Treatm… Defi… Exer… NA   
#> 129   841 F           5 Type Qualifier Motor Speech (Assessme… Defi… Meas… NA   
#> 130   842 F           5 Type Qualifier Motor Speech (Treatmen… Defi… Appl… NA   
#> 131   843 F           5 Type Qualifier Muscle Performance (As… Defi… Meas… NA   
#> 132   843 F           5 Type Qualifier Muscle Performance (As… Expl… Musc… NA   
#> 133   844 F           5 Type Qualifier Muscle Performance (Tr… Defi… Exer… NA   
#> 134   844 F           5 Type Qualifier Muscle Performance (Tr… Expl… Musc… NA   
#> 135   845 F           5 Type Qualifier Neuromotor Development  Defi… Meas… D    
#> 136   846 F           5 Type Qualifier Non-invasive Instrumen… Defi… Inst… N    
#> 137   847 F           5 Type Qualifier Nonspoken Language (As… Defi… Meas… NA   
#> 138   848 F           5 Type Qualifier Nonspoken Language (Tr… Defi… Appl… NA   
#> 139   849 F           5 Type Qualifier Oral Peripheral Mechan… Defi… Stru… P    
#> 140   850 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Meas… NA   
#> 141   851 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Appl… NA   
#> 142   852 F           5 Type Qualifier Oscillating Tracking    Defi… Meas… 3    
#> 143   853 F           5 Type Qualifier Other Therapy Techniqu… Defi… Tech… Y    
#> 144   854 F           5 Type Qualifier Pain                    Defi… Meas… F    
#> 145   854 F           5 Type Qualifier Pain                    Incl… Incl… F    
#> 146   855 F           5 Type Qualifier Perceptual Processing … Defi… Meas… NA   
#> 147   856 F           5 Type Qualifier Perceptual Processing … Defi… Exer… NA   
#> 148   856 F           5 Type Qualifier Perceptual Processing … Expl… Incl… NA   
#> 149   856 F           5 Type Qualifier Perceptual Processing … Incl… Incl… NA   
#> 150   857 F           5 Type Qualifier Performance Intensity … Defi… Meas… Q    
#> 151   858 F           5 Type Qualifier Postural Control        Defi… Exer… 3    
#> 152   859 F           5 Type Qualifier Prosthesis              Defi… Arti… 8    
#> 153   859 F           5 Type Qualifier Prosthesis              Incl… Limb… 8    
#> 154   860 F           5 Type Qualifier Psychosocial Skills (A… Defi… The … NA   
#> 155   860 F           5 Type Qualifier Psychosocial Skills (A… Incl… Incl… NA   
#> 156   861 F           5 Type Qualifier Psychosocial Skills (T… Defi… The … NA   
#> 157   861 F           5 Type Qualifier Psychosocial Skills (T… Incl… Incl… NA   
#> 158   862 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 1    
#> 159   863 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 2    
#> 160   864 F           5 Type Qualifier Pure Tone Stenger       Defi… Meas… C    
#> 161   865 F           5 Type Qualifier Range of Motion and Jo… Defi… Meas… 5    
#> 162   865 F           5 Type Qualifier Range of Motion and Jo… Expl… Rang… 5    
#> 163   866 F           5 Type Qualifier Range of Motion and Jo… Defi… Exer… 0    
#> 164   867 F           5 Type Qualifier Receptive/Expressive L… Defi… Meas… NA   
#> 165   868 F           5 Type Qualifier Receptive/Expressive L… Defi… Appl… NA   
#> 166   869 F           5 Type Qualifier Reflex Integrity        Defi… Meas… G    
#> 167   870 F           5 Type Qualifier Select Picture Audiome… Defi… Esta… 5    
#> 168   871 F           5 Type Qualifier Sensorineural Acuity L… Defi… Meas… 4    
#> 169   872 F           5 Type Qualifier Sensory Aids            Defi… Dete… 5    
#> 170   873 F           5 Type Qualifier Sensory Awareness/Proc… Incl… Incl… 6    
#> 171   874 F           5 Type Qualifier Short Increment Sensit… Defi… Meas… 9    
#> 172   875 F           5 Type Qualifier Sinusoidal Vertical Ax… Defi… Meas… 4    
#> 173   876 F           5 Type Qualifier Somatosensory Evoked P… Defi… Meas… 9    
#> 174   877 F           5 Type Qualifier Speech and/or Language… Defi… Iden… 6    
#> 175   878 F           5 Type Qualifier Speech Threshold        Defi… Meas… 1    
#> 176   879 F           5 Type Qualifier Speech-Language Pathol… Defi… Prov… 1    
#> 177   880 F           5 Type Qualifier Speech-Language Pathol… Defi… Appl… 2    
#> 178   881 F           5 Type Qualifier Speech/Word Recognition Defi… Meas… 2    
#> 179   882 F           5 Type Qualifier Staggered Spondaic Word Defi… Meas… 3    
#> 180   883 F           5 Type Qualifier Static Orthosis         Incl… Incl… 7    
#> 181   884 F           5 Type Qualifier Stenger                 Defi… Meas… B    
#> 182   885 F           5 Type Qualifier Swallowing Dysfunction  Defi… Acti… D    
#> 183   885 F           5 Type Qualifier Swallowing Dysfunction  Incl… Incl… D    
#> 184   886 F           5 Type Qualifier Synthetic Sentence Ide… Defi… Meas… 5    
#> 185   887 F           5 Type Qualifier Temporal Ordering of S… Defi… Meas… V    
#> 186   888 F           5 Type Qualifier Therapeutic Exercise    Defi… Exer… 6    
#> 187   888 F           5 Type Qualifier Therapeutic Exercise    Incl… Incl… 6    
#> 188   889 F           5 Type Qualifier Tinnitus Masker (Asses… Defi… Dete… NA   
#> 189   890 F           5 Type Qualifier Tinnitus Masker (Treat… Expl… Used… NA   
#> 190   891 F           5 Type Qualifier Tone Decay              Defi… Meas… 8    
#> 191   892 F           5 Type Qualifier Transfer                Defi… Tran… C    
#> 192   893 F           5 Type Qualifier Transfer Training       Defi… Exer… 8    
#> 193   894 F           5 Type Qualifier Tympanometry            Defi… Meas… D    
#> 194   895 F           5 Type Qualifier Unithermal Binaural Sc… Defi… Meas… 2    
#> 195   896 F           5 Type Qualifier Ventilation, Respirati… Defi… Meas… G    
#> 196   896 F           5 Type Qualifier Ventilation, Respirati… Incl… Incl… G    
#> 197   897 F           5 Type Qualifier Vestibular              Defi… Appl… 0    
#> 198   898 F           5 Type Qualifier Visual Motor Integrati… Defi… Coor… NA   
#> 199   899 F           5 Type Qualifier Visual Motor Integrati… Defi… Exer… NA   
#> 200   900 F           5 Type Qualifier Visual Reinforcement A… Defi… Beha… 6    
#> 201   900 F           5 Type Qualifier Visual Reinforcement A… Incl… Incl… 6    
#> 202   901 F           5 Type Qualifier Vocational Activities … Defi… Meas… NA   
#> 203   901 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 204   902 F           5 Type Qualifier Vocational Activities … Defi… Acti… NA   
#> 205   902 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 206   903 F           5 Type Qualifier Voice (Assessment)      Defi… Meas… NA   
#> 207   904 F           5 Type Qualifier Voice (Treatment)       Defi… Appl… NA   
#> 208   905 F           5 Type Qualifier Voice Prosthetic (Asse… Defi… Dete… NA   
#> 209   906 F           5 Type Qualifier Voice Prosthetic (Trea… Incl… Incl… NA   
#> 210   907 F           5 Type Qualifier Wheelchair Mobility (A… Defi… Meas… NA   
#> 211   908 F           5 Type Qualifier Wheelchair Mobility (T… Defi… Mana… NA   
#> 212   909 F           5 Type Qualifier Wound Management        Incl… Incl… 5    
#> 213   963 X           5 Approach       External                Defi… Proc… X    
#> 214   964 X           5 Approach       Open                    Defi… Cutt… 0    
#> 215   965 X           5 Approach       Percutaneous            Defi… Entr… 3    
#> 216   966 X           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#> 217   967 X           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#> 218   968 X           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#> # A data frame: 7 × 6
#>   section   pos code  title    label                                  definition
#>   <chr>   <int> <chr> <chr>    <chr>                                  <chr>     
#> 1 0           5 X     Approach External                               Procedure…
#> 2 0           5 0     Approach Open                                   Cutting t…
#> 3 0           5 3     Approach Percutaneous                           Entry, by…
#> 4 0           5 4     Approach Percutaneous Endoscopic                Entry, by…
#> 5 0           5 7     Approach Via Natural or Artificial Opening      Entry of …
#> 6 0           5 8     Approach Via Natural or Artificial Opening End… Entry of …
#> 7 0           5 F     Approach Via Natural or Artificial Opening Wit… Entry of …
definitions(section = "B", label = "fluoro")
#> # A data frame: 218 × 8
#>     entry section   pos title          label                   field value code 
#>   * <int> <chr>   <int> <chr>          <chr>                   <chr> <chr> <chr>
#>   1   493 0           5 Approach       External                Defi… Proc… X    
#>   2   494 0           5 Approach       Open                    Defi… Cutt… 0    
#>   3   495 0           5 Approach       Percutaneous            Defi… Entr… 3    
#>   4   496 0           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>   5   497 0           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>   6   498 0           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>   7   499 0           5 Approach       Via Natural or Artific… Defi… Entr… F    
#>   8   659 1           5 Approach       External                Defi… Proc… X    
#>   9   660 1           5 Approach       Open                    Defi… Cutt… 0    
#>  10   661 1           5 Approach       Percutaneous            Defi… Entr… 3    
#>  11   662 1           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  12   663 1           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  13   664 1           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  14   672 2           5 Approach       External                Defi… Proc… X    
#>  15   676 3           5 Approach       External                Defi… Proc… X    
#>  16   677 3           5 Approach       Open                    Defi… Cutt… 0    
#>  17   678 3           5 Approach       Percutaneous            Defi… Entr… 3    
#>  18   679 3           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  19   680 3           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  20   681 3           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  21   704 4           5 Approach       External                Defi… Proc… X    
#>  22   705 4           5 Approach       Open                    Defi… Cutt… 0    
#>  23   706 4           5 Approach       Percutaneous            Defi… Entr… 3    
#>  24   707 4           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  25   708 4           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  26   709 4           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  27   725 7           5 Approach       External                Defi… Proc… X    
#>  28   727 8           5 Approach       External                Defi… Proc… X    
#>  29   728 8           5 Approach       Percutaneous            Defi… Entr… 3    
#>  30   729 8           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  31   730 8           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  32   731 8           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  33   733 9           5 Approach       External                Defi… Proc… X    
#>  34   761 F           5 Type Qualifier Acoustic Reflex Decay   Defi… Meas… J    
#>  35   761 F           5 Type Qualifier Acoustic Reflex Decay   Incl… Incl… J    
#>  36   762 F           5 Type Qualifier Acoustic Reflex Patter… Defi… Defi… G    
#>  37   763 F           5 Type Qualifier Acoustic Reflex Thresh… Defi… Dete… H    
#>  38   764 F           5 Type Qualifier Aerobic Capacity and E… Defi… Meas… 7    
#>  39   765 F           5 Type Qualifier Alternate Binaural or … Defi… Dete… 7    
#>  40   765 F           5 Type Qualifier Alternate Binaural or … Incl… Soun… 7    
#>  41   766 F           5 Type Qualifier Anthropometric Charact… Defi… Meas… 8    
#>  42   767 F           5 Type Qualifier Aphasia (Assessment)    Defi… Meas… NA   
#>  43   768 F           5 Type Qualifier Aphasia (Treatment)     Defi… Appl… NA   
#>  44   769 F           5 Type Qualifier Articulation/Phonology… Defi… Meas… NA   
#>  45   770 F           5 Type Qualifier Articulation/Phonology… Defi… Appl… NA   
#>  46   771 F           5 Type Qualifier Assistive Listening De… Defi… Assi… 5    
#>  47   772 F           5 Type Qualifier Assistive Listening Sy… Defi… Meas… 4    
#>  48   773 F           5 Type Qualifier Assistive, Adaptive, S… Expl… Devi… 9    
#>  49   774 F           5 Type Qualifier Auditory Evoked Potent… Defi… Meas… L    
#>  50   775 F           5 Type Qualifier Auditory Processing (A… Defi… Eval… NA   
#>  51   776 F           5 Type Qualifier Auditory Processing (T… Defi… Appl… NA   
#>  52   777 F           5 Type Qualifier Augmentative/Alternati… Defi… Dete… NA   
#>  53   777 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  54   778 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  55   779 F           5 Type Qualifier Aural Rehabilitation    Defi… Appl… 5    
#>  56   780 F           5 Type Qualifier Aural Rehabilitation S… Defi… Meas… P    
#>  57   781 F           5 Type Qualifier Bathing/Showering       Incl… Incl… 0    
#>  58   782 F           5 Type Qualifier Bathing/Showering Tech… Defi… Acti… 0    
#>  59   783 F           5 Type Qualifier Bed Mobility (Assessme… Defi… Tran… NA   
#>  60   784 F           5 Type Qualifier Bed Mobility (Treatmen… Defi… Exer… NA   
#>  61   785 F           5 Type Qualifier Bedside Swallowing and… Incl… Beds… H    
#>  62   786 F           5 Type Qualifier Bekesy Audiometry       Defi… Uses… 3    
#>  63   787 F           5 Type Qualifier Binaural Electroacoust… Defi… Dete… 6    
#>  64   788 F           5 Type Qualifier Binaural Hearing Aid (… Defi… Meas… NA   
#>  65   788 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Meas… NA   
#>  66   789 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Assi… NA   
#>  67   790 F           5 Type Qualifier Bithermal, Binaural Ca… Defi… Meas… 0    
#>  68   791 F           5 Type Qualifier Bithermal, Monaural Ca… Defi… Meas… 1    
#>  69   792 F           5 Type Qualifier Brief Tone Stimuli      Defi… Meas… R    
#>  70   793 F           5 Type Qualifier Cerumen Management      Defi… Incl… 3    
#>  71   794 F           5 Type Qualifier Cochlear Implant        Defi… Meas… 0    
#>  72   795 F           5 Type Qualifier Cochlear Implant Rehab… Defi… Appl… 0    
#>  73   796 F           5 Type Qualifier Communicative/Cognitiv… Defi… Meas… NA   
#>  74   796 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  75   797 F           5 Type Qualifier Communicative/Cognitiv… Defi… Acti… NA   
#>  76   797 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  77   798 F           5 Type Qualifier Computerized Dynamic P… Defi… Meas… 6    
#>  78   799 F           5 Type Qualifier Conditioned Play Audio… Defi… Beha… 4    
#>  79   799 F           5 Type Qualifier Conditioned Play Audio… Expl… Obta… 4    
#>  80   800 F           5 Type Qualifier Coordination/Dexterity… Defi… Meas… NA   
#>  81   800 F           5 Type Qualifier Coordination/Dexterity… Expl… Dext… NA   
#>  82   801 F           5 Type Qualifier Coordination/Dexterity… Defi… Exer… NA   
#>  83   802 F           5 Type Qualifier Cranial Nerve Integrity Defi… Meas… 9    
#>  84   803 F           5 Type Qualifier Dichotic Stimuli        Defi… Meas… T    
#>  85   804 F           5 Type Qualifier Distorted Speech        Defi… Meas… S    
#>  86   805 F           5 Type Qualifier Dix-Hallpike Dynamic    Defi… Meas… 5    
#>  87   806 F           5 Type Qualifier Dressing                Incl… Incl… 1    
#>  88   807 F           5 Type Qualifier Dressing Techniques     Defi… Acti… 1    
#>  89   808 F           5 Type Qualifier Dynamic Orthosis        Incl… Incl… 6    
#>  90   809 F           5 Type Qualifier Ear Canal Probe Microp… Defi… Real… 1    
#>  91   810 F           5 Type Qualifier Ear Protector Attentua… Defi… Meas… 7    
#>  92   811 F           5 Type Qualifier Electrocochleography    Defi… Meas… K    
#>  93   812 F           5 Type Qualifier Environmental, Home an… Defi… Meas… B    
#>  94   813 F           5 Type Qualifier Ergonomics and Body Me… Defi… Ergo… C    
#>  95   814 F           5 Type Qualifier Eustachian Tube Functi… Defi… Meas… F    
#>  96   815 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… N    
#>  97   816 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… M    
#>  98   817 F           5 Type Qualifier Facial Nerve Function   Defi… Meas… 7    
#>  99   818 F           5 Type Qualifier Feeding/Eating (Assess… Incl… Incl… NA   
#> 100   819 F           5 Type Qualifier Feeding/Eating (Treatm… Defi… Exer… NA   
#> 101   820 F           5 Type Qualifier Filtered Speech         Defi… Uses… 0    
#> 102   821 F           5 Type Qualifier Fluency (Assessment)    Defi… Meas… NA   
#> 103   822 F           5 Type Qualifier Fluency (Treatment)     Defi… Appl… NA   
#> 104   823 F           5 Type Qualifier Gait and/or Balance     Defi… Meas… D    
#> 105   824 F           5 Type Qualifier Gait Training/Function… Defi… Exer… 9    
#> 106   825 F           5 Type Qualifier Grooming/Personal Hygi… Incl… Incl… NA   
#> 107   826 F           5 Type Qualifier Grooming/Personal Hygi… Defi… Acti… NA   
#> 108   827 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 0    
#> 109   827 F           5 Type Qualifier Hearing and Related Di… Incl… Incl… 0    
#> 110   828 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 1    
#> 111   829 F           5 Type Qualifier Hearing Screening       Defi… Pass… 0    
#> 112   830 F           5 Type Qualifier Home Management (Asses… Defi… Obta… NA   
#> 113   830 F           5 Type Qualifier Home Management (Asses… Incl… Incl… NA   
#> 114   831 F           5 Type Qualifier Home Management (Treat… Defi… Acti… NA   
#> 115   831 F           5 Type Qualifier Home Management (Treat… Incl… Incl… NA   
#> 116   832 F           5 Type Qualifier Instrumental Swallowin… Defi… Meas… J    
#> 117   832 F           5 Type Qualifier Instrumental Swallowin… Expl… Meth… J    
#> 118   833 F           5 Type Qualifier Integumentary Integrity Incl… Incl… 1    
#> 119   834 F           5 Type Qualifier Manual Therapy Techniq… Defi… Tech… 7    
#> 120   834 F           5 Type Qualifier Manual Therapy Techniq… Incl… Incl… 7    
#> 121   835 F           5 Type Qualifier Masking Patterns        Defi… Meas… W    
#> 122   836 F           5 Type Qualifier Monaural Electroacoust… Defi… Dete… 8    
#> 123   837 F           5 Type Qualifier Monaural Hearing Aid (… Defi… Meas… NA   
#> 124   837 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Meas… NA   
#> 125   838 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Assi… NA   
#> 126   839 F           5 Type Qualifier Motor Function (Assess… Defi… Meas… NA   
#> 127   839 F           5 Type Qualifier Motor Function (Assess… Incl… Incl… NA   
#> 128   840 F           5 Type Qualifier Motor Function (Treatm… Defi… Exer… NA   
#> 129   841 F           5 Type Qualifier Motor Speech (Assessme… Defi… Meas… NA   
#> 130   842 F           5 Type Qualifier Motor Speech (Treatmen… Defi… Appl… NA   
#> 131   843 F           5 Type Qualifier Muscle Performance (As… Defi… Meas… NA   
#> 132   843 F           5 Type Qualifier Muscle Performance (As… Expl… Musc… NA   
#> 133   844 F           5 Type Qualifier Muscle Performance (Tr… Defi… Exer… NA   
#> 134   844 F           5 Type Qualifier Muscle Performance (Tr… Expl… Musc… NA   
#> 135   845 F           5 Type Qualifier Neuromotor Development  Defi… Meas… D    
#> 136   846 F           5 Type Qualifier Non-invasive Instrumen… Defi… Inst… N    
#> 137   847 F           5 Type Qualifier Nonspoken Language (As… Defi… Meas… NA   
#> 138   848 F           5 Type Qualifier Nonspoken Language (Tr… Defi… Appl… NA   
#> 139   849 F           5 Type Qualifier Oral Peripheral Mechan… Defi… Stru… P    
#> 140   850 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Meas… NA   
#> 141   851 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Appl… NA   
#> 142   852 F           5 Type Qualifier Oscillating Tracking    Defi… Meas… 3    
#> 143   853 F           5 Type Qualifier Other Therapy Techniqu… Defi… Tech… Y    
#> 144   854 F           5 Type Qualifier Pain                    Defi… Meas… F    
#> 145   854 F           5 Type Qualifier Pain                    Incl… Incl… F    
#> 146   855 F           5 Type Qualifier Perceptual Processing … Defi… Meas… NA   
#> 147   856 F           5 Type Qualifier Perceptual Processing … Defi… Exer… NA   
#> 148   856 F           5 Type Qualifier Perceptual Processing … Expl… Incl… NA   
#> 149   856 F           5 Type Qualifier Perceptual Processing … Incl… Incl… NA   
#> 150   857 F           5 Type Qualifier Performance Intensity … Defi… Meas… Q    
#> 151   858 F           5 Type Qualifier Postural Control        Defi… Exer… 3    
#> 152   859 F           5 Type Qualifier Prosthesis              Defi… Arti… 8    
#> 153   859 F           5 Type Qualifier Prosthesis              Incl… Limb… 8    
#> 154   860 F           5 Type Qualifier Psychosocial Skills (A… Defi… The … NA   
#> 155   860 F           5 Type Qualifier Psychosocial Skills (A… Incl… Incl… NA   
#> 156   861 F           5 Type Qualifier Psychosocial Skills (T… Defi… The … NA   
#> 157   861 F           5 Type Qualifier Psychosocial Skills (T… Incl… Incl… NA   
#> 158   862 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 1    
#> 159   863 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 2    
#> 160   864 F           5 Type Qualifier Pure Tone Stenger       Defi… Meas… C    
#> 161   865 F           5 Type Qualifier Range of Motion and Jo… Defi… Meas… 5    
#> 162   865 F           5 Type Qualifier Range of Motion and Jo… Expl… Rang… 5    
#> 163   866 F           5 Type Qualifier Range of Motion and Jo… Defi… Exer… 0    
#> 164   867 F           5 Type Qualifier Receptive/Expressive L… Defi… Meas… NA   
#> 165   868 F           5 Type Qualifier Receptive/Expressive L… Defi… Appl… NA   
#> 166   869 F           5 Type Qualifier Reflex Integrity        Defi… Meas… G    
#> 167   870 F           5 Type Qualifier Select Picture Audiome… Defi… Esta… 5    
#> 168   871 F           5 Type Qualifier Sensorineural Acuity L… Defi… Meas… 4    
#> 169   872 F           5 Type Qualifier Sensory Aids            Defi… Dete… 5    
#> 170   873 F           5 Type Qualifier Sensory Awareness/Proc… Incl… Incl… 6    
#> 171   874 F           5 Type Qualifier Short Increment Sensit… Defi… Meas… 9    
#> 172   875 F           5 Type Qualifier Sinusoidal Vertical Ax… Defi… Meas… 4    
#> 173   876 F           5 Type Qualifier Somatosensory Evoked P… Defi… Meas… 9    
#> 174   877 F           5 Type Qualifier Speech and/or Language… Defi… Iden… 6    
#> 175   878 F           5 Type Qualifier Speech Threshold        Defi… Meas… 1    
#> 176   879 F           5 Type Qualifier Speech-Language Pathol… Defi… Prov… 1    
#> 177   880 F           5 Type Qualifier Speech-Language Pathol… Defi… Appl… 2    
#> 178   881 F           5 Type Qualifier Speech/Word Recognition Defi… Meas… 2    
#> 179   882 F           5 Type Qualifier Staggered Spondaic Word Defi… Meas… 3    
#> 180   883 F           5 Type Qualifier Static Orthosis         Incl… Incl… 7    
#> 181   884 F           5 Type Qualifier Stenger                 Defi… Meas… B    
#> 182   885 F           5 Type Qualifier Swallowing Dysfunction  Defi… Acti… D    
#> 183   885 F           5 Type Qualifier Swallowing Dysfunction  Incl… Incl… D    
#> 184   886 F           5 Type Qualifier Synthetic Sentence Ide… Defi… Meas… 5    
#> 185   887 F           5 Type Qualifier Temporal Ordering of S… Defi… Meas… V    
#> 186   888 F           5 Type Qualifier Therapeutic Exercise    Defi… Exer… 6    
#> 187   888 F           5 Type Qualifier Therapeutic Exercise    Incl… Incl… 6    
#> 188   889 F           5 Type Qualifier Tinnitus Masker (Asses… Defi… Dete… NA   
#> 189   890 F           5 Type Qualifier Tinnitus Masker (Treat… Expl… Used… NA   
#> 190   891 F           5 Type Qualifier Tone Decay              Defi… Meas… 8    
#> 191   892 F           5 Type Qualifier Transfer                Defi… Tran… C    
#> 192   893 F           5 Type Qualifier Transfer Training       Defi… Exer… 8    
#> 193   894 F           5 Type Qualifier Tympanometry            Defi… Meas… D    
#> 194   895 F           5 Type Qualifier Unithermal Binaural Sc… Defi… Meas… 2    
#> 195   896 F           5 Type Qualifier Ventilation, Respirati… Defi… Meas… G    
#> 196   896 F           5 Type Qualifier Ventilation, Respirati… Incl… Incl… G    
#> 197   897 F           5 Type Qualifier Vestibular              Defi… Appl… 0    
#> 198   898 F           5 Type Qualifier Visual Motor Integrati… Defi… Coor… NA   
#> 199   899 F           5 Type Qualifier Visual Motor Integrati… Defi… Exer… NA   
#> 200   900 F           5 Type Qualifier Visual Reinforcement A… Defi… Beha… 6    
#> 201   900 F           5 Type Qualifier Visual Reinforcement A… Incl… Incl… 6    
#> 202   901 F           5 Type Qualifier Vocational Activities … Defi… Meas… NA   
#> 203   901 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 204   902 F           5 Type Qualifier Vocational Activities … Defi… Acti… NA   
#> 205   902 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 206   903 F           5 Type Qualifier Voice (Assessment)      Defi… Meas… NA   
#> 207   904 F           5 Type Qualifier Voice (Treatment)       Defi… Appl… NA   
#> 208   905 F           5 Type Qualifier Voice Prosthetic (Asse… Defi… Dete… NA   
#> 209   906 F           5 Type Qualifier Voice Prosthetic (Trea… Incl… Incl… NA   
#> 210   907 F           5 Type Qualifier Wheelchair Mobility (A… Defi… Meas… NA   
#> 211   908 F           5 Type Qualifier Wheelchair Mobility (T… Defi… Mana… NA   
#> 212   909 F           5 Type Qualifier Wound Management        Incl… Incl… 5    
#> 213   963 X           5 Approach       External                Defi… Proc… X    
#> 214   964 X           5 Approach       Open                    Defi… Cutt… 0    
#> 215   965 X           5 Approach       Percutaneous            Defi… Entr… 3    
#> 216   966 X           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#> 217   967 X           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#> 218   968 X           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#> # A data frame: 1 × 6
#>   section   pos code  title label       definition                              
#>   <chr>   <int> <chr> <chr> <chr>       <chr>                                   
#> 1 B           3 1     Type  Fluoroscopy Single plane or bi-plane real time disp…
includes(label = "pro")
#> # A data frame: 218 × 8
#>     entry section   pos title          label                   field value code 
#>   * <int> <chr>   <int> <chr>          <chr>                   <chr> <chr> <chr>
#>   1   493 0           5 Approach       External                Defi… Proc… X    
#>   2   494 0           5 Approach       Open                    Defi… Cutt… 0    
#>   3   495 0           5 Approach       Percutaneous            Defi… Entr… 3    
#>   4   496 0           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>   5   497 0           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>   6   498 0           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>   7   499 0           5 Approach       Via Natural or Artific… Defi… Entr… F    
#>   8   659 1           5 Approach       External                Defi… Proc… X    
#>   9   660 1           5 Approach       Open                    Defi… Cutt… 0    
#>  10   661 1           5 Approach       Percutaneous            Defi… Entr… 3    
#>  11   662 1           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  12   663 1           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  13   664 1           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  14   672 2           5 Approach       External                Defi… Proc… X    
#>  15   676 3           5 Approach       External                Defi… Proc… X    
#>  16   677 3           5 Approach       Open                    Defi… Cutt… 0    
#>  17   678 3           5 Approach       Percutaneous            Defi… Entr… 3    
#>  18   679 3           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  19   680 3           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  20   681 3           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  21   704 4           5 Approach       External                Defi… Proc… X    
#>  22   705 4           5 Approach       Open                    Defi… Cutt… 0    
#>  23   706 4           5 Approach       Percutaneous            Defi… Entr… 3    
#>  24   707 4           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  25   708 4           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  26   709 4           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  27   725 7           5 Approach       External                Defi… Proc… X    
#>  28   727 8           5 Approach       External                Defi… Proc… X    
#>  29   728 8           5 Approach       Percutaneous            Defi… Entr… 3    
#>  30   729 8           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  31   730 8           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  32   731 8           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  33   733 9           5 Approach       External                Defi… Proc… X    
#>  34   761 F           5 Type Qualifier Acoustic Reflex Decay   Defi… Meas… J    
#>  35   761 F           5 Type Qualifier Acoustic Reflex Decay   Incl… Incl… J    
#>  36   762 F           5 Type Qualifier Acoustic Reflex Patter… Defi… Defi… G    
#>  37   763 F           5 Type Qualifier Acoustic Reflex Thresh… Defi… Dete… H    
#>  38   764 F           5 Type Qualifier Aerobic Capacity and E… Defi… Meas… 7    
#>  39   765 F           5 Type Qualifier Alternate Binaural or … Defi… Dete… 7    
#>  40   765 F           5 Type Qualifier Alternate Binaural or … Incl… Soun… 7    
#>  41   766 F           5 Type Qualifier Anthropometric Charact… Defi… Meas… 8    
#>  42   767 F           5 Type Qualifier Aphasia (Assessment)    Defi… Meas… NA   
#>  43   768 F           5 Type Qualifier Aphasia (Treatment)     Defi… Appl… NA   
#>  44   769 F           5 Type Qualifier Articulation/Phonology… Defi… Meas… NA   
#>  45   770 F           5 Type Qualifier Articulation/Phonology… Defi… Appl… NA   
#>  46   771 F           5 Type Qualifier Assistive Listening De… Defi… Assi… 5    
#>  47   772 F           5 Type Qualifier Assistive Listening Sy… Defi… Meas… 4    
#>  48   773 F           5 Type Qualifier Assistive, Adaptive, S… Expl… Devi… 9    
#>  49   774 F           5 Type Qualifier Auditory Evoked Potent… Defi… Meas… L    
#>  50   775 F           5 Type Qualifier Auditory Processing (A… Defi… Eval… NA   
#>  51   776 F           5 Type Qualifier Auditory Processing (T… Defi… Appl… NA   
#>  52   777 F           5 Type Qualifier Augmentative/Alternati… Defi… Dete… NA   
#>  53   777 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  54   778 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  55   779 F           5 Type Qualifier Aural Rehabilitation    Defi… Appl… 5    
#>  56   780 F           5 Type Qualifier Aural Rehabilitation S… Defi… Meas… P    
#>  57   781 F           5 Type Qualifier Bathing/Showering       Incl… Incl… 0    
#>  58   782 F           5 Type Qualifier Bathing/Showering Tech… Defi… Acti… 0    
#>  59   783 F           5 Type Qualifier Bed Mobility (Assessme… Defi… Tran… NA   
#>  60   784 F           5 Type Qualifier Bed Mobility (Treatmen… Defi… Exer… NA   
#>  61   785 F           5 Type Qualifier Bedside Swallowing and… Incl… Beds… H    
#>  62   786 F           5 Type Qualifier Bekesy Audiometry       Defi… Uses… 3    
#>  63   787 F           5 Type Qualifier Binaural Electroacoust… Defi… Dete… 6    
#>  64   788 F           5 Type Qualifier Binaural Hearing Aid (… Defi… Meas… NA   
#>  65   788 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Meas… NA   
#>  66   789 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Assi… NA   
#>  67   790 F           5 Type Qualifier Bithermal, Binaural Ca… Defi… Meas… 0    
#>  68   791 F           5 Type Qualifier Bithermal, Monaural Ca… Defi… Meas… 1    
#>  69   792 F           5 Type Qualifier Brief Tone Stimuli      Defi… Meas… R    
#>  70   793 F           5 Type Qualifier Cerumen Management      Defi… Incl… 3    
#>  71   794 F           5 Type Qualifier Cochlear Implant        Defi… Meas… 0    
#>  72   795 F           5 Type Qualifier Cochlear Implant Rehab… Defi… Appl… 0    
#>  73   796 F           5 Type Qualifier Communicative/Cognitiv… Defi… Meas… NA   
#>  74   796 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  75   797 F           5 Type Qualifier Communicative/Cognitiv… Defi… Acti… NA   
#>  76   797 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  77   798 F           5 Type Qualifier Computerized Dynamic P… Defi… Meas… 6    
#>  78   799 F           5 Type Qualifier Conditioned Play Audio… Defi… Beha… 4    
#>  79   799 F           5 Type Qualifier Conditioned Play Audio… Expl… Obta… 4    
#>  80   800 F           5 Type Qualifier Coordination/Dexterity… Defi… Meas… NA   
#>  81   800 F           5 Type Qualifier Coordination/Dexterity… Expl… Dext… NA   
#>  82   801 F           5 Type Qualifier Coordination/Dexterity… Defi… Exer… NA   
#>  83   802 F           5 Type Qualifier Cranial Nerve Integrity Defi… Meas… 9    
#>  84   803 F           5 Type Qualifier Dichotic Stimuli        Defi… Meas… T    
#>  85   804 F           5 Type Qualifier Distorted Speech        Defi… Meas… S    
#>  86   805 F           5 Type Qualifier Dix-Hallpike Dynamic    Defi… Meas… 5    
#>  87   806 F           5 Type Qualifier Dressing                Incl… Incl… 1    
#>  88   807 F           5 Type Qualifier Dressing Techniques     Defi… Acti… 1    
#>  89   808 F           5 Type Qualifier Dynamic Orthosis        Incl… Incl… 6    
#>  90   809 F           5 Type Qualifier Ear Canal Probe Microp… Defi… Real… 1    
#>  91   810 F           5 Type Qualifier Ear Protector Attentua… Defi… Meas… 7    
#>  92   811 F           5 Type Qualifier Electrocochleography    Defi… Meas… K    
#>  93   812 F           5 Type Qualifier Environmental, Home an… Defi… Meas… B    
#>  94   813 F           5 Type Qualifier Ergonomics and Body Me… Defi… Ergo… C    
#>  95   814 F           5 Type Qualifier Eustachian Tube Functi… Defi… Meas… F    
#>  96   815 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… N    
#>  97   816 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… M    
#>  98   817 F           5 Type Qualifier Facial Nerve Function   Defi… Meas… 7    
#>  99   818 F           5 Type Qualifier Feeding/Eating (Assess… Incl… Incl… NA   
#> 100   819 F           5 Type Qualifier Feeding/Eating (Treatm… Defi… Exer… NA   
#> 101   820 F           5 Type Qualifier Filtered Speech         Defi… Uses… 0    
#> 102   821 F           5 Type Qualifier Fluency (Assessment)    Defi… Meas… NA   
#> 103   822 F           5 Type Qualifier Fluency (Treatment)     Defi… Appl… NA   
#> 104   823 F           5 Type Qualifier Gait and/or Balance     Defi… Meas… D    
#> 105   824 F           5 Type Qualifier Gait Training/Function… Defi… Exer… 9    
#> 106   825 F           5 Type Qualifier Grooming/Personal Hygi… Incl… Incl… NA   
#> 107   826 F           5 Type Qualifier Grooming/Personal Hygi… Defi… Acti… NA   
#> 108   827 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 0    
#> 109   827 F           5 Type Qualifier Hearing and Related Di… Incl… Incl… 0    
#> 110   828 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 1    
#> 111   829 F           5 Type Qualifier Hearing Screening       Defi… Pass… 0    
#> 112   830 F           5 Type Qualifier Home Management (Asses… Defi… Obta… NA   
#> 113   830 F           5 Type Qualifier Home Management (Asses… Incl… Incl… NA   
#> 114   831 F           5 Type Qualifier Home Management (Treat… Defi… Acti… NA   
#> 115   831 F           5 Type Qualifier Home Management (Treat… Incl… Incl… NA   
#> 116   832 F           5 Type Qualifier Instrumental Swallowin… Defi… Meas… J    
#> 117   832 F           5 Type Qualifier Instrumental Swallowin… Expl… Meth… J    
#> 118   833 F           5 Type Qualifier Integumentary Integrity Incl… Incl… 1    
#> 119   834 F           5 Type Qualifier Manual Therapy Techniq… Defi… Tech… 7    
#> 120   834 F           5 Type Qualifier Manual Therapy Techniq… Incl… Incl… 7    
#> 121   835 F           5 Type Qualifier Masking Patterns        Defi… Meas… W    
#> 122   836 F           5 Type Qualifier Monaural Electroacoust… Defi… Dete… 8    
#> 123   837 F           5 Type Qualifier Monaural Hearing Aid (… Defi… Meas… NA   
#> 124   837 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Meas… NA   
#> 125   838 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Assi… NA   
#> 126   839 F           5 Type Qualifier Motor Function (Assess… Defi… Meas… NA   
#> 127   839 F           5 Type Qualifier Motor Function (Assess… Incl… Incl… NA   
#> 128   840 F           5 Type Qualifier Motor Function (Treatm… Defi… Exer… NA   
#> 129   841 F           5 Type Qualifier Motor Speech (Assessme… Defi… Meas… NA   
#> 130   842 F           5 Type Qualifier Motor Speech (Treatmen… Defi… Appl… NA   
#> 131   843 F           5 Type Qualifier Muscle Performance (As… Defi… Meas… NA   
#> 132   843 F           5 Type Qualifier Muscle Performance (As… Expl… Musc… NA   
#> 133   844 F           5 Type Qualifier Muscle Performance (Tr… Defi… Exer… NA   
#> 134   844 F           5 Type Qualifier Muscle Performance (Tr… Expl… Musc… NA   
#> 135   845 F           5 Type Qualifier Neuromotor Development  Defi… Meas… D    
#> 136   846 F           5 Type Qualifier Non-invasive Instrumen… Defi… Inst… N    
#> 137   847 F           5 Type Qualifier Nonspoken Language (As… Defi… Meas… NA   
#> 138   848 F           5 Type Qualifier Nonspoken Language (Tr… Defi… Appl… NA   
#> 139   849 F           5 Type Qualifier Oral Peripheral Mechan… Defi… Stru… P    
#> 140   850 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Meas… NA   
#> 141   851 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Appl… NA   
#> 142   852 F           5 Type Qualifier Oscillating Tracking    Defi… Meas… 3    
#> 143   853 F           5 Type Qualifier Other Therapy Techniqu… Defi… Tech… Y    
#> 144   854 F           5 Type Qualifier Pain                    Defi… Meas… F    
#> 145   854 F           5 Type Qualifier Pain                    Incl… Incl… F    
#> 146   855 F           5 Type Qualifier Perceptual Processing … Defi… Meas… NA   
#> 147   856 F           5 Type Qualifier Perceptual Processing … Defi… Exer… NA   
#> 148   856 F           5 Type Qualifier Perceptual Processing … Expl… Incl… NA   
#> 149   856 F           5 Type Qualifier Perceptual Processing … Incl… Incl… NA   
#> 150   857 F           5 Type Qualifier Performance Intensity … Defi… Meas… Q    
#> 151   858 F           5 Type Qualifier Postural Control        Defi… Exer… 3    
#> 152   859 F           5 Type Qualifier Prosthesis              Defi… Arti… 8    
#> 153   859 F           5 Type Qualifier Prosthesis              Incl… Limb… 8    
#> 154   860 F           5 Type Qualifier Psychosocial Skills (A… Defi… The … NA   
#> 155   860 F           5 Type Qualifier Psychosocial Skills (A… Incl… Incl… NA   
#> 156   861 F           5 Type Qualifier Psychosocial Skills (T… Defi… The … NA   
#> 157   861 F           5 Type Qualifier Psychosocial Skills (T… Incl… Incl… NA   
#> 158   862 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 1    
#> 159   863 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 2    
#> 160   864 F           5 Type Qualifier Pure Tone Stenger       Defi… Meas… C    
#> 161   865 F           5 Type Qualifier Range of Motion and Jo… Defi… Meas… 5    
#> 162   865 F           5 Type Qualifier Range of Motion and Jo… Expl… Rang… 5    
#> 163   866 F           5 Type Qualifier Range of Motion and Jo… Defi… Exer… 0    
#> 164   867 F           5 Type Qualifier Receptive/Expressive L… Defi… Meas… NA   
#> 165   868 F           5 Type Qualifier Receptive/Expressive L… Defi… Appl… NA   
#> 166   869 F           5 Type Qualifier Reflex Integrity        Defi… Meas… G    
#> 167   870 F           5 Type Qualifier Select Picture Audiome… Defi… Esta… 5    
#> 168   871 F           5 Type Qualifier Sensorineural Acuity L… Defi… Meas… 4    
#> 169   872 F           5 Type Qualifier Sensory Aids            Defi… Dete… 5    
#> 170   873 F           5 Type Qualifier Sensory Awareness/Proc… Incl… Incl… 6    
#> 171   874 F           5 Type Qualifier Short Increment Sensit… Defi… Meas… 9    
#> 172   875 F           5 Type Qualifier Sinusoidal Vertical Ax… Defi… Meas… 4    
#> 173   876 F           5 Type Qualifier Somatosensory Evoked P… Defi… Meas… 9    
#> 174   877 F           5 Type Qualifier Speech and/or Language… Defi… Iden… 6    
#> 175   878 F           5 Type Qualifier Speech Threshold        Defi… Meas… 1    
#> 176   879 F           5 Type Qualifier Speech-Language Pathol… Defi… Prov… 1    
#> 177   880 F           5 Type Qualifier Speech-Language Pathol… Defi… Appl… 2    
#> 178   881 F           5 Type Qualifier Speech/Word Recognition Defi… Meas… 2    
#> 179   882 F           5 Type Qualifier Staggered Spondaic Word Defi… Meas… 3    
#> 180   883 F           5 Type Qualifier Static Orthosis         Incl… Incl… 7    
#> 181   884 F           5 Type Qualifier Stenger                 Defi… Meas… B    
#> 182   885 F           5 Type Qualifier Swallowing Dysfunction  Defi… Acti… D    
#> 183   885 F           5 Type Qualifier Swallowing Dysfunction  Incl… Incl… D    
#> 184   886 F           5 Type Qualifier Synthetic Sentence Ide… Defi… Meas… 5    
#> 185   887 F           5 Type Qualifier Temporal Ordering of S… Defi… Meas… V    
#> 186   888 F           5 Type Qualifier Therapeutic Exercise    Defi… Exer… 6    
#> 187   888 F           5 Type Qualifier Therapeutic Exercise    Incl… Incl… 6    
#> 188   889 F           5 Type Qualifier Tinnitus Masker (Asses… Defi… Dete… NA   
#> 189   890 F           5 Type Qualifier Tinnitus Masker (Treat… Expl… Used… NA   
#> 190   891 F           5 Type Qualifier Tone Decay              Defi… Meas… 8    
#> 191   892 F           5 Type Qualifier Transfer                Defi… Tran… C    
#> 192   893 F           5 Type Qualifier Transfer Training       Defi… Exer… 8    
#> 193   894 F           5 Type Qualifier Tympanometry            Defi… Meas… D    
#> 194   895 F           5 Type Qualifier Unithermal Binaural Sc… Defi… Meas… 2    
#> 195   896 F           5 Type Qualifier Ventilation, Respirati… Defi… Meas… G    
#> 196   896 F           5 Type Qualifier Ventilation, Respirati… Incl… Incl… G    
#> 197   897 F           5 Type Qualifier Vestibular              Defi… Appl… 0    
#> 198   898 F           5 Type Qualifier Visual Motor Integrati… Defi… Coor… NA   
#> 199   899 F           5 Type Qualifier Visual Motor Integrati… Defi… Exer… NA   
#> 200   900 F           5 Type Qualifier Visual Reinforcement A… Defi… Beha… 6    
#> 201   900 F           5 Type Qualifier Visual Reinforcement A… Incl… Incl… 6    
#> 202   901 F           5 Type Qualifier Vocational Activities … Defi… Meas… NA   
#> 203   901 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 204   902 F           5 Type Qualifier Vocational Activities … Defi… Acti… NA   
#> 205   902 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 206   903 F           5 Type Qualifier Voice (Assessment)      Defi… Meas… NA   
#> 207   904 F           5 Type Qualifier Voice (Treatment)       Defi… Appl… NA   
#> 208   905 F           5 Type Qualifier Voice Prosthetic (Asse… Defi… Dete… NA   
#> 209   906 F           5 Type Qualifier Voice Prosthetic (Trea… Incl… Incl… NA   
#> 210   907 F           5 Type Qualifier Wheelchair Mobility (A… Defi… Meas… NA   
#> 211   908 F           5 Type Qualifier Wheelchair Mobility (T… Defi… Mana… NA   
#> 212   909 F           5 Type Qualifier Wound Management        Incl… Incl… 5    
#> 213   963 X           5 Approach       External                Defi… Proc… X    
#> 214   964 X           5 Approach       Open                    Defi… Cutt… 0    
#> 215   965 X           5 Approach       Percutaneous            Defi… Entr… 3    
#> 216   966 X           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#> 217   967 X           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#> 218   968 X           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#> # A data frame: 4 × 6
#>   section   pos code  title          label                              includes
#>   <chr>   <int> <chr> <chr>          <chr>                              <chr>   
#> 1 F           5 NA    Type Qualifier Perceptual Processing (Treatment)  Include…
#> 2 F           5 8     Type Qualifier Prosthesis                         Limb pr…
#> 3 F           5 6     Type Qualifier Sensory Awareness/Processing/Inte… Include…
#> 4 F           5 NA    Type Qualifier Voice Prosthetic (Treatment)       Include…
explanations(pos = 3, label = "destruction")
#> # A data frame: 218 × 8
#>     entry section   pos title          label                   field value code 
#>   * <int> <chr>   <int> <chr>          <chr>                   <chr> <chr> <chr>
#>   1   493 0           5 Approach       External                Defi… Proc… X    
#>   2   494 0           5 Approach       Open                    Defi… Cutt… 0    
#>   3   495 0           5 Approach       Percutaneous            Defi… Entr… 3    
#>   4   496 0           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>   5   497 0           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>   6   498 0           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>   7   499 0           5 Approach       Via Natural or Artific… Defi… Entr… F    
#>   8   659 1           5 Approach       External                Defi… Proc… X    
#>   9   660 1           5 Approach       Open                    Defi… Cutt… 0    
#>  10   661 1           5 Approach       Percutaneous            Defi… Entr… 3    
#>  11   662 1           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  12   663 1           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  13   664 1           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  14   672 2           5 Approach       External                Defi… Proc… X    
#>  15   676 3           5 Approach       External                Defi… Proc… X    
#>  16   677 3           5 Approach       Open                    Defi… Cutt… 0    
#>  17   678 3           5 Approach       Percutaneous            Defi… Entr… 3    
#>  18   679 3           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  19   680 3           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  20   681 3           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  21   704 4           5 Approach       External                Defi… Proc… X    
#>  22   705 4           5 Approach       Open                    Defi… Cutt… 0    
#>  23   706 4           5 Approach       Percutaneous            Defi… Entr… 3    
#>  24   707 4           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  25   708 4           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  26   709 4           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  27   725 7           5 Approach       External                Defi… Proc… X    
#>  28   727 8           5 Approach       External                Defi… Proc… X    
#>  29   728 8           5 Approach       Percutaneous            Defi… Entr… 3    
#>  30   729 8           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#>  31   730 8           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#>  32   731 8           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#>  33   733 9           5 Approach       External                Defi… Proc… X    
#>  34   761 F           5 Type Qualifier Acoustic Reflex Decay   Defi… Meas… J    
#>  35   761 F           5 Type Qualifier Acoustic Reflex Decay   Incl… Incl… J    
#>  36   762 F           5 Type Qualifier Acoustic Reflex Patter… Defi… Defi… G    
#>  37   763 F           5 Type Qualifier Acoustic Reflex Thresh… Defi… Dete… H    
#>  38   764 F           5 Type Qualifier Aerobic Capacity and E… Defi… Meas… 7    
#>  39   765 F           5 Type Qualifier Alternate Binaural or … Defi… Dete… 7    
#>  40   765 F           5 Type Qualifier Alternate Binaural or … Incl… Soun… 7    
#>  41   766 F           5 Type Qualifier Anthropometric Charact… Defi… Meas… 8    
#>  42   767 F           5 Type Qualifier Aphasia (Assessment)    Defi… Meas… NA   
#>  43   768 F           5 Type Qualifier Aphasia (Treatment)     Defi… Appl… NA   
#>  44   769 F           5 Type Qualifier Articulation/Phonology… Defi… Meas… NA   
#>  45   770 F           5 Type Qualifier Articulation/Phonology… Defi… Appl… NA   
#>  46   771 F           5 Type Qualifier Assistive Listening De… Defi… Assi… 5    
#>  47   772 F           5 Type Qualifier Assistive Listening Sy… Defi… Meas… 4    
#>  48   773 F           5 Type Qualifier Assistive, Adaptive, S… Expl… Devi… 9    
#>  49   774 F           5 Type Qualifier Auditory Evoked Potent… Defi… Meas… L    
#>  50   775 F           5 Type Qualifier Auditory Processing (A… Defi… Eval… NA   
#>  51   776 F           5 Type Qualifier Auditory Processing (T… Defi… Appl… NA   
#>  52   777 F           5 Type Qualifier Augmentative/Alternati… Defi… Dete… NA   
#>  53   777 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  54   778 F           5 Type Qualifier Augmentative/Alternati… Incl… Incl… NA   
#>  55   779 F           5 Type Qualifier Aural Rehabilitation    Defi… Appl… 5    
#>  56   780 F           5 Type Qualifier Aural Rehabilitation S… Defi… Meas… P    
#>  57   781 F           5 Type Qualifier Bathing/Showering       Incl… Incl… 0    
#>  58   782 F           5 Type Qualifier Bathing/Showering Tech… Defi… Acti… 0    
#>  59   783 F           5 Type Qualifier Bed Mobility (Assessme… Defi… Tran… NA   
#>  60   784 F           5 Type Qualifier Bed Mobility (Treatmen… Defi… Exer… NA   
#>  61   785 F           5 Type Qualifier Bedside Swallowing and… Incl… Beds… H    
#>  62   786 F           5 Type Qualifier Bekesy Audiometry       Defi… Uses… 3    
#>  63   787 F           5 Type Qualifier Binaural Electroacoust… Defi… Dete… 6    
#>  64   788 F           5 Type Qualifier Binaural Hearing Aid (… Defi… Meas… NA   
#>  65   788 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Meas… NA   
#>  66   789 F           5 Type Qualifier Binaural Hearing Aid (… Expl… Assi… NA   
#>  67   790 F           5 Type Qualifier Bithermal, Binaural Ca… Defi… Meas… 0    
#>  68   791 F           5 Type Qualifier Bithermal, Monaural Ca… Defi… Meas… 1    
#>  69   792 F           5 Type Qualifier Brief Tone Stimuli      Defi… Meas… R    
#>  70   793 F           5 Type Qualifier Cerumen Management      Defi… Incl… 3    
#>  71   794 F           5 Type Qualifier Cochlear Implant        Defi… Meas… 0    
#>  72   795 F           5 Type Qualifier Cochlear Implant Rehab… Defi… Appl… 0    
#>  73   796 F           5 Type Qualifier Communicative/Cognitiv… Defi… Meas… NA   
#>  74   796 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  75   797 F           5 Type Qualifier Communicative/Cognitiv… Defi… Acti… NA   
#>  76   797 F           5 Type Qualifier Communicative/Cognitiv… Incl… Incl… NA   
#>  77   798 F           5 Type Qualifier Computerized Dynamic P… Defi… Meas… 6    
#>  78   799 F           5 Type Qualifier Conditioned Play Audio… Defi… Beha… 4    
#>  79   799 F           5 Type Qualifier Conditioned Play Audio… Expl… Obta… 4    
#>  80   800 F           5 Type Qualifier Coordination/Dexterity… Defi… Meas… NA   
#>  81   800 F           5 Type Qualifier Coordination/Dexterity… Expl… Dext… NA   
#>  82   801 F           5 Type Qualifier Coordination/Dexterity… Defi… Exer… NA   
#>  83   802 F           5 Type Qualifier Cranial Nerve Integrity Defi… Meas… 9    
#>  84   803 F           5 Type Qualifier Dichotic Stimuli        Defi… Meas… T    
#>  85   804 F           5 Type Qualifier Distorted Speech        Defi… Meas… S    
#>  86   805 F           5 Type Qualifier Dix-Hallpike Dynamic    Defi… Meas… 5    
#>  87   806 F           5 Type Qualifier Dressing                Incl… Incl… 1    
#>  88   807 F           5 Type Qualifier Dressing Techniques     Defi… Acti… 1    
#>  89   808 F           5 Type Qualifier Dynamic Orthosis        Incl… Incl… 6    
#>  90   809 F           5 Type Qualifier Ear Canal Probe Microp… Defi… Real… 1    
#>  91   810 F           5 Type Qualifier Ear Protector Attentua… Defi… Meas… 7    
#>  92   811 F           5 Type Qualifier Electrocochleography    Defi… Meas… K    
#>  93   812 F           5 Type Qualifier Environmental, Home an… Defi… Meas… B    
#>  94   813 F           5 Type Qualifier Ergonomics and Body Me… Defi… Ergo… C    
#>  95   814 F           5 Type Qualifier Eustachian Tube Functi… Defi… Meas… F    
#>  96   815 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… N    
#>  97   816 F           5 Type Qualifier Evoked Otoacoustic Emi… Defi… Meas… M    
#>  98   817 F           5 Type Qualifier Facial Nerve Function   Defi… Meas… 7    
#>  99   818 F           5 Type Qualifier Feeding/Eating (Assess… Incl… Incl… NA   
#> 100   819 F           5 Type Qualifier Feeding/Eating (Treatm… Defi… Exer… NA   
#> 101   820 F           5 Type Qualifier Filtered Speech         Defi… Uses… 0    
#> 102   821 F           5 Type Qualifier Fluency (Assessment)    Defi… Meas… NA   
#> 103   822 F           5 Type Qualifier Fluency (Treatment)     Defi… Appl… NA   
#> 104   823 F           5 Type Qualifier Gait and/or Balance     Defi… Meas… D    
#> 105   824 F           5 Type Qualifier Gait Training/Function… Defi… Exer… 9    
#> 106   825 F           5 Type Qualifier Grooming/Personal Hygi… Incl… Incl… NA   
#> 107   826 F           5 Type Qualifier Grooming/Personal Hygi… Defi… Acti… NA   
#> 108   827 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 0    
#> 109   827 F           5 Type Qualifier Hearing and Related Di… Incl… Incl… 0    
#> 110   828 F           5 Type Qualifier Hearing and Related Di… Defi… Prov… 1    
#> 111   829 F           5 Type Qualifier Hearing Screening       Defi… Pass… 0    
#> 112   830 F           5 Type Qualifier Home Management (Asses… Defi… Obta… NA   
#> 113   830 F           5 Type Qualifier Home Management (Asses… Incl… Incl… NA   
#> 114   831 F           5 Type Qualifier Home Management (Treat… Defi… Acti… NA   
#> 115   831 F           5 Type Qualifier Home Management (Treat… Incl… Incl… NA   
#> 116   832 F           5 Type Qualifier Instrumental Swallowin… Defi… Meas… J    
#> 117   832 F           5 Type Qualifier Instrumental Swallowin… Expl… Meth… J    
#> 118   833 F           5 Type Qualifier Integumentary Integrity Incl… Incl… 1    
#> 119   834 F           5 Type Qualifier Manual Therapy Techniq… Defi… Tech… 7    
#> 120   834 F           5 Type Qualifier Manual Therapy Techniq… Incl… Incl… 7    
#> 121   835 F           5 Type Qualifier Masking Patterns        Defi… Meas… W    
#> 122   836 F           5 Type Qualifier Monaural Electroacoust… Defi… Dete… 8    
#> 123   837 F           5 Type Qualifier Monaural Hearing Aid (… Defi… Meas… NA   
#> 124   837 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Meas… NA   
#> 125   838 F           5 Type Qualifier Monaural Hearing Aid (… Expl… Assi… NA   
#> 126   839 F           5 Type Qualifier Motor Function (Assess… Defi… Meas… NA   
#> 127   839 F           5 Type Qualifier Motor Function (Assess… Incl… Incl… NA   
#> 128   840 F           5 Type Qualifier Motor Function (Treatm… Defi… Exer… NA   
#> 129   841 F           5 Type Qualifier Motor Speech (Assessme… Defi… Meas… NA   
#> 130   842 F           5 Type Qualifier Motor Speech (Treatmen… Defi… Appl… NA   
#> 131   843 F           5 Type Qualifier Muscle Performance (As… Defi… Meas… NA   
#> 132   843 F           5 Type Qualifier Muscle Performance (As… Expl… Musc… NA   
#> 133   844 F           5 Type Qualifier Muscle Performance (Tr… Defi… Exer… NA   
#> 134   844 F           5 Type Qualifier Muscle Performance (Tr… Expl… Musc… NA   
#> 135   845 F           5 Type Qualifier Neuromotor Development  Defi… Meas… D    
#> 136   846 F           5 Type Qualifier Non-invasive Instrumen… Defi… Inst… N    
#> 137   847 F           5 Type Qualifier Nonspoken Language (As… Defi… Meas… NA   
#> 138   848 F           5 Type Qualifier Nonspoken Language (Tr… Defi… Appl… NA   
#> 139   849 F           5 Type Qualifier Oral Peripheral Mechan… Defi… Stru… P    
#> 140   850 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Meas… NA   
#> 141   851 F           5 Type Qualifier Orofacial Myofunctiona… Defi… Appl… NA   
#> 142   852 F           5 Type Qualifier Oscillating Tracking    Defi… Meas… 3    
#> 143   853 F           5 Type Qualifier Other Therapy Techniqu… Defi… Tech… Y    
#> 144   854 F           5 Type Qualifier Pain                    Defi… Meas… F    
#> 145   854 F           5 Type Qualifier Pain                    Incl… Incl… F    
#> 146   855 F           5 Type Qualifier Perceptual Processing … Defi… Meas… NA   
#> 147   856 F           5 Type Qualifier Perceptual Processing … Defi… Exer… NA   
#> 148   856 F           5 Type Qualifier Perceptual Processing … Expl… Incl… NA   
#> 149   856 F           5 Type Qualifier Perceptual Processing … Incl… Incl… NA   
#> 150   857 F           5 Type Qualifier Performance Intensity … Defi… Meas… Q    
#> 151   858 F           5 Type Qualifier Postural Control        Defi… Exer… 3    
#> 152   859 F           5 Type Qualifier Prosthesis              Defi… Arti… 8    
#> 153   859 F           5 Type Qualifier Prosthesis              Incl… Limb… 8    
#> 154   860 F           5 Type Qualifier Psychosocial Skills (A… Defi… The … NA   
#> 155   860 F           5 Type Qualifier Psychosocial Skills (A… Incl… Incl… NA   
#> 156   861 F           5 Type Qualifier Psychosocial Skills (T… Defi… The … NA   
#> 157   861 F           5 Type Qualifier Psychosocial Skills (T… Incl… Incl… NA   
#> 158   862 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 1    
#> 159   863 F           5 Type Qualifier Pure Tone Audiometry, … Defi… Air-… 2    
#> 160   864 F           5 Type Qualifier Pure Tone Stenger       Defi… Meas… C    
#> 161   865 F           5 Type Qualifier Range of Motion and Jo… Defi… Meas… 5    
#> 162   865 F           5 Type Qualifier Range of Motion and Jo… Expl… Rang… 5    
#> 163   866 F           5 Type Qualifier Range of Motion and Jo… Defi… Exer… 0    
#> 164   867 F           5 Type Qualifier Receptive/Expressive L… Defi… Meas… NA   
#> 165   868 F           5 Type Qualifier Receptive/Expressive L… Defi… Appl… NA   
#> 166   869 F           5 Type Qualifier Reflex Integrity        Defi… Meas… G    
#> 167   870 F           5 Type Qualifier Select Picture Audiome… Defi… Esta… 5    
#> 168   871 F           5 Type Qualifier Sensorineural Acuity L… Defi… Meas… 4    
#> 169   872 F           5 Type Qualifier Sensory Aids            Defi… Dete… 5    
#> 170   873 F           5 Type Qualifier Sensory Awareness/Proc… Incl… Incl… 6    
#> 171   874 F           5 Type Qualifier Short Increment Sensit… Defi… Meas… 9    
#> 172   875 F           5 Type Qualifier Sinusoidal Vertical Ax… Defi… Meas… 4    
#> 173   876 F           5 Type Qualifier Somatosensory Evoked P… Defi… Meas… 9    
#> 174   877 F           5 Type Qualifier Speech and/or Language… Defi… Iden… 6    
#> 175   878 F           5 Type Qualifier Speech Threshold        Defi… Meas… 1    
#> 176   879 F           5 Type Qualifier Speech-Language Pathol… Defi… Prov… 1    
#> 177   880 F           5 Type Qualifier Speech-Language Pathol… Defi… Appl… 2    
#> 178   881 F           5 Type Qualifier Speech/Word Recognition Defi… Meas… 2    
#> 179   882 F           5 Type Qualifier Staggered Spondaic Word Defi… Meas… 3    
#> 180   883 F           5 Type Qualifier Static Orthosis         Incl… Incl… 7    
#> 181   884 F           5 Type Qualifier Stenger                 Defi… Meas… B    
#> 182   885 F           5 Type Qualifier Swallowing Dysfunction  Defi… Acti… D    
#> 183   885 F           5 Type Qualifier Swallowing Dysfunction  Incl… Incl… D    
#> 184   886 F           5 Type Qualifier Synthetic Sentence Ide… Defi… Meas… 5    
#> 185   887 F           5 Type Qualifier Temporal Ordering of S… Defi… Meas… V    
#> 186   888 F           5 Type Qualifier Therapeutic Exercise    Defi… Exer… 6    
#> 187   888 F           5 Type Qualifier Therapeutic Exercise    Incl… Incl… 6    
#> 188   889 F           5 Type Qualifier Tinnitus Masker (Asses… Defi… Dete… NA   
#> 189   890 F           5 Type Qualifier Tinnitus Masker (Treat… Expl… Used… NA   
#> 190   891 F           5 Type Qualifier Tone Decay              Defi… Meas… 8    
#> 191   892 F           5 Type Qualifier Transfer                Defi… Tran… C    
#> 192   893 F           5 Type Qualifier Transfer Training       Defi… Exer… 8    
#> 193   894 F           5 Type Qualifier Tympanometry            Defi… Meas… D    
#> 194   895 F           5 Type Qualifier Unithermal Binaural Sc… Defi… Meas… 2    
#> 195   896 F           5 Type Qualifier Ventilation, Respirati… Defi… Meas… G    
#> 196   896 F           5 Type Qualifier Ventilation, Respirati… Incl… Incl… G    
#> 197   897 F           5 Type Qualifier Vestibular              Defi… Appl… 0    
#> 198   898 F           5 Type Qualifier Visual Motor Integrati… Defi… Coor… NA   
#> 199   899 F           5 Type Qualifier Visual Motor Integrati… Defi… Exer… NA   
#> 200   900 F           5 Type Qualifier Visual Reinforcement A… Defi… Beha… 6    
#> 201   900 F           5 Type Qualifier Visual Reinforcement A… Incl… Incl… 6    
#> 202   901 F           5 Type Qualifier Vocational Activities … Defi… Meas… NA   
#> 203   901 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 204   902 F           5 Type Qualifier Vocational Activities … Defi… Acti… NA   
#> 205   902 F           5 Type Qualifier Vocational Activities … Incl… Incl… NA   
#> 206   903 F           5 Type Qualifier Voice (Assessment)      Defi… Meas… NA   
#> 207   904 F           5 Type Qualifier Voice (Treatment)       Defi… Appl… NA   
#> 208   905 F           5 Type Qualifier Voice Prosthetic (Asse… Defi… Dete… NA   
#> 209   906 F           5 Type Qualifier Voice Prosthetic (Trea… Incl… Incl… NA   
#> 210   907 F           5 Type Qualifier Wheelchair Mobility (A… Defi… Meas… NA   
#> 211   908 F           5 Type Qualifier Wheelchair Mobility (T… Defi… Mana… NA   
#> 212   909 F           5 Type Qualifier Wound Management        Incl… Incl… 5    
#> 213   963 X           5 Approach       External                Defi… Proc… X    
#> 214   964 X           5 Approach       Open                    Defi… Cutt… 0    
#> 215   965 X           5 Approach       Percutaneous            Defi… Entr… 3    
#> 216   966 X           5 Approach       Percutaneous Endoscopic Defi… Entr… 4    
#> 217   967 X           5 Approach       Via Natural or Artific… Defi… Entr… 7    
#> 218   968 X           5 Approach       Via Natural or Artific… Defi… Entr… 8    
#> # A data frame: 2 × 6
#>   section   pos code  title     label       explanation                         
#>   <chr>   <int> <chr> <chr>     <chr>       <chr>                               
#> 1 0           3 5     Operation Destruction None of the body part is physically…
#> 2 X           3 5     Operation Destruction None of the body part is physically…
```
