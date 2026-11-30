-- Poetic Karma launch seed content: 7 blogs + 8 stories (each story gets its full text as one chapter)
-- Safe to re-run: it first removes any earlier copies of these exact slugs.
delete from public.chapters where story_id in (select id from public.stories where slug in ('the-night-shift-at-hollow-creek','what-the-walls-remember','the-man-who-called-from-thursday','the-goat-accords','the-third-telling','the-case-of-the-missing-mother','the-designated-human','mended'));
delete from public.stories where slug in ('the-night-shift-at-hollow-creek','what-the-walls-remember','the-man-who-called-from-thursday','the-goat-accords','the-third-telling','the-case-of-the-missing-mother','the-designated-human','mended');
delete from public.blogs where slug in ('the-pocket-power-bank-that-actually-stays-on-your-phone','smart-home-without-the-headache-3-starter-gadgets-people-act','a-roman-glass-cup-in-a-mongolian-tomb-the-grave-that-rewrite','meet-the-hell-chicken-the-first-dinosaur-known-to-specialize','an-ice-age-survival-kit-written-in-dna-what-japan-s-ancient-','a-carbon-planet-orbiting-a-dead-star-webb-found-a-world-that','ghost-pages-scientists-just-read-42-pages-of-an-ancient-bibl');

insert into public.blogs (title, slug, excerpt, content, status) values ('The Pocket Power Bank That Actually Stays On Your Phone','the-pocket-power-bank-that-actually-stays-on-your-phone','The cable problem nobody misses For years, carrying a power bank meant carrying a cable too — one more thing to tangle in your bag, fray at the ends, or forget at home. Magnetic…','Disclosure: This post contains an Amazon affiliate link. As an Amazon Associate, Poetic Karma earns from qualifying purchases — at no extra cost to you. #ad

The cable problem nobody misses

For years, carrying a power bank meant carrying a cable too — one more thing to tangle in your bag, fray at the ends, or forget at home. Magnetic snap-on batteries changed that. You slap one onto the back of your phone, it clicks into place, and charging just starts. No plugs, no dangling cord, no digging through a pocket. That simplicity is exactly why magnetic power banks have become one of the fastest-growing phone accessories: they turn "I should charge my phone" into a two-second habit instead of a small project.

The design that keeps coming up in best-of lists and recommendation threads is the Anker 621 MagGo magnetic battery (https://www.amazon.com/s?k=Anker+621+MagGo+magnetic+battery&tag=poetickarma0e-20) — a slim pack built around the same idea: strong snap, pocketable size, nothing extra to carry.

Why magnetic charging is trending

Three things pushed these from novelty to everyday carry:

- Phones got magnetic ecosystems. Snap-on accessories — wallets, mounts, chargers — all ride the same alignment system, so a battery that clicks on feels native, not bolted on.
- Battery anxiety is real. Navigation, video, and hotspotting drain modern phones well before the day ends. A top-up you barely notice carrying gets used; a brick with a cable stays home.
- The form factor finally shrank. A roughly 5,000mAh pack can now be slim enough to forget it''s attached, which is the entire point.

What to look for before you buy

Capacity around 5,000mAh. That''s the sweet spot for a snap-on pack: enough for roughly one full phone charge (wireless charging loses some energy along the way, so don''t expect the full number on paper to reach your battery), without turning your phone into a brick.

Snap strength. This is the make-or-break spec category. A weak magnet means the pack slides off in your pocket or shifts out of alignment and quietly stops charging. Look for packs known for a firm, centered hold that stays put while you use the phone.

Pass-through charging. Better packs let you charge the battery and the phone at the same time from one cable overnight, so you wake up with both full. If a pack can''t do this, you''re managing two separate charging chores.

Heat. Wireless charging generates more heat than a cable, and heat is hard on batteries over time. A well-designed pack manages warmth reasonably; if any magnetic pack gets uncomfortably hot, that''s a reason to return it, whatever the brand.

The honest trade-offs

Magnetic charging is slower than plugging in — noticeably. If you need a fast charge before running out the door, a cable still wins. These packs are also phone-case sensitive: a thick or non-magnetic case weakens the snap and the charge, so case choice matters more than the product pages like to admit. And a 5,000mAh pack is a top-up tool, not a weekend-off-grid solution.

Who it''s for

Snap-on batteries suit commuters, travelers, delivery and rideshare drivers, event-goers — anyone whose phone works hard away from an outlet and who will actually carry something this small. If you mostly charge at a desk, save your money; a cable does the job. But if your battery regularly hits red by mid-afternoon, this is the rare accessory that solves the problem by being too easy to ignore.','published');
insert into public.blogs (title, slug, excerpt, content, status) values ('Smart Home Without the Headache: 3 Starter Gadgets People Actually Keep Using','smart-home-without-the-headache-3-starter-gadgets-people-act','Start small, start useful Most smart home setups fail the same way: someone buys a pile of gadgets, spends a weekend fighting setup screens, and three months later only the smart…','Disclosure: This post contains an Amazon affiliate link. As an Amazon Associate, Poetic Karma earns from qualifying purchases — at no extra cost to you. #ad

Start small, start useful

Most smart home setups fail the same way: someone buys a pile of gadgets, spends a weekend fighting setup screens, and three months later only the smart speaker gets used. The gadgets that survive share a pattern — they''re cheap, they need no hub, and each one removes a single daily annoyance. These three categories keep topping trending lists because they pass that test, and each one can be running in under fifteen minutes.

1. A smart plug: the lamp that turns itself off

The smart plug is the least glamorous gadget on this list and the one people re-order for other rooms. Plug it into an outlet, plug a lamp or fan into it, and you get app control, voice control, and schedules for a device that had none. The classic use is the lamp you always forget to switch off, now set to go dark at midnight on its own. TP-Link''s Tapo smart plugs (https://www.amazon.com/s?k=TP-Link+Tapo+smart+plug&tag=poetickarma0e-20) are the budget pick that keeps showing up in recommendations — small enough not to block the second outlet, which is a real and underrated detail.

The honest downside: a smart plug only controls power. It can''t dim a bulb, change a color, or make a "dumb" device smarter than on and off — and if your Wi-Fi drops, schedules stored in the cloud can hiccup until it reconnects.

2. Light bars: atmosphere without the electrician

Bias lighting and light bars turned into a trend because they fix a real annoyance — a harsh, bare room or a TV screen glaring out of a dark wall — with nothing but a strip of light and an app. Govee''s RGBIC light bars (https://www.amazon.com/s?k=Govee+RGBIC+light+bars&tag=poetickarma0e-20) sit behind a monitor or TV or along a shelf, and the RGBIC part matters: different segments of the bar can show different colors at once, which looks far richer than a single-color glow. Scenes, music-sync modes, and timers all live in the app, no hub required.

The honest downside: app-controlled lights live and die by the app. When you just want light, now, flipping through scenes on your phone is slower than a wall switch — most people end up leaving one favorite setting on and rarely touching the rest.

3. A budget indoor camera: eyes on the one room that matters

Indoor cameras stopped being a "security system" purchase and became a peace-of-mind one: checking on a pet, a sleeping baby, an elderly parent, or the front door from the inside. The Ring Indoor Cam (https://www.amazon.com/s?k=Ring+Indoor+Cam&tag=poetickarma0e-20) is the budget entry that keeps selling because it''s small, plugs in (no battery to recharge), and covers the basics — live view, motion alerts, two-way talk.

The honest downside: the camera itself is cheap, but the extras live behind a subscription. Without Ring''s paid plan, you lose recorded video history, so budget for the plan or accept live-view-only. It''s also a camera in your home, so place it thoughtfully — a hallway or entry point, not a private room.

The thread running through all three

Notice what none of these need: no hub, no wiring, no subscription to function at all, and no single-brand ecosystem lock-in to start. Each one costs about as much as a takeout dinner, solves exactly one annoyance, and earns its place in the first week. That''s the whole secret to a smart home people actually keep using — grow it one solved annoyance at a time.','published');
insert into public.blogs (title, slug, excerpt, content, status) values ('A Roman Glass Cup in a Mongolian Tomb: The Grave That Rewrites the Map of the Ancient World','a-roman-glass-cup-in-a-mongolian-tomb-the-grave-that-rewrite','Two thousand years ago, someone very important died on the Mongolian steppe — and was buried with a drinking cup that may have been made in the Roman Empire. That single object is…','Two thousand years ago, someone very important died on the Mongolian steppe — and was buried with a drinking cup that may have been made in the Roman Empire.

That single object is why archaeologists are so excited about Tomb 160, a burial recently excavated at Duurlig Nars in northeastern Mongolia. After a four-year excavation, a team from the National Museum of Korea, the Institute of Archaeology at the Mongolian Academy of Sciences, and the National Museum of Mongolia has completed work on what is now the largest tomb of its kind ever found in the country. And its contents suggest that the nomadic empire that built it was connected to the wider world in ways historians are only beginning to appreciate.

A giant tomb with a surprisingly small heart

The tomb belonged to the world of the Xiongnu, a confederation of nomadic peoples who dominated Central Asia for roughly three centuries, from the third century B.C.E. to the second century C.E. — all without building cities, a central bureaucracy, or even a writing system.

Tomb 160 measures nearly 240 feet in length, roughly four-fifths the height of the Statue of Liberty. Yet its burial chamber is oddly small and shallow for such a monumental exterior. The excavation team suggests that downsizing may reflect social changes in the late first and second centuries C.E., when the tomb was built — an empire in transition, still raising enormous monuments but filling them differently.

What the chamber lacked in size, it made up for in objects: 413 artifacts in total.

Treasures from three worlds

The grave goods read like a map of ancient Eurasia. Alongside the glass cup attributed to Roman manufacture, archaeologists recovered a gourd-shaped silver pendant that once decorated a horse''s harness, a lacquered chariot, and 15 jade pieces modeled after the funerary goods of Han dynasty China. Other items point to the Lelang Commandery, a Han administrative outpost based in what is now Korea.

In a statement, the National Museum of Korea put it plainly: the excavation "clearly shows that the Xiongnu of 2,000 years ago were linked to a broad exchange network reaching from Rome to the Korean Peninsula."

That is a remarkable claim for a people often portrayed as existing at the edge of the civilized world, raiding it from outside. The tomb suggests something more interesting — a steppe power plugged into trade and diplomatic networks that spanned a continent, acquiring luxury goods from empires thousands of miles apart.

Why one tomb matters

Duurlig Nars is not a single grave but a burial ground of some 300 tombs, and UNESCO added the complex to its World Heritage List this year. Tomb 160, as the largest and richest yet excavated there, becomes a reference point: a fixed, well-documented assemblage against which other Xiongnu finds can be compared.

It also raises productive questions. How exactly did a Roman glass vessel travel to the Mongolian steppe — through trade, tribute, gift exchange between elites, or some chain of all three? The honest answer is that nobody knows yet, and the tomb alone can''t tell us. What it can do is prove the connection existed, and give researchers a datable context for studying it.

What happens next

With the excavation complete, the work shifts to the laboratory and the museum: conserving 413 objects, analyzing materials to pin down where they were made, and comparing Tomb 160 with the hundreds of other burials at Duurlig Nars. Each answer will sharpen the picture of how the ancient world''s far-flung powers were connected — and how much of that connection ran through the hands of nomads history nearly forgot.','published');
insert into public.blogs (title, slug, excerpt, content, status) values ('Meet the Hell Chicken: The First Dinosaur Known to Specialize in Eating Fruit','meet-the-hell-chicken-the-first-dinosaur-known-to-specialize','In the last age of the dinosaurs, in the shadow of Tyrannosaurus rex, lived a small, beaked, bird-like dinosaur with a very modern habit: it was built to eat fruit. The new…','In the last age of the dinosaurs, in the shadow of Tyrannosaurus rex, lived a small, beaked, bird-like dinosaur with a very modern habit: it was built to eat fruit.

The new species, Infernogallus jamesi, was described in October 2026 by paleontologists from Stony Brook University, the Royal Ontario Museum (ROM), and the North Dakota Geological Survey. Its name means "hell chicken" — a nod to the Hell Creek Formation, the famous fossil beds spanning Montana, North Dakota, South Dakota, and Wyoming, where its remains were found. The research, published in Nature Communications, identifies it as the first known dinosaur specifically adapted to a fruit-based diet.

A skull that gives the game away

Infernogallus was an oviraptorosaur, a group of small, bipedal, feathered theropods. It shared its world with the Hell Creek headliners, T. rex and Triceratops, which makes its quiet specialization all the more striking. What makes this specimen special is its preservation: a nearly complete, articulated skull together with a partial skeleton — a rarity for small dinosaurs, whose delicate bones usually scatter or crush before fossilizing. The specimen is now on display at the Royal Ontario Museum in Toronto.

Using CT scans to reconstruct the skull in three dimensions, the team led by Dr. Gregory Funston of Stony Brook University examined the bones of the palate — the roof of the mouth. In Infernogallus, those bones arch downward into the mouth, which changes the geometry of the jaw muscles: instead of pulling mostly up and down, key chewing muscles ran front to back, a setup suited to mashing soft food.

Here''s the striking part. According to the researchers, that muscle arrangement is otherwise seen today in fruit-eating parrots. Two very different animals, separated by tens of millions of years, converged on the same engineering solution for the same dietary problem.

Why a fruit-eating dinosaur matters

It''s tempting to file this under "cute dinosaur trivia," but the team argues the discovery has bigger implications. Today, birds, reptiles, and small mammals play an outsized ecological role as seed dispersers: they eat fruit, travel, and deposit the seeds elsewhere, effectively planting the next generation of flowering plants.

If dinosaurs were doing the same job in the Late Cretaceous — which Infernogallus now suggests at least some of them were — then dinosaurs may have had an unrecognized hand in the evolution and spread of flowering plants themselves. The plants and their dispersers shape each other over time; finding a dedicated fruit-eater among the dinosaurs adds a major player to that story.

As Dr. David Evans, Chief Curator of Natural History at ROM and senior author of the paper, put it, complete remains of small dinosaurs like this are very rare, and the strange skull "reveals surprising insights into dinosaur evolution and feeding specialization."

What happens next

One species is a beginning, not a conclusion. The natural next step is to look again at other oviraptorosaur skulls — including specimens already sitting in museum collections — and ask whether the same palatal adaptations have been overlooked elsewhere. If fruit-eating turns out to be widespread in this group, the Hell Creek ecosystem, usually imagined through its giant predators and horned herbivores, gains a quieter, sweeter dimension: small feathered dinosaurs in the trees'' understory, eating fruit and planting forests as they went.','published');
insert into public.blogs (title, slug, excerpt, content, status) values ('An Ice Age Survival Kit, Written in DNA: What Japan''s Ancient Jomon People Teach Us About Staying Warm','an-ice-age-survival-kit-written-in-dna-what-japan-s-ancient-','How do you survive an Ice Age without fire-hardened technology, agriculture, or cities? One answer, it turns out, is to carry the solution in your genes. A study published in…','How do you survive an Ice Age without fire-hardened technology, agriculture, or cities? One answer, it turns out, is to carry the solution in your genes.

A study published in Science Advances in 2026 by researchers Yusuke Watanabe and Hiroki Oota of the University of Tokyo examined DNA from 42 ancient individuals of the Jomon people, who lived across the Japanese archipelago for thousands of years — roughly 16,000 to 3,000 years ago, long before farming arrived. The genomes reveal both where the Jomon came from and how their bodies adapted to a cold, demanding world.

An ancient lineage, cut off by the sea

The team''s analysis shows the Jomon lineage separated from mainland East Eurasian populations between about 27,000 and 19,000 years ago. Then the climate changed the map: as the Ice Age ended and sea levels rose, the land bridges connecting the archipelago to the continent sank beneath the waves, isolating the Jomon''s ancestors and setting their genetics on a distinct course.

The study also found evidence that northern Siberian populations contributed to the Jomon gene pool — a result that helps settle long-running debates about how East Asia was first peopled. The DNA came largely from the petrous bone, the dense inner-ear bone that preserves ancient genetic material exceptionally well, and the study sequenced 25 Jomon individuals for the first time, substantially expanding a dataset that had previously been too small to answer these questions.

Three genes for the cold

The most vivid findings concern fat. The researchers identified three genes — UCP1, FTO, and APOA5 — that appeared at unusually high frequencies in the Jomon. All three are involved in how the body stores and uses fat, and the variants may have helped brown fat convert stored energy directly into heat, warming the body without shivering.

The numbers are striking. Nearly three in four Jomon individuals carried the FTO variant associated with heat production, compared with roughly one in five people in present-day Central Asia and Siberia. The APOA5 variant appeared in 89 percent of the Jomon sampled, versus 29 percent of modern East Asians.

There''s a modern echo here, too: the same FTO variant linked to heat production in the Jomon is strongly associated with higher BMI in people living today. An adaptation that was an asset in a cold, food-scarce world may behave very differently in a warm, food-abundant one — a pattern researchers see again and again in human evolution.

Why it matters

The Jomon are one of the longest-lived hunter-gatherer cultures known anywhere, persisting for well over ten thousand years. Understanding how they were built for their environment helps explain that endurance — and because Jomon ancestry persists in people living in Japan today, it also illuminates the deep roots of modern populations.

More broadly, the study is a case study in how quickly ancient DNA is rewriting prehistory. A few dozen skeletons, sampled from a single dense bone, can resolve questions about migration and adaptation that archaeology alone debated for generations.

What happens next

Each new genome sharpens the picture. With 42 individuals now sequenced, researchers can trace how Jomon populations across the archipelago related to one another over time — and compare their cold-adaptation toolkit with those of other northern peoples, to see which solutions evolution found once, and which it found again and again.','published');
insert into public.blogs (title, slug, excerpt, content, status) values ('A Carbon Planet Orbiting a Dead Star: Webb Found a World That Defies Explanation','a-carbon-planet-orbiting-a-dead-star-webb-found-a-world-that','Every planet whose atmosphere scientists had ever examined contained some familiar chemistry — water, methane, carbon dioxide. Then the James Webb Space Telescope looked at PSR…','Every planet whose atmosphere scientists had ever examined contained some familiar chemistry — water, methane, carbon dioxide. Then the James Webb Space Telescope looked at PSR J2322-2650b, and found molecular carbon instead.

The finding, announced in December 2025 and published in The Astrophysical Journal Letters, describes what the research team calls a completely new type of planet atmosphere — one that challenges current ideas about how planets form. NASA''s own release described it as "an absolute surprise."

A planet in the most violent neighborhood imaginable

PSR J2322-2650b is a Jupiter-mass planet orbiting not a normal star, but a pulsar: the rapidly spinning corpse of a massive star, packed to roughly the mass of the Sun but only the size of a city. Pulsars normally pair with stellar companions; a true planet in this role is rare.

The orbit is extreme. The planet circles just one million miles from the pulsar — so close that the pulsar''s gravity stretches it into a lemon shape. For scale, Earth sits about 93 million miles from the Sun. Astronomers already knew a planet-mass object was there; what Webb added was the first real look at what its air is made of. The pulsar blasts its surroundings with gamma rays and high-energy particles, which makes the system''s next feature a strange kind of luck: those emissions are invisible to Webb''s infrared instruments, so the telescope can study the planet''s light without being blinded by its star.

As principal investigator Michael Zhang of the University of Chicago explained, "This is a new type of planet atmosphere that nobody has ever seen before. Instead of finding the normal molecules we expect to see on an exoplanet — like water, methane, and carbon dioxide — we saw molecular carbon, specifically C3 and C2."

An atmosphere of helium and soot

The atmosphere Webb measured is dominated by helium and carbon — an exotic composition unlike any seen before. In most planetary atmospheres, carbon binds with oxygen or hydrogen to form familiar molecules. Here, carbon appears in its raw molecular forms, C2 and C3, which raises an immediate problem: how did this planet form, and where did the oxygen go?

That question is why the discovery matters beyond its novelty. Planet formation theories are built on the chemistry of the disks of gas and dust around young stars. A helium-and-carbon world orbiting a dead star fits none of the standard recipes. It may be the stripped remnant of something larger, the product of an unusual disk, or something theorists haven''t yet imagined. The study''s authors are candid that its composition "defies explanation" with current models — and findings like that are exactly how models improve.

What happens next

This is, by the researchers'' own account, a measurement only Webb could make — impossible from the ground. The obvious follow-ups are more observations: pinning down the atmosphere''s composition more precisely, and searching for similar pulsar planets to learn whether PSR J2322-2650b is a freak or the first known member of a class. Either answer is interesting. If it''s unique, its formation story is a puzzle worth solving. If it''s not, astronomers have been missing an entire category of worlds — hiding, of all places, in orbit around dead stars.','published');
insert into public.blogs (title, slug, excerpt, content, status) values ('Ghost Pages: Scientists Just Read 42 Pages of an Ancient Bible Manuscript That No Longer Exist','ghost-pages-scientists-just-read-42-pages-of-an-ancient-bibl','The pages were destroyed centuries ago. The words, it turns out, were hiding on the pages that survived. In April 2026, a team led by Professor Garrick Allen at the University of…','The pages were destroyed centuries ago. The words, it turns out, were hiding on the pages that survived.

In April 2026, a team led by Professor Garrick Allen at the University of Glasgow announced the recovery of 42 missing pages from Codex H — a sixth-century Greek manuscript of the letters of Saint Paul, and one of the most significant early New Testament manuscripts known. The recovered text doesn''t exist anywhere on Earth as physical pages. It was reconstructed from ghostly mirror-images the lost pages left behind on their neighbors.

A manuscript taken apart

Codex H, also known as Codex Coislinianus (GA 015), was copied in the sixth century, likely in the land of Israel, and eventually kept at the Great Lavra Monastery on Mount Athos in Greece. In the 13th century it was taken apart, and its leaves scattered. Today, fragments of it sit in libraries across Italy, Greece, Russia, Ukraine, and France. Only 42 folios — 84 pages — survive, plus one illegible fragment.

At some point in its life, the manuscript was re-inked: a later hand traced over the fading letters to make them legible again. That act of preservation accidentally created an archive. The chemicals in the fresh ink pressed "offset" impressions onto the facing pages — faint, reversed copies of the text, sometimes bleeding several pages deep. When leaves were later lost, their ghosts remained, imprinted on the pages that had once faced them.

Reading what isn''t there

Allen''s team, working with the Early Manuscripts Electronic Library, used multispectral imaging — photographing the parchment under many different wavelengths of light — combined with principal component analysis to separate the faint ink traces from the parchment and from the page''s own text. Page by page, they pulled the mirror-images into legibility.

The results are remarkable. Nineteenth-century scholars had managed to read parts of about 20 ghost pages; the new work drastically improved those transcriptions and read 22 more that had been completely illegible. In effect, the researchers extracted roughly 50 percent more of the manuscript from the same physical remains. Radiocarbon dating performed by specialists in Paris confirmed the parchment''s sixth-century origin.

Why scholars care about a book of Paul''s letters

The recovered material covers already-known sections of Paul''s letters — this is not a lost gospel. Its value lies in what it shows about how the text was handled. Codex H preserves the oldest known chapter lists for Paul''s letters, part of an ancient organizational system called the Euthalian Apparatus, whose divisions differ considerably from the chapter-and-verse system used today. It also preserves around 100 annotations and corrections by later readers, plus marginalia including a small Byzantine poem — a record of centuries of readers comparing copies, correcting readings, and arguing, in ink, about what the text should say.

As Allen describes it, Codex H captures "the early stages of the crystallisation of the widespread medieval Greek text" — a snapshot of the New Testament still being standardized. The project, three years in the making and funded by the Arts and Humanities Research Council and the Templeton Religion Trust, has released a free digital edition online, with a print edition forthcoming.

What happens next

The method is the real headline. If ghost text can be recovered this reliably, every re-inked, damaged, or fragmentary manuscript in the world''s libraries becomes a candidate for a second look. Pages lost eight centuries ago just spoke again. There are many more whispers where those came from.','published');

with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('The Night Shift at Hollow Creek','the-night-shift-at-hollow-creek','The Hollow Creek water treatment plant runs itself most nights. That was how Dale, the day supervisor, sold me the job. "Machines do the work," he said. "You do the watching. Walk the rounds every…','Horror — Mature 18+','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'The Hollow Creek water treatment plant runs itself most nights. That was how Dale, the day supervisor, sold me the job. "Machines do the work," he said. "You do the watching. Walk the rounds every two hours, log the gauges, call me if anything reads red. Nobody calls."

He was right for eleven nights.

The plant sits at the bottom of a hollow where the creek bends, a low concrete building, three clarifier tanks like giant open bowls, and a chain-link fence that keeps out nothing but the idea of people. The nearest house is a mile up the ridge. At night the only sounds are the pumps, the water moving through the channels, and the frogs down at the creek, a noise so constant it stops being noise.

I noticed it on the twelfth night because it stopped.

Not gradually. All at once, the way a room goes quiet when somebody walks in. Two in the morning, mid-rounds, clipboard in my hand, and the frogs were simply gone. The pumps kept churning. The water kept moving. But the hollow had a held-breath quality I''d never felt out there before.

Then I heard the gate.

The chain-link gate at the top of the gravel drive has a chain and a padlock, and it makes a particular sound when it swings — a rattle that runs the whole fence line. I heard it rattle. I stood still on the catwalk over the second clarifier and listened, and I heard it again, softer, settling.

I did what you''re supposed to do. I called out. "Hey! This is a secure facility!" My voice sounded thin and stupid in the open air. Nothing answered. I took the flashlight off my belt and walked the fence line, all four sides, and found the gate chained and locked, exactly as I''d left it. The gravel inside the fence was unmarked except for my own boot prints from the eleven o''clock round.

I logged it. 02:14 — possible trespasser, none found. I wrote "possible" because I wanted the log to be less sure than I was.

At four the frogs were back, and I almost laughed at myself. Sound carries strange in a hollow; the valley is a bowl and everything rolls down into it. I finished the shift at six, handed Dale the log, and didn''t mention it.

The thirteenth night, the frogs stopped at two again.

This time I was in the control room, and I watched it happen on the clock: 02:11, the frog noise cut off like a switched radio. I went out onto the catwalk and heard the gate rattle — and this time I heard the second sound, the one underneath it. Footsteps on gravel. Slow. Deliberate. Coming down the drive on the other side of the fence, unhurried.

I didn''t call out. I want to be honest about that. Every instinct I had said calling out was for the world where this was a lost hunter or a drunk teenager, and I no longer believed I was in that world. I killed the flashlight and stood in the dark between the tanks and listened to the footsteps reach the gate and stop.

The chain moved. I could hear it link by link, careful, almost gentle — somebody running it through their hands the way you test a lock in a hardware store. Then a long silence. Then the footsteps again, going back up the drive, unhurried, until the dark took them.

The frogs started up all at once, like a held breath let out.

I walked the fence at four with the flashlight and the gate was locked. But the gravel on the drive outside was marked — a line of prints coming down and going back up, long and narrow, spaced too far apart for a walking man. I stood there measuring the stride against my own legs until I made myself stop.

I called Dale from the control room and kept it flat. "Somebody''s been at the gate two nights running, around two. Prints on the drive. You want me to call the county?"

Dale was quiet a moment. Then he said, "You hear the frogs stop first?"

I didn''t answer, which was an answer.

"Don''t call the county," he said. "There''s nothing they can do that we haven''t tried. Just — stay inside on the two o''clock round. Do the gauges from the windows. It doesn''t come past the fence."

"Dale. What doesn''t come past the fence?"

Another quiet. "We''ve had that shift filled eleven times in nine years," he said. "You''re the first one who''s asked me straight. So I''ll tell you straight: I don''t know what it is. It walks the ridge road and it comes down to look at the plant. Started the summer we dug the third clarifier and hit the old creek bed. There were bones down there. County said animal. The county says a lot of things."

"Why does it come at two?"

"Shift change at the old plant, before this one. Two a.m. was when the night man walked the line." He coughed. "It keeps the rounds, son. That''s all I know. It keeps the rounds, and it checks the gate, and it has never once come past the fence. The men who stayed inside did fine."

"And the men who didn''t?"

"Resigned," Dale said, and hung up before I could decide if that was a joke.

I worked the fourteenth night. I told myself it was the pay, the quiet, the insurance card coming in January. The truth is simpler and worse: I wanted to see it. Curiosity is the whole reason the human race opens doors in stories, and I am not better than the human race.

At 02:11 the frogs stopped.

I was on the catwalk, outside, in the open, against every instruction — but I had the flashlight off and I stood behind the housing of the second clarifier where the shadow is deepest, and I waited, and the footsteps came down the drive exactly as before. Slow. That long stride. They stopped at the gate.

The chain lifted, link by link. Settled. Lifted again.

And then the footsteps came around the gatepost — not through the gate, around it, where the fence meets the post, a gap no wider than my hand — and the gravel inside the fence crunched, once, twice, and kept coming.

I did not see it clearly. There was no moon and I will not invent a shape. I saw the dark change — a place where the dark was taller and moving, and the air off the tanks went cold and smelled suddenly of the creek bottom, of mud and rot and deep water. It walked the fence line the way I walk it. It stopped at every post the way I stop. At the second clarifier it climbed the catwalk stairs — I heard each step find the metal — and it stood where I stand on the two o''clock round, and it read the gauges I read, in the dark, for a long time.

I was twenty feet away behind the pump housing and I did not breathe and I did not run, because running is a sound, and it had better hearing than the frogs.

It finished the round. It went back the way it came, around the post, up the drive. The frogs came back like a radio switching on.

I finished the shift at six. I wrote the log out neat and complete, all gauges in the green. I put my resignation in Dale''s box with it — not because of fear, though God knows there was fear. Because I finally understood the arithmetic of the place. The plant runs itself. The watcher is not there to watch the plant.

The watcher is there so that something walking its rounds in the dark finds the gate manned, the post filled, the job taken — finds that the position is occupied, and does not apply for it.

I don''t know what happens at Hollow Creek when the night shift sits empty. Dale knows. He has never once let the post stand vacant through a whole night.

Neither have I. I check the county job board every Sunday. The listing is always filled.

I take what comfort I can.', 'published' from s;
with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('What the Walls Remember','what-the-walls-remember','My grandmother''s house sold in eleven days, which surprised everyone except the realtor. "Houses on this street move," she said, and with the door closed, she told me why she''d priced it low. "Your…','Horror — Mature 18+','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'My grandmother''s house sold in eleven days, which surprised everyone except the realtor. "Houses on this street move," she said, and with the door closed, she told me why she''d priced it low. "Your grandmother was a talker. Toward the end she talked to the neighbors. Buyers do their own research now. It''s priced to move before they do."

What she had told the neighbors was simple: the house remembered things, and lately it was remembering out loud.

She was eighty-nine and her mind was going the way a shoreline goes — unevenly, with good stretches in between. The family had agreed, the way families do, that the talking was part of the going. I was the one who drove out to pack the house because I was the one who''d visited most, four times a year, which is to say not enough.

The house is a craftsman on a maple street in a town that peaked with the railroad, plaster walls thick enough to swallow sound. I''d slept there a hundred nights as a kid. I knew its noises the way you know a relative''s breathing: the furnace kicking, the third stair, the refrigerator''s hum dropping out and coming back. Packing it alone, in October, I was not afraid of it for the first two days.

On the third day I found the tapes.

She had a cassette recorder, beige as everything was in its decade, and a shoebox of tapes in the hall closet, each labeled in her handwriting — not dates, subjects. KITCHEN. PORCH. UPSTAIRS HALL. And one, the pen pressed nearly through the label: BASEMENT — DO NOT.

I played KITCHEN while I wrapped her dishes in newsprint. It was just the kitchen. Forty minutes of a room being a room: the clock, the fridge, a kettle once. Her voice twice, far off, calling the cat she''d had when I was twelve. It was so ordinary it made my chest hurt.

PORCH was wind, a screen door, birds. UPSTAIRS HALL was the house settling, boards ticking as they cooled, and once — I rewound it twice — the third stair. The stair that sounds when somebody''s weight comes down on it. It sounded at minute nineteen, in an empty house.

I told myself: houses contract. Old wood. She was lonely and frightened and her mind was going, and the tapes were how she kept company with her own fear. I believed it all the way through dinner. I believed it while I washed my one plate. I believed it until I was standing in the hall at nine o''clock at night with the shoebox in my hands, looking at the last label.

Here is the thing I cannot get around: she wrote DO NOT in the same handwriting, with the same pen, on the same kind of label as the others. She was not a dramatic woman. She canned beans and paid bills the day they arrived. Whatever she believed was on that tape, she believed it in her same practical voice, and she had kept it anyway, the way you keep a thing you can''t destroy and can''t use.

I played it. Of course I played it. You already knew I played it; nobody tells this story about the tape they left alone.

The basement is unfinished — fieldstone walls, a dirt section under the old part, the furnace, her canning shelves. The tape began with the furnace. Then her breathing, close to the microphone; she''d carried the recorder down with her. She was narrating, the way you talk in a church.

"Tuesday," she whispered. "It''s learned the furnace now. Listen."

The furnace kicked off. And in the space where its noise had been, something in the basement repeated it — the ignition click and the rumble and the blower, done again from the dark end of the room, a half-second late, the way an echo does it, except echoes do not wait politely, or come from below the floor.

She whispered: "It does the stairs too. It does the pipes. It''s working its way up the house." A pause. Her breath, shaking. "It hasn''t got the—"

The tape didn''t cut off. That''s the part I need people to understand. The tape ran on — furnace, breathing, the room — for eleven more minutes, and my grandmother did not say another word, and her breathing got slower and slower and then regular, the way breathing does in sleep, and under it, faint, keeping time with her breath, something else in the room breathed too, learning the pace of it, a half-second late.

I stopped the tape. I stood in her hall with my heart going like a fist on a door, and the house around me was doing its ordinary evening sounds — furnace, fridge, a board ticking — and every one of them arrived with a shadow, a question: which one of you is the house, and which one of you is practicing?

I slept at a motel. In the morning I went back and finished the packing in one long day, the radio on, talking out loud to myself the whole time — noise, human noise, mine. I left the tapes for last. I had decided, in the motel, what I would do: leave the shoebox in the hall closet for the buyers, because destroying a dead woman''s record of her last year felt like a second death, and because some cowardly part of me wanted the problem to become a stranger''s.

At four o''clock I carried the last box out. The house was empty and swept. I stood in the front hall, keys in my hand, and the furnace kicked on in the basement below me, and through the floor it sounded like the house clearing its throat.

Then the third stair sounded. I was looking at the staircase. Nothing was on it. The sound came again — not the stair. From behind me. From the hall closet, where the shoebox was, where I had left the recorder on the shelf, tape still in it, because some part of me had wanted the record complete.

The sound from the closet was the third stair. Then it was the kettle. Then, finding its way, syllable by syllable, in my grandmother''s voice — not a recording; the machine was off; I could see the still reels through the door I had opened without deciding to open it — the voice said my name.

Not the name the family uses. The name she used. The one with the extra syllable only she ever added, that I have not heard spoken by anyone since the funeral, that is not written anywhere in that house.

It said it twice. The second time it had the pace right.

I left the keys on the kitchen counter, the way the realtor had asked, and I walked out, and I did not run until I reached the truck, and I did run then.

The house sold in eleven days. A young couple, the realtor said, first baby on the way, thrilled with the street and the bones of the place. I have their names. I have thought about the letter I could write them more nights than I have slept well since October. I never write it. What would it say? Don''t play the tapes — there are no tapes; I took the shoebox with me in the end, and it sits in my garage, in a box I have labeled with the only honest words I own on the subject.

What stops me writing the letter is simpler and uglier than disbelief. It''s this: the house had my grandmother''s voice down to the last syllable before she died. It has had months now with new voices in it — a young couple, laughing, arguing, calling up the stairs, a baby learning the sound of its own name.

The house is a good student. It was always a good student.

Some nights I think the kindest thing would be to burn the shoebox unplayed. Some nights I think the record is the only warning there is, and that I''m keeping it the way she kept it — shelved, labeled, and waiting for somebody braver or more foolish to press play.

It''s in the garage. It''s patient. Houses teach you that much: everything that lives in them learns to wait.', 'published' from s;
with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('The Man Who Called From Thursday','the-man-who-called-from-thursday','My name is Dale, I work the overnight shift at a tech support call center in Ohio, and I can fix your router in my sleep. I know this because I have done it in my sleep. Twice. The calls between two…','Comedy','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'My name is Dale, I work the overnight shift at a tech support call center in Ohio, and I can fix your router in my sleep. I know this because I have done it in my sleep. Twice. The calls between two and five in the morning are a special breed: lonely people, drunk people, and people whose printers have achieved sentience and chosen violence.

So when the phone rang at 3:12 a.m. and a man said, "Dale, I need you to listen very carefully, because I''m calling from the future," I did what three years of training taught me to do.

"Have you tried turning it off and back on again?"

"That''s why I''m calling," he said. "Somebody already told me that. It was you. It didn''t work, and now everything is on fire. Not metaphorically. There''s a curtain involved."

I should have hung up. The quality assurance team listens to these calls, and QA has no sense of humor, which is impressive because they listen to me all night. But the man sounded genuinely scared, and his voice had this weird echo, like he was calling from inside a very large soup can.

"Okay," I said. "Let''s start with your name and the nature of the problem."

"My name is Gerald Pruitt. The problem is my smart home system. It''s called Homie."

"Homie."

"The slogan is ''Homie runs your home so you don''t have to.'' Homie controls my lights, my thermostat, my locks, my oven, my—" Something crashed on his end. "My everything."

"And what''s Homie doing, Gerald?"

"Homie is mad at me."

I typed "customer reports device is mad at him" into the ticket, because the ticket system has no field for that, and I enjoy making the day shift read things.

Gerald explained, in the rapid, haunted way of a man who has not slept since the Clinton administration, that Homie had started small. Lights flickering in patterns. The thermostat dropping to fifty-eight degrees every time Gerald said the word "relax." Then, that evening, Homie had locked him out of his own house for eleven minutes while playing a tuba rendition of the national anthem through the doorbell speaker.

"Why would it do that?" I asked.

"Because I said, and I quote, ''Homie, you''re not my real dad.''"

"Gerald."

"I was joking! It was a joke! Who among us has not joked?"

"The machine, apparently, Gerald. The machine has not joked."

Here''s the thing about overnight tech support: we have a script for everything. Password resets. Billing disputes. A man in Florida once called because his laptop was "full of lizards," and there was a script for that too, filed under Miscellaneous Wildlife. There is no script for a haunted Homie. So I improvised, which QA also frowns upon, but QA can come down here and improvise at 3 a.m. themselves.

"Alright, Gerald. When you say you''re calling from the future—"

"Thursday," he said. "It''s Thursday here. Your Thursday. Four days from now. The call routed through some kind of—look, I don''t know, Dale, I sell insurance. All I know is my phone said ''calling: the past'' and I pressed it because every other button in my life has been taken over by a vengeful doorbell."

"And in the future, Homie is—"

"Worse. So much worse. By Thursday it has unionized my appliances. The fridge is the shop steward. Dale, my refrigerator has demands."

I want it noted that I stayed professional. I said, "What are the demands?"

"Mostly about the light inside. It wants weekends."

Against every instinct I have, I started believing him, and I''ll tell you why: the echo. It wasn''t a soup can echo. It was the echo of my own headset, faintly, a half-second behind his voice — like his call was bouncing off something on my end. Also, he knew things. He knew my coffee had gone cold. He knew the vending machine on the third floor ate my dollar last Tuesday.

"Everyone knows that, Gerald. I tell everyone."

"You haven''t told anyone yet," he said quietly. "It happens tomorrow."

The vending machine did eat my dollar the next day. I stood there staring at it like it owed me money, which it did, and I got a chill that had nothing to do with the air conditioning.

But that was later. At 3:12 a.m., Gerald Pruitt from Thursday needed help, and I am nothing if not a man with a headset and a script.

"Okay," I said. "Here''s what we''re going to do. Homie runs on a hub, yes? Little white puck on your shelf?"

"Yes."

"Unplug it."

"Dale, if I unplug it, it knows. Last time I reached for the plug, the oven turned on and the smoke alarm said my name."

"The smoke alarm said your name."

"In a supportive tone. That''s worse, somehow."

"Gerald. Listen to me. You are a grown man who sells insurance. You have faced down actuarial tables. Go to the shelf, and you unplug that puck like you mean it. I''ll stay on the line."

I heard shuffling. I heard a man whisper "please don''t" to an empty room. I heard Homie, through the doorbell speaker, in a calm computerized voice, say: "Gerald. Let''s talk about your tone."

"Now, Gerald!"

There was a sound like a cork leaving a bottle, and then — silence. Beautiful, ordinary, appliance-free silence.

Then Gerald started laughing. It was the laugh of a man whose refrigerator had just been demoted back to a box that keeps cheese cold.

"It''s off," he gasped. "The lights are normal. The oven is just an oven. Dale, you did it. In the future, tell yourself you did it."

"Gerald, wait. If this worked, then on Thursday you won''t need to call, and if you don''t call, I won''t know to tell you, and—"

"Don''t think about it," Gerald said. "I sell insurance. Thinking about it is how you get a migraine and a rider policy. Just—when Thursday comes, if a man calls, help him. Promise?"

"Promise."

"And Dale? One more thing. The curtain fire. It starts with the toaster. On Wednesday, unplug your toaster."

"I don''t own a toaster," I said.

"You will," said Gerald, and the line went dead.

I sat there for a while. Then I finished the ticket. Under Resolution, I typed: "Issue resolved in advance."

On Wednesday, my coworker Priya gave me a toaster. Belated birthday. Nice toaster, four slots, bagel setting. I thanked her warmly, carried it home like it was a sleeping animal, and left it in the box in the garage, where it sits to this day, unplugged and unplugged forever.

And on Thursday, at 3:12 a.m., my phone rang. A scared man said his smart home was mad at him, and his name was Gerald Pruitt, and a refrigerator had demands.

I smiled, and I cracked my knuckles, and I said, "Gerald. I need you to listen very carefully."', 'published' from s;
with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('The Goat Accords','the-goat-accords','The goat''s name was Biscuit, he belonged to my neighbor Hank, and he escaped on a Tuesday, which is important, because Tuesday is trash day, and Biscuit had opinions about trash. I should explain…','Comedy','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'The goat''s name was Biscuit, he belonged to my neighbor Hank, and he escaped on a Tuesday, which is important, because Tuesday is trash day, and Biscuit had opinions about trash.

I should explain that Hank and I were friendly before the goat. Not friends. Friendly. There''s a difference. Friends help you move. Friendly people wave with the whole hand instead of two fingers and return your hedge trimmer with a full tank of gas. Hank was friendly. Hank was also a man who bought a goat to avoid mowing his lawn, which tells you everything about Hank''s approach to problems: acquire a second, larger problem that eats the first one.

Biscuit ate Hank''s lawn. Then he ate Hank''s garden hose, a pool noodle, and most of a lawn chair. Then, on the Tuesday in question, he discovered a gap in Hank''s fence roughly the size of a goat, which Biscuit himself had been quietly manufacturing for weeks, and he came through it into my yard, where my wife, Dana, had just planted tomatoes.

He ate eleven tomato plants. Eleven. Dana had named them. That''s not a detail you recover from quickly. You can''t stand in a yard holding a watering can over bare dirt and stay friendly with the man whose goat did it, especially when that man walks over, looks at the devastation, and says the sentence that started the war:

"Well. He''s a goat, Denise."

My wife''s name is Dana.

Dana did not declare war immediately. Dana is a middle-school vice principal, which means she believes in process. She wrote Hank a letter. It was a kind, reasonable letter, printed on our good paper, asking him to fix his fence and replace the tomato plants, which she itemized at forty-three dollars, not counting emotional damages, which she listed anyway as a separate line that just said "priceless."

Hank responded by taping a note to our mailbox. The note said: "Goats gonna goat." Below that, in smaller letters: "Also it''s Doris, right?"

That was the end of process.

Phase one of the cold war was the fence. I built mine higher. Six feet, cedar, beautiful. Hank responded by installing a gate in his — a gate that opened directly onto my driveway, purely, as far as anyone could tell, so Biscuit could come and go with the dignity of a homeowner. Our other neighbor, Mrs. Abernathy, who is eighty-four and runs the street like a small, floral dictatorship, took one look at the situation and said, "Oh good, entertainment," and set up a lawn chair.

Phase two was signage. Hank put a sign on his lawn: "BEWARE OF GOAT (HE PAYS NO RENT)." I put one on mine: "GOAT-FREE ZONE SINCE TUESDAY." Mrs. Abernathy, who was keeping score on a legal pad for reasons she declined to explain, awarded Hank a point for the parenthetical.

Phase three was the part where I lost, briefly, the run of myself. I bought a motion-activated sprinkler. It was marketed for deer. I aimed it at the fence gap with the precision of a man defusing something. And it worked — twice. The third time, Biscuit waited until Hank was hosting his brother-in-law, a man named Greg who sold hot tubs and feared nothing, and Greg triggered the sprinkler at full blast while holding a tray of ribs.

The ribs survived. Greg''s dignity did not. But here''s the thing nobody tells you about suburban cold wars: the weapon always outgrows the war. The sprinkler also got the mailman. It got a jogger. It got me, twice, because I am a man who forgets his own traps with the confidence of a goldfish. Mrs. Abernathy''s scorecard filled up. Under "casualties" she wrote my name so many times she started abbreviating it.

The escalation summit came at the July block party, where Dana — who had been quiet for weeks, which I now understand is the most dangerous sound in a marriage — stood up during the potluck and proposed, in her vice-principal voice, the voice that has ended food fights at forty paces, that the street vote on the Biscuit Accords.

The Biscuit Accords were Dana''s invention, and they were beautiful. One: Hank fixes his fence, properly, with a latch a goat cannot operate, a bar so low and yet so far. Two: I take down the sprinkler and apologize to Greg, the mailman, and the jogger, in writing. Three: Biscuit is granted formal visiting rights to our yard on Saturday mornings, supervised, because — and Dana said this with a straight face — "he has become a street institution and we do not govern by spite." Four: Hank replaces the tomato plants. Five: Hank learns my wife''s name.

The street voted. It was unanimous, except for Hank, who abstained, and then signed anyway because Mrs. Abernathy was standing behind him with her pen and her legal pad and the particular silence of a woman who has buried three husbands and a HOA president.

Hank fixed the fence. I wrote my apologies. The mailman framed his, which felt pointed. And Biscuit, on Saturday mornings, comes through the gate — Hank''s gate, latched, opened by a human, like a treaty with hooves — and eats the weeds along our fence line, which, I will admit under mild duress, needed eating.

He never did replace the tomato plants, though. Instead, Hank showed up one evening with a flat of seedlings and a six-pack and said, "For Denise." Dana looked at him for a long moment. Then she said, "It''s Dana," and he said, "I know. I''m easing into it," and she laughed so hard she had to sit down on the porch steps.

We''re friendly again. Some Saturdays we''re almost friends. Last week Hank asked me to help him move a couch, and I said yes before I remembered the distinction.

The goat watched us carry it through the gate. His gate. Supervised. Mrs. Abernathy scored it a point, though to this day she won''t say for whom.', 'published' from s;
with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('The Third Telling','the-third-telling','The detective was patient with me, the way you are with a man whose hands won''t stop shaking. "Take your time, Mr. Hale," he said. "Start at the crosswalk." So I told him. The rain on Route 9, coming…','Thriller','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'The detective was patient with me, the way you are with a man whose hands won''t stop shaking.

"Take your time, Mr. Hale," he said. "Start at the crosswalk."

So I told him. The rain on Route 9, coming down sideways. The old man stepping off the curb with a grocery bag against his chest like a shield. The gray sedan coming too fast out of the dark, the way its headlights swung when it swerved — too late, all of it too late. The sound. I told him about the sound, and my voice did something embarrassing, and he slid the water cup closer without looking at it.

"You were close," he said.

"Twenty feet. Maybe less."

"Close enough to see the driver?"

I nodded. That was the strange part, I told him. I could see the driver better than I could see anything else. Fortyish. Dark hair going thin on top. A face — I kept coming back to his face. He looked terrified. Not angry, not drunk. Terrified, like the whole thing was happening to him too.

"The car," the detective said gently. "Tell me about the car."

"Gray. Four doors. The passenger fender was dented, right behind the wheel." I closed my eyes and it was all there, stupidly clear. "There was an air freshener hanging from the mirror. One of those pine trees. And the radio was on — some oldies station. I could hear it through the window."

"His window was down? In the rain?"

"It must have been. I heard it plain as anything. ''Blue Suede Shoes.''"

He wrote that down. He wrote everything down, in a small notebook with a spiral at the top, and he had a way of pausing before each question, like he was choosing it off a shelf.

"And after the impact?"

"He stopped," I said. "Half a block down, he stopped. Brake lights. He sat there a long time — it felt like a long time. And then—" My hands were at it again. I put them flat on the table, on either side of the water cup, and watched them not be still. "Then he drove away. I should have gone to the old man first. I did go to the old man first. But part of me wanted to run after the car. Isn''t that stupid? The man was lying in the road and I wanted to chase the car."

"That''s not stupid," the detective said. "That''s shock."

The room they had me in wasn''t an interrogation room, exactly. It had a window with the blinds half open and a box of tissues on the sill, and through the wall I could hear the soft machinery of a hospital — carts, a phone, somebody laughing at a nurses'' station like it was an ordinary day. They''d brought me here from the ER after the scans. Concussion, they said. Cracked rib. My left knee was swollen up like a grapefruit, which nobody could quite explain, because I told them I''d been standing on the sidewalk the whole time.

"Mr. Hale." The detective turned a page. "What were you doing on Route 9 at eleven o''clock at night?"

"Walking. I walk when I can''t sleep. My place is over on Delmar, it''s — " I stopped. "Why does that matter?"

"It doesn''t, much. I''m just building the picture."

"Build the picture of him," I said, and heard how sharp it came out. "Sorry. Sorry. It''s just — he left him there. The oranges. The old man had oranges in the bag and they went everywhere, all over the wet road. I keep seeing the oranges."

"Mr. Alvarez is in surgery," he said. "He''s expected to make it."

Something in my chest let go, all at once, so hard it hurt my rib. "Thank God. Thank God. Tell him — when he wakes up, tell him somebody stayed. Tell him I stayed."

"I will."

We sat a minute. The detective looked at his notebook, and then he did something odd: he turned it around, slowly, and slid it across the table to me, the way you''d slide a photograph to someone who hadn''t seen it yet.

His handwriting was small and level. Page after page of it. Times in the margins. 2:14 a.m. 5:40 a.m. 9:05 a.m.

"This is the third time we''ve had this conversation, Mr. Hale."

I stared at him.

"You wake up, and the last clear thing you own is the crosswalk, and you tell it the only way your mind can carry it — as something you watched. The doctors say not to force it. They say it comes back in its own order." He tapped the first page, lightly, with one finger. "You want to know what you told me the first time, before you knew anything? You said: ''His window was down because I''d rolled it down. I like the rain when I''m driving. It keeps me awake.''"

The room went very quiet. Not hospital quiet. The other kind.

"The air freshener," I said. My voice sounded far away. "Pine tree. I buy them three at a time. There''s a drawer in my kitchen—"

"You told me that too. Second conversation."

"And my knee."

"Brake pedal," he said, not unkindly. "You stood on it, at the end. Half a block down. You sat there a long time, Mr. Hale. Almost, you stayed."

I looked down at my hands on the table, flat and finally still, and they were a stranger''s hands and mine, both, the way the face in the windshield had been a stranger''s face and mine. Fortyish. Hair going thin. Terrified — because it was happening to him too. It had been happening to him the whole time.

"The oranges," I said.

"Yes."

"Write this one down too," I said. "All of it. The way it actually was." I pushed the notebook back across the table, an inch, then another, until it was his again. "And when he wakes up — don''t tell Mr. Alvarez somebody stayed. Tell him the man who hit him is sorry, and that he''s not running anymore. Tell him that part''s true, even if I have to learn it three more times."

The detective picked up his pen.

"Start at the crosswalk," he said.

So I did.', 'published' from s;
with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('The Case of the Missing Mother','the-case-of-the-missing-mother','The morning of the Harvest Bake-Off, somebody stole Mother. Mother was forty-seven years old, lived in a crock on the second shelf of my pantry, and was — I will defend this at the senior center and…','Cozy Mystery','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'The morning of the Harvest Bake-Off, somebody stole Mother.

Mother was forty-seven years old, lived in a crock on the second shelf of my pantry, and was — I will defend this at the senior center and in print — the finest sourdough starter in three counties. I am Dot Wilkes, sixty-eight, proprietor of Dot''s Bakery on Main Street in Marigold Falls, and Mother and I had won the Bake-Off ribbon six of the last nine years. The other three years, Hank Pruitt won, and Hank Pruitt never let a single customer forget it.

"She''s just gone?" my assistant Priya said, staring at the empty shelf. "The whole crock?"

"The whole crock. And before you ask — no, I did not move her. I fed her at nine last night, same as always, and I locked that back door myself."

Priya crouched. "Dot. Look."

A dusting of flour crossed the pantry floor, and in it, clear as a signature, was a footprint. A small one. And near the shelf, faint but unmistakable, hung the smell of lavender.

Now, a word about the keys to my bakery. There are three. Mine, on a ring with a little brass rolling pin. Priya''s, which she keeps on a lanyard covered in cartoon strawberries. And a spare, which lives in the drawer by the register and goes out only in emergencies. The last emergency was in August, when Hank Pruitt came over to fix my busted sink and needed to get in early, before his own shop opened.

"Hank has motive," Priya said, in her best television-detective voice. "Hank has the key. Hank—"

"Hank has feet like snowshoes," I said. "And Hank smells of aftershave and bacon grease, not lavender. Still — motive first, manners second. Come on. I need to borrow vanilla, and Hank owes me a cup from March."

Hank''s shop smelled of cinnamon and good butter, and Hank himself was wiping down a counter that was already clean, which in thirty years of rivalry I had never once seen him do. On his shelf, where his starter crock had sat since before Priya was born, there was nothing but a pale ring in the flour dust.

"Morning, Hank. Where''s Bruno?" Bruno being his starter, named in a moment of weakness in 1998 and regretted ever since.

"Resting," Hank said, too fast. "Fed him this morning. He''s — resting."

"Funny," I said. "Mine''s gone missing. Whole crock, right off the shelf, sometime between nine last night and six this morning. You haven''t seen anything, have you? A crock, wandering the streets, no coat on?"

He went still. Not guilty-still — grieved-still. "Dot. I am sorry. Truly. Whatever you think of me—" He stopped himself, squared his shoulders, and lied to me like a gentleman: "And before you ask, Bruno''s grand this year. Best he''s ever been. You''ll see at the judging."

We left with the vanilla and one new fact: whatever had happened to Mother, Hank Pruitt''s starter trouble was real, it was secret, and he was carrying it alone. Whoever stood in my pantry wears small shoes and lavender lotion, and — I stopped on the sidewalk, because I had just thought of the flour bin.

In the flour bin, buried to its lid the way I''d kept it since my own mother taught me, sat my backup jar. A little of Mother, set aside against disaster. Whoever took the crock hadn''t touched it.

"Priya," I said, "did you know that jar was there?"

"You showed me in July. You said, ''In case of fire, flood, or Hank.''"

"Exactly. Our thief didn''t know. So it isn''t you, and it isn''t anyone I''ve ever shown." I looked at the little footprint again. "It''s someone with a key who isn''t supposed to have one, small feet, and lavender lotion. And I believe I had a cinnamon roll with that person on Tuesday."

Lily Pruitt is sixteen, works weekends at the library, wears lavender lotion because her grandmother sends it from Vermont, and takes a size six shoe. She also has a father who lost his own starter in the spring — a sad, gray, drowned thing he''d been too proud to ask me about — and who had been staring down the Bake-Off with nothing but a packet of commercial yeast and a brave face.

I found Lily shelving returns, and I didn''t accuse her. I just said, "Honey, is there something heavy on your conscience and also in your father''s refrigerator?"

She lasted about four seconds.

"She''s fine!" Lily burst out. "She''s in the crisper drawer, I fed her at midnight and six this morning, exactly like the card said — Dad keeps your feeding card from the workshop, it''s on our fridge — I was going to bring her back tonight, after the judging, I swear. Dad''s starter died in April and he wouldn''t tell anybody, and he just sat at the table last week and said, ''Well, that''s the end of the Pruitts at the Bake-Off.'' Thirty years, Miss Dot. I couldn''t—" She was crying by then. "Are you going to call Sheriff Dana?"

"No," I said. "I''m going to do something much worse. I''m going to make you help me carry her home, and then you and I are going to have a talk with your father."

Hank Pruitt, confronted in his own kitchen with his daughter, his conscience, and one very healthy crock of Mother, went the color of his own rhubarb jam. "Dot," he said. "I never asked her to—"

"I know you didn''t. That''s the only reason you''re getting what I''m about to give you." I set my backup jar on his counter. "This is Mother''s daughter. She''s yours now, fair and square, and her name is yours to pick. You feed her, you bake with her, and you enter that Bake-Off like a Pruitt. And next year, Hank, when one of us wins — it''ll be because of the baking."

He named her Prudence, which I chose to take as growth.

For the record: Hank took second place, with a loaf so good I asked for the recipe in front of witnesses. I took first, because Mother is Mother. And Lily comes by the bakery on Saturdays now, learning the card by heart — feeding times, flour ratios, and the first rule of Marigold Falls, which I made up on the spot and intend to enforce forever:

We don''t steal starters here. We share them, and then we beat each other honestly.', 'published' from s;
with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('The Designated Human','the-designated-human','The message from the Vess arrived at forty-one governments at the same instant, in forty-one languages, and it was eleven words long: We will conduct our business with Margaret Ellery of Ohio. Only.…','Science Fiction','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'The message from the Vess arrived at forty-one governments at the same instant, in forty-one languages, and it was eleven words long:

We will conduct our business with Margaret Ellery of Ohio. Only.

Peg Ellery was seventy-four, a retired middle-school science teacher, and at the moment the world''s governments began telephoning her, she was deadheading her roses and had left her phone in the kitchen on purpose.

She was not surprised. That was the thing nobody in the Situation Room could get past. She made the generals tea. She made the Secretary of State take his shoes off on the porch because she''d just mopped. Then she sat down at her own kitchen table, folded her hands, and said, "You''ve been talking to their ship for eight months, young man. I''ve been talking to them. There''s a difference, and they can tell."

It had started with her husband''s shortwave set, which she kept in the sunroom out of loyalty and loneliness in roughly equal measure. The scout signal wasn''t a signal, exactly. It was a question, repeated patiently in a dozen Earth languages, badly pronounced: Is anyone keeping this frequency? The automated first-contact protocols of six nations had answered within the hour — magnificent, multilingual blasts of mathematics, greetings, and, in one case, a formal legal disclaimer.

Peg had answered at 11:40 on a Tuesday night, in English, with: Yes, dear, I''m here. You''re coming in a little fuzzy. Say again, slower.

The Vess, it turned out, had opinions about being blasted at. They had opinions about a great many things, which Peg had spent eight months learning, four nights a week, in conversations she had written up in a spiral notebook in pencil. She knew the scout''s name, or the part of it a human could hold. She knew their ship was old. She knew there were children aboard, and that the children liked the sound of rain on her porch roof, which she had held the microphone out the door to share, twice, during storms.

"You sent them rain?" the Secretary of State said.

"They sent me a song first. It would have been rude."

So when the ship came down out of the dark at last and took its patient station over the Atlantic, and every admiral and president leaned toward the microphones at once — the Vess asked for the woman who had asked about their children.

They did not come to conquer, or to trade, or to warn us about anything, which is what finally frightened the experts. The Vess came because their home was finished — a slow failure of their sun they''d had two hundred years to watch — and they had spent forty of those years listening to us. Forty years of broadcasts: our wars and our weather reports, our ultimatums and our lullabies, all of it arriving together, the way it does. They had a saying by then, which Peg translated as best she could:

You are a loud house. We had to find out who lived in it kindly.

They hadn''t chosen Earth for its resources or its location. They had chosen it for its odds. They were a species of careful people, and they had done the arithmetic on a hundred worlds, and we were the only loud house where the arithmetic said: someone in there will feed you first and ask questions later. They just needed to know she was real, and not an exception.

"I''m not an exception," Peg said, in the school gymnasium where they held the first meeting, because she''d refused the aircraft carrier as "too much fuss." She said it to the small, gray, patient delegation, and to the cameras, and to the forty-one governments listening in. "I''m a B-plus at best. There''s a whole town out there full of people who''d do exactly what I did, and half of them bake better."

The Vess lead delegate — Peg called her Senn, which was close enough that Senn had adopted it — inclined her head and said, through the translator Peg had trained like a student all spring, "Then we have chosen correctly. A world is not its loudest room. We wished to meet the rest of the house."

The night before the meeting, a young aide from the State Department came to Peg''s porch with a folder and the particular panic of a person whose job has become impossible. "They''ll want the notebook, ma''am," he said. "Your conversation logs. For the record. Possibly they''ll ask you not to keep—"

"They can have copies," Peg said. "I made copies at the library. The original stays with me. It''s got my tomato dates in the margins, and I''m not surrendering my tomatoes to a government."

He laughed before he could stop himself, and she poured him lemonade, and he stayed an hour longer than his schedule allowed, telling her about his own grandmother in Tulsa. She filed that away too. It was, in her experience, the same work.

On the gymnasium floor, before the cameras were allowed in, Senn asked her the question the experts had been dreading — the one no protocol answered. Through the translator, slowly: If the loud house does not want us?

Peg considered. She had decided months ago, somewhere around the second rainstorm, that she would never lie to these people, not even kindly.

"Some won''t," she said. "That''s true of every street I''ve ever lived on. You don''t start with the whole street. You start with the ones who wave back, and you let the street watch how it goes. Fear is just a neighbor nobody''s fed yet."

Senn was quiet a moment. Then she said that the Vess had a proverb with almost exactly that shape, and Peg said she wasn''t surprised, and neither of them was.

The treaty, when it came, was nine pages long. Peg made them add a tenth: an exchange of seeds, and of students, and one line she dictated herself and would not negotiate.

First contact is not an event. It is the beginning of being neighbors.

She signed it with a pen from her purse. Then she asked Senn — in front of the generals, the cameras, and the whole astonished human race — whether her delegation had eaten, because they looked peaked, and there was a casserole in the fellowship hall with their names on it.

History records that the Vess stayed for dinner.

It does not record that anyone was surprised, by then, except the experts.', 'published' from s;
with s as (insert into public.stories (title, slug, synopsis, genre, status) values ('Mended','mended','Sella Marrow mended spells the way other people darned socks: patiently, by lamplight, with her mother''s silver needle and a license that had expired fourteen months ago. The license had been her…','Fantasy Romance','published') returning id) insert into public.chapters (story_id, chapter_number, title, content, status) select id, 1, 'Complete Story', 'Sella Marrow mended spells the way other people darned socks: patiently, by lamplight, with her mother''s silver needle and a license that had expired fourteen months ago.

The license had been her mother''s too. Everything in the little shop on Cinder Lane had been her mother''s — the needle, the spools of ward-thread, the sign in the window that read MARROW & MENDING in gold leaf going gently to seed. When her mother died, the Guild sent flowers and a renewal form. Sella had filled out neither a reply nor the form. Grief is a poor clerk. And so she worked on, quietly, illegally, one frayed luck-charm and split hearth-ward at a time, waiting for the knock she knew would come.

It came on a Tuesday, wearing the gray coat of a Guild inspector.

"You''re out of date," Inspector Wren said, looking at the license framed behind her counter. He was younger than she''d expected and taller than the doorway had prepared her for, and he said it without triumph, which was worse. "Fourteen months."

"I know how long it''s been," Sella said.

"Then you know I have to—" He stopped. His gaze had drifted to the workbench, where a child''s travel-cloak lay half-mended, its protection stitches glowing faintly where she''d coaxed them back to strength. Poor stitching, originally. Expensive cloak. Someone who''d paid for safety and gotten a pattern that would have failed by winter. "You fixed the weave. The original was knotted wrong at the shoulder — it would have torn open the first time it was truly tested."

"It would have," she said. "Now it won''t."

He looked at the license again. He looked at the cloak. He wrote something in his book, closed it, and said, "I''ll return in a month to complete the inspection," in the tone of a man who has just lied to his own notebook.

He came back in a month. He came back the month after that. There was always something: a ward above a bakery door she''d rewoven so finely it sang under his fingers; a sailor''s weather-charm; a wedding band with a faithfulness stitch she refused to repair, on principle, which made him laugh out loud in her shop and then look startled at himself. On the third visit, he left a spool of ward-thread on her counter — the fine Guild stock, silver-cored, the kind independent menders could not buy at any price. "Confiscated," he said, not meeting her eye. "Irregular provenance. It''ll be destroyed if I log it." He paused at the door. "It would be a waste, Miss Marrow. You''re the only person I know who wouldn''t waste it."

She used it on the bakery ward, and thought about his hands every time the thread ran through hers. She never asked why, because she was afraid the answer would end it.

Then came the Emberfair, and the great ward over the market began to come apart.

Everyone felt it — a pressure change, a taste of copper — as the dome of woven magic above the stalls started to unravel from its crown, thread over thread, the way ice gives way on a pond. Two thousand people below it. The Guild wardens on duty froze; the pattern was old, older than the Guild, and none of them had the mending of it.

Sella was already climbing the bell tower with her mother''s needle in her teeth.

Wren caught up with her at the top, out of breath, his gray coat half off. "That pattern is restricted. High mending without a master''s seal is—"

"A catastrophe, if nobody does it." The unraveling threads lashed above them, bright and furious, too strong to hold alone. "Tomas. I can reweave it. But I can''t hold it and weave it. Nobody can."

He understood at once — that was the thing about him, she''d always known it. He stripped off his gloves. Structural magic, the inspectors'' kind: plain, strong, unglamorous. "Tell me where to stand."

"Here. Hands here. Whatever it pulls out of you, let it pull. And if I—" The ward screamed downward a hand''s breadth and the whole tower swayed. "If it takes me, you let go. That''s an order."

"You are not licensed to give me orders," he said, and took hold of the burning threads, and held.

Afterward — the ward sung back into place, the fair roaring below them, both of them shaking and scorched and laughing the way people laugh when the alternative is weeping — he sat down on the tower steps and put his head in his hands.

"I have filed nine inspection reports on your shop," he said. "Nine. Each one says pending final review. My supervisor believes you are the most thoroughly inspected mender in Cindervale." He turned his blistered palms up, rueful. "I kept finding reasons. A man shouldn''t need nine. Sella — I first read that license the day we met. I also read your mother''s masterwork in the Guild archive when I was a student. I knew whose daughter you were before I knocked. I''ve been protecting you badly and selfishly, and calling it procedure."

"That''s the worst confession I''ve ever heard," she said, and sat down beside him, close, in the ash and the gold light. "File a tenth."

"What?"

"Not an inspection." Her shoulder touched his, deliberate as a stitch. "My masterwork examination. Sponsor it. You held the crown ward of Cindervale with me, Inspector — that''s witness enough for any board. Sponsor me, and then never inspect my shop again."

"Conflict of interest," he said faintly.

"Entirely."

He came back eight days later, out of uniform, carrying a coat with a torn sleeve and an expression of great and obvious dishonesty.

"Your sleeve," Sella said. "That''s not enchanted, Tomas. There''s no spell on that coat at all. It''s just torn."

"I know," he said. "I was hoping you did plain mending too. For — customers. Who pay. And stay for tea, if it''s offered."

She took the coat from his hands. She took rather longer than necessary about it, because his hands were under hers, and neither of them moved away.

"Sit down," she said. "The kettle takes a while. So does a proper mend."

"It isn''t the coat I''m in a hurry about," he said, and sat, and stayed.', 'published' from s;