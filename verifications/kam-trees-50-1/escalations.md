# kam-trees-50-1: escalations

This file follows `docs/lawyer-agent.md`, steps 10 and 11 and Layer 6. Each entry is a genuine two-readings case in the source, or a text-against-purpose conflict. Each gives both readings with their quoted basis and says what turns on the choice. Entries go to a Layer 6 adjudication run by a model family different from the ones that raised them:

- the drafter: Claude Opus 5.5
- second reader 1: Claude
- second reader 2: GPT-6.3 Astra

The adjudication is recorded in `adjudication.md`. If an entry cannot be settled, the affected rule carries a marked contestable point (`Contestable point:` in a condition or statement), published with the rule.

Source: `src-data/kamloops/50-1.txt` (pdftotext -layout of the pinned PDF, SHA-256 5a6fe4e0…6fc6908). Line numbers refer to that file.

Raised by:
- D: drafter
- R1: second reading 1 (Claude)
- R2: second reading 2 (GPT-6.3 Astra)

---

### E1. Schedule "A" setback table against its own stated rule (rule K501-SchA-5). Raised by D, R2.

- **Question:** For the three metric rows that do not follow the stated rule, and for trees above the last row, which governs the fencing setback?
- **Text:**
  - The rule: "a setback of thirty centimetres (30 cm) (twelve inches [12”]) from the base of the Tree for each two and one half centimetres (2.5 cm) (one inch [1”]) of tree diameter (dbh2) as outlined in the following table" (553–555).
  - The off-rule rows: "18 cm (7”) .... 2.1 m (7')" (564); "23 cm (9”) .... 2.7 m (9')" (566); "80 cm (30” +) .... 9.0 m (30')" (574).
- **Reading A:** The stated rule governs, and the table only illustrates it ("as outlined in"). An 18 cm tree needs 2.16 m, a 23 cm tree 2.76 m, an 80 cm tree 9.6 m, and a 100 cm tree 12 m.
- **Reading B:** The printed table governs for the listed diameters. The "30” +" row caps the setback at 9.0 m for every larger tree. The imperial column follows the rule exactly, so the metric figures are rounded conversions of it.
- **What turns on it:**
  - Up to 600 mm of setback on the three rows.
  - For large trees, the gap grows without limit (3 m at 100 cm dbh).

### E2. Section 5.2 whole-bylaw exemption against the 9.4 cost-sharing precondition (rules K501-5.2-A, K501-9.4-A). Raised by D, R1, R2.

- **Question:** Does the 5.2 exemption for City work disapply 9.4?
- **Text:**
  - "The provisions of this bylaw shall not apply to work carried out by or under the authority of the City on City Lands" (283–284).
  - 9.4: "Where the City has been asked to Cut Down a Tree pursuant to Section 9.3 … any work shall be undertaken only after the entering into of a cost-sharing agreement" (420–423).
- **Reading A (literal):** 5.2 reaches "the provisions of this bylaw", which includes 9.4. City Boulevard work proceeds without a cost-sharing agreement.
- **Reading B (specific over general):** 9.4 governs exactly the City's own Boulevard work requested under 9.3. Applying 5.2 to it would leave 9.4 with no work to govern. So 9.4 binds the City despite 5.2.
- **What turns on it:** whether the adjacent owner must pay a share before the City cuts a self-seeded, non-City or straddling Boulevard tree.

### E3. Section 5.2 against the 9.3 rule that only the Department may do Boulevard work (rules K501-5.2-A, K501-9.3-A). Raised by R2.

- **Question:** Is approved work under City authority, done by someone other than the Parks, Recreation, and Cultural Services Department, lawful on a Boulevard?
- **Text:**
  - 9.3: "shall only be undertaken by the City’s Parks, Recreation, and Cultural Services Department" (412–414).
  - 5.2: "work carried out by or under the authority of the City" (283–284).
