# Changelog

All notable app updates should be recorded here.

This project uses pre-1.0 semver until intentional launch:

- Patch: small fixes, copy updates, and low-risk UI adjustments.
- Minor: user-visible features, workflow changes, schema changes, integrations, and release-prep milestones.
- Major: reserved for the intentional `1.0.0` launch.

## [0.38.2] - 2026-12-04

- Corrected spelling, punctuation, and grammar across public pages, account forms, trainer and client screens, and exercise demo copy.
- Corrected saved exercise names and instructions, including “Kneel” in Half-Kneeling Thoracic Rotation.

## [0.38.1] - 2026-12-04

- Refreshed the public homepage, trainer bio, and page metadata to reflect Nick’s in-home training and work with adults 50+.
- Added three training services, the meet-and-greet process, and nine FAQs to the public pricing page alongside the existing packages.

## [0.38.0] - 2026-11-20

- Separated exercise type, movement/focus, equipment, target areas, and common use into controlled, searchable classifications.
- Unified library and workout-picker filters, including TRX/suspension aliases, combined facets, active filter chips, and clear-all actions.
- Grouped exercise editing into details, programming, and coaching reference, with keyboard-friendly selections, validation, and unsaved-change protection.
- Added an additive classification migration and dry-run-first, idempotent backfill; retained legacy classifications, tags, exercise IDs, workout references, and existing coaching and prescription data.

## [0.37.8] - 2026-11-20

- Corrected the homepage certification from NASM to AFAA.

## [0.37.7] - 2026-11-20

- Highlighted the current page in public desktop and mobile navigation with a soft background, a darker hover state, and an accessible current-page indicator.

## [0.37.6] - 2026-11-20

- Added Home as the first link in public desktop and mobile navigation, with the mobile menu retained through narrow tablet widths.

## [0.37.5] - 2026-11-16

- Refreshed the lower homepage with Nick’s training approach and focused the trainer and pricing pages on distinct biography and package details, including Nick’s career history.
- Rebalanced the trainer page into two continuous columns, bringing the biography alongside the portrait and removing excess empty space.

## [0.37.4] - 2026-11-11

- Aligned the pricing card sections for a more balanced desktop layout.

## [0.37.3] - 2026-11-11

- Removed the four repeated support bullets from each pricing card.

## [0.37.2] - 2026-11-11

- Centered the featured monthly coaching plan and aligned the presentation of all pricing cards.

## [0.37.1] - 2026-11-11

- Featured the $550 monthly coaching plan and updated its included sessions, written workouts, and online coaching description.

## [0.37.0] - 2026-11-11

- Added a disabled-by-default workflow for trainer-approved PDF agreement offers, accessible review, and versioned client acknowledgment records.
- Added a database migration for private agreement snapshots and atomic acceptance; legal review and activation remain pending.

## [0.36.0] - 2026-11-11

- Added a development-only agreement review preview with scroll-to-end, typed name, and explicit acknowledgment. It does not present a contract or save acceptance.

## [0.35.4] - 2026-11-11

- Updated pricing card benefits to highlight personalized plans, workout logging, exercise guidance, and training history.

## [0.35.3] - 2026-11-11

- Added check-ins, session reminders, and training resources to each pricing card.

## [0.35.2] - 2026-11-11

- Highlighted workout guidance, progress tracking, and direct trainer messaging on the pricing page.

## [0.35.1] - 2026-11-11

- Refreshed the public pricing cards with package details and benefits, and removed payment-method copy from the page.

## [0.35.0] - 2026-11-11

- Updated public pricing and default offerings; individual plans include the confirmed 8 and 4 monthly sessions.
- Added a migration to retire known superseded package defaults without changing existing purchases, and reject inactive package selections in signup routes.
- Added trainer-only cancellation notice records and one discretionary grace record per client per package; recording a notice does not change session balances; clarified that both partners keep a session when one receives grace.
- Corrected partner pricing to $640 per person ($1,280 combined) for four shared sessions.
- Added a standard availability reference to the trainer calendar; it does not restrict bookings.
- Documented draft agreement policies and outstanding scheduling, payment, and approval decisions; blocked new partner-session conversions to individual training.

