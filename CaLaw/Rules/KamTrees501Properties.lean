import CaLaw.Rules.KamTrees501

/-!
# Kamloops Tree Protection Bylaw No. 50-1: lifted decision logic and properties

Hand-written companion to the generated slice `CaLaw.Rules.KamTrees501`.
It lifts the parts of the bylaw that carry checkable structure:

* the Section 4.1 cutting prohibition, its three exception routes, the
  eight Section 5.1 owner exemptions and the Section 5.2 City-work exemption;
* the Section 9.2 Boulevard prohibition, which the Section 5.1 exemptions
  do not reach;
* the Schedule "A" fencing setback table, parsed from the pinned source by
  the generator, checked against the Schedule's own stated rule;
* the offence count of Sections 12.3 and 12.4 and the court fine range of
  Section 12.2(b);
* which Director decisions Section 8.1 makes reconsiderable.

Facts such as "a Tree Risk Assessor determined the tree is hazardous", the
parcel's zoning, or whether a permit was complied with are inputs. This file
does not prove them; it proves what follows from them. Prose-only conditions
(open-textured refusal grounds, "appropriate" terms) stay in the slice.
-/

namespace CaLaw.Rules.KamTrees501

/-- Where the tree stands, from the point of view of the Person acting. -/
inductive Land where
  /-- Private Lands owned by the Person acting (Section 5.1 can apply). -/
  | ownPrivate
  /-- Private Lands of someone else (Section 5.1 cannot apply). -/
  | otherPrivate
  /-- A Boulevard (Division Nine). -/
  | boulevard
  /-- City Lands other than a Boulevard. -/
  | otherCity
  deriving DecidableEq, Repr

/-- The facts the cutting decision consumes. Heights and diameters are in
    centimetres and millimetres respectively; parcel area in square metres. -/
structure TreeCase where
  land : Land
  heightCm : Nat
  diameterMm : Nat
  parcelAreaM2 : Nat
  zonedResidential : Bool := false
  /-- 5.1(a): hazardous with immediate danger or likely damage, per a Tree Risk Assessor. -/
  hazardPerTreeRiskAssessor : Bool := false
  /-- 5.1(b): on "managed forest land" under the Assessment Act. -/
  managedForestLand : Bool := false
  /-- 5.1(e): approved subdivision, Development Permit or Building Permit requires the cut. -/
  approvedDevelopmentRequiresCut : Bool := false
  /-- 5.1(f): Approving Officer or Building and Engineering Development Manager request. -/
  wildlandInterfaceRequest : Bool := false
  /-- 5.1(g): in a watercourse, with a Watercourses Regulations Bylaw permit. -/
  watercoursePermit : Bool := false
  /-- 5.1(h): Russian olive, Siberian elm or Tree of Heaven. -/
  listedInvasive : Bool := false
  /-- 4.1(ii): holds a Tree Cutting Permit permitting the cut, and complies strictly. -/
  compliantCuttingPermit : Bool := false
  /-- 4.1(iii): complying with a Director's Division Seven requirement. -/
  complyingWithHazardRequirement : Bool := false
  /-- 5.2: work by or under the authority of the City. -/
  cityWork : Bool := false
  deriving Repr

/-- Section 5.1(c): less than 5 m tall AND less than 10 cm in diameter. -/
def smallTree (c : TreeCase) : Bool :=
  decide (c.heightCm < 500) && decide (c.diameterMm < 100)

/-- Section 5.1(d): parcel under 2 ha AND zoned Residential. -/
def smallResidentialParcel (c : TreeCase) : Bool :=
  decide (c.parcelAreaM2 < 20000) && c.zonedResidential

/-- Section 5.1: the owner exemptions, available only on the Person's own
    Private Lands. -/
def ownerExempt (c : TreeCase) : Bool :=
  c.land == .ownPrivate &&
    (c.hazardPerTreeRiskAssessor || c.managedForestLand || smallTree c ||
      smallResidentialParcel c || c.approvedDevelopmentRequiresCut ||
      c.wildlandInterfaceRequest || c.watercoursePermit || c.listedInvasive)

/-- Section 4.1(a) with its exception routes: Division Five (5.1 and 5.2),
    a complied-with permit (6.2), or a Division Seven requirement (7.1). -/
