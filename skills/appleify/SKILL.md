---
name: appleify
description: Design polish pass for web pages and UI. Finds and fixes alignment problems, above all inconsistent container widths between sections, and orphaned words. Use for /appleify, "appleify this", or when asked to clean up layout alignment.
---

A page looks polished when its edges line up. Run this pass over a page or component to find where they do not, and fix it. The two problems to hunt hardest are container widths that change for no reason and orphaned words.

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
5. Reword. Cutting or adding a word is often the cleanest fix, but ask before changing copy the person wrote, unless they said rewording is fine.

Never fix an orphan with a manual `<br>`. It breaks at every other screen width.

Check at more than one viewport width. A fix at 1440px can create an orphan at 1024px or on a phone. In a grid of cards, also check that the fix has not left one card a line taller than its neighbors.

## 3. Other alignment checks

Smaller issues that sit alongside the two above. Fix them in the same pass.

- **Shared edges.** Within a section, the heading, body and buttons start on the same left edge, or share the same center line. Do not mix centered headings with left-aligned content beneath them unless the whole page does so consistently.
- **Vertical rhythm.** Space above and below sections comes from a small set of values. Flag one-off section padding the same way as one-off widths.
- **Gaps.** Sibling grids use the same gap. Cards in a row are the same height, and their internal padding matches.
- **Repeated elements.** Icons, radii, borders and shadows on similar components match. A card in one section should not have a different radius from a card in the next.
- **Text alignment inside cards.** Similar cards pick one alignment. A row of left-aligned cards followed by a row of centered cards needs a reason.
- **Optical alignment.** Icons beside text are centered on the text's first line, not on the whole block. Numbered or bulleted lists align their text, not their markers.

## 4. Report

Keep it short:

- The container table: each section, the width before, the width after, and the reason for any section that stays an exception
- Orphans fixed, and how
- Other alignment fixes
- Anything left alone on purpose, and anything that needs the person's decision, such as copy changes

If you could not view the rendered page, say so. Findings read from code alone are less certain, and orphans in particular cannot be confirmed without rendering.