## [0.34.0] - 2026-10-07

- Added a stretch and mobility prescription with a seconds-based hold duration in the workout builder.
- Show clients the prescribed hold without asking them to enter reps, load, or elapsed time; completion still counts toward the workout.
- Added a database migration for the new prescription type and existing stretch and mobility exercises.

## [0.33.15] - 2026-09-22

- Removed the exercise visual-guide caption and “2-position reference” badge from the Trainer exercise view.

## [0.33.13] - 2026-09-22

- Redesigned exercise references around a full-width visual guide, an editorial exercise summary, a dedicated at-a-glance panel, and a clearer coaching playbook.
- Reworked the client form-review dialog to use the same visual-guide-first composition.
- Replaced solid letterboxing around uncropped exercise images with an aspect-ratio-aware frame and a blurred image backdrop.
- Removed the forced media aspect ratio so uploaded exercise images now render at their natural proportions without crop, stretch, or letterboxing.
- Reworked the client exercise dialog for mobile-first use with a compact image preview, upper-right close control, and expandable full-screen media view.
- Removed the redundant secondary expand icon and changed the compact preview to preserve the complete image without cropping.
- Updated the mobile preview to use the full available width with a compact icon-only expand control.
- Replaced the default client image preview with a compact movement-guide action that opens the full image only on demand.
- Moved the client image into a small uncropped thumbnail in the dialog header, with tap-to-expand behavior.
- Moved the thumbnail below the dialog header into the body’s open space and let its native image ratio determine the thumbnail height.
- Floated the thumbnail to the right of the exercise identity and metrics so the body content begins alongside it rather than below it.
- Placed prescription metrics directly under the exercise identity so they fill the available space beside the thumbnail.
- Tuned the client dialog breakpoints so the desktop-sized thumbnail does not activate at 640px and squeeze the exercise content.
- Tightened the narrow-dialog thumbnail column and made the title and prescription metrics responsive to prevent overlap at phone widths.
- Fixed the 640px dialog shell width so the centered modal uses the available viewport instead of collapsing to half-width.

## [0.33.14] - 2026-09-22

- Removed the demo-media preview from the Trainer exercise dialog while retaining media upload and URL controls.

## [0.32.0] - 2026-09-18

- Rebuilt the Workout Builder around the complete workout, with all sections visible, inline prescriptions, and exercise reordering.
- Added a large exercise picker with multi-selection across searches and filters, a selection tray, and batch insertion into the chosen section.
- Allowed optional workout sections in both the builder and save validation.
- Added Category, Pattern, and existing Tag filters alongside exercise search in the builder, plus exercise-tag filters for saved templates.

## [0.31.0] - 2026-09-18

- Simplified the client Workouts tab into focused assign, edit, and searchable assignment-history workflows.
- Added active, completed, and all-history filters with incremental loading for long workout lists.
- Fixed direct workout scheduling so trainers can revise an active assignment, including one already deactivated today, without a duplicate-assignment error.

## [0.30.0] - 2026-09-11

- Standardized dropdown arrows across the app with comfortable right-edge spacing and text clearance.

## [0.29.0] - 2026-09-11

- Added the development-only `/dev/intake` preview route for reviewing the client intake form without an invite, login, or saved submission.

## [0.28.0] - 2026-09-11

- Added a required medical-clearance consent checkbox to the client intake form and verified it again on submission.

## [0.27.0] - 2026-09-04

- Added a pill-based Exercise Library filter that lets trainers choose Category or Pattern before selecting one concise, non-wrapping filter value.

## [0.26.1] - 2026-09-04

- Restored the aligned two-column Exercise Library form layout after adding the category and pattern selects.

## [0.26.0] - 2026-09-04

- Replaced free-text exercise categories and patterns with consistent select lists.
- Updated Exercise Library filters by removing Gym and adding TRX, while retaining the trainer's other preferred categories.
- Standardized legacy category names whenever an exercise is edited.

