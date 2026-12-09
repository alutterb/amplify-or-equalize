"""The queries of the analysis plan (analysis/plan.md), written in OpenAlex's query language.

Each entry is a name and a query. The name is also the name of the file the response is saved in,
under analysis/data/raw/. The measurement a query belongs to is the start of its name.
"""

YEARS = "by year from 2015–2025"
INDEPENDENT = 'raw affiliation has "independent researcher"'
INDEPENDENT_WIDE = 'raw affiliation has ("independent researcher" OR "independent scholar")'
UNIVERSITY = "institution type is [education](education)"
JOURNAL = "source type is [journal](journal)"
# Ten words that language models overuse, searched exactly as written (quotes turn stemming off).
MARKERS = (
    '("delve" OR "delves" OR "delved" OR "delving" OR "underscores" OR "showcasing" '
    'OR "intricate" OR "meticulously" OR "pivotal" OR "realm")'
)

QUERIES = {
    # M0. Who publishes, by kind of institution.
    "m0_institution_types": f"get the count of articles {YEARS} and institution type",
    # M1. The door. The first two are the smallest version of the experiment.
    "m1_independent": f"get the count of articles where {INDEPENDENT} {YEARS}",
    "m1_university": f"get the count of articles where {UNIVERSITY} {YEARS}",
    "m1_independent_wide": f"get the count of articles where {INDEPENDENT_WIDE} {YEARS}",
    "m1_independent_solo": f"get the count of articles where {INDEPENDENT} and authors count is 1 {YEARS}",
    "m1_independent_journal": f"get the count of articles where {INDEPENDENT} and {JOURNAL} {YEARS}",
    "m1_university_journal": f"get the count of articles where {UNIVERSITY} and {JOURNAL} {YEARS}",
    # M2. Who uses the writing help.
    "m2_independent_marker": f"get the count of articles where {INDEPENDENT} and abstract has {MARKERS} {YEARS}",
    "m2_independent_abstract": f"get the count of articles where {INDEPENDENT} and it has an abstract {YEARS}",
    "m2_university_marker": f"get the count of articles where {UNIVERSITY} and abstract has {MARKERS} {YEARS}",
    "m2_university_abstract": f"get the count of articles where {UNIVERSITY} and it has an abstract {YEARS}",
    # M3. Across fields.
    "m3_independent_field": f"get the count of articles where {INDEPENDENT} {YEARS} and field",
    "m3_university_field": f"get the count of articles where {UNIVERSITY} {YEARS} and field",
    "m3_independent_marker_field": (
        f"get the count of articles where {INDEPENDENT} and abstract has {MARKERS} {YEARS} and field"
    ),
    "m3_independent_abstract_field": (
        f"get the count of articles where {INDEPENDENT} and it has an abstract {YEARS} and field"
    ),
    # M4. Reach.
    "m4_independent_top": f"get the count and percent top 10% cited of articles where {INDEPENDENT} {YEARS}",
    "m4_all_top": f"get the count and percent top 10% cited of articles {YEARS}",
}

# The riskiest step: run these first.
SMALLEST = ["m0_institution_types", "m1_independent", "m1_university"]

# Added on 8 December 2026 after the queries above had been run (second amendment of the plan).
TOP = "get the count and percent top 10% cited of articles"
FOLLOWUPS = {
    "m4_university_top": f"{TOP} where {UNIVERSITY} {YEARS}",
    "f1_independent_source_2023": f"{TOP} from 2023 where {INDEPENDENT} by source",
    "f1_independent_source_2024": f"{TOP} from 2024 where {INDEPENDENT} by source",
    "f1_independent_source_2025": f"{TOP} from 2025 where {INDEPENDENT} by source",
    "f1_independent_solo_source_2024": (
        f"get the count of articles from 2024 where {INDEPENDENT} and authors count is 1 by source"
    ),
    "f1_independent_solo_source_2025": (
        f"get the count of articles from 2025 where {INDEPENDENT} and authors count is 1 by source"
    ),
    "f1_independent_marker_source_2024": (
        f"get the count of articles from 2024 where {INDEPENDENT} and abstract has {MARKERS} by source"
    ),
    # Third amendment. S4306400562 is the repository Zenodo.
    "f2_zenodo_all": f"get the count of articles where source is S4306400562 {YEARS}",
    "f2_no_institution": f"get the count of articles where institution is unknown {YEARS}",
    # Fifth amendment.
    "f3_university_solo": f"get the count of articles where {UNIVERSITY} and authors count is 1 {YEARS}",
    "f3_all_solo": f"get the count of articles where authors count is 1 {YEARS}",
    "f3_independent_solo_marker": (
        f"get the count of articles where {INDEPENDENT} and authors count is 1 and abstract has {MARKERS} {YEARS}"
    ),
    "f3_independent_solo_abstract": (
        f"get the count of articles where {INDEPENDENT} and authors count is 1 and it has an abstract {YEARS}"
    ),
}

# The economics round (analysis/plan-economics.md). M1's two queries with 2026 added, then the
# same two split by field.
YEARS_2026 = "by year from 2015–2026"
ECONOMICS = {
    "e1_independent_2026": f"get the count of articles where {INDEPENDENT} {YEARS_2026}",
    "e1_university_2026": f"get the count of articles where {UNIVERSITY} {YEARS_2026}",
    "e1_independent_field_2026": f"get the count of articles where {INDEPENDENT} {YEARS_2026} and field",
    "e1_university_field_2026": f"get the count of articles where {UNIVERSITY} {YEARS_2026} and field",
}

# Second amendment of analysis/plan-economics.md. fields/31 is the field Physics and Astronomy.
ECONOMICS_FOLLOWUPS = {
    "e2_independent_journal_field_2026": (
        f"get the count of articles where {INDEPENDENT} and {JOURNAL} {YEARS_2026} and field"
    ),
    "e2_university_journal_field_2026": (
        f"get the count of articles where {UNIVERSITY} and {JOURNAL} {YEARS_2026} and field"
    ),
    "e2_independent_physics_source_2026": (
        f"get the count of articles from 2026 where {INDEPENDENT} "
        "and field is [Physics and Astronomy](fields/31) by source"
    ),
}
