# Second reading: kam-trees-50-1 (City of Kamloops Tree Protection Bylaw No. 50-1)

- **Reader:** an independent Claude subagent (claude-opus-5-5) working as second reader. It is in the same model family as the drafter. The reader did not see the drafting or any drafting notes. No human reviewed this reading.
- **Date:** 2026-12-23
- **Inputs used (only these):**
  - (a) The rule data: the `DATA`, `CLOSURE`, `GOLDEN` and `COMBOS` definitions in `tools/rules_kam-trees-50-1.py`, checked against `results/kam-trees-50-1-rules.json` (93 rules, which agree with `DATA`). The `targetEncoded` values were read from the JSON.
  - (b) The source text layer: `src-data/kamloops/50-1.txt`. Every line number below refers to this file.
  - (c) The contract `docs/rule-shape.md` and the checklist `docs/error-patterns.md`.
- **Mechanical pre-check by the reader:** every `quote` and every override `words` string is a verbatim substring of the source after whitespace normalisation. Page headers and the `(50-2)`/`(44-13)` margin tags were stripped first. Result: 0 failures. No row in the table is about a quote.
- **Order of checks** (from error-patterns.md): rule kinds (patterns 14, 15, 82, 93, 110, 111); definition links in both directions (18, 20); override edges, checking where each sits, its kind and its target (19, 40, 49, 53, 54, 63, 75, 94, 108); statements that narrow or widen their conditions (24, 52, 67, 102); every cited section checked against the text (26); carve-outs repeated in parallel branches (28, 31, 49, 65); empty or incomplete conditions (33–36, 45, 46, 98); and operative provisions with no rule.

## Scope calls

- **English only:** agreed. The bylaw is a municipal enactment in English only (lines 1–58). No bilingual check applies, so patterns 25, 44, 57, 65, 74, 76, 105, 112 and 120 do not apply.
- **Sections 1 and 3 not encoded:** agreed. Section 1 (line 40) is a citation clause. Section 3 (lines 45–58) is a table of divisions, and section 1.4 (lines 78–80) says headings do not define or limit anything. Neither attaches a norm. The other non-operative material is also correctly left out: the consolidation note (lines 7–20), the recital (lines 33–38), the signature block (lines 511–516) and the contact line (lines 542–543). Section 2 (the repeal, lines 42–43) is operative and is encoded (K501-2).
- **Operative provisions with no rule:** none found. Each operative sentence has a rule: 1.1–1.5, 2, 2.1 (19 terms), 3.1, 4.1–4.3, 5.1(a)–(h), 5.2, 6.1–6.5, 7.1 (three sentences), 7.2, 8.1–8.5, 9.1–9.5, 10.1, 11.1, 12.1–12.5, the Schedule "A" bullets and both footnotes. Some content is not separately encoded:
  - The 2.1 chapeau "unless the context otherwise requires" (line 87). See finding 17.
  - The Schedule "A" chapeaus at lines 522–524 and 547–548. See the conditions findings.
  - In 8.4 (lines 397–399), the applicant's ability to question the Director. It is folded into K501-8.4-B. That is acceptable.

## Findings

The table has one row for each sustained finding on one field. Row 17 covers the 19 rules of section 2.1 and is counted once.