## [0.25.0] - 2026-09-04

- Added exercise prescription styles for strength, timed cardio, distance cardio, and intervals.
- Updated workout creation and client logging to show and record the fields appropriate to each prescription.
- Added Supabase migration support for saving exercise and workout prescription styles.

## [0.24.1] - 2026-09-01

- Updated message composers to wrap and grow with multi-line drafts, with Send kept top-aligned.

## [0.24.0] - 2026-08-31

- Added trainer appointment timezone selection that defaults to the trainer's browser timezone.
- Added Supabase migration support for saving each trainer appointment's selected timezone.

## [0.23.0] - 2026-08-31

- Changed trainer scheduling surfaces to default to Pacific time and save Pacific-entered appointments as the correct absolute time.
- Updated client appointment and session displays to use the client's browser timezone with timezone labels.

## [0.22.0] - 2026-08-27

- Hid the trainer Training Plans workspace and removed trainer-facing plan actions from the workout builder flow.

## [0.21.0] - 2026-08-27

- Added trainer workout row actions for editing and deleting saved workouts.

## [0.20.1] - 2026-08-27

- Keep the trainer Workouts page on the workout library view when no workouts exist.

## [0.20.0] - 2026-08-27

- Let trainers customize workout stage names while keeping Stage 1, Stage 2, and Stage 3 as defaults.

## [0.19.1] - 2026-08-27

- Streamlined the trainer workout builder by moving workout details above the section builder and removing linked-plan selection.

## [0.19.0] - 2026-08-27

- Let trainers edit reference exercises directly so replacing an exercise image no longer creates a custom copy.

## [0.18.0] - 2026-08-27

- Added trainer-owned exercise deletion from the Exercise Library edit dialog.

## [0.17.3] - 2026-08-26

- Added page-specific app header eyebrow labels while keeping the trainer dashboard welcome intact.

## [0.17.2] - 2026-08-26

- Streamlined the trainer client profile header into a compact identity and action bar.

## [0.17.1] - 2026-08-26

- Route trainers from completed signups to the new client profile so the access invite step is visible immediately.

## [0.17.0] - 2026-08-26

- Simplified the trainer client roster by removing metric cards, roster search, and bulk selection actions.
- Updated client roster cards with a direct edit affordance that opens each client's profile workspace.

## [0.16.0] - 2026-08-26

- Moved trainer workout assignment management from the global Workouts table into a new Workouts tab on each client profile.
- Added client-specific workout assignment scheduling with per-client completion tracking.
- Added workout deadline events to the trainer calendar and dashboard so timeboxed client homework stays visible.
- Restored the global trainer Workouts table to a focused workout template library.

## [0.15.0] - 2026-08-26

- Changed the client home spotlight to prioritize the next upcoming appointment, then the first scheduled incomplete workout.
- Added trainer-side workout assignment tracking with client names, assignment windows, overdue status, and completion status.
- Hid completed direct workout assignments from the client's active workout list after logging.

## [0.14.0] - 2026-08-26

- Expanded workout assignment into a scheduled handoff with available dates, completion deadlines, and trainer notes.
- Show scheduled workout windows and assignment notes on client workout cards.
- Added Supabase assignment schedule fields for standalone workout due dates and trainer instructions.

## [0.13.0] - 2026-08-26

- Added direct trainer-to-client workout assignments so standalone workouts can appear in a client's workout list outside a full training plan.
- Added Supabase workout assignment schema, policies, and migration support for direct workout visibility and logging.
- Updated workout logging authorization so clients can only log workouts assigned through a plan or direct workout assignment.

## [0.12.4] - 2026-08-26

- Let trainers customize reference exercises by saving trainer-owned copies instead of showing locked rows.

## [0.12.3] - 2026-08-26

- Changed the Exercise Library from large row tiles to a compact equal-height index layout.

## [0.12.2] - 2026-08-26

- Reworked the Exercise Library into equal-height catalog rows instead of card tiles.

## [0.12.1] - 2026-08-26

- Redesigned Exercise Library cards with sharper tiles and integrated edit actions.