- **Reading A (literal):** 5.2 disapplies 9.3 as well, so any approved work under City authority (for example a City contractor, or another City department) is lawful.
- **Reading B:** 9.3 allocates Boulevard work within the City. 5.2 lifts the bylaw's prohibitions from City work but does not displace that allocation, so only the Department's work (including its agents) qualifies.
- **What turns on it:** whether another City department or a utility working under City authority may prune or cut Boulevard trees.

### E4. Scope of the second part of Schedule "A" (rules K501-SchA-5 to SchA-15). Raised by R2.

- **Question:** Do the construction-site guidelines apply only to trees on Boulevards or other City Lands, or to protected trees on private construction sites as well?
- **Text:**
  - Opening: "The following guidelines must be followed in the protection of and survival enhancement of Trees on Boulevards or other City Lands where … construction or development activity is taking place adjacent to the Trees" (522–524).
  - Second part: "When Trees are to be protected on a construction site, the following guidelines must be followed" (547–548).
  - 9.5 incorporates Schedule "A" for Boulevard and City Lands trees only (431–434).
  - 1.5: "Schedule “A” … is enforceable in the same manner as this bylaw" (82–83).
- **Reading A:** The second part continues the opening's scope: trees on Boulevards or City Lands, which is also the only incorporation 9.5 makes.
- **Reading B:** The second part has its own trigger ("When Trees are to be protected on a construction site") and applies wherever trees are protected on a construction site, private sites included. Permit conditions under 6.2 are one example.
- **What turns on it:** whether a private developer must fence private trees at the drip line before a Building Permit issues.

### E5. "Attributes to" in section 10.1 (rules K501-10.1-a, K501-10.1-b). Raised by D, R2.

- **Question:** What causal link to the cutting does 10.1 require?
- **Text:** "any Person who commits any act or permits any act or thing to be done in contravention of this bylaw that attributes to or results in a Tree being Cut Down" (439–440).
- **Reading A:** "attributes to" is a slip for "contributes to". Any contravention that contributes to the cutting, even with other causes, triggers the replacement duty.
- **Reading B:** Only "results in" has a settled meaning, so the duty arises only where the contravention results in the cutting. "Attributes to" adds nothing operative.
- **What turns on it:** whether a Person whose contravention was one of several causes must replace trees or pay the Replacement Cost Amount.

### E6. Diameter measurement point in section 5.1(c) (rule K501-5.1-c). Raised by D.

- **Question:** Where is the "10 cm in diameter" in 5.1(c) measured?
- **Text:**
  - "Less than five metres (5 m) in height and less than ten centimetres (10 cm) in diameter" (255–256).
  - Schedule "A" footnote: "dbh - diameter of tree at 1.4 m (4.5’) above ground" (597), attached to the setback rule (555).
- **Reading A:** Use dbh (1.4 m above ground), the bylaw's only stated measure of tree diameter.
- **Reading B:** The footnote defines dbh for Schedule "A" only. 5.1(c) does not say "dbh", so "diameter" takes its ordinary meaning, which is unsettled (trunk diameter at the base, or at any height).
- **What turns on it:** for a tree that tapers across 10 cm between its base and 1.4 m, whether the small-tree exemption applies.

### E7. Permit route for Tree-damaging Activity in section 4.1 (rules K501-4.1-b, K501-6.5). Raised by D, R1.

- **Question:** Can a Tree Cutting Permit authorize a Tree-damaging Activity that 4.1(b) would otherwise prohibit?
- **Text:**
  - 4.1(ii): "has first obtained a Tree Cutting Permit that specifically permits the Person to Cut Down a Tree" (222–223), applying to both 4.1(a) and 4.1(b).
  - 6.5: "any Tree-damaging Activity may only be undertaken strictly in accordance with the Tree Cutting Permit" (350–351).