| # | Rule id | Field | Verdict | What the source says | Source lines | Suggested correction |
|---|---|---|---|---|---|---|
| 1 | K501-9.3-B | kind | wrong (`permission`) | "Any requests in this regard **shall be made** to the Parks, Recreation, and Cultural Services Department". This directs where a request must go. It is not a grant of liberty. The rule's own statement says "must be made". | 414–416 | `duty` (or a procedural duty on any Person requesting Boulevard tree work). |
| 2 | K501-9.4-A | kind | wrong (`applicationGate`) | "any work **shall be undertaken only after** the entering into of a cost-sharing agreement". This directly bars the City from doing the 9.3 work before an agreement exists. It does not fix when another rule applies (pattern 82). | 420–425 | `prohibition` (actor: the City), keeping the conditions. If the gate reading is kept, record the strain in the statement or edge note. |
| 3 | K501-9.4-C | kind | wrong (two modalities in one rule) | "the City **may** obtain a survey, and the City **will bear** the cost of such survey". This is a discretionary power plus a cost-allocation obligation (pattern 93). | 427–429 | Split into K501-9.4-C (`power`: may obtain a survey) and K501-9.4-D (`duty`/cost allocation: the City bears the survey cost). |
| 4 | K501-6.5 | actor | wrong (narrowed) | The text is passive and does not name the holder: "Tree(s) identified in the permit may only be Cut Down strictly in accordance with the Tree Cutting Permit, and **any** Tree-damaging Activity may only be undertaken strictly in accordance with the … Permit". It binds whoever cuts those trees or does the activity, such as a contractor, not only the permit holder (pattern 114). | 348–351 | "any Person who Cuts Down a Tree identified in an issued Tree Cutting Permit or undertakes Tree-damaging Activity under it". |
| 5 | K501-2 | statement | wrong (adds, and convention unrecorded) | The text only repeals: "Bylaw No. 24-35, 1998, and all amendments thereto, are hereby repealed." It does not say this bylaw "replaces" the old one. The contract has no repeal kind, so `definition` is a convention, and its strain is not recorded (rule-shape, Marked gaps 3). | 42–43 | "Bylaw No. 24-35, 1998, and all its amendments are repealed. A repeal is carried as kind definition by convention; no repeal kind exists." Drop "this bylaw replaces it". |
| 6 | K501-2.1-TREE-DAMAGING-ACTIVITY | statement | wrong (qualifier moved) | Para (b): "Excessive pruning, crown raising, or topping of a Tree **or pruning a Tree** in a manner not in accordance with … ANSI A300". The ANSI qualifier attaches only to the second "pruning" limb. The statement "excessive or non-ANSI A300 pruning, crown raising or topping" carries "non-ANSI" over to crown raising and topping, and "excessive" over in the other direction (pattern 52/67). | 169–172 | "excessive pruning, crown raising or topping, or pruning not in accordance with ANSI A300". Optionally keep (a)'s "removing bark, denting, gouging" (line 166). |
| 7 | K501-4.1-b | statement | wrong (parallel-branch omission) | Exception (ii) requires that the Person "has **first** obtained a Tree Cutting Permit". K501-4.1-a keeps "first" in its edge note. K501-4.1-b's statement ("holds and strictly complies with") and its 6.2 edge note both drop it, so a permit obtained after the act would look sufficient (pattern 28). | 222–225 | "has first obtained, and strictly complies with, a Tree Cutting Permit …". Add "obtained before the act" to the 6.2 edge note. |
| 8 | K501-5.1-g | statement | wrong (narrowed) | "Located in a watercourse where **a** Person has obtained a permit to Cut Down the Tree(s) …". The statement says "where **the** Person holds a permit", which ties the permit to the exempt owner. The text accepts a permit obtained by any Person (pattern 102). | 271–272 | "where a Person (not necessarily the owner) has obtained a permit to Cut Down the Tree under the City's Watercourses Regulations Bylaw". |
| 9 | K501-5.2-A | statement | wrong (broadened) | The exemption ends "**provided that** whenever it is proposed by the City to Cut Down a Tree or carry out a Tree-damaging Activity, the proposed work shall first be reviewed and approved by the Director". The statement gives an unconditional whole-bylaw exemption and mentions the proviso only in the edge note. | 283–289 | Add: "For proposed Cutting Down of a Tree or Tree-damaging Activity, the exemption applies only if the Director has first reviewed and approved the work." |
| 10 | K501-5.2-B | statement | wrong | "the proposed work shall first be **reviewed and approved** by the Director". This requires approval before the work proceeds. It does not oblige the Director to approve. The statement "the Director must first review and approve" imposes a duty to approve. It also conflicts with the rule's actor ("the City"). | 287–289 | "Whenever the City proposes to Cut Down a Tree or carry out a Tree-damaging Activity, the City must not proceed until the Director has reviewed and approved the proposed work." Keep the actor as the City. |
| 11 | K501-6.4 | statement | wrong (modifier spread) | Para (d): "large stands of Trees will be clear-cut, creating **a significant visual impact or affecting wildlife habitat**". "Significant" modifies only the visual impact. The statement's "significant visual or wildlife-habitat impact" adds a significance threshold to the wildlife limb (pattern 67). | 345–346 | "… would be clear-cut, creating a significant visual impact or affecting wildlife habitat". |
| 12 | K501-9.2 | statement | wrong | The statement says "The Division Five exemptions do not apply to this prohibition." Section 5.2 is in Division Five and provides that "**The provisions of this bylaw** shall not apply to work carried out by or under the authority of the City on City Lands or … public works …". That reaches 9.2. Only 5.1 is limited to 4.1. | 245, 283–289 | "The section 5.1 exemptions do not apply to this prohibition; section 5.2 (City work) does." |
| 13 | K501-9.4-B | statement | wrong (hardened) | "Such costs shall be calculated by the City **taking into account** the percentages of the Tree on the Boulevard and on Private Lands". The statement says "calculated … **according to** the percentages". That turns a factor to be considered into a fixed apportionment. | 425–427 | "… calculated by the City taking into account the percentages of the Tree on the Boulevard and on the Private Lands". |
| 14 | K501-10.1-a | statement | wrong (unrecorded emendation) | "… in contravention of this bylaw that **attributes to** or results in a Tree being Cut Down". The statement silently reads this as "contributes to". The reading may be right, but the text's wording and the emendation should be stated, not substituted. | 438–441 | "… that 'attributes to' (read as contributes to) or results in …", or quote the text's wording. |
| 15 | K501-10.1-b | statement | wrong (unrecorded emendation) | The same chapeau as row 14: "attributes to or results in". | 438–441 | Same as row 14. |
| 16 | K501-SchA-12 | statement | wrong (care duty made a result duty) | "Where tunnelling has been used, **extreme care must be taken** when backfilling **to ensure** that no air pockets remain." The statement "backfilling must leave no air pockets" sets a strict outcome. | 605–606 | "Where tunnelling has been used, extreme care must be taken in backfilling to ensure no air pockets remain." |
| 17 | K501-2.1-* (all 19 definition rules) | conditions | wrong (shared chapeau omitted) | "In this bylaw, **unless the context otherwise requires**:" governs every 2.1 definition. None of the 19 rules records it (patterns 31, 36). Low impact, but it is the definitions' only express condition. | 87 | Add to each 2.1 rule: "Unless the context otherwise requires." |
| 18 | K501-1.2 | conditions | wrong (empty) | "**Unless otherwise defined herein**, all words or expressions …". This is an express condition (pattern 36). | 68–70 | `conditions = ["The word or expression is not defined in this bylaw."]` |
| 19 | K501-4.1-a | conditions | wrong | The provision attaches three "unless" carve-outs, (i)–(iii). None is in `conditions` (they are in the statement and the edges only; pattern 33). The one condition recorded, "The Tree is on any land in the City; the prohibition is not limited to Private Lands", is reviewer commentary and not attached by the text. | 210–231 | Replace with the three carve-outs: (i) not specifically exempt under Division Five for the Tree; (ii) no Tree Cutting Permit obtained first and strictly complied with, together with the bylaw; (iii) not complying with a Director's Division Seven requirement to Cut Down a Hazardous Tree. Move the territorial note into the statement if it is kept. |
| 20 | K501-4.1-b | conditions | wrong (empty) | The same three carve-outs govern paragraph (b) (the chapeau "unless the Person:" follows both (a) and (b)). | 210–231 | The same three conditions as row 19. Note in (ii) that the permit must "specifically permit … to Cut Down a Tree". |
| 21 | K501-5.2-A | conditions | wrong (proviso truncated) | "provided that whenever it is proposed by the City to Cut Down a Tree or carry out a Tree-damaging Activity, the proposed work shall first be reviewed and approved by the Director" is a condition of the exemption (pattern 98). The only condition recorded is "by or under the authority of the City". | 283–289 | Add: "Where the work is a proposed Cutting Down of a Tree or a Tree-damaging Activity, the Director has first reviewed and approved it." |
| 22 | K501-5.2-B | conditions | wrong (empty) | Trigger: "**whenever** it is proposed by the City to Cut Down a Tree or carry out a Tree-damaging Activity" (pattern 33). | 287–289 | `["The City proposes to Cut Down a Tree or carry out a Tree-damaging Activity."]` |
| 23 | K501-6.4 | conditions | wrong | (1) Condition 2, "A refusal … can be reconsidered by Council under Division Eight", comes from section 8.1, not 6.4 (pattern 66). (2) The internal carve-out of para (b), "unless a development permit has been issued under the City's Riparian Areas Regulation Development Permit Area Guidelines, which authorize development in the riparian area that requires Trees to be Cut Down", is missing from `conditions`. | 336–340, 378–381 | Drop condition 2 (8.1 already encodes it). Add the riparian carve-out as a condition scoped to ground (b). |
| 24 | K501-7.1-B | conditions | wrong (empty) | A conditional deeming: "shall be deemed to be validly given **if** delivered by personal service or by registered mail to the most recent address for the owner as shown on the current assessment roll" (pattern 36). | 359–361 | `["The notice is delivered by personal service, or by registered mail to the owner's most recent address on the current assessment roll."]` |
| 25 | K501-7.1-C | conditions | wrong (empty) | "**If** the notice is sent by registered mail, it shall be deemed to be received …" (pattern 36). | 361–363 | `["The Division Seven notice is sent by registered mail."]` |
| 26 | K501-8.3 | conditions | wrong (empty) | Trigger: "**Upon receipt** of a written request for reconsideration" (pattern 33). | 394–395 | `["The Corporate Officer has received a written request for reconsideration."]` |
| 27 | K501-9.4-C | conditions | wrong (empty) | Trigger: "The City may be required to determine the exact location of the property line, **in which case** …" (pattern 33). | 427–429 | `["The City is required to determine the exact location of the property line."]` |
| 28 | K501-12.4 | conditions | wrong (empty) | A conditional definition: "**Where** one or more Trees are Cut Down or is the subject of a Tree-damaging Activity, other than as authorized by this bylaw, or one or more Tree(s) are not replaced or maintained as required" (pattern 36). | 492–495 | Add the two disjunctive triggers as conditions. |
| 29 | K501-SchA-1 | conditions | wrong (shared chapeau omitted) | The Schedule's opening limits the bullets to "Trees on Boulevards or other City Lands **where a potentially Tree-damaging Activity or construction or development activity is taking place adjacent to the Trees**". K501-SchA-2 carries part of it. SchA-1 has none (patterns 31, 49). | 522–527 | Add: "A potentially Tree-damaging Activity, or construction or development activity, is taking place adjacent to the Trees." |
| 30 | K501-SchA-3 | conditions | wrong (shared chapeau omitted) | The same chapeau as row 29. Only the Director-consent condition is recorded. | 522–524, 534–537 | Add the chapeau: the Tree is on a Boulevard or other City Lands, with adjacent construction or development activity. |
| 31 | K501-SchA-4 | conditions | incomplete | The same chapeau as row 29. Only "all attempts … have failed" is recorded. There is also an implicit condition that security was provided (SchA-2 and SchA-3). | 522–524, 539–540 | Add the chapeau, and "security has been provided under the Schedule". |
| 32 | K501-SchA-5 | conditions | wrong | (1) The second chapeau, "**When Trees are to be protected on a construction site**, the following guidelines must be followed", is missing. (2) Condition 2 (the table rows at 18, 23 and 80 cm do not follow the 30-cm-per-2.5-cm rule; "see KamTrees501Logic") is reviewer commentary with a pointer to a file outside the slice, not a condition the text attaches (pattern 95). The arithmetic observation itself checks out: 18 cm gives 216 cm against 2.1 m in the table, 23 cm gives 276 cm against 2.7 m, and 80 cm gives 960 cm against 9.0 m (lines 564, 566, 574). | 547–574 | Add the construction-site trigger. Move the table note to the statement as a marked gap, without the external file pointer. |
| 33 | K501-SchA-6 | conditions | wrong (empty) | Governed by "When Trees are to be protected on a construction site" (pattern 31). | 547–548, 576–577 | `["Trees are to be protected on a construction site."]` |
| 34 | K501-SchA-7 | conditions | wrong (empty) | The same construction-site chapeau. | 547–548, 579–580 | As row 33. |
| 35 | K501-SchA-8 | conditions | wrong (empty) | The same construction-site chapeau. | 547–548, 582–583 | As row 33. |
| 36 | K501-SchA-9 | conditions | wrong (empty) | The same construction-site chapeau. | 547–548, 585–586 | As row 33. |
| 37 | K501-SchA-10 | conditions | wrong (empty) | The construction-site chapeau, and the bullet's own trigger "**where** their proximity would expose them to construction works that would jeopardize their health". | 547–548, 588–590 | Add both. |
| 38 | K501-SchA-11 | conditions | wrong (empty) | The construction-site chapeau, and "**Where** excavation is necessary, or **where** existing grades cannot be maintained in close proximity to the Trees" (a disjunction). | 547–548, 601–603 | Add both. |
| 39 | K501-SchA-12 | conditions | wrong (empty) | The construction-site chapeau, and "**Where** tunnelling has been used". | 547–548, 605–606 | Add both. |
| 40 | K501-SchA-13 | conditions | wrong (empty) | The construction-site chapeau, and "**Where** Tree roots over twenty-five millimetres (25 mm) … in diameter are cut or left exposed". | 547–548, 608–609 | Add both, including the 25 mm threshold. |
| 41 | K501-SchA-14 | conditions | wrong (empty) | The construction-site chapeau, and "**When** backfilling trenches near Trees". | 547–548, 611–612 | Add both. |
| 42 | K501-SchA-15 | conditions | wrong (empty) | The construction-site chapeau, and the scope "All Trees **that are to be retained**". | 547–548, 614–616 | Add both. |
| 43 | K501-4.1-a | overrides | wrong (target does not resolve) | The words name "Division Five". The edge to Division Five is recorded as target `"5.1"`, but no rule has provision `5.1` (it is encoded as 5.1(a)–(h)). So the JSON marks `targetEncoded: false`, which presents an in-slice target as an out-of-slice gap (rule-shape, Marked gaps 1; pattern 53). The `combo_4_1_a_excepts_division_five` theorem proves only that an unresolved edge exists. | 219–220, 245–281 | Target each encoded paragraph 5.1(a)–(h) (keeping 5.2), or add a 5.1 chapeau rule that the edge can resolve to. |
| 44 | K501-4.1-b | overrides | wrong (target does not resolve) | The same as row 43: the Division Five edge to `"5.1"` is unresolved. | 219–220, 245–281 | As row 43. |
| 45 | K501-5.1-a | overrides | wrong (target does not resolve) | "The provisions of Section 4.1 shall not apply". Under pattern 108 the target `"4.1"` is the right level, but no rule has provision `4.1` (only 4.1(a) and 4.1(b)), so `targetEncoded` is false. The edge note says the paragraph takes trees out of "both Section 4.1 prohibitions", yet no edge reaches either encoded rule (pattern 53). | 245–247 | Keep the `4.1` edge and add `exception` edges to `4.1(a)` and `4.1(b)`, or add a 4.1 chapeau rule. Update `golden_division_five_exempts_only_section_4_1` to match. |
| 46 | K501-5.1-b | overrides | wrong (target does not resolve) | As row 45. | 245–247 | As row 45. |
| 47 | K501-5.1-c | overrides | wrong (target does not resolve) | As row 45. | 245–247 | As row 45. |
| 48 | K501-5.1-d | overrides | wrong (target does not resolve) | As row 45. | 245–247 | As row 45. |
| 49 | K501-5.1-e | overrides | wrong (target does not resolve) | As row 45. | 245–247 | As row 45. |
| 50 | K501-5.1-f | overrides | wrong (target does not resolve) | As row 45. | 245–247 | As row 45. |
| 51 | K501-5.1-g | overrides | wrong (target does not resolve) | As row 45. | 245–247 | As row 45. |
| 52 | K501-5.1-h | overrides | wrong (target does not resolve) | As row 45. | 245–247 | As row 45. |
| 53 | K501-5.2-A | overrides | wrong (in-slice target marked as a gap) | "The provisions of **this bylaw** shall not apply …". The bylaw's prohibitions and duties are all in the slice, including 4.1(a)/(b), 9.2, 9.3, 12.1 and Schedule "A" (made part of the bylaw by 1.5, lines 82–83). The single edge to the words "this bylaw" is unresolved and leaves those rules unconnected (patterns 53, 54). K501-9.2's no-edge golden and its statement (row 12) show the effect. | 82–83, 283–289 | Keep the "this bylaw" edge, and add `exception` edges at least to 4.1(a), 4.1(b), 9.2, 9.3, 12.1 and SchA(1). Note the proviso (row 21) on the first edge. |
| 54 | K501-6.4 | overrides | wrong (internal carve-out recorded as an edge) | "unless a development permit has been issued …" qualifies refusal ground (b) inside 6.4 itself. It overrides no other provision. The target is a description of the rule's own paragraph. Under rule-shape, carve-outs written inside the provision's own text belong in `conditions` ("overrides … Empty list when the provision states none"). | 336–340 | Remove the edge and record the carve-out as a condition (row 23). |
| 55 | K501-7.1-C | overrides (note) | wrong (cited period) | The note says the deemed receipt date "starts the 21-day period". Section 7.1 runs the 21 days "from the date of **delivery** of such notice". Only 8.2(a)'s 14 days run from "the owner's **receipt**". Whether deemed receipt also fixes delivery is not stated in the text. | 358–359, 361–363, 385–386 | "Fixes the receipt date that starts the 14-day reconsideration period (8.2(a)). The 21-day period in 7.1 runs from delivery; the text does not say whether deemed receipt fixes delivery." |
| 56 | K501-2.1-HAZARDOUS-TREE | defLinks | wrong (missing link) | "…damaging or interfering with … **City** improvements". The defined term City is used and not linked. | 122–123 | Add `K501-2.1-CITY`. |
| 57 | K501-2.1-TREE-CUTTING-PERMIT | defLinks | wrong (missing link) | "issued … by the **City's** Parks, Recreation, and Cultural Services Department". | 157–160 | Add `K501-2.1-CITY`. |
| 58 | K501-4.3 | defLinks | wrong (missing link) | "damage or interfere with **City** improvements". K501-11.1 links CITY for the same words. | 236–238 | Add `K501-2.1-CITY`. |
| 59 | K501-5.1-d | defLinks | wrong (missing link) | "zoned Residential in accordance with the **City's** Zoning Bylaw". | 258–259 | Add `K501-2.1-CITY`. |
| 60 | K501-5.1-e | defLinks | wrong (missing link) | "a Development Permit or a Building Permit has been issued by the **City**". | 261–265 | Add `K501-2.1-CITY`. |
| 61 | K501-5.1-f | defLinks | wrong (missing link) | "in accordance with the **City's** Urban/Wildland Interface Policy". | 267–269 | Add `K501-2.1-CITY`. |
| 62 | K501-5.1-g | defLinks | wrong (missing link) | "in accordance with the **City's** Watercourses Regulations Bylaw". | 271–272 | Add `K501-2.1-CITY`. |
| 63 | K501-6.4 | defLinks | wrong (missing link) | "under the **City's** Riparian Areas Regulation Development Permit Area Guidelines". | 337–338 | Add `K501-2.1-CITY`. |
| 64 | K501-8.1 | defLinks | wrong (missing link) | "to the **City's** Corporate Officer". | 379–380 | Add `K501-2.1-CITY`. |
| 65 | K501-9.3-B | defLinks | wrong (empty) | "Any requests **in this regard**" refers back to "Planting, pruning, spraying, or Cutting Down of Trees located on Boulevards or undertaking any Tree-damaging Activity on a Boulevard". The rule's statement itself says "Boulevard tree work". | 412–416 | Add BOULEVARD, TREE, CUT-DOWN and TREE-DAMAGING-ACTIVITY. |