## [0.12.0] - 2026-08-26

- Added trainer exercise image uploads so self-shot demo photos can be saved to exercise media instead of requiring an external URL.

## [0.11.8] - 2026-08-26

- Removed the Exercise Library intro and summary metrics so library tools start higher on the page.

## [0.11.7] - 2026-08-26

- Tightened the Workout Builder landing page spacing after removing the right-side panel.

## [0.11.6] - 2026-08-26

- Simplified the Workout Builder landing page by removing the eyebrow and right-side sequence panel.

## [0.11.5] - 2026-08-26

- Redesigned the Workout Builder landing page as a lighter builder canvas with an integrated exercise-to-workout-to-plan path.

## [0.11.4] - 2026-08-26

- Removed the extra workflow navigation strip from the Workout Builder landing page.

## [0.11.3] - 2026-08-26

- Reworked the Workout Builder landing page to remove redundant explanatory cards and replace them with a compact workflow navigation strip.

## [0.11.2] - 2026-08-26

- Expanded the Workout Builder landing page copy to explain the exercise-to-workout-to-plan building-block workflow.

## [0.11.1] - 2026-08-26

- Reflowed the trainer workout editor so the new Workout Builder rail no longer pushes the workout details panel off-screen.

## [0.11.0] - 2026-08-26

- Simplified the trainer navigation to Dashboard, Clients, Calendar, Messages, Bulletin Board, Workout Builder, and Settings.
- Added a trainer Workout Builder hub page with clear entry points for Exercise Library, Workouts, and Training Plans.
- Added a shared left-rail subnav across Exercise Library, Workouts, Training Plans, and exercise detail pages.

## [0.10.0] - 2026-08-26

- Removed the standalone trainer Progress page and nav item so trainer progress review stays client-specific.

## [0.9.1] - 2026-08-26

- Fixed dashboard and schedule displays so saved trainer calendar times render in the app timezone consistently across development and production.

## [0.9.0] - 2026-08-26

- Added trainer-only calendar items so trainers can block work time for client management, workout building, demo media, or any other freeform task.
- Updated trainer calendar and dashboard copy to treat client appointments and trainer work blocks as one daily schedule.
- Hid client reminder controls unless a calendar item is linked to a client.
- Updated the trainer dashboard's next-calendar card to label client appointments and trainer work blocks differently.
- Renamed trainer-only dashboard work blocks to planning sessions without repeating the label in the card eyebrow.
- Reordered the trainer calendar item dialog so trainers choose the event type before seeing client-specific fields.
- Moved trainer calendar month controls into the calendar panel above the weekday grid.
- Refined the trainer calendar month header styling with lighter navigation controls and cleaner hierarchy.
- Redesigned the selected-day event count as quieter agenda metadata instead of a rounded badge.
- Fixed selected-day event cards so edit and delete actions stay aligned in the top-right corner.
- Fixed duplicate planning-session events after creating or hydrating trainer calendar items.

## [0.8.15] - 2026-08-24

- Added spacing and visual polish to the trainer settings profile sections.

## [0.8.14] - 2026-08-24

- Added in-app Terms and Privacy links to trainer settings, client profile, and account setup.

## [0.8.13] - 2026-08-24

- Prevented the public legal page brand name from wrapping across lines.

## [0.8.12] - 2026-08-24

- Added public Terms of Service and Privacy Policy pages.
- Linked Terms and Privacy from the logged-out public footer.

## [0.8.11] - 2026-08-23

- Reworked trainer Messages on mobile with a compact client picker and a more phone-friendly conversation layout.

## [0.8.10] - 2026-08-23

- Capped the trainer message conversation height so long threads scroll internally on desktop and mobile.

## [0.8.9] - 2026-08-23

- Replaced the large black client workout hero with a compact workout summary for faster mobile logging.

## [0.8.8] - 2026-08-23

- Improved client mobile layouts for messages, workout lists, and workout logging.
- Added compact client page chrome for focused phone workflows and a sticky mobile workout completion bar.

## [0.8.7] - 2026-08-23

