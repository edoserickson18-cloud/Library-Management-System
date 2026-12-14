Current automatic-fine version: see START-HERE.txt, AUTOMATIC-FINE-CODE.txt and AUTOMATIC-FINE-VERIFICATION.txt. Earlier reference notes follow.

Current direct-popup fix: see START-HERE.txt, DIRECT-ASSESS-FINE-CODE.txt and DIRECT-ASSESS-FINE-VERIFICATION.txt. Earlier feature notes follow.

Current release: see START-HERE.txt, INSPECTION-COPYRIGHT-CODE.txt and INSPECTION-COPYRIGHT-VERIFICATION.txt. Import the copyright-year SQL upgrade first. Earlier notes follow.

# Current borrowing, registration and printing update

See `ENHANCEMENTS-START-HERE.txt` for the current workflow and `ENHANCEMENTS-CODE.txt` for new classes and control names. Registration creates active student/faculty accounts without staff activation. Batch requests/issues/approvals support one or two distinct titles; a checkout shares its record ID and timestamp. Return dropdowns display Good as New / No Damage (undamaged), or Damaged, while compatible stored values remain Good/Damaged. A librarian can atomically record a damage return and its charge; staff records the return and asks a librarian to assess the charge.

Printable slips, receipts, borrow logs and actual payment collections are provided by `LibraryPrintActions` and the `LibraryReport*` classes. New buttons have matching Java/form metadata. Shared readable fonts and compact book details use `SmartLibStyle`. Earlier component lists below remain relevant; the current code guide includes the added buttons.

# SmartLib screens and component code

## Librarian forms

| Screen | JFrame | Main controls |
| --- | --- | --- |
| Catalog | `LibrarianDashboard.java` | `bookcat99`, `search4`, `searchbtn4`, `booktable4`, `add1`, `e1`, `i1`, `a1`, `viewdetails3`, `refdata9`, `s11` |
| Circulation | `CirculationDashboard.java` | `c1`, `cmb1`, `table6`, `ref0`, `ins1`, `assessFine1`, `refdata10`, `s120` |
| Operator accounts | `OperatorAccounts.java` | `oa1`, `oa2`, `user0`, `oa3`, `ref8`, `s13` |
| Fines and payments | `FinesPayments.java` | `f1`, `f2`, `f3`, `recordPayment1`, `f4`, `s14` |
| Borrow requests | `BorrowRequest3.java` | `b1`, `b2`, `b3`, `b4`, `b5`, `b6`, `s15` |
| My account | `MyAccount3.java` | `m1`, `m2`, `m3`, `p1`, `p2`, `p3`, `s16` |

Librarians can add/edit/archive titles, issue a selected title to an active borrower with a quantity and due date, inspect loans, record a whole item return, assess a fine on a selected borrower loan, create/activate/deactivate librarian and staff accounts, view fines and record payments, and approve/release or reject pending requests. Approve and release creates one linked loan in the same transaction as the review.

## Staff forms

| Screen | JFrame | Main controls |
| --- | --- | --- |
| Catalog | `StaffDashboard.java` | `n1`, `n2`, `n3`, `n4`, `n5`, `viewdetails4`, `n6`, `s17` |
| Circulation | `CirculationStaffDashboard.java` | `n7`, `n8`, `n9`, `n0`, `inspectStaff1`, `q2`, `s18` |
| Borrower accounts | `BorrowerAccounts.java` | `q3`, `q4`, `q5`, `q6`, `q7`, `q8`, `s19` |
| Fines and payments | `FinesAndPayments.java` | `q9`, `q0`, `w0`, `w1`, `w2`, `s20` |
| Book locations | `BookLocationDashboard.java` | `w3`, `w4`, `w5`, `w6`, `w7`, `w8`, `s21` |
| Filing cabinets | `FillingCabinetsDashboard.java` | `w9`, `t1`, `t2`, `t3`, `t4`, `t5`, `s22` |
| My account | `MyAccountStaffDashboard.java` | `t6`, `t7`, `t8`, `t9`, `tt`, `x0`, `x1`, `s23` |