Definition links, reverse direction: there are no surplus links (pattern 20). Every link was checked against the words of its own provision. Every defined term, including drip line and dbh, is linked by at least one rule. Tree Protection Zone is linked only from the Tree-damaging Activity definition, which is correct because the operative sections never use it directly.

## Rules judged fully correct (31)

K501-1.1, K501-1.3, K501-1.4, K501-1.5, K501-3.1, K501-4.2, K501-6.1-a, K501-6.1-b, K501-6.1-c, K501-6.2, K501-6.3-a, K501-6.3-b, K501-6.3-c, K501-7.1-A, K501-7.2, K501-8.2-a, K501-8.2-b, K501-8.4-A, K501-8.4-B, K501-8.5, K501-9.1, K501-9.3-A, K501-9.5, K501-11.1, K501-12.1, K501-12.2, K501-12.3, K501-12.5, K501-SchA-DRIP-LINE, K501-SchA-DBH, K501-SchA-2

**Correct except for the shared 2.1 chapeau (row 17 only), 16 rules:** K501-2.1-ACTUAL-COST, -APPROVING-OFFICER, -BOULEVARD, -CERTIFIED-ARBORIST, -CITY, -CITY-COUNCIL, -CITY-LANDS, -CUT-DOWN, -DIRECTOR, -PERSON, -PRIVATE-LANDS, -REPLACEMENT-COST-AMOUNT, -REPLACEMENT-TREES, -TREE, -TREE-PROTECTION-ZONE, -TREE-RISK-ASSESSOR.

