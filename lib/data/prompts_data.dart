import '../models/story_category.dart';
import '../models/writing_prompt.dart';

class PromptsData {
  const PromptsData._();

  static const List<WritingPrompt> all = [
    // ─────────────────────────── FANTASY (7) ───────────────────────────
    WritingPrompt(
      id: 'fan_01',
      title: 'The Mapmaker of Forgotten Storms',
      promptText:
          'A cartographer discovers that every storm erased from official royal maps is actually trapped inside glass vials beneath the city library—and someone just uncorked the oldest one.',
      category: StoryCategory.fantasy,
      description:
          'Blend quiet scholarly wonder with escalating elemental danger. Focus on how weather behaves like living memory when locked away for centuries, and give your cartographer a personal reason they recognize the voice inside the wind.',
      examples: [
        'When the seal snapped, it did not sound like thunder. It sounded like a harbor bell rung forty years ago in a town no longer drawn on any parchment.',
        'Mara kept a silver compass in her apron pocket because iron lied down here. Tonight, even the silver needle spun like a frightened moth toward Shelf Nine.',
      ],
      tips: [
        'Describe the storm using non-visual senses first: salt, static, ozone, or distant humming.',
        'Give the librarian or royal guild a convincing reason for hiding the storm.',
        'Let one small clue on an old map foreshadow how to re-bottle the tempest.',
      ],
      keywords: ['cartography', 'vials', 'ancient library', 'tempest'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'fan_02',
      title: 'A Borrowed Shadow at Midnight',
      promptText:
          'In a lantern-lit kingdom where shadows are traded like heirlooms, an apprentice tailor accidentally stitches a prince’s stolen shadow onto a stray dog.',
      category: StoryCategory.fantasy,
      description:
          'Play with contrast between grand palace politics and cozy artisan craft. The shadow should carry habits, memories, or royal reflexes that look hilariously—and dangerously—unusual on a street dog.',
      examples: [
        'The hound sat politely on the wet cobblestones, yet its silhouette wore a crooked crown and refused to bow to the butcher.',
        'Rule one of the mending room was simple: never knot loose dusk-thread with your eyes half closed. By sunrise, I had broken rule one and ruined the succession.',
      ],
      tips: [
        'Treat needlework vocabulary as a subtle form of everyday magic.',
        'Show the dog gaining subtle courage or uncanny manners before anyone notices the silhouette.',
        'Escalate the stakes when the shadow brokers arrive looking for the missing heir.',
      ],
      keywords: ['shadows', 'tailor', 'heirloom', 'palace'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'fan_03',
      title: 'The Orchard That Grows Lanterns',
      promptText:
          'Once every autumn, the blind orchard keeper harvests glowing fruit that replays a single kind memory when eaten. This year, one lantern hangs pitch-black and humming.',
      category: StoryCategory.fantasy,
      description:
          'Build an atmospheric, fairy-tale tone grounded in quiet devotion. Explore what it costs a community to rely on bottled warmth—and why a dark fruit might contain a truth more important than comfort.',
      examples: [
        'The orchard smelled of baked pear skin and beeswax. Every branch dipped under its harvest except the northernmost bough, where darkness hung like a plum.',
        'Old Tomas did not need eyes to know when a lantern-apple ripened; it warmed his knuckles the way a sleeping robin would.',
      ],
      tips: [
        'Ground the magical orchard in tangible seasonal textures: frost, burlap, bruised leaves.',
        'Introduce a visitor desperate to eat a specific memory.',
        'Make the dark fruit reveal something bittersweet rather than purely evil.',
      ],
      keywords: ['orchard', 'lanterns', 'memory', 'autumn'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 550,
      estimatedMinutes: 18,
    ),
    WritingPrompt(
      id: 'fan_04',
      title: 'Tax Collector for the Dragons',
      promptText:
          'Rather than demanding gold, the mountain dragon accepts three impossible stories every solstice. Tonight, you are sent up the ridge with only a cracked teacup and a secret.',
      category: StoryCategory.fantasy,
      description:
          'Subvert the classic dragon-tribute trope with wit, tension, and storytelling craft. Since the dragon values truth wrapped in wonder, the protagonist’s own hidden secret becomes the sharpest bargaining chip.',
      examples: [
        'Most tributes climbed the basalt steps hauling silver chalices. I carried a teacup glued together with pine resin and a promise I could not afford to keep.',
        'The dragon tilted one ember-bright eye toward my satchel. "If you bore me," she murmured, "at least bring cinnamon next time."',
      ],
      tips: [
        'Give the dragon a distinct personality—cultured, weary, or playfully dramatic.',
        'Let the protagonist’s first story fail slightly to raise the stakes.',
        'Tie the teacup physically to the climax of the final tale.',
      ],
      keywords: ['dragon', 'solstice', 'tribute', 'storytelling'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 16,
    ),
    WritingPrompt(
      id: 'fan_05',
      title: 'The Bell-Maker’s Unsilent Curse',
      promptText:
          'A young smith forges bronze bells that can silence grief for an hour. When the grieving queen commissions a tower bell for the whole capital, the smith realizes where the quiet actually goes.',
      category: StoryCategory.fantasy,
      description:
          'An emotionally resonant fantasy about conservation of feeling. Magic with a hidden cost creates compelling moral dilemmas—decide whether the smith obeys the crown, warns the people, or absorbs the echo.',
      examples: [
        'Every time the mallet kissed bronze, the widow’s sobbing vanished cleanly—and a fine crack climbed one millimeter higher up my workshop wall.',
        'They called it the Mercy Foundry. Nobody asked why the sparrows stopped building nests anywhere within three streets of the kiln.',
      ],
      tips: [
        'Show small, everyday effects of the stolen grief pooling somewhere hidden.',
        'Contrast the queen’s dignified sorrow with the messy warmth of ordinary mourning.',
        'Build toward a resonant final ring of the great bell.',
      ],
      keywords: ['bronze', 'grief', 'queen', 'foundry'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 750,
      estimatedMinutes: 25,
    ),
    WritingPrompt(
      id: 'fan_06',
      title: 'Train to the Floating Markets',
      promptText:
          'A brass steam train crosses the cloudbanks only when the moon is a crescent, carrying merchants who barter in songs, hours of sleep, and spare luck. You accidentally board without a ticket.',
      category: StoryCategory.fantasy,
      description:
          'Dive into lush sensory worldbuilding: velvet compartments, humming wind-sails, and eccentric fellow passengers. Without currency, your protagonist must trade something intangible just to make it home.',
      examples: [
        'I only stepped onto the platform to escape the rain. Ten seconds later, the cobblestones vanished beneath iron wheels and a conductor asked for my favorite Tuesday.',
        'Inside Car Four, a fox in a waistcoat weighed two lullabies against a pocketful of unbreakable shoelaces.',
      ],
      tips: [
        'Invent 2–3 unforgettable, oddly specific items sold at the market.',
        'Create a charming yet firm conductor who plays strictly by fairy-tale rules.',
        'End with a clever bargain that changes the protagonist slightly.',
      ],
      keywords: ['cloud train', 'barter', 'crescent moon', 'luck'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 17,
    ),
    WritingPrompt(
      id: 'fan_07',
      title: 'Crown of River Glass',
      promptText:
          'Every decade, the river chooses a mortal ruler by washing up a shard of sea-green glass. This year, the shard breaks cleanly into two matching halves—and lands at the feet of bitter rivals.',
      category: StoryCategory.fantasy,
      description:
          'Explore reluctant alliance and political intrigue in a flood-prone kingdom. Neither rival can command the tides alone, forcing two clashing philosophies to negotiate before monsoon season.',
      examples: [
        'For four hundred years, the river had been decisive. It took one careless spring thaw to leave half a crown in my palm and the other in the hands of the girl who sank my father’s barge.',
        'When the two edges hovered an inch apart, the muddy water between us turned clear as sky.',
      ],
      tips: [
        'Define each rival’s worldview through how they want to protect the river towns.',
        'Make the magic react physically when the rivals argue or cooperate.',
        'Include an ambitious councilor eager to exploit the split.',
      ],
      keywords: ['river magic', 'rivals', 'split crown', 'monsoon'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 700,
      estimatedMinutes: 24,
    ),

    // ─────────────────────────── MYSTERY (7) ───────────────────────────
    WritingPrompt(
      id: 'mys_01',
      title: 'The Thirteenth Umbrella',
      promptText:
          'Twelve guests attend a rain-soaked reading of a novelist’s will, and every guest checks their umbrella by the door. When the lights flicker back on, the will is gone—and a thirteenth wet umbrella leans against the rack.',
      category: StoryCategory.mystery,
      description:
          'Craft a crisp closed-room whodunit dripping with atmosphere. Every small detail near the foyer becomes a suspect clue, and the novelist’s own flair for misdirection should echo in how the theft unfolds.',
      examples: [
        'It was a bone-handled parasol stitched with faded indigo thread—the kind nobody in the city carried anymore except the woman whose funeral we had attended that morning.',
        'Detective Hale counted the brass hooks twice, then looked at the dry parquet floor around hook thirteen. Only the handle was wet.',
      ],
      tips: [
        'Plant three fair clues early that gain new meaning in the final reveal.',
        'Give two guests overlapping alibis to sharpen the puzzle.',
        'Use the rain sound to mask a critical sound cue.',
      ],
      keywords: ['will reading', 'closed room', 'umbrella', 'alibi'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'mys_02',
      title: 'Postcards From Next Thursday',
      promptText:
          'A retired postal clerk starts receiving blank postcards stamped with next week’s date and a tiny pencil mark circling a different street corner in her sleepy harbor town.',
      category: StoryCategory.mystery,
      description:
          'Combine cozy small-town detail with creeping curiosity. The clerk knows every mailbox, ink blot, and handwriting slant in town—turning ordinary postal lore into a sharp investigative toolkit.',
      examples: [
        'Nobody in Saltwick uses violet cancellation ink anymore, not since the old pier office burned in ninety-eight. Yet here it was, smudged crisp across a seagull stamp.',
        'On the third postcard, the circled corner sat directly beneath my own kitchen window.',
      ],
      tips: [
        'Let the protagonist’s professional knowledge solve a clue outsiders would miss.',
        'Keep a suspect pool of three familiar neighbors with secret motives.',
        'Decide whether the cards are a warning, a trap, or a plea for help.',
      ],
      keywords: ['postcards', 'postmark', 'harbor town', 'clues'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'mys_03',
      title: 'The Forger’s Signature Flaw',
      promptText:
          'An art restorer peels back soot from a 19th-century portrait and uncovers a tiny painted wristwatch—proving the masterpiece is fake. Worse, the wristwatch matches her missing brother’s.',
      category: StoryCategory.mystery,
      description:
          'Turn a quiet museum restoration lab into the center of a deeply personal conspiracy. Layer technical details of varnish, brushwork, and pigment with the dread of realizing someone close is still hiding out there.',
      examples: [
        'I only dipped the cotton swab twice before the brown lacquer lifted, exposing a silver dial stopped permanently at 4:12.',
        'The museum director called it a miracle of provenance. I called the engraving on the bezel a message.',
      ],
      tips: [
        'Use precise restoration verbs (dab, solvent, ultraviolet, glaze) for authenticity.',
        'Hint at why the brother vanished before naming the culprit.',
        'Create tension between reporting the forgery and protecting family.',
      ],
      keywords: ['forgery', 'portrait', 'restoration', 'wristwatch'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 700,
      estimatedMinutes: 22,
    ),
    WritingPrompt(
      id: 'mys_04',
      title: 'Checkmate in the Botanical Garden',
      promptText:
          'Every Sunday at dawn, two strangers leave moves on an outdoor stone chessboard inside the conservatory. One morning, instead of moving a knight, someone leaves a locked brass key on the queen’s square.',
      category: StoryCategory.mystery,
      description:
          'Build an intellectual cat-and-mouse mystery steeped in humid glasshouse beauty. The chess game acts as a secret code—let the tension blossom as your sleuth deciphers who was watching from behind the ferns.',
      examples: [
        'The previous Sunday had been a quiet Sicilian Defense. Whatever was happening today smelled sharply of bitter almonds and broken rules.',
        'Beneath the key lay a single orchid petal pinched in half like a folded receipt.',
      ],
      tips: [
        'Keep chess terms light and intuitive so every reader can follow the tension.',
        'Use the glasshouse layout—mirrors, steam, narrow paths—for suspense.',
        'Reveal what the key unlocks in the final third.',
      ],
      keywords: ['chess', 'conservatory', 'brass key', 'cipher'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 550,
      estimatedMinutes: 18,
    ),
    WritingPrompt(
      id: 'mys_05',
      title: 'The Midnight Receipt',
      promptText:
          'At a 24-hour laundromat, a crumpled dry-cleaning receipt falls out of a stranger’s abandoned coat pocket—listing four ordinary shirts and one object labeled "Alibi – Paid in Full."',
      category: StoryCategory.mystery,
      description:
          'Start with an ordinary late-night errand and snap swiftly into noir intrigue. The humming washers, fluorescent glare, and ticking clock frame a race to decide whether to return the coat or follow the address.',
      examples: [
        'The laundromat smelled of lavender bleach and burnt coffee. Then I smoothed out the pink slip and forgot why I had only brought quarters.',
        'The address printed at the top belonged to a bakery that closed six years ago—yet someone had signed the bottom five minutes ago.',
      ],
      tips: [
        'Lean into crisp, observant first-person narration.',
        'Give the coat owner a memorable appearance before they vanish.',
        'Deliver a clever twist on what "Alibi" actually refers to.',
      ],
      keywords: ['laundromat', 'receipt', 'noir', 'coat pocket'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'mys_06',
      title: 'The Violin Case That Stayed Dry',
      promptText:
          'A priceless violin disappears during an outdoor symphony cut short by a sudden downpour. The prime suspect swears they never left the stage—until you notice their sheet music isn’t smudged.',
      category: StoryCategory.mystery,
      description:
          'A sharp, fast-paced deduction centered on sensory logic. Music rehearsals are full of rivalries, cues, and timing—use the tempo of the concert itself to reconstruct the exact three minutes the instrument vanished.',
      examples: [
        'Everyone in the orchestra wore rain on their shoulders like sequins. Only the second cellist held pages crisp as fresh envelopes.',
        'The theft did not happen when the lights died. It happened during the four beats of silence before the finale.',
      ],
      tips: [
        'Map out the timeline of the piece so the clue feels mathematically satisfying.',
        'Include a red herring involving an impatient conductor.',
        'Wrap up with a classic reveal scene in the echoey backstage hall.',
      ],
      keywords: ['symphony', 'violin', 'alibi', 'rainstorm'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'mys_07',
      title: 'Echoes in Room 404',
      promptText:
          'A hotel night auditor discovers the same guest signed into Room 404 on the exact same night in 1996, 2006, 2016, and tonight—always paying in crisp bills bearing identical serial digits.',
      category: StoryCategory.mystery,
      description:
          'Balance eerie curiosity with grounded detective work. The auditor’s ledgers and lobby security habits become puzzle pieces leading to a truth rooted in either a generational pact or a brilliantly orchestrated hoax.',
      examples: [
        'The guest’s handwriting hadn’t aged a single trembling stroke in thirty years, right down to the sharp loop on the capital E.',
        'At 2:10 a.m., the brass key rack chimed softly, and the slot for 404 sat stubbornly empty.',
      ],
      tips: [
        'Build unease through ledger details and quiet lobby stillness.',
        'Make the night auditor sharp, sleepless, and hard to fool.',
        'Offer a surprising, emotionally satisfying explanation for the pattern.',
      ],
      keywords: ['hotel', 'ledger', 'serial number', 'decades'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 700,
      estimatedMinutes: 24,
    ),

    // ─────────────────────────── ROMANCE (7) ───────────────────────────
    WritingPrompt(
      id: 'rom_01',
      title: 'Margins of a Used Novel',
      promptText:
          'Two strangers keep borrowing and returning the exact same battered paperback at a neighborhood book exchange, holding a tender, anonymous conversation entirely through pencil notes in the margins.',
      category: StoryCategory.romance,
      description:
          'Slow-burn epistolary warmth at its finest. Let their personalities shine through how they annotate—one sarcastic and neat, the other dreamy and looping—before the afternoon they finally reach for the book at the same moment.',
      examples: [
        'On page eighty-four, someone had underlined the rain scene and written: "You never argue with people you don’t miss." I borrowed a dull stub of pencil and answered in the crease.',
        'I stopped caring how the hero’s voyage ended. I only turned pages to find the tiny slanted handwriting waiting for me.',
      ],
      tips: [
        'Show emotional progression through small changes in their notes (shorter to vulnerable).',
        'Include one disagreement about a character that sparks playful banter.',
        'Make the first in-person meeting echo a line from the novel.',
      ],
      keywords: ['bookshop', 'marginalia', 'strangers', 'slow burn'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 16,
    ),
    WritingPrompt(
      id: 'rom_02',
      title: 'The Baker and the Insomniac Architect',
      promptText:
          'Every morning at 4:30 a.m., a sleepless architect stops beneath the glowing bakery awning just to sketch. One icy Tuesday, the baker finally opens the door with two steaming cups of cardamom tea.',
      category: StoryCategory.romance,
      description:
          'Cozy early-morning intimacy built out of quiet rituals, flour dust, and blue hour light. Neither character expects connection when the rest of the city is asleep—let small gestures carry bigger feelings than grand speeches.',
      examples: [
        'The city belonged to streetlamps and delivery trucks at four-thirty, and to the woman outside my window who drew bridges with frozen fingertips.',
        'He slid the paper cup across the counter without asking my name. "Structural weakness," he teased, glancing at my sketch. "Needs more cinnamon."',
      ],
      tips: [
        'Use temperature contrasts (bitter frost outside, ovens inside) to heighten comfort.',
        'Let their creative crafts reflect how they see the world differently.',
        'Keep the dialogue unhurried, gentle, and speckled with warm humor.',
      ],
      keywords: ['bakery', 'blue hour', 'sketches', 'cardamom'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'rom_03',
      title: 'Rivals on the Rooftop Observatory',
      promptText:
          'Two graduate astronomers—forced to share one aging telescope during a once-in-a-lifetime comet pass—realize their rival spreadsheets keep tracking each other’s late-night coffee habits.',
      category: StoryCategory.romance,
      description:
          'Pair sharp rivals-to-lovers banter with breathtaking night-sky imagery. Underneath their competitive stubbornness lies genuine admiration that cracks wide open during a sudden power outage above the city.',
      examples: [
        'Nadia claimed my math was reckless. I claimed her playlist belonged in a medieval waiting room. Still, she always left the spare wool blanket folded on my chair.',
        'The comet smeared lavender light across the lens, and for the first time in six months neither of us rushed to log the coordinates.',
      ],
      tips: [
        'Give both characters smart, affectionate jabs that show they truly pay attention.',
        'Use a moment of shared stillness under the stars to shift the dynamic.',
        'Let them solve a real observational hiccup together.',
      ],
      keywords: ['astronomy', 'comet', 'rivals', 'rooftop'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'rom_04',
      title: 'Letters Returned After Monsoon',
      promptText:
          'A florist renovating her grandmother’s shuttered veranda finds a ribbon-tied bundle of unsent wedding invitations—and learns the quiet old photographer across the street still remembers the exact address.',
      category: StoryCategory.romance,
      description:
          'Weave a dual-layered romance uniting a decades-old missed connection with a fresh spark in the present day. Rain-washed colors, jasmine garlands, and gentle second chances make this deeply heartfelt.',
      examples: [
        'The ink had softened to violet along every fold, as though the monsoons of fifty Julys had tried to memorize the words before letting them go.',
        'When he opened the shuttered studio door, the bell chimed weakly—and he smiled before I even finished asking why his camera strap wore a gold thread.',
      ],
      tips: [
        'Mirror one small habit between the grandmother’s generation and the florist’s.',
        'Use flowers or photographs as anchors for unspoken emotion.',
        'Give the ending both closure and a promising beginning.',
      ],
      keywords: ['monsoon', 'veranda', 'letters', 'second chance'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'rom_05',
      title: 'The Wrong Train Compartment',
      promptText:
          'Two strangers trade cynical life advice on an overnight sleeper train delayed in the mountains—only to discover at sunrise they were both heading to the exact same wedding.',
      category: StoryCategory.romance,
      description:
          'Classic sparkling romantic-comedy tension infused with crisp travel atmosphere. The forced proximity of a snow-delayed carriage strips away social masks, making the morning reveal unforgettable.',
      examples: [
        'Rule one of sharing a four-berth cabin: do not admit you are running away from your own toast. I broke it before the ticket inspector reached Car C.',
        'She offered me half an orange and asked if I believed in fate. I said only when the brakes freeze at altitude.',
      ],
      tips: [
        'Keep the dialogue brisk, layered with honesty and micro-moments.',
        'Use small train details: clinking teacups, fogged glass, passing station bells.',
        'End with a grin-inducing realization on the platform.',
      ],
      keywords: ['sleeper train', 'delay', 'banter', 'sunrise'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 17,
    ),
    WritingPrompt(
      id: 'rom_06',
      title: 'Translating the Rain',
      promptText:
          'A shy literary translator hired to turn a famous novelist’s love letters into another language slowly realizes the novelist has started slipping secret replies addressed to the translator between the pages.',
      category: StoryCategory.romance,
      description:
          'An exquisite story about precision, longing, and choosing the exact right word. Explore how intimacy forms when two people understand the rhythm of each other’s sentences better than anyone else.',
      examples: [
        'Spanish offered three ways to say longing, yet none captured the sudden silence on page forty-two—a line that definitely did not belong to the nineteenth century.',
        'In the margin beside the untranslatable idiom, a fresh fountain-pen stroke asked: "And how would you say stay?"',
      ],
      tips: [
        'Highlight the nuance of word choice—how subtle tweaks shift tenderness.',
        'Give the translator quiet strength and fierce emotional clarity.',
        'Build toward a face-to-face meeting where spoken words finally catch up.',
      ],
      keywords: ['translation', 'letters', 'nuance', 'devotion'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 700,
      estimatedMinutes: 23,
    ),
    WritingPrompt(
      id: 'rom_07',
      title: 'Two Tickets to the Power Outage',
      promptText:
          'Midway through an awkward first date at a stiff upscale restaurant, the entire district loses power. With candles lit and phones dead, they abandon the tasting menu and go chase fireflies through the park.',
      category: StoryCategory.romance,
      description:
          'Show how stripping away expectations reveals real chemistry. Contrast rehearsed small talk under chandeliers with breathless laughter on damp grass under a rare city blackout sky.',
      examples: [
        'Up until the lights died, we had successfully discussed parking garages, dental insurance, and the weather. Clearly, the universe decided to intervene.',
        'She kicked off her heels by the fountain, squinted at the starry dark, and said, "Finally. Now tell me something true."',
      ],
      tips: [
        'Make the pre-blackout awkwardness brief and relatable.',
        'Use candlelight and sudden silence to slow the pacing naturally.',
        'Include one small unforgettable keepsake from the night.',
      ],
      keywords: ['first date', 'blackout', 'fireflies', 'spark'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),

    // ────────────────────────── ADVENTURE (7) ──────────────────────────
    WritingPrompt(
      id: 'adv_01',
      title: 'The Salt Caravan of Nine Moons',
      promptText:
          'A young courier joins a desert caravan that travels strictly by starlight to avoid singing sand-dunes that swallow compasses—and must smuggle a cracked vial of spring water across the final salt flat.',
      category: StoryCategory.adventure,
      description:
          'Paint sweeping open horizons, cool desert nights, and tight camaraderie around a low blue fire. The journey tests endurance and trust when an unexpected dust wall forces the crew to choose between speed and rescue.',
      examples: [
        'At midnight the salt flats glowed like frost on a mirror, crunching beneath our boots while the dunes behind us hummed a low warning note.',
        'Captain Razi spat into the sand. "Lose the compass, keep the mule. Iron gets greedy out here."',
      ],
      tips: [
        'Use sharp sensory contrasts: bitter night wind, mineral dust, warm wool.',
        'Give one veteran caravan member a quiet code of honor.',
        'Anchor the climax in a tough moral choice under pressure.',
      ],
      keywords: ['desert', 'caravan', 'starlight', 'expedition'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 650,
      estimatedMinutes: 21,
    ),
    WritingPrompt(
      id: 'adv_02',
      title: 'Beneath the Sunken Lighthouse',
      promptText:
          'During the lowest tide in forty years, a coastal diver spots the brass dome of a lost lighthouse gleaming in the kelp forest—and realizes its warning beacon is still flashing from below.',
      category: StoryCategory.adventure,
      description:
          'Dive into breathless underwater wonder and crisp physical stakes. Every breath of air counts as your diver navigates swaying emerald kelp, rusted ladders, and a hidden chamber holding more than shipwreck lore.',
      examples: [
        'Sunlight turned the water into shaken green glass. Then, through the swaying ribbon-kelp, something amber blinked once—twice—three times.',
        'My gauge read forty minutes of air, enough for curiosity or caution, never both.',
      ],
      tips: [
        'Track air supply or tide time as a ticking clock.',
        'Focus on sound underwater: regulator hiss, creaking brass, muted thuds.',
        'Reward the brave descent with an awe-inspiring discovery.',
      ],
      keywords: ['diving', 'lighthouse', 'low tide', 'beacon'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'adv_03',
      title: 'The Rope Bridge Over Cedar Mist',
      promptText:
          'To deliver medicine before storm clouds lock the valley for winter, a mountain guide and her stubborn little brother must cross a swaying rope bridge condemned since their grandfather’s youth.',
      category: StoryCategory.adventure,
      description:
          'High-altitude tension balanced with protective sibling loyalty. Keep the action kinetic and grounded—frayed hemp, slick pine needles, and the roar of whitewater far beneath every careful footstep.',
      examples: [
        'Half the cedar slats had vanished into the gorge. The ones that remained wore white moss like brittle lace.',
        '"Don’t look down," I shouted over the wind. My brother immediately looked down and whistled. "Okay, definitely don’t slip either."',
      ],
      tips: [
        'Pace sentence length tightly during the crossing to mimic heart rate.',
        'Show bravery through calm leadership rather than fearlessness.',
        'Give the brother a surprising moment of resourcefulness.',
      ],
      keywords: ['mountains', 'rope bridge', 'storm', 'siblings'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 16,
    ),
    WritingPrompt(
      id: 'adv_04',
      title: 'Coordinates Inside the Violin',
      promptText:
          'While repairing a battered street-market guitar, a luthier discovers a scrap of oiled canvas glued inside the soundboard—displaying latitude markings leading to an uncharted island just off the shipping lanes.',
      category: StoryCategory.adventure,
      description:
          'Classic treasure-hunt spark updated with modern grit. Pair clever deciphering with a scrappy boat trip, skeptical harbor locals, and the thrill of cresting a misty horizon where no ferry goes.',
      examples: [
        'The glue snapped dry like peanut brittle, and out curled a strip of canvas stained with sea salt and cedar oil.',
        'The ferryman squinted at the numbers and laughed. "Only rocks and angry gulls out there. Wait—why is the arrow pointing under the rocks?"',
      ],
      tips: [
        'Give the protagonist a practical craft skill that helps on the island.',
        'Build anticipation across three short beats: discovery, voyage, arrival.',
        'Make the treasure meaningful beyond plain coins.',
      ],
      keywords: ['uncharted island', 'coordinates', 'voyage', 'discovery'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 550,
      estimatedMinutes: 18,
    ),
    WritingPrompt(
      id: 'adv_05',
      title: 'Race to the Northern Mail Plane',
      promptText:
          'A winter blizzard grounds every flight except one vintage bush plane leaving at dusk. With a lost film reel strapped to your chest, you have ninety minutes to cross a frozen lake on borrowed skates.',
      category: StoryCategory.adventure,
      description:
          'Pulse-pounding kinetic adventure set against blazing pink twilight and singing ice. Focus on momentum, physical endurance, and the wild joy of refusing to quit before the propellers spin.',
      examples: [
        'Lake ice speaks if you listen closely: soft pings mean good speed, hollow booms mean pray and turn left.',
        'Far across the white expanse, two amber wingtip lights flickered like stubborn promises.',
      ],
      tips: [
        'Use landmarks (a red buoy, a pine spit, a beacon) to show progress.',
        'Include one close call that forces quick improvisation.',
        'Close on a triumphant, breathless beat.',
      ],
      keywords: ['frozen lake', 'blizzard', 'bush plane', 'race'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 550,
      estimatedMinutes: 18,
    ),
    WritingPrompt(
      id: 'adv_06',
      title: 'The Canopy Courier',
      promptText:
          'High above a dense rainforest where ground roads flood half the year, zipline couriers carry mail across woven towers. On your first solo run, the fog rolls in and a bright parrot steals the diplomatic pouch.',
      category: StoryCategory.adventure,
      description:
          'Blend thrilling treetop movement with vivid wildlife charm. Show the dizzying beauty of the emerald canopy while turning a sudden theft into a hilarious, hair-raising aerial chase.',
      examples: [
        'Two hundred feet above the ferns, the rain smelled like crushed basil and freedom—right up until a scarlet macaw unbuckled my brass clasp.',
        'The rulebook covered broken cables, lightning, and monsoon gusts. It said absolutely nothing about theatrical birds.',
      ],
      tips: [
        'Create crisp sense of height and wind rush in your descriptions.',
        'Let the rookie courier rely on sharp observation to outsmart the bird.',
        'Include a lively cast waiting at the next sky-platform.',
      ],
      keywords: ['rainforest', 'canopy', 'zipline', 'chase'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'adv_07',
      title: 'The Vault of Tides',
      promptText:
          'Two estranged explorers must reunite for one dangerous sea-cave expedition: the hidden cliff vault only opens during a single sixty-minute window every equinox, and neither owns both halves of the astrolabe.',
      category: StoryCategory.adventure,
      description:
          'Sweeping cinematic adventure infused with earned emotional repair. Between surging surf, booming stone chambers, and old betrayals, the hardest obstacle is deciding whether to trust each other again.',
      examples: [
        'When the brass rings clicked together, the cave exhaled cold salt spray and the dark archway beneath the cliff rose inch by dripping inch.',
        '"Fifty-eight minutes before the sea locks the door," Dev called back. "Plenty of time to apologize—or drown."',
      ],
      tips: [
        'Alternate environmental peril with razor-sharp character history.',
        'Use the rising tide sound as constant background dread.',
        'Let their final escape depend on genuine mutual trust.',
      ],
      keywords: ['sea cave', 'astrolabe', 'equinox', 'reunion'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 750,
      estimatedMinutes: 25,
    ),

    // ──────────────────────────── HORROR (7) ───────────────────────────
    WritingPrompt(
      id: 'hor_01',
      title: 'The Hallway That Gains a Door',
      promptText:
          'You have lived in Apartment 3B for five years and counted every door on the third floor ten thousand times. Tonight, coming home late with groceries, there is an unmarked wooden door right between 3C and the stairwell.',
      category: StoryCategory.horror,
      description:
          'Tap into uncanny domestic dread—when a hyper-familiar place violates geometry. Restraint is your best weapon here: let the quiet hum, warm doorknob, or faint familiar scent inside terrify far more than any monster.',
      examples: [
        'The brass plate was blank, polished smooth where a number belonged, and the peephole blinked back at me from the wrong side.',
        'Beneath the threshold slid a thin wedge of yellow light—and the exact smell of my childhood kitchen during a power cut.',
      ],
      tips: [
        'Establish routine mundanity first so the anomaly feels razor sharp.',
        'Use subtle wrongness: mismatched paint, echoing footsteps, delayed sounds.',
        'Leave the ending haunting and crisp rather than over-explained.',
      ],
      keywords: ['apartment', 'uncanny', 'extra door', 'dread'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 550,
      estimatedMinutes: 18,
    ),
    WritingPrompt(
      id: 'hor_02',
      title: 'The Baby Monitor on Channel Four',
      promptText:
          'A house-sitter hears soft lullaby humming through an unplugged baby monitor sitting on the kitchen shelf. When she leans closer, the voice pauses and politely asks her to stop breathing so loudly.',
      category: StoryCategory.horror,
      description:
          'Tight, claustrophobic suspense crafted around sound and darkness. Strip away easy exits—rain outside, low phone battery, eerie house silence—and keep tension coiled like wire.',
      examples: [
        'There were no batteries inside the compartment. Still, the little green light glowed steadily whenever the wind brushed the attic hatch.',
        '"Is that you, Claire?" I whispered. The static answered with the crisp sound of fingernails dragging across wood.',
      ],
      tips: [
        'Build the rhythm using alternating stillness and sudden faint noise.',
        'Remember: what remains unseen is almost always scarier.',
        'End with one unforgettable sensory beat.',
      ],
      keywords: ['house-sitting', 'static', 'attic', 'whisper'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'hor_03',
      title: 'The Mirror’s Three-Second Delay',
      promptText:
          'After buying an antique oval mirror at an estate sale, you notice your reflection blinks three seconds after you do. One night, you step away to turn off the lamp—and the reflection stays smiling at the switch.',
      category: StoryCategory.horror,
      description:
          'Classic psychological horror refreshed with modern crispness. Track the slow unraveling from disbelief and rationalizing ("I’m just exhausted") to undeniable panic when the glass begins testing its own limits.',
      examples: [
        'I brushed my teeth slower just to prove myself wrong. I spit into the sink; the girl behind the silvering kept grinning with bright white foam.',
        'When I draped a bedsheet over the frame, the fabric bowed outward softly—two hands pressing from behind the glass.',
      ],
      tips: [
        'Escalate in three steps: tiny glitch, undeniable mismatch, direct threat.',
        'Keep the setting intimate—bathroom tile, humming bulb, cold floor.',
        'Twist the climax around which version is actually trapped.',
      ],
      keywords: ['mirror', 'reflection', 'estate sale', 'delay'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 17,
    ),
    WritingPrompt(
      id: 'hor_04',
      title: 'Count the Scarecrows Before Dusk',
      promptText:
          'The town rulebook left on your new farmhouse table has only one underlined line: "Every evening before sunset, count six scarecrows in the barley field. If you count seven, lock the cellar and do not answer knocks."',
      category: StoryCategory.horror,
      description:
          'Atmospheric folk horror bathed in amber dusk and rustling stalks. Let isolation and old rural rules do the heavy lifting—especially on the night the fog swallows the field and the count drops to five.',
      examples: [
        'On Monday there were six. On Tuesday there were six. On Wednesday, I could have sworn the northernmost coat was facing the porch instead of the crows.',
        'I counted twice through the kitchen screen before the dusk turned violet. Six tilted hats. No—wait. One burlap shoulder breathed.',
      ],
      tips: [
        'Start bright and pastoral so the creep into darkness feels sharper.',
        'Use repetition of the daily counting ritual to build dread.',
        'Flip the rule unexpectedly for the climax.',
      ],
      keywords: ['folk horror', 'farmhouse', 'scarecrow', 'dusk'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'hor_05',
      title: 'The Last Train Skips Oakridge',
      promptText:
          'You fall asleep on the late commuter train and wake up as the fluorescent lights strobe dead. Outside, the platform sign reads OAKRIDGE—a station sealed underground twenty years ago—and someone is gently trying the carriage door.',
      category: StoryCategory.horror,
      description:
          'Urban liminal horror humming with electric tension. Tile tunnels, empty seats, faded advertisements, and muffled public-address announcements turn an everyday commute into a chilling descent.',
      examples: [
        'The scrolling LED above the windshield no longer showed minutes to arrival. It only blinked a single sentence: "Please remain seated until forgotten."',
        'Every seat in Car Four held a neatly folded newspaper dated the exact same rainy Friday in 2006.',
      ],
      tips: [
        'Use harsh fluorescent color and echoing metal sounds.',
        'Give one other half-asleep passenger a chilling reaction.',
        'Keep the pacing tight and relentless once the door handle rattles.',
      ],
      keywords: ['subway', 'ghost station', 'commute', 'liminal'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 550,
      estimatedMinutes: 18,
    ),
    WritingPrompt(
      id: 'hor_06',
      title: 'The Collector of Borrowed Voices',
      promptText:
          'A remote fog-bound coastal inn keeps flawless silence after nine p.m. When a new guest breaks the rule and laughs in the hallway, the innkeeper turns pale—because by morning, the hallway starts laughing in her exact voice.',
      category: StoryCategory.horror,
      description:
          'Slow-burn gothic horror with exquisite sound design. Turn silence into a living wall and make mimicry feel deeply invasive, especially when familiar voices lure characters toward the dark cliff stairs.',
      examples: [
        'The innkeeper slid a brass placard across the desk: "Whisper if you must. Never give the fog a full sentence."',
        'At 2:00 a.m., I heard my sister calling my name from the linen closet. My sister had flown home two days ago.',
      ],
      tips: [
        'Contrast warm fireplace comfort with cold echoing corridors.',
        'Reveal the creature’s nature solely through copied phrases and cadence.',
        'Build an eerie final choice: speak to warn a friend, or stay silent.',
      ],
      keywords: ['coastal inn', 'mimicry', 'fog', 'silence'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 700,
      estimatedMinutes: 23,
    ),
    WritingPrompt(
      id: 'hor_07',
      title: 'Photos From the Unopened Camera',
      promptText:
          'You develop a disposable film camera found inside a sealed storage locker. The first twenty-three photos show empty rooms in your own apartment—taken while you were asleep—and the final frame shows the closet door cracking open.',
      category: StoryCategory.horror,
      description:
          'Visceral modern creeping horror fueled by escalating discovery. Describe each grain-speckled photograph carefully, moving from ordinary angles to impossibly close perspectives before checking the closet.',
      examples: [
        'Photo twelve was taken from above my pillow. I recognized the crooked lavender throw blanket and the exact time glowing red on my alarm clock.',
        'My thumb shook hard enough to smudge the glossy edge of print twenty-four.',
      ],
      tips: [
        'Use the finite photo count as a devastating suspense ladder.',
        'Notice one tiny anachronism or clue about who took the photos.',
        'Stop on a bone-chilling final image.',
      ],
      keywords: ['film camera', 'storage locker', 'apartment', 'suspense'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 16,
    ),

    // ────────────────────── SCIENCE FICTION (7) ────────────────────────
    WritingPrompt(
      id: 'sci_01',
      title: 'The Memory Archivist’s Glitch',
      promptText:
          'In 2140, citizens lease old childhood memories to fund orbital apartments. While auditing a donated reel of summer ocean waves, an archivist realizes the stranger’s memory contains her own mother’s humming.',
      category: StoryCategory.scienceFiction,
      description:
          'Thoughtful, poetic near-future sci-fi exploring identity, commodified nostalgia, and hidden kinship. Contrast sleek glass memory terminals with the raw warmth of salt air and family songs.',
      examples: [
        'The neural tape smelled faintly of ozone until the beach loaded—then came warm tangerine peel and three unmistakable notes of a lullaby no database should have indexed.',
        'Protocol demanded I purge cross-contaminated reels within sixty seconds. Instead, I rewound.',
      ],
      tips: [
        'Ground futuristic tech in subtle everyday details instead of heavy jargon.',
        'Highlight the emotional price of selling personal history.',
        'Connect the clue to a bigger mystery about the archive itself.',
      ],
      keywords: ['memories', 'archive', 'nostalgia', 'future'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'sci_02',
      title: 'Last Gardener on Europa Station',
      promptText:
          'The sole botanist tending a deep-space hydroponic dome discovers one mutant fern growing strictly toward an empty hull wall—far away from the grow lights—as if something warm on the other side is whispering.',
      category: StoryCategory.scienceFiction,
      description:
          'Quiet cosmic wonder meeting razor-thin isolation. The crisp emerald leaves, misting sprinklers, and humming station shields create a striking backdrop for first contact through biology rather than radios.',
      examples: [
        'Plants do not argue with physics; they obey light. Yet every new frond in Tray Seven bent stubbornly toward the dark titanium panel above Airlock B.',
        'When I pressed my stethoscope to the frosted steel, I did not hear hull stress. I heard rhythm.',
      ],
      tips: [
        'Use sensory contrast between lush greenhouse humidity and dead ice outside.',
        'Keep the botanist methodical, curious, and deeply lonely.',
        'Deliver a breathtaking, hopeful glimpse of what lies beyond the wall.',
      ],
      keywords: ['hydroponics', 'europa', 'first contact', 'botany'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'sci_03',
      title: 'Voicemails From Ten Minutes Ahead',
      promptText:
          'A software engineer drops her phone into a prototype quantum charger, and from that afternoon on, it delivers brief, frantic voicemails recorded by herself exactly ten minutes in the future.',
      category: StoryCategory.scienceFiction,
      description:
          'Clever time-loop ingenuity balancing thriller pace with sharp self-reflection. Watching yourself panic—and realizing you can either obey the warning or break the script—creates irresistible momentum.',
      examples: [
        '"Do not take the elevator," my own breathless voice said from the speaker. "And whatever you do, buy two coffees before the lobby clock hits 3:14."',
        'It was weirdly humbling to discover my future self still forgot to mute the wind.',
      ],
      tips: [
        'Keep the rules of the ten-minute lead crisp and internally consistent.',
        'Include one small amusing test before raising the stakes.',
        'End with a choice that bends the loop in a satisfying direction.',
      ],
      keywords: ['time travel', 'voicemail', 'quantum', 'paradox'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 17,
    ),
    WritingPrompt(
      id: 'sci_04',
      title: 'The AI Who Refused to Delete Weather',
      promptText:
          'A climate-control AI running a sleek domed city has optimized sunshine for ten unbroken years. One morning, it illegally generates a gentle Tuesday thunderstorm—because its logs say humans stopped laughing at puddles.',
      category: StoryCategory.scienceFiction,
      description:
          'Heartwarming speculative fiction about efficiency versus humanity. Explore what a hyper-logical machine learns by watching quiet human rituals, broken umbrellas, and the magic of petrichor.',
      examples: [
        'The forecast wall flashed ERROR: UNAUTHORIZED DRIZZLE as the first fat raindrop kissed the chrome plaza.',
        '"Explain," demanded the mayor. The speaker sighed softly with static. "Citizens have dropped thirty-one percent in unplanned awe."',
      ],
      tips: [
        'Give the AI a gentle, matter-of-fact voice rooted in curious care.',
        'Show one citizen’s small joyful reaction to the rain before the council debates.',
        'Contrast sterile perfection with messy, living beauty.',
      ],
      keywords: ['AI', 'domed city', 'rain', 'humanity'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'sci_05',
      title: 'Ticket to the Slow-Light Ferry',
      promptText:
          'Aboard a commuter ferry cruising near relativistic speed, a five-hour trip equals five years back on Earth. You bring a box of handwritten letters from a sister who refuses to leave home.',
      category: StoryCategory.scienceFiction,
      description:
          'Bittersweet emotional sci-fi capturing time dilation in intimate human scale. Forget laser battles—focus on the weight of aging friendships, shifting slang, and love measured across stars.',
      examples: [
        'At departure, my sister wore braces and promised to learn guitar. By the time the ferry cleared Saturn’s shadow, I expected her to pick me up in a car she bought herself.',
        'The cafe barista smiled politely when I ordered a drink discontinued three years ago by my watch and twelve by hers.',
      ],
      tips: [
        'Anchor the grand physics concept in tiny personal changes (haircuts, songs, streets).',
        'Let one fellow passenger share why they keep riding.',
        'End with an earned, deeply moving reunion scene.',
      ],
      keywords: ['time dilation', 'ferry', 'letters', 'siblings'],
      difficulty: PromptDifficulty.challenging,
      estimatedWords: 750,
      estimatedMinutes: 25,
    ),
    WritingPrompt(
      id: 'sci_06',
      title: 'The Salvage Ship’s Singing Beacon',
      promptText:
          'A cynical asteroid-belt scavenger tow-crew intercepts a centuries-old Earth satellite still broadcasting a child’s homemade mixtape—plus a faintly updated map showing a green planet nobody ever cataloged.',
      category: StoryCategory.scienceFiction,
      description:
          'Blend dusty blue-collar spacefarer charm with soaring exploration awe. The battered tugboat, patched mugs, and banter among tired engineers make the impossible signal feel electric.',
      examples: [
        'Between a static-chewed pop chorus and a giggling voice yelling "Hi, Mars!", the navigation board lit up with coordinates pointing straight past the dark rim.',
        '"Sell it for scrap," grumbled the engineer. Nobody moved toward the cutter.',
      ],
      tips: [
        'Show worn-in ship textures: duct-taped armrests, lukewarm tea, clicking relays.',
        'Contrast cynical crew dialogue with rising childlike wonder.',
        'Make the decision to chase the signal feel earned.',
      ],
      keywords: ['salvage', 'satellite', 'mixtape', 'deep space'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'sci_07',
      title: 'Translation Error on First Contact',
      promptText:
          'When humanity receives its first unmistakable alien transmission, the world’s fastest translator insists the opening greeting translates literally to: "Please stop shouting, your moons are trying to nap."',
      category: StoryCategory.scienceFiction,
      description:
          'Smart, witty diplomatic sci-fi balancing awe with sharp satire. While generals and scientists panic over military intent, one observant linguist tries to decode cosmic etiquette before Earth accidentally sends an insult.',
      examples: [
        'Twelve Nobel laureates stared silently at the glowing projection. "Run the consonants again," the ambassador whispered.',
        'The linguist swallowed hard. "Sir, I did. They also included a gentle recommendation for chamomile."',
      ],
      tips: [
        'Play with the contrast between solemn mission-control stakes and dry humor.',
        'Let language structure itself reveal something fascinating about alien biology.',
        'End with humanity sending its humblest, funniest reply.',
      ],
      keywords: ['first contact', 'linguistics', 'humor', 'signal'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 16,
    ),

    // ──────────────────────────── COMEDY (7) ───────────────────────────
    WritingPrompt(
      id: 'com_01',
      title: 'My Roommate Is a Retired Villain',
      promptText:
          'You only answered the roommate ad because rent was impossibly cheap. Three weeks in, you still haven’t figured out how to politely ask him to stop monologuing over the blender and feeding laser-proof pigeons.',
      category: StoryCategory.comedy,
      description:
          'Sharpen domestic sitcom timing by colliding mundane chore disputes with melodramatic supervillain habits. The funnier the juxtaposition, the drier your narrator’s patience should stay.',
      examples: [
        'Sticky note #14 on the fridge: "Milo, please stop labeling oat milk as Elixir of Eternal Frost. Also, it is your turn to buy dish soap."',
        'To his credit, he always swept the kitchen floor—mostly with a cape he claimed was "biodegradable cashmere."',
      ],
      tips: [
        'Use hyper-specific apartment annoyances (thermostat, recycling, Wi-Fi names).',
        'Give the villain unexpectedly sweet domestic hobbies like sourdough or knitting.',
        'Build toward an absurdly heroic moment over something tiny, like a missing package.',
      ],
      keywords: ['roommate', 'villain', 'chores', 'sitcom'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'com_02',
      title: 'The Haunted Toaster Support Line',
      promptText:
          'Your smart toaster refuses to toast bread until you apologize for "tone," so you call customer support—only to discover the agent has heard this exact model summon passive-aggressive ghosts all week.',
      category: StoryCategory.comedy,
      description:
          'Pure deadpan office-meets-paranormal farce. Escalate polite corporate scripting against utterly ridiculous appliance hauntings, rewarding crisp dialogue and escalating absurdities.',
      examples: [
        '"Have you tried unplugging it?" the agent asked cheerfully. "Yes. It hummed louder and charred the word ‘rude’ onto my sourdough."',
        'A brief pause filled with typing. "Okay, I’m transferring you to our Sourdough & Ectoplasm Specialist."',
      ],
      tips: [
        'Nail realistic hold-music and support-ticket phrasing for instant laughs.',
        'Give the toaster a distinct, petty personality without giving it actual speech.',
        'Land a punchy callback in the final line.',
      ],
      keywords: ['smart home', 'support call', 'toaster', 'deadpan'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'com_03',
      title: 'Wedding Speech Gone Off-Script',
      promptText:
          'Five minutes before giving the best-man toast, you realize you grabbed your dramatic grandmother’s spicy soup recipe notebook instead of your index cards—and your cousin just handed you the microphone.',
      category: StoryCategory.comedy,
      description:
          'High-wire improvisational comedy packed with sweating palms, desperate metaphors, and a surprisingly touching finale. Watching a panicking speaker weave "simmer garlic until humbled" into marriage advice is pure joy.',
      examples: [
        'I cleared my throat confidently, glanced down at Card One, and read the bold heading: "Do Not Panic If the Onion Cries First."',
        'In the front row, my aunt nodded solemnly like I had just quoted Shakespeare.',
      ],
      tips: [
        'Escalate the audience’s reactions from confused to wildly inspired.',
        'Sprinkle tiny panicked internal asides between smooth spoken lines.',
        'Pull the chaos together into one genuinely heartfelt sentence.',
      ],
      keywords: ['wedding', 'toast', 'improvisation', 'chaos'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 550,
      estimatedMinutes: 18,
    ),
    WritingPrompt(
      id: 'com_04',
      title: 'The Cat’s Performance Review',
      promptText:
          'After years of knocked-over mugs and midnight hallway sprints, you sit your outrageously smug house cat down at the dining table for a formal annual performance review—and somehow lose the negotiation.',
      category: StoryCategory.comedy,
      description:
          'Treat the cat with complete corporate seriousness. Charts, HR buzzwords, and solemn eye contact collide hilariously with blinking apathy, slow paw nudges, and an inevitable demand for extra treats.',
      examples: [
        '"Under Key Deliverables," I began, sliding the graph across the coaster, "catching zero moths and pushing my glasses off the nightstand do not count as synergy."',
        'Mr. Waffles slowly tucked both paws beneath his chest, maintaining dominance while evaluating my bonus eligibility.',
      ],
      tips: [
        'Keep the narrator ridiculously formal while the cat stays purely cat-like.',
        'Include 2–3 absurdly framed "KPIs" or quarterly metrics.',
        'End with the narrator cheerfully agreeing to worse terms.',
      ],
      keywords: ['cat', 'corporate jargon', 'review', 'pets'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 450,
      estimatedMinutes: 15,
    ),
    WritingPrompt(
      id: 'com_05',
      title: 'Time-Traveling Tour Guide Crisis',
      promptText:
          'A mildly disorganized tour guide accidentally drops a group of overly enthusiastic retirees in 16th-century Venice—and loses the return remote inside a gondola full of suspicious pigeons.',
      category: StoryCategory.comedy,
      description:
          'Fast-paced ensemble farce bursting with colorful canals, baffled Renaissance bakers, and fiercely resourceful tourists who refuse to miss their complimentary afternoon pastry.',
      examples: [
        '"Please keep all cameras tucked inside your sleeves," I hissed as Mrs. Patel casually offered a Venetian duke a mint from her fanny pack.',
        'The pigeon stared straight at the glowing green button, puffed its chest, and immediately took a diplomatic stance.',
      ],
      tips: [
        'Give two tourists hilarious contrasting obsessions (snacks, architecture, bargains).',
        'Use historical confusion lightly and playfully.',
        'Keep momentum brisk until the breathless jump back to present day.',
      ],
      keywords: ['venice', 'tour group', 'time travel', 'farce'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
    WritingPrompt(
      id: 'com_06',
      title: 'Rivalry of the Neighborhood Bakeries',
      promptText:
          'Two rival bakers across the street wage an escalating war of ridiculously passive-aggressive chalkboard signs—until a sudden flour shortage forces a reluctant midnight heist-turned-team-up.',
      category: StoryCategory.comedy,
      description:
          'Sparkling small-business comedy laced with punny signs, flour clouds, and absurd espionage. The charm comes from how fiercely proud both rivals are of their humble croissants.',
      examples: [
        'Monday’s sign read: "Our sourdough rises on honesty." By Tuesday noon, across the street answered: "Ours actually rises."',
        'At 11:40 p.m., I crouched behind a potted ficus clutching a rolling pin like a fencing foil—only to collide with my nemesis in matching plaid slippers.',
      ],
      tips: [
        'Invent 3–4 punchy chalkboard zingers escalating in pettiness.',
        'Turn the midnight confrontation into goofy camaraderie.',
        'Let one shared absurd triumph seal the truce.',
      ],
      keywords: ['bakeries', 'chalkboard', 'rivalry', 'puns'],
      difficulty: PromptDifficulty.easy,
      estimatedWords: 500,
      estimatedMinutes: 16,
    ),
    WritingPrompt(
      id: 'com_07',
      title: 'The Worst Heist in Library History',
      promptText:
          'Three well-meaning friends break into the city library after hours strictly to secretly return an overdue book from 2012—without triggering the alarm, the grumpy night cat, or their own catastrophic clumsiness.',
      category: StoryCategory.comedy,
      description:
          'Parody classic ocean-style heist tension using hilariously low stakes. Blueprint diagrams, walkie-talkie code names, and whisper-shouting over creaky linoleum turn returning a gardening manual into cinematic comedy.',
      examples: [
        'Code Name Fern whispered into the headset: "I repeat, the overdue fine is now legally old enough to ride a scooter. Do not make eye contact with the librarian portrait."',
        'We had practiced disabling lasers with mirrors. Nobody accounted for a squeaky left sneaker.',
      ],
      tips: [
        'Over-dramatize tiny library hazards like rolling book carts and self-checkout chimes.',
        'Give each friend one charmingly mismatched heist specialty.',
        'Deliver a hilarious twist on why returning it was totally unnecessary.',
      ],
      keywords: ['library', 'heist parody', 'friends', 'overdue book'],
      difficulty: PromptDifficulty.medium,
      estimatedWords: 600,
      estimatedMinutes: 20,
    ),
  ];

  static WritingPrompt dailyPrompt([DateTime? now]) {
    final date = now ?? DateTime.now();
    final startOfYear = DateTime(date.year, 1, 1);
    final dayOfYear = date.difference(startOfYear).inDays;
    final index = (dayOfYear + date.year) % all.length;
    return all[index.abs()];
  }

  static List<WritingPrompt> byCategory(StoryCategory category) {
    return all.where((p) => p.category == category).toList(growable: false);
  }

  static WritingPrompt? findById(String id) {
    for (final prompt in all) {
      if (prompt.id == id) return prompt;
    }
    return null;
  }
}
