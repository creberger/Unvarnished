# Mac App Store listing

For the Mac version of Unvarnished. macOS 1.0 (3) was submitted to App Review on 27 December 2026 with this text and these screenshots, as a universal purchase with the iPhone app. Character limits are Apple's.

## Where it goes

Add macOS to the existing Unvarnished app (App Store ID 6830041489), not a new app. The Mac build has the same bundle ID, `net.reberger.unvarnished`, so it becomes a universal purchase: one price, and anyone who bought the iPhone app gets the Mac app free. To charge for the Mac app separately, it would need its own bundle ID and app record; decide that before adding the platform.

**Shared with iPhone, already set:** name, subtitle, categories, age rating, price, app privacy (Data Not Collected), privacy policy URL.

**Separate for the Mac:** everything below.

## Promotional text (170)

A hundred masterpieces, hung large on your Mac. Zoom into five details, pick the one true statement out of three, and learn something new every time you look closer.

## Description (4000)

Look closer at the world's great paintings.

Unvarnished is an art quiz for curious people. Each painting hangs large on one side of the window, with the questions beside it. It zooms into five details, from a pearl earring to a name hidden on a knife handle. For each detail you get three statements. Only one is true.

Pick wrong and that statement greys out, so you keep looking until you find the truth. Every answer explains why it's true or false, so even a wrong guess teaches you something. The questions get harder as you go: the first are warm-ups, the last are near misses that differ by a single name, date or number.

Find the true statement on your first pick for all five details and the painting is acquired for Your Collection, along with what you learned about it. Missed one? Play it again as often as you like.

- 100 paintings, from Duccio and Van Eyck to Monet, Van Gogh, Klimt, Kandinsky and Mondrian
- Eight categories: Renaissance, Golden Age & Baroque, Rococo & Revolution, Romantics & Realists, Impressionism, After Impressionism, Modern, and Asia & Antiquity
- Hokusai's Great Wave, a Tang dynasty horse, a Roman-Egyptian mummy portrait and more beyond Europe
- Work by Artemisia Gentileschi, Judith Leyster, Clara Peeters, Rachel Ruysch, Berthe Morisot, Mary Cassatt, Rosa Bonheur and Hilma af Klint
- A short story of each painting once you finish it
- Play with the mouse or the keyboard: A, B or C to choose, Return to go on
- No accounts, no ads, no tracking, and no internet connection needed. Everything stays on your Mac.

Every image is a public-domain reproduction from the Metropolitan Museum of Art, the Cleveland Museum of Art and Wikimedia Commons.

## Keywords (100)

art,quiz,painting,museum,trivia,history,masterpiece,gallery,vermeer,monet,van gogh,artist,learn

## Other fields

- **Version:** 1.0 (build 3)
- **Support URL:** https://www.44consulting.net/unvarnished/support/
- **Copyright:** the same as the iPhone version

## Notes for App Review (4000)

This is the native Mac version of Unvarnished, which is already on the App Store for iPhone. It has the same paintings and questions, with a layout made for the Mac: the painting is shown beside the questions, and the game can be played from the keyboard (A, B or C to choose, Return to go on).

No account or sign-in is needed. To try it, click any category on the home screen. When you find the true statement, the next detail starts after five seconds, or press Return.

The app works offline. Its only link, Help > Unvarnished Support, opens our support page in the browser. Progress is stored only on the Mac.

All paintings are in the public domain. The questions, answers and painting histories were written for this app.

## Screenshots

`screenshots/mac_2560x1600/` holds six PNGs at 2560 × 1600, one of the sizes Apple accepts for the Mac, at 72 dpi without transparency. Each is the real app window on a plain backdrop; the progress and collections shown are sample data. Upload them in order:

1. The categories
2. A painting, ready to play (Judith Leyster)
3. A zoomed detail (the fiddler on Leyster's easel)
4. The answers revealed, with the countdown to the next detail
5. The score screen, with the painting acquired
6. Your Collection

An app preview video is optional. The iPhone one can't be reused, because Mac previews must be 1920 × 1080.

# Mac submission checklist

## Done

- [x] Native Mac app, macOS 14 or later, Apple silicon and Intel
- [x] App Sandbox on, with no extra permissions
- [x] Mac icon in every size, and the privacy manifest included
- [x] Release archive builds (signed for development; the App Store signing happens on export)
- [x] Listing text and screenshots
- [x] Support and privacy pages cover the Mac
- [x] Dark mode, smallest window and full screen checked
- [x] macOS added to the app, build uploaded, submitted for review

Not tested: an Intel Mac, or macOS 14.
