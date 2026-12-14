# Complete dashboard headers and labels

Dashboard headers now show the full text. Designer form constraints and runtime
button spacing are synchronized without changing the navigation font sizes.
See DASHBOARD-HEADER-FIX.txt for update instructions. No SQL import is required.

Recommended: replace the src folder in your current working project with the src
folder from this update, then Clean and Build in NetBeans. This retains your
existing smartlib.properties and database connection.

> **Existing database with renamed primary-key columns:** Read [PRIMARY-KEY-FIX-START-HERE.txt](PRIMARY-KEY-FIX-START-HERE.txt) first. This build detects the actual single-column primary keys. Keep your existing database/configuration; no SQL re-import is needed for this fix. Existing SQL setup/upgrade scripts below target the original `id`-based schema.

# Saved payment slips

In Fines and Payments, open Collections / print, select a saved payment and click
Print payment slip. The individual receipt opens with preview and Print options.
Print collections still prints all matching payments. Fully paid fines and saved
partial payments use their actual receipt amounts and payment dates.

Read PAYMENT-SLIP-UPDATE.txt. Close older running windows, open this same
SmartLib-Automatic-Fine project, keep your working smartlib.properties, then
Clean and Build and Run. No SQL or database reset is needed. Existing dashboard
fonts and other application behavior are preserved.

# Dashboard button font fix

The left sidebar buttons now keep their original Designer fonts (11-13 pt), so
long navigation labels fit. Other component fonts and application behavior retain
their previous settings. See DASHBOARD-FONT-FIX.txt for scope and verification.

Open the SmartLib-Automatic-Fine folder (same NetBeans display name), keep your
working smartlib.properties, then Clean and Build and Run. No SQL is needed.

# SmartLib - Automatic Fine

This version removes the separate Assess fine button from librarian circulation.
Select a saved Damaged/Lost loan and click Inspect / return selected: assessment
opens directly, including Returned rows. On an ordinary pending loan, choosing
Damaged/Lost immediately opens the assessment popup without a second Return click.
Enter the total amount and press Enter or OK. Existing standard condition charges
are shown rather than charged twice. Normal returns create no damage fine.

Close all old SmartLib windows. Extract to a new folder and open the distinct
SmartLib-Automatic-Fine project, displayed as SmartLib - Automatic Fine in NetBeans.
Clean and Build, then Run. Verify that the separate Assess fine button is absent.

Read START-HERE.txt / AUTOMATIC-FINE-START-HERE.txt. Source and current checks are
in AUTOMATIC-FINE-CODE.txt and AUTOMATIC-FINE-VERIFICATION.txt. Your database,
working configuration, registration JFrame, copyright years, short prints and
two-title borrowing are preserved. No new SQL is required for this focused update;
the earlier copyright-year upgrade remains included if it has not been applied.
