import CaLaw.Rules.KamTrees501

/-!
# Kamloops Tree Protection Bylaw No. 50-1: lifted decision logic and properties

Hand-written companion to the generated slice `CaLaw.Rules.KamTrees501`.
It lifts the parts of the bylaw that carry checkable structure:

* the Section 4.1 cutting prohibition, its three exception routes, the
  eight Section 5.1 owner exemptions and the Section 5.2 City-work exemption
  with its Director-approval proviso;
* the Section 9.2 Boulevard prohibition and the Schedule "A" prohibition on
  other City Lands during adjacent activity, which the Section 5.1
  exemptions and a Tree Cutting Permit do not reach;
* the Section 6.5 rule that a Tree identified in an issued permit may only be
  Cut Down strictly in accordance with it;
* the Schedule "A" fencing setback table, parsed from the pinned source by
  the generator, checked against the Schedule's own stated rule;
* the offence count of Sections 12.3 and 12.4 and the court fine range of
  Section 12.2(b);
* which Director decisions Section 8.1 makes reconsiderable.

Facts such as "a Tree Risk Assessor determined the tree is hazardous", the
parcel's zoning, or whether a permit was complied with are inputs. This file
does not prove them; it proves what follows from them. Prose-only conditions
(open-textured refusal grounds, "appropriate" terms) stay in the slice.

Not modelled: the interaction between the Section 5.2 whole-bylaw exemption
and the Section 9.4 cost-sharing precondition for City Boulevard work. Read
literally, 5.2 disapplies 9.4 as well, which would leave 9.4 nothing to
govern; the text does not resolve this, so the decision below does not
consult 9.4. Trees straddling a property line are also not modelled beyond
the Boolean inputs: the 50% trunk rule in 4.3 and 11.1 is local to those
sections and is not applied to Section 5.1.
-/

namespace CaLaw.Rules.KamTrees501

/-- Where the tree stands, from the point of view of the Person acting. -/
inductive Land where
  /-- Private Lands owned by the Person acting. Section 5.1 can apply, if the
      Person is also on those lands (`TreeCase.personOnOwnLand`). -/
  | ownPrivate
  /-- Private Lands of someone else (Section 5.1 cannot apply). -/
  | otherPrivate
  /-- A Boulevard (Division Nine). -/
  | boulevard
  /-- City Lands other than a Boulevard. -/
  | otherCity
  deriving DecidableEq, Repr

/-- The facts the cutting decision consumes. Heights and diameters are in
    centimetres and millimetres respectively; parcel area in square metres.
    Each Boolean is an input whose full condition is stated in the slice rule
    named in its comment; this file takes it as given. -/
structure TreeCase where
  land : Land
  /-- 5.1: the Person acting is on their own Private Lands (the Tree's
      location alone does not establish this). -/
  personOnOwnLand : Bool := true
  heightCm : Nat
  diameterMm : Nat
  parcelAreaM2 : Nat
  zonedResidential : Bool := false
  /-- 5.1(a): hazardous with immediate danger or likely damage, per a Tree Risk Assessor. -/
  hazardPerTreeRiskAssessor : Bool := false
  /-- 5.1(b): on "managed forest land" under the Assessment Act. -/
  managedForestLand : Bool := false
  /-- 5.1(e): land undergoing development under a preliminary or final subdivision
      approval, Development Permit or Building Permit, and the approved work
      requires this cut in order to be carried out (K501-5.1-e). -/
  approvedDevelopmentRequiresCut : Bool := false
  /-- 5.1(f): the Approving Officer or the Building and Engineering Development
      Manager requested the cut under the Urban/Wildland Interface Policy (K501-5.1-f). -/
  wildlandInterfaceRequest : Bool := false
  /-- 5.1(g): in a watercourse, with a Watercourses Regulations Bylaw permit. -/
  watercoursePermit : Bool := false
  /-- 5.1(h): Russian olive, Siberian elm or Tree of Heaven. -/
  listedInvasive : Bool := false
  /-- 4.1(ii): first obtained a Tree Cutting Permit that specifically permits the
      cut, and strictly complies with all its terms and conditions and the
      provisions of this bylaw (K501-4.1-a). -/
  compliantCuttingPermit : Bool := false
  /-- 4.1(iii): complying with a requirement of the Director, under Division
      Seven, to Cut Down a Hazardous Tree (K501-4.1-a, K501-7.1-A). -/
  complyingWithHazardRequirement : Bool := false
  /-- 6.5: the Tree is identified in a Tree Cutting Permit the Director has issued. -/
  identifiedInIssuedPermit : Bool := false
  /-- 6.5: the cut is strictly in accordance with that permit. -/
  cutPerIssuedPermit : Bool := false
  /-- Schedule "A" opening: a potentially Tree-damaging Activity or construction
      or development activity is taking place adjacent to the Tree. -/
  adjacentActivity : Bool := false
  /-- 5.2: the work is carried out by or under the authority of the City. -/
  cityAuthority : Bool := false
  /-- 5.2, second branch: installation, repair or maintenance of a public works or service. -/
  publicWorks : Bool := false
  /-- 5.2, third branch: Cutting Down or removal of a portion of a Hazardous Tree
      in accordance with this bylaw. -/
  hazardRemovalUnderBylaw : Bool := false
  /-- 5.2 proviso: the Director first reviewed and approved the proposed work. -/
  directorApproved : Bool := false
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
  c.land == .ownPrivate && c.personOnOwnLand &&
    (c.hazardPerTreeRiskAssessor || c.managedForestLand || smallTree c ||
      smallResidentialParcel c || c.approvedDevelopmentRequiresCut ||
      c.wildlandInterfaceRequest || c.watercoursePermit || c.listedInvasive)

