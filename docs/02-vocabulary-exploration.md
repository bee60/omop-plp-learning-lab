# 02 — Clinical Vocabulary Exploration

## Objective

Investigate how coal workers' pneumoconiosis (CWP)
and occupational mining exposure are represented
within OMOP standardized clinical vocabularies.

## Environment

- Tool: OHDSI ATLAS
- Instance: https://atlas-demo.ohdsi.org/#/home
- WebAPI endpoint: https://atlas-demo.ohdsi.org/WebAPI/
- Exploration date: 2026-12-12
- ATLAS release version: 2.14.1
- WebAPI release version: 2.14.0
- OMOP vocabulary version: v5.0 27-FEB-25
- Vocabulary source: OHDSIEVIDNET
- Record count source: Evidence network counts (OHDSIEVIDNET)
- Evidence source: Common Evidence Model (CEM)
- Database dialect: PostgreSQL
- CDM schema: synpuf5pct
- Vocabulary schema: unrestricted_vocabs
- Results schema: synpuf5pct_evinet_results

## Search Log

| Search Term | Results | Observations |
|---|---:|---|
| coal workers' pneumoconiosis | 6 | One standard condition concept identified. |
| silica dust | 2 | One drug concept and one observation concept; both non-standard. |
| black lung | 1 | Standard payer concept associated with the Division of Coal Mine Workers' Compensation (DCMWC). |
| coal miner | 1 | One standard concept displaying 90 records and 80 persons. |
| coal dust | TBD | Non-standard concepts identified, all displaying zero records. |
| occupational exposure | >100 | Relevant results include "Occupational exposure information panel" and "Occupational exposure to dust." |
| anthracosis | 2 | Both exact matches are non-standard and display zero records. |
| coalworkers' pneumoconiosis | 0 | No results returned using this search term. |
| occupational history | TBD | A Record Artifact concept was identified, displaying zero records. |

## Relevant Concepts

| Concept ID | Name | Vocabulary | Domain | Standard | Concept Class | Concept Code | Record Count | Person Count |
|---:|---|---|---|---|---|---|---:|---:|
| 400 | Division of Coal Mine Workers' Compensation (DCMWC) - Black Lung | SOPT | Payer | Yes | TBD | TBD | 0 | 0 |
| 252946 | Coal workers' pneumoconiosis | SNOMED | Condition | Yes | Disorder | TBD | 279960 | 58950 |
| 44827824 | Coal workers' pneumoconiosis | ICD9CM | Condition | No | TBD | 500 | 83900 | TBD |

## Concept Relationships

Initial vocabulary exploration identified standard and
non-standard condition concepts representing coal
workers' pneumoconiosis.

Explicit relationships connecting coal mining occupation,
occupational exposure, and disease diagnosis have not
yet been established through the searches performed.

Further investigation of source-to-standard mappings
and hierarchical concept relationships is required.

## Occupational Exposure Findings

Initial searches returned limited vocabulary concepts
directly relevant to occupational exposure associated
with coal workers' pneumoconiosis.

A standard concept representing "coal miner" was
identified, displaying 90 records and a person count
of 80 within the selected record count source.

The limited displayed utilization of this concept
warrants further investigation into alternative
representations of occupational mining history.

The ability to identify occupationally exposed
individuals independently of a documented disease
diagnosis has not yet been established.

Additional vocabulary exploration is required to
evaluate the representation of occupation, exposure
type, exposure duration, and occupational history.


## Data Quality Concerns

### DQ-01: Condition Occurrence Representation

The standard SNOMED condition concept for coal workers'
pneumoconiosis (Concept ID: 252946) displays a record
count of 279,960 and a person count of 58,950.

The corresponding legacy ICD9CM concept
(Concept ID: 44827824) displays a record count of 83,900.

The identified ICD-10 concept displays a record count
of zero. Given the US transition from ICD-9-CM to
ICD-10-CM in October 2015, further investigation
of contemporary source code representation is warranted.

The observed differences raise questions regarding
the representation of standardized clinical condition
occurrences relative to source diagnosis codes.

Further investigation is required to determine whether
these differences reflect:

- Source-to-standard vocabulary mapping
- Temporal coverage of contributing datasets
- Source diagnosis code retention
- ETL methodology
- Network-level aggregation methodology
- Clinical documentation and billing practices

These observations do not independently establish
missing clinical documentation or billing records.