**Checks that passed and are worth recording:**
- Rule kinds: the 5.1 rules are true exemptions. The text calls them "specifically exempt" (line 219), so they are not gates (pattern 14). 1.3 is a defensible saving: it preserves the validity of the remaining provisions (pattern 103 does not apply). 7.1-A is a duty ("shall forthwith notify"). 12.2's actor is the person liable, not the court (pattern 48).
- Repeated carve-outs: the 5.1 chapeau ("own Private Lands … Tree(s) (inclusive of limbs) on those Private Lands") appears in every one of 5.1(a)–(h). The 4.1 exceptions (i)–(iii) appear as edges on both 4.1(a) and 4.1(b).
- Second deeming (pattern 16): 7.1 has two deemings (valid service, deemed receipt), and both are encoded. The 4.3 and 11.1 location deemings are both encoded.

## Observations (not counted as findings)

- **Actor for SchA-5 to SchA-15:** these bullets are in the passive voice. The actor "a Person undertaking construction" is inferred from SchA(2)/(3) (lines 529, 535). K501-9.5 records this kind of inference in its conditions, but these rules do not. The reading is defensible; recording the strain would be better.
- **SchA-4 kind:** the text reads "the City **will** use the security" (line 539). `power` is defensible. A `duty` reading (pattern 111) is arguable, so the reader did not sustain a finding.
- **Schedule "A" provision designations:** SchA(1) to SchA(15) are numbered by the drafter. The bullets carry no numbers in the source (lines 526–616). This is outside the fields judged here.
- **CLOSURE count:** `count: 25` does not match the entries listed (21 encoded terms plus 6 gap rows, two of which name two terms each). The closure also gives "Zoning Bylaw No. 55" and "Building Regulation Bylaw No. 11-84". Those numbers do not appear in the source (lines 259, 263), so they cannot be verified from the inputs. Terms such as "owner", "assessment roll", "watercourse" and "Corporate Officer" rest on section 1.2 (lines 68–70) and are named only partly.
- **Edge convention on 4.1:** the `exception` edges from 4.1(a)/(b) to 6.2 and 7.1 point from the prohibition to the provisions that supply its "unless" carve-outs. This is consistent with the GOLDEN and COMBOS design and is not sustained as a direction error.