- **Reading A (literal):** The permit exception names only Cutting Down. A Tree-damaging Activity not otherwise exempt stays prohibited, even under a permit.
- **Reading B (read with 6.5):** 6.5 assumes a permit can cover Tree-damaging Activity, so a permit that covers it satisfies 4.1(ii) for 4.1(b).
- **What turns on it:** whether, for example, root cutting inside a Tree Protection Zone can be authorized by permit at all.

### E8. A refusal under 6.2 against a refusal under 6.4, for reconsideration (rule K501-8.1). Raised by R2.

- **Question:** Is every permit refusal open to reconsideration?
- **Text:**
  - 6.2: the Director "may, at his or her discretion, issue a permit, refuse to issue a permit" (303–305).
  - 6.4: the Director "may at his or her discretion, refuse to issue a Tree Cutting Permit for any reason" (327–328).
  - 8.1: "subject to a decision by the Director under Section 6.4 or Section 7.1" (378).
- **Reading A:** 6.4 covers refusal "for any reason", so every refusal is a 6.4 decision and is reconsiderable.
- **Reading B:** 6.2 is a separate power to refuse. A refusal made under 6.2 alone, without engaging 6.4, is not listed in 8.1 and is not reconsiderable.
- **What turns on it:** an applicant's access to Council reconsideration after a refusal.

### E9. "Delivery" in 7.1 when the notice is mailed (rules K501-7.1-A, K501-7.1-C). Raised by D.

- **Question:** For a notice sent by registered mail, when does the 21-day removal period begin?
- **Text:**
  - "within twenty-one (21) days from the date of delivery of such notice" (358–359).
  - "If the notice is sent by registered mail, it shall be deemed to be received five (5) business days after the date of posting" (361–363).
- **Reading A:** The deemed receipt fixes delivery, so the 21 days run from posting plus 5 business days.
- **Reading B:** The deeming speaks of receipt, not delivery. The 21 days run from actual delivery, which may be earlier or later.
- **What turns on it:** the owner's last day to comply, and so when 7.2 can begin.

### E10. Who counts as "any Person on their own Private Lands" in 5.1 (rules K501-5.1-a to h). Raised by R2.

- **Question:** Does 5.1 exempt only the owner personally on the land, or also a Person acting for the owner (such as a contractor)?
- **Text:** "The provisions of Section 4.1 shall not apply to any Person on their own Private Lands in respect of Tree(s) … on those Private Lands" (245–246).
- **Reading A:** Only a Person on Private Lands that are their own (the owner) is exempt. A contractor cutting for the owner is not on "their own" lands and needs another route.
- **Reading B:** The exemption attaches to the lands and the owner's authority. A Person acting for the owner on the owner's lands shares it, because 4.1(a) also catches one who "permit[s] a Tree to be Cut Down", and the owner is exempt.
- **What turns on it:** whether an arborist hired by an exempt owner commits an offence under 4.1.

### E11. "To be used by the City" in 10.1(b) (rule K501-10.1-b-USE). Raised by R2.

- **Question:** Does 10.1(b) impose a duty on the City to spend the Replacement Cost Amount on replacement trees?
- **Text:** "pay the Replacement Cost Amount to the City, to be used by the City to plant and maintain Replacement Trees on the City Lands affected" (450–451).
- **Reading A:** A binding restriction on use, read as a City duty.
- **Reading B:** A statement of purpose that explains the payment. It imposes no enforceable duty, since the text has no "shall".
- **What turns on it:** whether the City may put the money to other uses.

### E12. Modifier scope in Schedule "A" (rule K501-SchA-14). Raised by R2.

- **Question:** Do "high-quality" and "approved by the City" qualify both "top soil" and "soil mixture"?
- **Text:** "a high-quality top soil or soil mixture that is approved by the City must be used" (611–612).
- **Reading A:** Both qualify both alternatives.
- **Reading B:** "high-quality" qualifies only top soil, and "approved by the City" only the soil mixture.
- **What turns on it:** whether City approval is needed for top soil used in backfill.
