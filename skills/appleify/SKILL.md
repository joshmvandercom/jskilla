---
name: appleify
description: Design polish pass for web pages and UI. Finds and fixes alignment problems, above all inconsistent container widths between sections, plus orphaned words, unbalanced cards, and broken or hand-drawn SVG icons. Use for /appleify, "appleify this", or when asked to clean up layout alignment.
---

A page looks polished when its edges line up. Run this pass over a page or component to find where they do not, and fix it. The two problems to hunt hardest are container widths that change for no reason and orphaned words. It also balances adjacent cards and checks every icon.

Unless the person asked only for a review, fix what you find and then report it.

## 1. Container widths

### The rule

A page has one main container width. Every section uses it unless there is a design reason not to. A different width is a deliberate decision to highlight something. A width that just happens to be different looks messy.

The common failure is drift: one section at 840px, the next at 720, then 450, then 640. Each section was built on its own and nobody compared the edges. Scroll the page and watch the left and right edges of the content. If they jump from section to section, that is the bug.

### How to audit

1. List every section from top to bottom with the width of its content. Read it from the code (`max-w-*`, `max-width`, container components, grid column spans) and, when a browser or screenshot is available, confirm it against the rendered page, because padding and nested wrappers change the real width.
2. Include wrappers nested inside sections. Two blocks in one section can each have their own width.
3. Write the list down as a table: section, width, reason for that width. A blank reason is a finding.

### Valid reasons for a narrower width

- **Contrast band.** The section already stands apart, for example a full-bleed band with its own background, and a narrower column inside it focuses attention on one sequence or message.
- **Reading measure.** Long-form text such as an article is easier to read at about 60 to 75 characters per line.
- **One focused action.** A closing call to action or a single form.

Not valid reasons: a grid with fewer items than the one above it, a section with less content, a component copied from another page, or "it looked empty".

### Rules for the exceptions

- **Use a scale, not one-off numbers.** Allow the main width plus at most two narrower widths, such as a narrow width and a reading width. Every exception uses one of them. If three sections are narrow, they are the same narrow.
- **One width per section.** Stacked blocks inside one section share their left and right edges. Two cards of different widths, one above the other, is always a finding.
- **A grid of cards fills the container.** With fewer cards, make the cards wider or change the column count. Do not shrink the grid.
- **Section headings follow the page, not the block.** Centered headings stay centered on the page. Left-aligned headings sit on the container's left edge.
- **Exceptions should be rare.** If more than about a third of the sections are exceptions, nothing is being highlighted. Pull most of them back to the main width.

### How to fix

- Define the widths once, as tokens, CSS variables or a single container component with named sizes, and replace the one-off values with them.
- Change the fewest sections needed. Move the outliers to the main width before touching anything that was right.
- After widening a block, check its contents. Text that now runs past about 75 characters per line needs a max-width on the text itself, not on the container.
- Check every breakpoint. Widths that agree on desktop often drift apart at tablet size.

## 2. Orphaned words

An orphan is a single word, or a very short fragment, alone on the last line of a heading or paragraph. For example, a paragraph whose last line is one short word, or a two-line heading whose second line is a single word.

Where to look, in order of how much it shows: headings, subheadings under section titles, card titles and card bodies, button labels, then body paragraphs.

Fixes, in order of preference:

1. `text-wrap: balance` on headings, subheadings and short centered text. It evens out the line lengths.
2. `text-wrap: pretty` on body paragraphs. It avoids a short last line.
3. Adjust the max-width of that text block, in `ch` units, so the line breaks earlier or later.
4. A non-breaking space between the last two words, for one stubborn line where the others did not work.
5. Reword. Cutting or adding a word is often the cleanest fix. Follow the copy-editing rules in section 3.

Never fix an orphan with a manual `<br>`. It breaks at every other screen width.

Check at more than one viewport width. A fix at 1440px can create an orphan at 1024px or on a phone. In a grid of cards, also check that the fix has not left one card a line taller than its neighbors.

## 3. Balanced cards

Adjacent cards are read as a set, so they should look like one. That covers a single row, a stacked column, and a grid of several rows: every card in the same grid belongs to one set. Compare the cards with each other, across rows as well as within them, not one at a time.

### Titles

Every title in a set takes the same number of lines. A set that mixes one-line and two-line titles is always a finding: the body copy starts at different heights and the grid looks ragged. All one line is best. All two lines is fine.

Fixes, in order of preference:

1. Shorten the long title, or reword the set so the titles are close in length.
2. Change the layout so every title fits: fewer columns, wider cards, or a slightly smaller title size applied to the whole set.
3. If the titles must differ, reserve the same title height in every card so the body copy still starts at the same height in every card.

Never force a title onto one line with `nowrap` and an ellipsis.

### Body copy

Body copy in a set should run to the same number of lines, or within one line at most. One card with five lines next to one with three is a finding, whether the shorter card is beside it or below it. Edit the copy toward the middle: trim the long ones and, where a card is thin, add something worth saying rather than padding.

### Balanced paragraphs

Lines within a block of text should be close to even in length, not one full line followed by two words.

- `text-wrap: balance` on card titles, card bodies, section subheadings and any short or centered paragraph.
- `text-wrap: pretty` on longer left-aligned body text, where balancing every line would look odd.
- Balancing changes where lines break, so recheck line counts across the set after applying it.