## Totals (counted from the findings table)

- Rules judged: 93
- Findings (table rows): 65
- Findings by field:
  - kind: 3 (rows 1–3)
  - actor: 1 (row 4)
  - statement: 12 (rows 5–16)
  - conditions: 26 (rows 17–42; row 17 covers all 19 section 2.1 definition rules)
  - overrides (kind, target, words, note): 13 (rows 43–55)
  - quote: 0
  - defLinks: 10 (rows 56–65)
- Rules judged fully correct: 31
- Rules correct except for row 17 alone: 16
- Rules with at least one finding other than row 17: 46. Check: 31 + 16 + 46 = 93.

## Re-judgement of corrections (2026-12-23)

The same reader, using the same three inputs. The re-read covered:
- the updated `DATA`, `CLOSURE`, `GOLDEN` and `COMBOS` in `tools/rules_kam-trees-50-1.py`;
- `results/kam-trees-50-1-rules.json`, which now holds 94 rules (9.4-C was split into 9.4-C and 9.4-D);
- `src-data/kamloops/50-1.txt`, `docs/rule-shape.md` and `docs/error-patterns.md`.

The mechanical pre-check was run again. Every `quote` and every override `words` string, including the new 9.4-C and 9.4-D quotes, is still a verbatim substring of the source: 0 failures. All new edges resolve (`targetEncoded: true`):
- 4.1(a) and 4.1(b) to each of 5.1(a)–(h) and to 5.2;
- each 5.1 paragraph to 4.1(a) and 4.1(b);
- 5.2-A to 4.1(a), 4.1(b), 9.2, 9.3, 12.1 and SchA(1).

