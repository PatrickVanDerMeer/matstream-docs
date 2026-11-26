# Engineering demand with existing stock — local verification, 19 November 2026

> **Numbering note (22 November 2026).** This report was written before the engineering sample was renumbered. The sample system now has the Library name **ITM-00001** (it was ITM-00000), and the reducing tee is now **ITM-00023** (it was ITM-00001). Item numbers below are kept as they were when the test ran. Current numbers: see `EngineeringSampleArticles.cs` in MatStream.Web.Manage.

Engineering procurement release now supports full demand using existing MR entities, Required Qty properties, source/definition links and the shared stock ledger. No table, migration, generic action engine or replacement Sales implementation was introduced.

## Configuration and safeguards

New Engineering configuration seeds `DemandMode: "Full"` and `ReserveAvailableStock: true` on **BOM: Create Material Requirement** and **BOM: Route Released Item** (Purchase route). Administrators edit Parameters (JSON), scripts and lifecycle assignments in Configuration → Automations. Installed customizations are preserved; missing options retain `Shortage`/`false`. The local workspace opted in through this UI, retaining its other mappings.

Full mode creates demand even with zero planning shortage. Retries reuse a current non-cancelled MR, including an ordered one, preserving its date and saved demand. A changed source/full quantity requires explicit review; historical shortage-only MRs are not silently resized. Automatic allocation accounts for competing reservations, previous issues and outstanding PO commitments, accepting only located stock matching the pinned item revision and stock unit. Permissions remain required.

MR creation and allocation share a serializable transaction. Permission readers enlist in that transaction so they can read the newly created MR. The browser test exposed and fixed a self-blocking permission read; its interrupted transaction left no committed requirement or reservation. Purchase shortage and physical allocation are separate quantities. Hidden grid columns still supply Open Qty / Reserved Qty to commands; Reserve from Stock uses Required minus Reserved minus Issued, allowing received goods to be allocated despite complete purchasing coverage.

## Engineering browser rehearsal

Local tenant MatStream / core PMSoftware, workspace 114 (`iodum1`), signed-in test owner. The account allows one free workspace, so no existing workspace or completed project was deleted. The unused wizard-seeded **Sample Engineering Project** (18238) was used beside the completed PRJ-2026.0001 rehearsal. Header project copy 18641 owns component project copies 18645–18649.

Planning dates, Buy supply method and Required By Task were entered through the app. The app correctly rejected ambiguous inherited component changes; first creating the containing header project copy resolved that safeguard. Missing project Required Date produced a planning error and no requirements; completing normal planning inputs allowed release.

Opening stock was posted through Inventory → 01-A → Add Item / Adjust, explicitly selecting released item versions, **before** procurement release. No temporary opening-balance reversal/restoration was used.

| Item | Full demand | Initial stock | Auto reserved | Purchased | Finally issued |
|---|---:|---:|---:|---:|---:|
| ITM-00001 tee | 3 pc | 2 pc | 2 pc | 1 pc | 3 pc |
| ITM-00002 coupling | 2 pc | 2 pc | 2 pc | 0 | 2 pc |
| ITM-00003 coupling | 1 pc | 0 | 0 | 1 pc | 1 pc |
| ITM-00004 coupling | 2 pc | 2 pc | 2 pc | 0 | 2 pc |
| ITM-00005 pipe | 496 mm | 496 mm | 496 mm | 0 | 496 mm |

MRs: 18654/18656/18658/18660/18662. Fully reserved MRs became **Covered from Stock**; the buyer queue showed only the tee/coupling, retaining full Required Qty 3/1. Offers MFF-161120 and MFF-080420 and their copied commercial terms were reviewed in the MR editor. **PO-2026.0004** (18664) contains exactly two one-piece lines (18665/18667). Both were received at 01-A. Reserve from Stock then allocated the remaining one piece of each MR despite zero purchasing shortage.

A deliberate PO attempt on fully reserved ITM-00002 created no order: **Fully covered — 2 reserved, 0 issued and 0 already received of 2 required.**

Production order **PROD-ITM-00006-18641** (18673) was created by normal header release. Five owned prerequisites (18674–18678) reference the full-demand MRs. The reviewed list, same-project activity and Header fabrication inspection plan were saved; normal Released transition created inspection records. Readiness showed **Ready to start**, all five materials Available, with full reserved quantities. Existing inspection/completion safeguards still blocked premature completion and warehouse receipt.

The issue panel consumed all five full quantities from 01-A using pinned versions. Every row reported **Required quantity already issued**, zero remaining, and updated stock/reservations. Read-only SQL confirmed unchanged Required Qty 3/2/1/2/496, matching issues and zero MR reservations. This targeted test ends after material issue; it does not repeat the earlier complete dossier/client-handover rehearsal or certify physical work/inspections.

## Sales browser regression

Sales configuration was installed through Manage. Adding Sales sample data to the existing Engineering library encountered its duplicate ITM-00000.pdf attachment. No existing attachment was replaced. This was therefore a **manually created order in the existing workspace**, not a fresh Sales-only wizard rehearsal.

ITM-00022 was configured as a stock item through its Stock tab, minimum 0 / maximum 5. Inventory recorded five test pieces at 01-A. **SO-2026.0001** (18687), customer Northwind Manufacturing, contains line 18688 for 2 pc at EUR 10. Confirmation reserved exactly 2 from 5 on hand and created no MR. Normal **Mark Picked**, **Mark Packed** and **Change State → Shipped** all succeeded. Header Shipped, line Complete; final on-hand 3, reserved 0, on-order 0. The earlier finished ITM-00000 remains at 1 pc.

## Automated checks and scope

**28 tests passed, 0 failed/skipped**, using disposable isolated local SQL databases where applicable. Coverage: compatible versus unidentified/wrong-revision stock, tenant/unit guards, Sales reservations, retries/rollback, outstanding versus received purchases, MR reuse/history, hidden-column purchasing versus reservable quantities, Sales overbooking/shipping, production issue/readiness/receipt, purchase commitments/cancellation and stock-location queries. Script tests cover administrator choices and legacy defaults. API, Manage and WASM builds passed; WASM reports its existing WebUtilities package advisory. Documentation is built with Zensical.

All mutations and evidence are local. No remote migration or supplier/customer communication occurred. API SMTP used loopback test capture. Billing jobs were temporarily paused while the local core API ran and restored after testing.

Final browser check against the rebuilt API confirmed Create Purchase Order and Reserve from Stock are disabled for the fully covered/issued MR even with coverage columns hidden. Temporary API, Manage, WASM and SMTP services were stopped; ports 7053, 7081, 7239, 7273 and 25259 were verified closed. Billing jobs 2/3/4 were verified enabled again.