def section41Allows (c : TreeCase) : Bool :=
  ownerExempt c || c.cityWork || c.compliantCuttingPermit || c.complyingWithHazardRequirement

/-- Whether Cutting Down the tree is lawful under the bylaw. On a Boulevard,
    Section 9.2 forbids every Person, with no exception of its own; only City
    work escapes it, because Section 5.2 disapplies the whole bylaw and
    Section 9.3 reserves Boulevard work to the City's Department. -/
def cuttingLawful (c : TreeCase) : Bool :=
  match c.land with
  | .boulevard => c.cityWork
  | _ => section41Allows c

/-! ## Properties of the cutting decision -/

/-- Section 5.1(d): on a residential parcel under 2 ha, an owner may cut any
    tree on their own land, of any size, without a permit. -/
theorem small_residential_parcel_owner_may_cut (c : TreeCase)
    (hLand : c.land = .ownPrivate) (hArea : c.parcelAreaM2 < 20000)
    (hZone : c.zonedResidential = true) : cuttingLawful c = true := by
  simp [cuttingLawful, section41Allows, ownerExempt, smallResidentialParcel, hLand, hArea, hZone]

/-- The owner exemptions never reach a Boulevard tree: unless the work is the
    City's, cutting it is unlawful whatever the Section 5.1 facts are. -/
theorem boulevard_tree_needs_city_work (c : TreeCase)
    (hLand : c.land = .boulevard) (hCity : c.cityWork = false) :
    cuttingLawful c = false := by
  simp [cuttingLawful, hLand, hCity]

/-- Section 5.1 exempts only a Person on their own Private Lands. -/
theorem owner_exemption_requires_own_land (c : TreeCase) (h : ownerExempt c = true) :
    c.land = .ownPrivate := by
  simp [ownerExempt] at h
  exact h.1

/-- On someone else's Private Lands, with no permit, no hazard requirement and
    no City work, cutting is unlawful, even if every Section 5.1 fact holds. -/
theorem other_private_land_needs_permit (c : TreeCase)
    (hLand : c.land = .otherPrivate) (hP : c.compliantCuttingPermit = false)
    (hH : c.complyingWithHazardRequirement = false) (hC : c.cityWork = false) :
    cuttingLawful c = false := by
  simp [cuttingLawful, section41Allows, ownerExempt, hLand, hP, hH, hC]

/-- A permit holder who complies strictly may cut on any non-Boulevard land. -/
theorem compliant_permit_suffices_off_boulevard (c : TreeCase)
    (hLand : c.land ≠ .boulevard) (hP : c.compliantCuttingPermit = true) :
    cuttingLawful c = true := by
  cases h : c.land <;> simp_all [cuttingLawful, section41Allows]

/-- A bare owner case: own land, large parcel, nothing else. -/
def ownerCase (heightCm diameterMm : Nat) : TreeCase :=
  { land := .ownPrivate, heightCm, diameterMm, parcelAreaM2 := 40000 }

/-- Section 5.1(c) is conjunctive, and both limits are strict. Boundary
    cases on each side of each limit. -/
theorem small_tree_boundaries :
    cuttingLawful (ownerCase 499 99) = true ∧
    cuttingLawful (ownerCase 500 99) = false ∧
    cuttingLawful (ownerCase 499 100) = false ∧
    cuttingLawful (ownerCase 600 50) = false := by decide

/-- Section 5.1(d) is strict at 2 ha. -/
theorem residential_parcel_boundary :
    cuttingLawful { ownerCase 1000 500 with parcelAreaM2 := 19999, zonedResidential := true } = true ∧
    cuttingLawful { ownerCase 1000 500 with parcelAreaM2 := 20000, zonedResidential := true } = false := by
  decide

/-! ## The Schedule "A" setback table -/

/-- The Schedule's stated basic rule: 30 cm of setback for each 2.5 cm of
    diameter, that is, 12 times the diameter (both in millimetres). -/
def basicSetbackMm (dbhMm : Nat) : Nat := 12 * dbhMm

/-- In imperial units (12 inches per inch, so 1 foot per inch), every printed
    row follows the stated rule exactly. -/
theorem imperial_rows_follow_rule :
    setbackTableImperial.all (fun (d, s) => s == d) = true := by decide