/-- The tree is on City Lands (a Boulevard is part of a highway under the
    City's jurisdiction, so it is City Lands too). -/
def onCityLands (c : TreeCase) : Bool :=
  c.land == .boulevard || c.land == .otherCity

/-- Section 5.2: work by or under the authority of the City, in one of the
    three listed classes, and (because a Cut Down is always proposed work)
    first reviewed and approved by the Director. City authority alone is not
    enough. -/
def cityExempt (c : TreeCase) : Bool :=
  c.cityAuthority && c.directorApproved &&
    (onCityLands c || c.publicWorks || c.hazardRemovalUnderBylaw)

/-- Section 4.1(a) with its exception routes: Division Five (5.1 and 5.2),
    a complied-with permit (6.2), or a Division Seven requirement (7.1). -/
def section41Allows (c : TreeCase) : Bool :=
  ownerExempt c || cityExempt c || c.compliantCuttingPermit || c.complyingWithHazardRequirement

/-- Whether Cutting Down the tree is lawful under the bylaw.

* Section 5.2 disapplies the whole bylaw, so an exempt City work is lawful.
* Otherwise, on a Boulevard, Section 9.2 forbids every Person with no
  exception of its own.
* On other City Lands with adjacent activity, Schedule "A" forbids every
  Person to Cut Down a Tree, again with no exception of its own; a permit
  does not reach it.
* Section 6.5: a Tree identified in an issued permit may only be Cut Down
  strictly in accordance with it, whatever Section 5.1 says (5.1 removes
  only 4.1).
* Otherwise Section 4.1 and its exceptions decide. -/
def cuttingLawful (c : TreeCase) : Bool :=
  if cityExempt c then true
  else if c.land == .boulevard then false
  else if c.land == .otherCity && c.adjacentActivity then false
  else if c.identifiedInIssuedPermit && !c.cutPerIssuedPermit then false
  else section41Allows c

/-! ## Properties of the cutting decision -/

/-- Section 5.1(d): on a residential parcel under 2 ha, an owner may cut any
    tree on their own land, of any size, without a permit. -/
theorem small_residential_parcel_owner_may_cut (c : TreeCase)
    (hLand : c.land = .ownPrivate) (hOn : c.personOnOwnLand = true)
    (hArea : c.parcelAreaM2 < 20000) (hZone : c.zonedResidential = true)
    (hPermit : c.identifiedInIssuedPermit = false) : cuttingLawful c = true := by
  simp [cuttingLawful, section41Allows, ownerExempt, smallResidentialParcel, cityExempt,
    onCityLands, hLand, hOn, hArea, hZone, hPermit]

/-- Section 6.5 is not displaced by Section 5.1: an owner on a small
    residential parcel who cuts a Tree identified in an issued permit, other
    than strictly in accordance with it, does not escape. -/
theorem owner_exemption_does_not_override_issued_permit (c : TreeCase)
    (hCity : c.cityAuthority = false) (hLand : c.land = .ownPrivate)
    (hId : c.identifiedInIssuedPermit = true) (hNot : c.cutPerIssuedPermit = false) :
    cuttingLawful c = false := by
  simp [cuttingLawful, cityExempt, hCity, hLand, hId, hNot]

/-- The owner exemptions never reach a Boulevard tree: unless the work is
    exempt City work, cutting it is unlawful whatever the Section 5.1 facts are. -/
theorem boulevard_tree_needs_city_work (c : TreeCase)
    (hLand : c.land = .boulevard) (hCity : cityExempt c = false) :
    cuttingLawful c = false := by
  simp [cuttingLawful, hLand, hCity]

/-- City authority alone does not exempt: without the Director's prior
    review and approval, City work to cut a Boulevard tree is unlawful. -/
theorem city_work_needs_director_approval (c : TreeCase)
    (hLand : c.land = .boulevard) (hApp : c.directorApproved = false) :
    cuttingLawful c = false := by
  simp [cuttingLawful, cityExempt, hLand, hApp]

/-- City work off City Lands is exempt only in the public-works or
    hazard-removal classes. -/
theorem city_work_on_private_land_needs_listed_class (c : TreeCase)
    (hLand : c.land = .otherPrivate) (hPW : c.publicWorks = false)
    (hHaz : c.hazardRemovalUnderBylaw = false) :
    cityExempt c = false := by
  simp [cityExempt, onCityLands, hLand, hPW, hHaz]

/-- Section 5.1 exempts only a Person on their own Private Lands, in respect
    of a Tree on those lands. -/
theorem owner_exemption_requires_own_land (c : TreeCase) (h : ownerExempt c = true) :
    c.land = .ownPrivate ∧ c.personOnOwnLand = true := by
  simp [ownerExempt] at h
  exact h.1

/-- On someone else's Private Lands, with no permit, no hazard requirement and
    no City work, cutting is unlawful, even if every Section 5.1 fact holds. -/
theorem other_private_land_needs_permit (c : TreeCase)
    (hLand : c.land = .otherPrivate) (hP : c.compliantCuttingPermit = false)
    (hH : c.complyingWithHazardRequirement = false) (hC : cityExempt c = false) :
    cuttingLawful c = false := by
  simp [cuttingLawful, section41Allows, ownerExempt, hLand, hP, hH, hC]

/-- A permit holder who complies strictly may cut on Private Lands. -/
theorem compliant_permit_suffices_on_private_lands (c : TreeCase)
    (hLand : c.land = .ownPrivate ∨ c.land = .otherPrivate)
    (hP : c.compliantCuttingPermit = true)
    (h65 : c.identifiedInIssuedPermit = false ∨ c.cutPerIssuedPermit = true) :
    cuttingLawful c = true := by
  rcases hLand with h | h <;> rcases h65 with h6 | h6 <;>
    simp_all [cuttingLawful, section41Allows, cityExempt, onCityLands]

/-- Schedule "A": on City Lands other than a Boulevard, while adjacent
    activity is taking place, a compliant permit does not make cutting lawful;
    only exempt City work does. -/
theorem schedule_a_blocks_permit_on_city_lands (c : TreeCase)
    (hLand : c.land = .otherCity) (hAdj : c.adjacentActivity = true)
    (hCity : cityExempt c = false) :
    cuttingLawful c = false := by
  simp [cuttingLawful, hLand, hAdj, hCity]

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
    numeric pair follows the stated rule exactly. For the open-ended last row
    this checks the printed pair (30, 30) only, not diameters above 30 inches. -/
theorem imperial_rows_follow_rule :
    setbackTableImperial.all (fun (d, s) => s == d) = true := by decide

/-- In metric units, three printed rows do not follow the stated rule: the
    18 cm, 23 cm and 80 cm rows. (The bylaw states no conversion history; why
    they differ is not established here.) -/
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
    the stated rule keeps growing. Reading the "+" as extending the 9.0 m row
    to larger trees (a reading, not the text), a 1 m diameter tree gets 9.0 m
    from the table but 12 m from the rule. The bylaw does not say which
    governs. These checks run on the parsed constants, not on a lookup. -/
theorem open_ended_row_conflicts_with_rule :
    setbackTableLastRowOpenEnded = true ∧
    setbackTableMetric.getLast? = some (800, 9000) ∧
    basicSetbackMm 1000 = 12000 := by decide

/-! ## Offences and fines -/

/-- Sections 12.3 and 12.4 together, for the tree offences 12.4 lists
    (unauthorized Cutting or Tree-damaging Activity, or failure to replace or
    maintain): one offence per tree, and one per day each tree's offence
    continues. The input is the number of days each tree's offence
    continues, so trees with different durations count correctly. Combining
    the two deeming rules this way is this file's reading; the bylaw states
    each separately. Offences not tied to a tree are counted outside this. -/
def offenceCount (daysPerTree : List Nat) : Nat := daysPerTree.sum

/-- Section 12.2(b): $1,000 to $10,000 per offence, before costs, if every
    count proceeds under (b). The ticket route (a) and combinations (c) are
    not modelled. -/
def courtFineRange (daysPerTree : List Nat) : Nat × Nat :=
  (1000 * offenceCount daysPerTree, 10000 * offenceCount daysPerTree)

/-- Two trees, one offence continuing two days and the other one day: three
    offences, not four. -/
theorem offence_count_unequal_durations : offenceCount [2, 1] = 3 := by decide

theorem court_fine_range_example : courtFineRange [2, 2, 2] = (6000, 60000) := by decide

theorem court_fine_range_ordered (daysPerTree : List Nat) :
    (courtFineRange daysPerTree).1 ≤ (courtFineRange daysPerTree).2 := by
  simp only [courtFineRange]
  omega

/-! ## Reconsideration -/

/-- Director decisions the bylaw provides for. Both 6.2 and 6.4 let the
    Director refuse a permit; 8.1 names only 6.4. Because 6.4 allows refusal
    "for any reason", whether a refusal can ever rest on 6.2 alone is not
    settled by the text; `permitRefusedUnder62Only` marks that case. -/
inductive Decision where
  | permitRefused        -- 6.4
  | permitRefusedUnder62Only -- 6.2 alone (uncertain whether this case exists)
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
    reconsiderable .permitRefusedUnder62Only = false ∧
    reconsiderable .replacementNotice = false ∧
    reconsiderable .repairCostNotice = false := by decide

/-- Section 8.2(a): a request is in time if submitted within 14 days of
    receipt of the 7.1 notice, or of notice of a 6.4 refusal. "Within
    fourteen days" is read as day 14 inclusive. This says nothing about the
    rest of 8.2 (writing, Corporate Officer, 8.2(b) particulars). -/
def requestInTime (daysAfterReceipt : Nat) : Bool := decide (daysAfterReceipt ≤ 14)

/-- Section 7.1: a notice sent by registered mail is deemed received five
    business days after posting. Counted here in business days. -/
def mailedNoticeReceiptBusinessDay (postedBusinessDay : Nat) : Nat := postedBusinessDay + 5

theorem request_window_boundary : requestInTime 14 = true ∧ requestInTime 15 = false := by decide

/-- The two 7.1 time anchors differ: the 21-day removal period runs from
    delivery, while the 14-day reconsideration window in 8.2(a) runs from the
    owner's receipt, which for registered mail is deemed five business days
    after posting. -/
theorem mailed_notice_receipt_example : mailedNoticeReceiptBusinessDay 0 = 5 := by decide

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

/-- The lift's Director-approval requirement matches the encoding: the 5.2
    proviso is an application gate with an exception edge to 5.2. -/
theorem lift_matches_city_work_proviso :
    rule_K501_5_2_B.kind = .applicationGate ∧
    rule_K501_5_2_B.overrides.map (·.target) = ["5.2"] := by
  decide

/-- The lift's Schedule "A" rule matches the encoding: SchA(1) has no
    exception edge of its own, and only the 5.2 City-work exemption reaches it. -/
theorem lift_matches_schedule_a_prohibition :
    rule_K501_SchA_1.overrides = [] ∧
    (rules.filter (fun r => r.overrides.any (fun o => o.target == "SchA(1)"))).map (·.id) = ["K501-5.2-A"] := by
  decide

/-- Exception tests with a failed prerequisite: each route fails when its
    own condition fails. -/
theorem exception_routes_fail_without_prerequisites :
    -- City authority on a Boulevard without Director approval
    cuttingLawful { ownerCase 1000 500 with land := .boulevard, cityAuthority := true } = false ∧
    -- with approval, it is exempt
    cuttingLawful { ownerCase 1000 500 with land := .boulevard, cityAuthority := true, directorApproved := true } = true ∧
    -- City authority and approval on someone else's land, outside the listed classes
    cuttingLawful { ownerCase 1000 500 with land := .otherPrivate, cityAuthority := true, directorApproved := true } = false ∧
    -- owner exemption facts, but the Person is not on their own land
    cuttingLawful { ownerCase 499 99 with personOnOwnLand := false } = false ∧
    -- compliant permit on other City Lands during adjacent construction
    cuttingLawful { ownerCase 1000 500 with land := .otherCity, adjacentActivity := true, compliantCuttingPermit := true } = false := by
  decide

end CaLaw.Rules.KamTrees501
