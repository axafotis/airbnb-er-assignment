# Airbnb ER Design (MySQL)

University assignment for **Database Design & Use** (Spring 2025).  
ER-to-Relational schema for an Airbnb-like platform, delivered as **MySQL Workbench** (`DIAGRAMMA.mwb`) and **SQL export** (`DIAGRAMMA_MYSQLFILE.sql`).

## Entities & Relationships (Implemented)

**Core tables**
- `users` (roles: `role_guest`, `role_host`, unique `email`, optional `phone_number`, optional `profile_picture`; **user ratings are stored in `reviews`**)
- `properties` (hosted by `users`, category, pricing, cancellation policy)
- `bookings` (guest ↔ property, dates, status, total price)
- `payments` (references `bookings` and `users`)
- `reviews` (bidirectional: `from_user_id` → `to_user_id`, also linked to `properties`)
- `messages` (user-to-user messaging)
- `wishlist` (composite PK: `fk_user_id`, `fk_property_id`)
- `availability` (per property/date, `is_available`)
- `discount` (per property, rate and time window)
- `cancellation_policy` (days before & refund percentage)
- `category`, `amenity`, `photo` (support tables)
- `property_amenity` (junction: property ↔ amenity; composite PK)
- `support_request` (user support tickets)
- `referral` (invite/referral links)
- `user_relationships` (user-to-user link; PK `(main_user_id, related_user_id)`)

**Extensions (Part B)**
- `user_reports` (reports among users; may reference a `booking`)
- `property_view` (view events; PK is `user_id`)
- `notifications` (per user, read/unread)
- `loyalty_points` (per user)
- `refunds` (linked to `payments`)

## Design Notes / Assumptions

- **Booking independent from Payment:** A booking can exist before payment. Payments reference bookings (supports `Pending → Confirmed → Paid` flow).
- **No view counters on `properties`:** Views are stored as events (`property_view`) and can be aggregated via queries (e.g., `COUNT(*)`) under the PK constraint.
- **Refunds attach to Payments (not Users):** The refund recipient derives from the related `payment`.

## Normalization

Designed up to (at least) **3NF**:
- No partial or transitive dependencies on composite keys.
- No redundant counters or duplicated attributes (e.g., views, refund recipient).
- Non-key attributes depend solely on the table’s primary key.

## Files

- `DIAGRAMMA.mwb` — MySQL Workbench model  
- `DIAGRAMMA_MYSQLFILE.sql` — MySQL DDL (CREATE TABLEs & FKs)

## Team

- **Φώτης Αξαόπουλος** (Α.Μ. 1115201900307)  
- **Γιώργος Ντάσκας** (Α.Μ. 1115202300144)