/-- In metric units, three printed rows do not follow the stated rule: the
    18 cm, 23 cm and 80 cm rows. Each is a rounded imperial conversion. -/
theorem metric_rows_off_rule :
    (setbackTableMetric.filter (fun (d, s) => s != basicSetbackMm d)).map (·.1) = [180, 230, 800] := by
  decide

/-- Every off-rule metric row understates the rule, by at most 600 mm. -/
theorem metric_off_rule_rows_understate :
    (setbackTableMetric.filter (fun (d, s) => s != basicSetbackMm d)).all
      (fun (d, s) => s < basicSetbackMm d && basicSetbackMm d - s ≤ 600) = true := by decide

/-- The printed setbacks never decrease as the diameter grows. -/
theorem metric_table_monotone :
    (setbackTableMetric.zip setbackTableMetric.tail).all
      (fun ((d1, s1), (d2, s2)) => d1 < d2 && s1 ≤ s2) = true := by decide

/-- The last row is printed open-ended ("30” +") with a 9.0 m setback, while
    the stated rule keeps growing: a 1 m diameter tree gets 9.0 m from the
    table but 12 m from the rule. The bylaw does not say which governs. -/
theorem open_ended_row_conflicts_with_rule :
    setbackTableLastRowOpenEnded = true ∧
    setbackTableMetric.getLast? = some (800, 9000) ∧
    basicSetbackMm 1000 = 12000 := by decide

/-! ## Offences and fines -/

/-- Sections 12.3 and 12.4 together: one offence per tree per day. The
    multiplication is this file's reading of the two deeming rules together;
    the bylaw states each separately. -/
def offenceCount (days trees : Nat) : Nat := days * trees

/-- Section 12.2(b): $1,000 to $10,000 per offence, before costs. -/
def courtFineRange (days trees : Nat) : Nat × Nat :=
  (1000 * offenceCount days trees, 10000 * offenceCount days trees)

theorem court_fine_range_example : courtFineRange 2 3 = (6000, 60000) := by decide

theorem court_fine_range_ordered (days trees : Nat) :
    (courtFineRange days trees).1 ≤ (courtFineRange days trees).2 := by
  simp only [courtFineRange, offenceCount]
  omega

/-! ## Reconsideration -/

/-- Director decisions the bylaw provides for. -/
inductive Decision where
  | permitRefused        -- 6.4
  | permitConditions     -- 6.2
  | hazardNotice         -- 7.1
  | replacementNotice    -- 10.1
  | repairCostNotice     -- 11.1
  deriving DecidableEq, Repr

/-- Section 8.1 lists only decisions under 6.4 and 7.1. -/
def reconsiderable : Decision → Bool
  | .permitRefused => true
  | .hazardNotice => true
  | _ => false

theorem only_refusals_and_hazard_notices_reconsiderable :
    reconsiderable .permitConditions = false ∧
    reconsiderable .replacementNotice = false ∧
    reconsiderable .repairCostNotice = false := by decide

/-- The lifted reconsideration list agrees with the encoded rule's condition. -/
theorem reconsideration_rule_names_6_4_and_7_1 :
    rule_K501_8_1.conditions.head? =
      some "The decision was made under section 6.4 or section 7.1. Decisions under section 6.2, including permit conditions, are not listed." := by
  decide

/-! ## Agreement between the lift and the encoding -/

/-- The exception routes the lift uses are exactly the edges encoded on
    Section 4.1(a): the eight Section 5.1 paragraphs and 5.2 (Division Five),
    the permit (6.2) and the hazard requirement (7.1). -/
theorem lift_matches_section_4_1_edges :
    (rule_K501_4_1_a.overrides.map (·.target)) =
      ["5.1(a)", "5.1(b)", "5.1(c)", "5.1(d)", "5.1(e)", "5.1(f)", "5.1(g)", "5.1(h)",
       "5.2", "6.2", "7.1"] := by decide

/-- The only encoded rule that reaches the Boulevard prohibition is the
    Section 5.2 City-work exemption, which is why the lift lets only City work
    through on a Boulevard. -/
theorem lift_matches_boulevard_rule :
    rule_K501_9_2.overrides = [] ∧
    (rules.filter (fun r => r.overrides.any (fun o => o.target == "9.2"))).map (·.id) = ["K501-5.2-A"] := by
  decide

end CaLaw.Rules.KamTrees501
