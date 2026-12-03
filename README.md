# Hero amounts — implementation prompt

Copy everything in the block below and paste it into the implementing agent.

```text
Implement "hero amounts" in our banking app (iOS, Android, web). The app has Greek (el-CY) and English (en-CY) localisations.

Goal: in a hero amount, show the main digits large and the cents and currency smaller, so the eye reads the important part first.

What a hero amount is: the single focal figure on a screen, such as the account balance on Home or Account details, or the amount on a transfer or payment confirmation. Everything else stays at one size: lists, tables, receipts, statements, input fields and notifications.

Rules
1. Split the amount into two parts:
   - Primary: the sign (a real minus, U+2212), the integer digits, the thousands separators and the decimal separator. The separator stays full size, so "1.234," is large in Greek and "1,234." is large in English.
   - Secondary: the fraction digits, the currency symbol and the space next to it, at 62% of the primary size.
2. The secondary part has the same colour, weight and baseline as the primary part. Don't raise it, make it superscript, or make it grey or pale.
3. Split only when the absolute value is 10 € or more. Below 10 €, show the whole amount at one size (for example 9,99 € and 0,08 €).
4. Font: Inter for both parts, with monospaced (tabular) digits always on, so every digit has the same width. Amounts then don't jitter when they update or animate, and they line up when stacked. Use Inter's tnum feature, not a monospace font: the separators and € keep their normal widths. Apply it to both the primary and the secondary runs:
   - iOS: `UIFontDescriptor` feature `kNumberSpacingType` / `kMonospacedNumbersSelector` (in SwiftUI, `.monospacedDigit()`). Make sure it survives the attributed-string styling.
   - Android: `fontFeatureSettings = "tnum"` on the TextView, or a `FontFeatureSpan` on each span.
   - Web: `font-variant-numeric: tabular-nums` (or `font-feature-settings: "tnum" 1`).
5. Don't build the string by hand. Take the parts from the platform formatter, so separators and currency position follow the locale:
   - iOS: `value.formatted(.currency(code: "EUR").attributed)`; style runs by their `NumberFormatAttributes`.
   - Android: ICU `NumberFormatter` with `FormattedNumber` field positions; style with `SpannableString`.
   - Web: `Intl.NumberFormat(locale, {style: "currency", currency: "EUR"}).formatToParts()`.
6. Put this in one shared component or formatter (for example `HeroAmount`). Screens must not split amounts themselves.
7. Accessibility: screen readers read it as one amount. On iOS, set the element's `accessibilityLabel` to the full formatted amount. On Android, use one `contentDescription`. On the web, use `aria-label` on the wrapper and hide the inner spans. Scale with Dynamic Type and font scale, keeping the 62% ratio.

Definition of done
- Snapshot tests in el and en for:
  - 1.234,56 € (split)
  - 10,00 € (split)
  - 9,99 € (not split)
  - −2.500,00 € (minus is primary)
  - 1.234.567,89 €
  - the largest accessibility text size
- A width test for monospaced digits: 1.111,11 € and 8.888,88 € render at exactly the same width, in both the primary and the secondary size.
- A unit test that the parts come from the formatter, with no string slicing.
- VoiceOver and TalkBack read the amount once, whole.
- Each hero amount screen is listed in the PR, with before and after screenshots.
```