### DQ-02: Occupational Exposure Representation

Initial vocabulary searches suggest potential challenges
in identifying occupationally exposed individuals
independently of a documented disease diagnosis.

This may affect the feasibility of defining an
occupationally exposed target population for
patient-level prediction.

### DQ-03: Administrative Representation

A standard payer concept was identified for the
Division of Coal Mine Workers' Compensation (DCMWC)
- Black Lung (Concept ID: 400).

The potential utility of administrative payer
information in characterizing occupational disease
populations warrants further investigation.

The identified payer concept displays zero records
and zero persons within the selected record count
source. Although the vocabulary supports this
administrative classification, its availability
for cohort development has not been established.

## Questions and Hypotheses

### Research Questions

1. What accounts for the differences in recorded occurrences between the standard SNOMED condition concept and corresponding ICD source concepts?

2. Which source concepts contribute to the standardized representation of coal workers' pneumoconiosis?

3. Why does the identified ICD-10 concept display zero records?

4. Can occupational mining exposure be identified independently of a documented CWP diagnosis?

5. Can administrative payer information supplement clinical and occupational exposure data?
   
6. To what extent does the availability of relevant vocabulary concepts correspond to their actual utilization within the underlying dataset?

7. How are the OHDSIEVIDNET record and person counts generated, and which contributing datasets and aggregation methodologies inform these counts?

8. Does the temporal distribution of standardized
CWP condition occurrences extend beyond the 2015
US transition to ICD-10-CM, and if so, how are
subsequent source diagnosis codes represented?


### Hypotheses

H1. Differences in occurrence counts may be attributable
to source-to-standard vocabulary mapping, ETL
methodology, or source data availability.

H2. Differences in healthcare infrastructure and
clinical documentation practices within rural
communities, including Appalachia, may contribute
to incomplete representation of occupational disease.

H3. Limited longitudinal follow-up may affect the
representation of disease progression and subsequent
condition occurrences.

H4. Occupational exposure may be more difficult to
identify in standardized observational data than
the resulting occupational disease.

H5. The presence of historical ICD9CM records and
absence of corresponding ICD-10 records may reflect
temporal limitations within contributing datasets,
differences in source code retention, or differences
in network-level aggregation methodology.

## Preliminary Conclusions

Initial vocabulary exploration confirms the presence
of standardized clinical concepts representing coal
workers' pneumoconiosis within the OMOP vocabulary.

Differences in displayed record counts between
standard and non-standard condition concepts warrant
further investigation into event-level representation
and source data provenance.

Additionally, the identification of occupational
exposure independently of disease diagnosis presents
a potential challenge for target population definition.

The discovery of an occupational disease-specific
payer concept provides an additional avenue for
investigation.

No causal explanation for the observed differences
has been established at this stage.

## Limitations

- Findings are based on preliminary vocabulary
  exploration within a single ATLAS environment.
- Displayed record counts have not been independently
  reconciled against the underlying OMOP database.
- Vocabulary search coverage is not exhaustive.
- Source-to-standard mapping relationships have not
  yet been fully evaluated.
- Geographic representation and rural healthcare
  documentation practices have not been evaluated.
- Vocabulary and record counts were retrieved using
  the OHDSIEVIDNET source configured within the
  public OHDSI ATLAS demonstration environment.
- The contributing datasets, aggregation methodology,
  temporal coverage, and geographic representation
  of the evidence network counts have not yet been
  established.
- Displayed network counts may not be directly
  reproducible using the patient-level synthetic
  CDM associated with the configured source.
- Standard and non-standard concept counts may
  represent overlapping clinical events.
- Displayed person counts have not been validated
  as deduplicated counts across contributing
  network datasets.

## Next Steps

- Validate source-to-standard concept mappings.
- Investigate source concept representation within
  standardized CWP condition occurrences.
- Evaluate temporal distribution of condition records.
- Expand occupational exposure vocabulary searches.
- Investigate the availability and utility of
  occupational disease-specific payer data.
- Assess implications for target cohort development.
- Investigate the provenance and aggregation
  methodology of OHDSIEVIDNET concept-level counts.

## References

- OHDSI ATLAS. Vocabulary exploration.
  Accessed December 12, 2026.
  Instance: https://atlas-demo.ohdsi.org/#/home

- OMOP Common Data Model Documentation.
  https://ohdsi.github.io/CommonDataModel/