All 65 original findings were re-read against the source and are still sustained as findings on the original encoding.

### Row-by-row verdicts

| Row | Rule id | Field | Verdict | Note |
|---|---|---|---|---|
| 1 | K501-9.3-B | kind | applied correctly | Now `duty`. Actor: "any Person requesting Boulevard tree work". |
| 2 | K501-9.4-A | kind | applied correctly | Now `prohibition` on the City. Its conditions are kept, and the statement says "must not undertake the work before" (lines 420–425). The removal of the 9.3 edge creates new finding N1. |
| 3 | K501-9.4-C / K501-9.4-D | kind | applied correctly | Split into a `power` ("in which case, the City may obtain a survey") and a `duty` ("the City will bear the cost of such survey."), lines 427–429. 9.4-D's conditions and defLinks are right. |
| 4 | K501-6.5 | actor | applied correctly | The actor now covers anyone who cuts identified Trees or does the activity under the permit (lines 348–351). |
| 5 | K501-2 | statement | applied correctly | "Replaces" is dropped, and the convention is recorded. |
| 6 | K501-2.1-TREE-DAMAGING-ACTIVITY | statement | applied correctly | Para (b) is now worded as in the text, and "removing bark, denting or gouging" is restored (lines 166–172). |
| 7 | K501-4.1-b | statement | applied correctly | The statement now says "has first obtained", and the 6.2 edge note says "obtained before the act". |
| 8 | K501-5.1-g | statement | applied correctly | Now "a Person (not necessarily the owner)". |
| 9 | K501-5.2-A | statement | applied correctly | The proviso is stated. |
| 10 | K501-5.2-B | statement | applied correctly | Now "the City must not proceed until the Director has reviewed and approved". See new finding N3 on kind. |
| 11 | K501-6.4 | statement | applied correctly | "significant visual impact or affecting wildlife habitat". |
| 12 | K501-9.2 | statement | applied correctly | "section 5.2 (City work) does". This is consistent with the new 5.2-A to 9.2 edge. |
| 13 | K501-9.4-B | statement | applied correctly | "taking into account". |
| 14 | K501-10.1-a | statement | applied correctly | The text's "attributes to" is now stated, with the reading. |
| 15 | K501-10.1-b | statement | applied correctly | Same as row 14. |
| 16 | K501-SchA-12 | statement | applied correctly | The care duty is restored. |
| 17 | K501-2.1-* (19 rules) | conditions | applied correctly | All 19 now carry "Unless the context otherwise requires." |
| 18 | K501-1.2 | conditions | applied correctly | |
| 19 | K501-4.1-a | conditions | applied correctly | The three carve-outs are recorded as negated exceptions, which is the right direction under pattern 121. The territorial note moved into the statement. |
| 20 | K501-4.1-b | conditions | applied correctly | |
| 21 | K501-5.2-A | conditions | applied correctly | |
| 22 | K501-5.2-B | conditions | applied correctly | |
| 23 | K501-6.4 | conditions | applied correctly | The 8.1 import is gone, and the riparian carve-out is scoped to ground (b). |
| 24 | K501-7.1-B | conditions | applied correctly | |
| 25 | K501-7.1-C | conditions | applied correctly | |
| 26 | K501-8.3 | conditions | applied correctly | |
| 27 | K501-9.4-C | conditions | applied correctly | |
| 28 | K501-12.4 | conditions | applied correctly | Both disjunctive triggers are recorded. |
| 29 | K501-SchA-1 | conditions | applied correctly | |
| 30 | K501-SchA-3 | conditions | applied correctly | |
| 31 | K501-SchA-4 | conditions | applied correctly | The chapeau and the security-provided condition are added. |
| 32 | K501-SchA-5 | conditions | applied correctly | The construction-site trigger is added. The table note moved to the statement as a marked gap, without the file pointer. The added remark that the open-ended "80 cm (30" +)" row conflicts with the rule for larger trees is accurate (line 574). |
| 33 | K501-SchA-6 | conditions | applied correctly | |
| 34 | K501-SchA-7 | conditions | applied correctly | |
| 35 | K501-SchA-8 | conditions | applied correctly | |
| 36 | K501-SchA-9 | conditions | applied correctly | |
| 37 | K501-SchA-10 | conditions | applied correctly | |
| 38 | K501-SchA-11 | conditions | applied correctly | |
| 39 | K501-SchA-12 | conditions | applied correctly | |
| 40 | K501-SchA-13 | conditions | applied correctly | |
| 41 | K501-SchA-14 | conditions | applied correctly | |
| 42 | K501-SchA-15 | conditions | applied correctly | |
| 43 | K501-4.1-a | overrides | applied correctly | Edges go to 5.1(a)–(h) and 5.2, all resolving. |
| 44 | K501-4.1-b | overrides | applied correctly | Same as row 43. |
| 45 | K501-5.1-a | overrides | applied correctly | Edges go to 4.1(a) and 4.1(b), both resolving. Dropping the bare `4.1` edge was one of the two options offered, so it is acceptable. GOLDEN is updated. |
| 46 | K501-5.1-b | overrides | applied correctly | As row 45. |
| 47 | K501-5.1-c | overrides | applied correctly | As row 45. |
| 48 | K501-5.1-d | overrides | applied correctly | As row 45. |
| 49 | K501-5.1-e | overrides | applied correctly | As row 45. |
| 50 | K501-5.1-f | overrides | applied correctly | As row 45. |
| 51 | K501-5.1-g | overrides | applied correctly | As row 45. |
| 52 | K501-5.1-h | overrides | applied correctly | As row 45. |
| 53 | K501-5.2-A | overrides | **applied incorrectly** | The six suggested edges were added and resolve. The suggestion was to keep the "this bylaw" edge as well, but it was removed. The note now says "Edges reach the encoded prohibitions it disapplies". That is not so: "The provisions of this bylaw shall not apply" (line 283) also reaches the encoded prohibitions 4.2, 4.3 and SchA(6)–(9), and the bylaw's other provisions. The encoding now records the City-work exemption as reaching only six rules. Fix: restore the `exception` edge to "this bylaw" (unresolved, as a named whole-bylaw target), or add edges to every encoded prohibition and duty. Then correct the note. |
| 54 | K501-6.4 | overrides | applied correctly | The self-referential edge is removed, and the carve-out is in the conditions. |
| 55 | K501-7.1-C | overrides (note) | applied correctly | |
| 56 | K501-2.1-HAZARDOUS-TREE | defLinks | applied correctly | |
| 57 | K501-2.1-TREE-CUTTING-PERMIT | defLinks | applied correctly | |
| 58 | K501-4.3 | defLinks | applied correctly | |
| 59 | K501-5.1-d | defLinks | applied correctly | |
| 60 | K501-5.1-e | defLinks | applied correctly | |
| 61 | K501-5.1-f | defLinks | applied correctly | |
| 62 | K501-5.1-g | defLinks | applied correctly | |
| 63 | K501-6.4 | defLinks | applied correctly | |
| 64 | K501-8.1 | defLinks | applied correctly | |
| 65 | K501-9.3-B | defLinks | applied correctly | Boulevard, Tree, Cut Down and Tree-damaging Activity are all linked. |