- Prevented mobile viewport scaling and input-focus zoom in the app shell.

## [0.8.6] - 2026-08-23

- Changed client home Trainer notes to show the latest trainer-managed profile note instead of recent messages.
- Limited client profile editing to profile photo updates; trainer-managed profile details are now read-only for clients.

## [0.8.5] - 2026-08-23

- Grouped consecutive chat bubbles from the same sender with tighter spacing, connected corners, and end-of-group timestamps.

## [0.8.4] - 2026-08-23

- Fixed the client message thread's trainer avatar lookup so it can display the trainer profile image under Supabase row-level security.

## [0.8.3] - 2026-08-23

- Displayed the trainer's uploaded profile image on trainer-sent bubbles in the client message thread.

## [0.8.2] - 2026-08-23

- Refined client and trainer message threads with an inset transcript surface, reserved scrollbar gutter, tighter chat bubbles, and clearer sent/received bubble edges.

## [0.8.1] - 2026-08-23

- Fixed client workout exercise references so trainer-added demo media appears in the client form review dialog.

## [0.8.0] - 2026-08-23

- Replaced the vague adherence display with plan adherence based on scheduled assigned workouts due so far.
- Added due-workout counts to client summaries so clients and trainers can see what the adherence percentage means.

## [0.7.14] - 2026-08-23

- Changed trainer session logging to record a completed in-person session immediately instead of starting an active stopwatch-style session.

## [0.7.13] - 2026-08-23

- Updated the trainer app header eyebrow and account chip subtitle.

## [0.7.12] - 2026-08-23

- Restored shared bottom padding across client and trainer app pages.

## [0.7.11] - 2026-08-23

- Changed the client account chip subtitle to "Client account."

## [0.7.10] - 2026-08-23

- Removed the demo client profile photo from the client header's initial loading state.

## [0.7.9] - 2026-08-23

- Changed the client header eyebrow from "Client experience" to "Welcome back."

## [0.7.8] - 2026-08-23

- Removed the supporting message below the app header greeting.

## [0.7.7] - 2026-08-23

- Updated the client app header to show a time-of-day greeting using the client's name.

## [0.7.6] - 2026-08-22

- Renamed the trainer navigation item from Communications to Messages.
- Added unread client-message badges to the trainer Messages navigation and inbox threads.
- Simplified trainer inbox thread rows to client identity and latest timestamp.
- Marked client-sent messages as read when the trainer opens that client thread.

## [0.7.5] - 2026-08-22

- Removed the trainer communications summary, metrics, and search panel from the messages page.

## [0.7.4] - 2026-08-22

- Added bottom breathing room to the trainer communications workspace so the message window does not touch the browser edge.

## [0.7.3] - 2026-08-22

- Changed the client Messages nav badge to show only unread trainer-sent messages.
- Marked trainer-sent messages as read when the client opens their Messages page.
- Matched trainer chat behavior with bottom-aligned messages, auto-scroll, and Enter-to-send.

## [0.7.2] - 2026-08-22

- Moved Messages to the third item in the client navigation.
- Added a client Messages navigation badge showing the number of trainer-sent messages.

## [0.7.1] - 2026-08-22

- Simplified the client messages page to show only the messaging thread and reply composer.
- Kept the client message page height stable by making the transcript area scroll internally.
- Aligned the desktop client message panel height with the bottom of the left navigation.
- Anchored client message bubbles to the bottom of the transcript and auto-scrolled to new messages.
- Added Enter-to-send behavior for the client message reply field.

## [0.7.0] - 2026-08-21

- Added PWA metadata and a service worker for installable app behavior.
- Added trainer Web Push subscription management and test notifications.
- Added scheduled trainer appointment reminder delivery with duplicate-send protection.
- Added Supabase schema support for push subscriptions and reminder delivery tracking.

## [0.6.0] - 2026-08-21

- Bumped the app to version `0.6.0`.
- Added release tracking rules for future Codex-assisted updates.
- Added a version check script to keep `package.json`, `package-lock.json`, and `CHANGELOG.md` aligned.