Staff can inspect loans and record whole-loan Good/Damaged/Lost returns, assign an active cabinet/location to a title, create/edit/activate/deactivate student and faculty accounts, record payments, and maintain book-location cabinets and filing-cabinet metadata. `n0` refreshes circulation; `q2` refreshes its data and identity. STAFF login opens `StaffDashboard`.

## Student and faculty catalog update

Both catalogs display only **ID, Title, Author, and Cabinet/Location**. Select a row and choose **View Details** (or double-click a row) for ISBN, category, total and available copies, and **My borrow log** for that book. The log is limited to the signed-in borrower. Searching still matches ISBN and category even though those fields are no longer catalog columns.

Only **LIBRARIAN** can assess a fine, through **Circulation > Assess fine**, and the repository enforces that permission. STAFF circulation has no assessment action. Existing fine history is preserved. Both active librarian and staff roles can record payments.

## Borrow request quantities

Student and faculty users choose **Quantity to borrow** when they click Request selected book. Both borrower request tables and the librarian request list display the stored quantity. The librarian approval dialog shows that quantity and releases the exact count, with stock rechecked under the existing transaction and book/request locks. Pending requests do not reserve stock. Existing requests receive quantity 1 through `database/upgrade-request-quantity.sql`; repeated imports preserve chosen values.

## Librarian and staff View Details

Both operator catalogs now show **ID, Title, Author, Cabinet/Location**, with **View details** and double-click access. The details window shows ISBN, category, copy counts and the selected title's full borrowing log under existing operator circulation permissions. Borrower details remain own-history only. Existing title maintenance, issuance/archive, and location assignment still use the correct saved ID after sorting.

## Staff inspection and librarian payments

Staff circulation includes **Inspect / return selected** (`inspectStaff1`) for Good/Damaged/Lost whole-loan returns. Librarian fines includes **Record payment** (`recordPayment1`). Both active operator roles can return loans and record payments. The repository keeps its live authorization checks, inventory locks, payment balance/ledger transaction and operator audit IDs. Only librarians assess new fines; a staff condition inspection does not create an automatic charge.

## How the workflows behave

- Tables load saved rows and remain read-only; sorted selections use the underlying record ID.
- Active loans include overdue loans. Returned loans form a separate filter.
- Stock accounts for outstanding quantities and maintenance copies. A damaged or lost whole-item return moves its quantity into unavailable copies. A good return restores availability.
- Books with outstanding copies or pending requests cannot be archived. Archive preserves history and hides the title from active catalogs and new requests.
- A book-location cabinet assigned to active books cannot be archived. Location edits update the displayed location of its assigned books.
- Request approval and loan release are atomic. Conflicting approvals and issues cannot oversell the remaining stock.
- Fine/payment amounts require positive values with at most two decimal places. Payments cannot exceed the remaining balance. Each recorded payment receives a ledger/receipt ID.
- The ledger records payments entered after this update. Previous paid totals are retained; old receipt details are not invented.
- Account actions enforce the operator role in the database. A user cannot deactivate their own operator account, and an active librarian is retained.
- Both operator account screens support name/email/department editing and password changes. Password fields are masked, current passwords are checked, and password buffers/fields are cleared after success.
- Database work runs in the background. Busy controls prevent duplicate submissions; Sign Out remains available. Late results cannot replace a later login's data.

## Finding code

Use `code-by-component/` for source extracts grouped by JFrame and control. Complete matching `.java` and `.form` files are in `src/`. Keep the pairs together for NetBeans Design. When NetBeans already creates an event method, paste its body inside that existing method. The extracts include the local helpers and fields required by its calls.

Your existing student/faculty forms are retained. Their shared action code remains in `BorrowerController.java`; the thirteen operator forms have direct handlers in each JFrame.


The clean-start connection settings are in the included smartlib.properties. See START-HERE.txt for setup.