### New findings introduced by, or exposed by, the corrections

| # | Rule id / object | Field | What the source says | Source lines | Suggested correction |
|---|---|---|---|---|---|
| N1 | K501-9.4-A | overrides | The provision restricts the 9.3 work: "Where the City has been asked to Cut Down a Tree pursuant to Section 9.3 … any work shall be undertaken only after the entering into of a cost-sharing agreement". 9.3 is encoded in the slice (K501-9.3-A, a `power`). Now that 9.4-A is a `prohibition` with `overrides: []`, it is the case in pattern 124: a prohibition that restricts an encoded power without an `exception` edge. Removing the old `subjectTo` edge was right, but it should have been replaced, not dropped. | 420–425 | Add an `exception` edge from K501-9.4-A to `9.3` with the words "any work shall be undertaken only after the entering into of a cost-sharing agreement". Restore a combo if wanted. |
| N2 | CLOSURE (`_GAPS`, "assessment roll") | definition closure | The entry routes "assessment roll" to the Assessment Act "(via section 1.2)". Section 1.2 imports meanings only from "the Local Government Act, the Community Charter, the Interpretation Act, or any successor legislation". It does not name the Assessment Act. | 68–70, 361 | Give "assessment roll" as defined in the Assessment Act without "via section 1.2", or say it reaches the bylaw only through a Community Charter or Interpretation Act definition. Do not attribute it to 1.2's list. The count (21 encoded + 11 gaps = 32) is otherwise consistent. |
| N3 | K501-5.2-B | kind | After the correction (whose wording came from this reader's own suggestion in row 10), the statement is a bar: "the City must not proceed until the Director has reviewed and approved the proposed work". The source reads "the proposed work shall first be reviewed and approved by the Director". A rule whose operative content is "must not … until" is a `prohibition` in form, but the kind is still `duty`. | 287–289 | Change the kind to `prohibition`, keeping the actor (the City) and the condition. Alternatively, keep `duty` and restate it positively: "the City must obtain the Director's review and approval before proceeding". |

### Totals (counted from the two tables above)

- Original findings re-judged: 65. All 65 are still sustained as findings on the original encoding.
- Applied correctly: 64
- Applied incorrectly: 1 (row 53)
- Not applied: 0
- New findings: 3 (N1 overrides, N2 definition closure, N3 kind)
- Open after the re-judgement: 4 (row 53, N1, N2, N3)

## Re-judgement of open items (2026-12-23, second pass)

The same reader checked commit 614bccd0c against `src-data/kamloops/50-1.txt`, `docs/rule-shape.md` and `docs/error-patterns.md`. The generator was re-run in a scratch copy, and its output is byte-identical to the committed `KamTrees501.lean`, `kam-trees-50-1-rules.json` and `kam-trees-50-1-definition-closure.json`. The generator reports 94 rules and 54 edges (46 resolved, 8 unencoded), and all of its quote, words and section checks pass. `lake build CaLaw.Rules.KamTrees501 CaLaw.Rules.KamTrees501Properties` succeeds.

| # | rule | verdict | note |
|---|---|---|---|
| 53 | K501-5.2-A | resolved | The `exception` edge to "this bylaw" is back, with `targetEncoded: false`. A whole-bylaw target is allowed as unencoded (rule-shape, Marked gaps 1). Its words, "The provisions of this bylaw shall not apply", are verbatim (line 283). The note now says the six resolved edges are "not all" of what the exemption reaches. That fixes the overclaim. One minor slip: the note calls the six targets "the main encoded prohibitions", but `9.3` resolves to K501-9.3-A (`power`) and K501-9.3-B (`duty`). See N4. |
| N1 | K501-9.4-A | resolved | An `exception` edge to `9.3` (resolving) has been added. Its words, "any work shall be undertaken only after the entering into of a cost-sharing agreement", are verbatim (lines 422–423). This is the shape pattern 124 asks for. The edge resolves at provision level, so it also reaches K501-9.3-B. The note correctly names the Department's 9.3 power as the target. |
| N2 | CLOSURE "assessment roll" | resolved | `definedAt` is now "Assessment Act (not among the Acts section 1.2 names)". This matches lines 68–70. The closure still has 21 encoded terms and 11 gaps. |
| N3 | K501-5.2-B | resolved | The kind is now `prohibition`. The actor (the City), the condition and the "must not proceed until … approved" statement are unchanged and match lines 286–289. No GOLDEN or COMBOS entry depends on this kind. |

New problem created by the fixes:

| # | rule | verdict | note |
|---|---|---|---|
| N4 | K501-5.2-A (note on the "this bylaw" edge) | new, minor | The note says the following edges "name the main encoded prohibitions it reaches". Five of the six targets are prohibitions. `9.3` is encoded as a `power` and a `duty`. Suggested fix: "name the main encoded provisions it reaches". |

Totals: 4 open items re-judged. Resolved: 4. Not resolved: 0. New findings: 1 (N4, minor, wording of a note only). Open after this pass: 1 (N4).

Drafter note: N4 was applied as suggested. The note now reads "name the main encoded provisions it reaches (prohibitions, and the 9.3 power and duty), not all of them". Only the note text changed. The generator checks and `lake build CaLaw` pass.