### Editing copy

Balancing usually means rewording, and that is expected for the site's own copy. Keep the meaning and the voice, make the smallest edit that works, and list every change in the report as before and after so it is easy to review or revert.

### Exception: other people's words

Do not edit testimonials, reviews, quotes, user-generated content, legal text or anything else attributed to someone. Balance those with layout only: equal-height cards, the attribution pinned to the bottom of each card, and, where lengths vary a lot, picking excerpts of similar length or clamping with a way to read the rest.

## 4. Icons and SVGs

### Prefer a known library, always

Icons come from an established, tested icon library such as Heroicons, Lucide, Phosphor or Tabler. Do not draw an icon from scratch, and do not write SVG path data from memory, even for an icon you believe you know. Hand-written and generated paths are the main source of broken icons.

- **Use what the project already has.** Check the dependencies and existing imports first. If a library is installed, use it.
- **One library, one style.** Do not mix libraries, and do not mix outline and solid icons in the same set. Size and stroke width match across adjacent icons.
- **Import, do not paste.** Use the library's package or component. If the project has no library, add one that suits its stack. Only copy raw SVG when a package cannot be used, and then copy it from the library's own source, unchanged.
- **No exact match.** Pick the closest library icon and note the substitution in the report. Do not draw a custom one to fill the gap.
- **Logos and illustrations are different.** A brand mark or illustration is not an icon. Use the official asset file. Never redraw or approximate a logo. If the asset is missing, say so and leave a clearly marked placeholder.

When you find a custom or generated SVG doing an icon's job, replace it with the matching library icon, even if it currently renders correctly.

### Finding broken or misrendered SVGs

Look at the rendered page whenever you can, zoomed in on each icon. Many SVG faults are obvious on screen and invisible in code review. Check every icon, not a sample.

On screen, a broken SVG looks like:

- A solid blob or filled silhouette where a line icon should be
- Nothing at all: an empty box, or an icon the same color as its background
- A shape cut off at an edge
- A squashed, stretched or off-center icon, or one visibly larger or smaller than its neighbors
- Lines much thicker or thinner than the icons beside it
- A shape that does not read as any recognizable object
- The wrong color, or a color that does not follow its text in hover, disabled or dark states

In code, the usual causes are:

- **Fill and stroke mixed up.** An outline icon missing `fill="none"`, or given a fill by a parent style. This is the usual cause of the blob.
- **Missing or wrong `viewBox`.** Without it the icon cannot scale. If it does not match the path coordinates, the icon is clipped or off-center.
- **Size attributes fighting CSS.** Hardcoded `width` and `height` that disagree with the `viewBox` ratio or with the styles applied.
- **Squeezed by layout.** An icon in a flex row with no fixed size and no shrink protection gets crushed when the text beside it is long.
- **Hardcoded colors.** A literal hex value where `currentColor` should be, so the icon ignores its context.
- **Wrong attribute names for the framework.** For example `stroke-width`, `fill-rule` or `class` inside JSX, where the camel-case forms are required. The attribute is dropped and the icon renders wrong.
- **Duplicate ids.** Two inline SVGs sharing a gradient, mask or clip-path id. The second one renders with the first one's definition, or not at all.
- **Broken references.** A `<use>` pointing at a sprite or id that does not exist, or an image path that returns nothing.
- **Damaged path data.** Truncated or malformed `d` attributes, often from generated or hand-edited SVG.
- **Scaled strokes.** A stroke icon resized without keeping its stroke width in step with its neighbors.

### How to fix

Replace before you repair. If a library has the icon, swap the broken SVG for the library version and do not debug the path. Repair in place only for assets that have no library equivalent, such as a logo, and then fix the cause from the list above without redrawing the artwork.

## 5. Other alignment checks

Smaller issues that sit alongside the two above. Fix them in the same pass.

- **Shared edges.** Within a section, the heading, body and buttons start on the same left edge, or share the same center line. Do not mix centered headings with left-aligned content beneath them unless the whole page does so consistently.
- **Vertical rhythm.** Space above and below sections comes from a small set of values. Flag one-off section padding the same way as one-off widths.
- **Gaps.** Sibling grids use the same gap. Adjacent cards are the same height, across the whole grid where the layout allows, and their internal padding matches.
- **Repeated elements.** Icons, radii, borders and shadows on similar components match. A card in one section should not have a different radius from a card in the next.
- **Text alignment inside cards.** Similar cards pick one alignment. A row of left-aligned cards followed by a row of centered cards needs a reason.
- **Optical alignment.** Icons beside text are centered on the text's first line, not on the whole block. Numbered or bulleted lists align their text, not their markers.

## 6. Report

Keep it short:

- The container table: each section, the width before, the width after, and the reason for any section that stays an exception
- Orphans fixed, and how
- Card sets balanced: which ones, and what changed
- Every copy edit, as before and after
- Icons: broken ones found and what replaced them, custom SVGs swapped for library icons, and any substitution where no exact match existed
- Other alignment fixes
- Anything left alone on purpose, and anything that needs the person's decision, such as a title that cannot be shortened without changing its meaning

If you could not view the rendered page, say so. Findings read from code alone are less certain. Orphans, line counts and misrendered icons in particular cannot be confirmed without rendering.
