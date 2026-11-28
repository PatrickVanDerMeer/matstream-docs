# Company billing implementation — 27 November 2026

Implemented in `MatStream.API` and `MatStream.Web.Manage`. No commits or deployment were made. Existing unrelated work was preserved.

## Result

- `tbl_Subscription.S_OrganisationID` owns the company billing relationship. The schema removes workspace subscription links and subscription user ownership.
- Workspace memberships, groups and tenant data stay separate. A user editing across several company workspaces consumes one company seat. Different users consume different seats.
- A company transaction lock protects workspace creation, seat grants and changes in capacity. Invitations acquire company locks in company-ID order before membership locks.
- Purchased capacity is unavailable until payment. Activation matches the paid quotation through `SPC_InvoiceID`, rechecks status under the lock, and applies once. Expired/cancelled quotation payments are recorded for reconciliation without activating a different change.
- Archiving or transferring a workspace leaves company billing unchanged. Non-payment resets capacity and stops recurring billing without deleting data.
- The company Owner controls purchases and explicit seat assignments. Trusted membership/invitation synchronization can assign available paid capacity. Company Admins may create workspaces while the company setting permits it.
- **Manage > Companies** contains plan previews, purchases, invoice history, billing details, company members, settings, seat assignments and ownership transfer. Inactive companies keep invoice access and ownership transfer so a former Owner can close their account after transferring retained history.

## Verification

- 59 focused tests passed against temporary SQL Server databases and a migrated copy of the local Core database. This includes concurrent seat grants, one-Free-company rules, access checks, rollback/rerun migration checks, and a complete upgrade/payment/multiple-workspace/recurring-invoice scenario.
- The broader API regression suite passed 1,430 tests; 293 optional tests were skipped in that run. Required company SQL cases were enabled separately in the focused run.
- Manage builds. Its suite passed 393 tests; `MrPlanningDateSetupTests.Rerun_preserves_administrator_script_mappings_and_removed_transition_assignment` still fails because its handler expects a defaults/settings request but receives a property-definitions request. The billing changes do not modify that test or its setup workflow.
- The help site builds with Zensical.
- An isolated Core/Manage runtime was checked in the browser: company usage, plan preview, company invoice list, separate workspace member counters, and the create-workspace company selector.

An intermediate tenant-search edit in `MatStream.Infrastructure/Repositories/SqlServer/Tenant/SqlEntityRepository.Definition.cs` temporarily prevented compilation (`field` / `valueSql` identifiers). Verification first used a source snapshot under `tmp/company-billing-verification`, with only that unrelated file taken from committed HEAD. The shared-workspace Core build subsequently passed, and all 59 focused tests were rerun successfully against the shared source. The extended lifecycle test also passed with actual quotation expiry, a late payment while a replacement quotation was pending, and recurring non-payment. No unrelated source file was reverted in the working repository.

## Database handoff

The reset has **not** been applied to local `PMSoftware`. Existing local API/Manage processes still use the old schema. Do not run the new backend against that database before migration, and do not run old billing code after migration.

1. Build the complete backend and Manage application from the latest source.
2. Stop the old Core API and its billing scheduler/webhook, and stop Manage before changing the database.
3. Back up Core if existing test billing data is needed. A COPY_ONLY backup was made while preparing the isolated verification database; take a fresh backup if the local data has changed since then.
4. Apply `MatStream.API/MatStream.Core.API/Migrations/20261127_company_billing.sql` to the explicitly chosen Core database. Set the session context in the **same SQL connection** first:

   ```sql
   USE [PMSoftware];
   EXEC sys.sp_set_session_context N'CompanyBillingResetDatabase', N'PMSoftware';
   -- Execute the full migration script here, in this connection.
   ```

5. Start the new backend and Manage together. Use the provider's test key while testing.
6. Open **Companies**. The reset creates a Free company for each existing workspace Owner, links active and archived workspaces to it, and retains workspace/tenant data. Existing test invoices, subscriptions and their dependent seat history are reset. Document counters are retained to prevent PDF-number reuse.

The script refuses ambiguous or missing workspace ownership, rolls back on failure, and records a migration key. Reapplying it does not reset data or overwrite company settings. Never run this test-data reset against a database with customer billing history.

Prices and hosting amounts remain configured provider values. New paid plan versions permit unlimited workspaces; existing plan version rows are retained.
