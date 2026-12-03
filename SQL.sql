/* DROP TABLE IF EXISTS Author; */
/* DROP TABLE IF EXISTS Article;  */
/* DROP TABLE IF EXISTS Category; */
/* DROP TABLE IF EXISTS ArticleWriters; */
/* DROP TABLE IF EXISTS Art_Cat;  */

PRAGMA foreign_keys = ON;

/* CREATE TABLE Author (
    AuthorID INTEGER PRIMARY KEY,
    firstName TEXT NOT NULL,
    lastName TEXT NOT NULL
); */


/* CREATE TABLE Article (
    ArticleID INTEGER PRIMARY KEY, 
    Title TEXT NOT NULL,
    description TEXT NOT NULL,
    content TEXT NOT NULL,
    publishedAt TEXT NOT NULL
);  */

/* CREATE TABLE Category (
    CategoryID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    active BOOLEAN
); */ 

/* CREATE TABLE ArticleWriters (
    AuthorID INTEGER NOT NULL REFERENCES Author(AuthorID),
    ArticleID INTEGER NOT NULL REFERENCES Article(ArticleID),
    PRIMARY KEY (ArticleID, authorID)
    ); */

/* CREATE TABLE Art_Cat (
    ArticleID INTEGER NOT NULL REFERENCES Article(ArticleID),
    CategoryID INTEGER NOT NULL REFERENCES Category(CategoryID),
    PRIMARY KEY (ArticleID, CategoryID)
    ); */


/* INSERT INTO Author (AuthorID, firstName, lastName)
    VALUES 
    (1, "Vittoria", "Traverso"),
    (2, "Emil", "Frost"),
    (3, "Mikkel", "Poulsen"),
    (4, "Nova", "Sewerin");
 */

/* INSERT INTO Article (ArticleID, Title, description, content, publishedAt)
    VALUES 
    (1, '"It''s like a vacation for the soul": The Italian hotel where guests live like monks',

    'Set deep in a protected forest and built atop a 14th-Century hermitage, this mountain retreat doesn''t 
    offer wi-fi, TV or mobile reception – which is exactly the point.',

    '"After you hear the gong, you can no longer talk," says yoga instructor Benedetta Martino softly, cloaked in shadows as she leads the other guests and I past a thick curtain into the vault-like stone dining room. "You can break the silence only after the end of the meal."
    It''s a chilly evening in November, and I am about to experience one of the nightly rituals of Eremito, a remote hotel in Umbria, Italy that''s built atop the foundations of a 14th-Century hermitage and set within a 3,000-hectare (7,415-acre) protected forest. Every evening, guests are served a four-course meal in a candle-lit refectory. Like the monks who once lived here, diners are asked to eat in complete silence.
    Thanks to its dense woods, rolling hills and crashing waterfalls, Umbria is known as "the green heart of Italy". The region is often described as a wilder, quieter version of its more-touristed neighbour, Tuscany, and it''s also home to one of Italy''s most spiritually significant sites: Assisi.
    It was here that Saint Francis established his namesake religious order based on prayer and charity in 1209. Between the 11th and the 13th Centuries, more than 300 monasteries were established in the region. These religious communities left a deep mark on Umbria''s landscape and its identity, and today, several of these former monasteries have been transformed into hotels.
    But Eremito isn''t just a hermitage-turned-hotel. It''s one of the only hotels in Umbria that invites guests to disconnect from the outside world and embrace a way of life inspired by the region''s monastic traditions.
    Guests stay in minimalist stone-built celluzze (cells) equipped with just a single bed, a small desk, a notebook and a pen. There is no wi-fi, TV or mobile reception and visitors are encouraged to switch off their digital devices for the duration of their stay. Meals are communal, including the silent dinner, but guests spend much of the day alone, reading, journaling, speaking quietly to one another or exploring the forested hills of the surrounding Mount Peglia, a Unesco Biosphere Reserve located around an extinct volcano.
    Embracing the monastic life
    On my first night, I make my way from my 9-sq-m (100-sq-ft) cell along a dimly lit corridor lined with rugs and dried flower petals to the communal dining hall. As in monasteries, tables are arranged with diners sitting on one side of a thick wooden table facing a row of candles. I sit at the end of a table, somewhat relieved to have only one person next to me.
    I soon find that eating in silence next to a stranger can be a rather awkward experience. The sounds of chewing, biting and sipping feel amplified. The starter, a salad of local endive, walnuts and grated pecorino, proves especially crunchy, while the first course, a squash and chestnut soup garnished with thyme, makes me self-conscious about my slurping. But as the dinner unfolds, I find myself less preoccupied with the culinary soundtrack and more tuned into the experience.
    Without the distraction of talking, I fully absorb the flavour and texture of each dish. I marvel at the soup''s velvety consistency and the aromatic notes of thyme. Silence also seems to stretch time.
    "That''s why I created this place," says Marcello Murzilli, who founded Eremito in 2009. "After spending time [abroad], I came back to Rome and found that people were living at an increasingly faster pace," he explains. "Living so fast can make you take everything for granted and forget what''s essential." 
    After spending time in monasteries elsewhere in Italy, Murzilli made his way to the slopes of Mount Peglia and discovered the ruins of this 14th-Century hermitage near the hilltop town of Parrano, some 80km (50 miles) south-west of Assisi. 
    "The view from here was just incredible," he says. "I knew right away I had found my spot."
    The rebirth of an ancient tradition
    Umbria is known for its stunning hilltop towns perched atop rolling hills, and much of this is because of its monastic past. According to Stefano Bertocci, a professor of architecture at the University of Florence, many of Umbria''s monasteries and convents are located in eremi (remote hilltop locations that were considered sacred places). In these secluded corners, friars and monks lived communally and followed a specific set of precepts – including good stewardship of the land.
    "[Monks] were at [the] heart of what we would now call a sustainable economy based on local resources," Bertocci says. Laypeople soon started to settle near monasteries to take part in monastic-led agricultural activities, such as olive milling, winemaking and chestnut harvesting, he adds, leading to the establishment of many of the region''s hilltop settlements.
    Like the monasteries that inspired it, Eremito is also designed to make the most of local resources. It generates power through geothermal energy and solar panels. Food and herbs are grown in a local organic garden, while water is sourced from a nearby spring – all of which adds to the overall simplicity and stillness of the place. Without the humming of generators or buzzing of electrical wires, you can really "hear" the landscape. In fact, the first thing that struck me upon arriving was the deep sense of peace and quiet. All I could hear were some owls hooting and the wind blowing in the trees.
    Outside my cell, I notice most visitors are absorbed in books, journaling or simply soaking in the pale November sun. I soon venture into the hotel''s garden and walk through the herb garden, noticing how the lack of noise or digital distraction allows me to fully take in the scent of rosemary, sage and thyme.
    Murzilli explains that life in a typical medieval monastery was marked by moments of silent prayer and work alongside moments of intentional communion with fellow friars. "Since the beginning, I thought of recreating this kind of rhythm here," he says.
    As a result, days at Eremito start at 07:30 with optional morning meditation in a rooftop chapel. Yoga is at 08:00, followed by a breakfast of local bread, fruit and eggs. Guests are free to spend time as they please until lunch. Many decide to explore the slopes of Mount Peglia along well-marked hiking trails that connect Eremito with nearby hamlets. Others stay in their rooms or spend time in the hotel''s library.
    Laura Neri, Eremito''s manager, tells me that some visitors ask if they can help in the garden or in the kitchen to feel like they are actively contributing to communal life, just as monks once did. She also notes that interest in the hotel spiked after Covid. "I think that time of forced reflection led many people to realise that taking time to be completely offline [is] a psychological need," she says.
    Murzulli adds: "When we first opened, people thought it was crazy to offer an offline stay. Now they specifically ask for it. I think they are starting to see it as a kind of luxury."
    While some guests remain silent for their entire stays, others find that the conversations with fellow travellers are a highlight of their visit.
    Following the silent dinner on my first evening, I sit with five other guests around the fireplace in Eremito''s living room, where red woven carpets and low-lying ottomans create a warm, intimate atmosphere. Some guests share experiences of burnout that led them to intentionally look for a refuge where they could disconnect from the world for a while.
    Martino explains that some guests return regularly. "I think that for a lot of people, slowing down and having moments of silence can help focus on life''s deeper questions," she says. "It''s like a vacation for the soul."
    Kornelia Schwitzer is one such repeat guest. "One can almost feel a shared energy here. It''s like once you step into Eremito, you stop performing and you can just be," she says. "This, in today''s world, feels like a real luxury."
    "',

    '2026-12-29'),

    (2, 'Venice''s new €5 entry fee explained',

    'With the recent announcement that Venice will become the first city in the world to charge daytripper visitors, BBC Travel talks to authorities and locals to find out more.',

    'Every day, Federica Chiuch, a Venetian resident and professional tour guide, takes visitors around Venice''s landmarks. When she gets to Saint Mark''s Square, home to Venice''s cathedral and former government palace, she finds it hard to find a quiet spot to stop. "Between May and October, the square is always overcrowded," she explained. "It''s hard to make your way through and to talk over the constant background noise."
    Over the past three decades, Venice has become one of the most notable victims of overtourism. The city currently welcomes an estimated 30 million visitors per year, far above the 50,000 residents that actually call it home. And more than two thirds of visitors come just for the day.
    This month, Venice''s municipal authorities announced plans to fight these issues with a controversial move: charging day trippers a €5 entrance fee. This will make Venice the first city in the world to charge visitors to enter its premises. News of the entry fee has sparked controversies, and with travellers eager to understand how the new measure will affect them, BBC Travel talks to authorities and locals to understand when it starts, who will have to pay and how people can visit the city in a more sustainable way.
    What''s the problem?
    On top of making life unpleasant for both residents and tourists, overtourism is putting pressure on the city''s infrastructure. And much like in places like Lisbon or Barcelona, it is causing Venetians to move out due to a lack of affordable housing as landlords redirect long-term rentals to high-profit short term stays.
    But Venice, a city built on water, faces even more risks. The tourism explosion has increased the number of boats in the city''s canals, causing waves that are eroding the foundations of Venice''s centuries old buildings. Two years ago, the Italian government banned cruise ships from mooring inside Venice''s city centre partly due to the damage these large ships cause to buildings and the seabed. Last August, Unesco threatened to put Venice on its list of World Heritage Sites that are at risk due to "insufficient efforts" to preserve the city. It was clear that something had to be done.
    Where did idea for the entry fee come from?
    In 2019, the Italian government approved a proposal submitted by Venice''s municipal government for the introduction of an "entrance contribution fee" of €5 for day trippers. The aim was to make some day trippers revaluate their travel plans, with the idea partly inspired by small Italian islands like Ponza that charge a disembarkation fee.
    The proposal was put aside during the pandemic and recently resumed. Starting in spring 2024, Venice''s municipal government will test the new fee during a trial period. According to Venice city councillor for tourism, Simone Venturini, this trial will allow policymakers to experiment with the tax, with the ultimate goal of making it permanent.
    When does the trial period start and what are the dates?
    Venice will select 30 dates, starting in spring 2024, to apply the entry fee. They have not yet been announced but will coincide with peak tourism periods to deter people from coming during particularly busy days.
    "We will test out the fee during days of peak travel affluence like Easter weekend," said Venturini.
    Who will the trial affect?
    The entrance fee will be applied to visitors coming to Venice for the day and will only affect Venice''s historic city centre (excluding nearby islands like Murano). According to a list of rules published by the local government, exempted categories include visitors who stay overnight, residents of Venice and the wider Veneto region, family members of local residents, people coming in for work or volunteering reasons, students enrolled in Venice''s universities, athletes visiting Venice for sports events and minors under the age of 14.
    How does the entry fee work?
    Day trippers will need to register on a soon-to-be-launched portal and pay the €5 fee. The portal will generate a downloadable QR code that will certify that the fee has been paid and it will be enforced by local authorities who will randomly check people and ask to show the code. During the trial, people will also be allowed to pay on the spot if stopped by authorities without the code.
    Even people that are exempt from the fee, like residents of the wider Veneto region, will need to register. That way, says Venturini, authorities will be able to get a better sense of how many people will be coming in a given day and adjust services like waste removal accordingly.
    During the first year, funds from the entrance fee will be used to finance the IT system and QR code checks by local authorities. "Our main goal for now is the creation of a booking system and a set of incentives to deter people from coming during peak days," Venturini said.
    Why is it for day trippers only?
    Day trippers account for two thirds of all visitors and are mostly composed of large tour groups, cruise ship passengers and people coming in from the surrounding Veneto region. According to Dario Bertocchi, professor of tourism geography at the University of Udine, day trippers do not have much economic value to Venice yet they put significant pressure on its infrastructure.
    As Bertocchi explained, these large groups usually follow a standard three- to four-hour itinerary focused on landmarks like Saint Mark''s square and the Rialto bridge, creating unsustainable congestion in the city''s tiny streets and 1,000-year-old bridges. Most of the time, they do not spend money to visit churches or museums or to shop or eat at locally owned facilities.
    By contrast, overnight visitors spend more money on accommodation and meals. Plus, they are already subject to Venice''s tourist tax, a fee paid directly to their accommodation that is used to finance the upkeep of Venice''s tourism service and the preservation of its cultural heritage.
    What''s the difference between the tourist tax and the entrance fee?
    Tourist taxes in Venice (and throughout Italy) and are included as part of a person''s hotel bill and can range from €1 to €5 per night depending on the type of accommodation.
    Venice''s entrance fee, by contrast, will be solely for visitors that come for the day and are not staying the night in the city.
    How do people feel about it?
    Announcement of the entrance fee has sparked various reactions. A year ago, 1,000 citizens gathered around the city to protest the announcement of the entrance fee. Last week, the announcement of the entrance fee trial was met with heated protests during a city council meeting.
    Anna Scovracricchi, a traditional bookbinding artisan who relocated her family of four to nearby Padua because she could no longer afford her rent, says the entrance fee "is a joke". "People will surely pay €5 to come to Venice," she said. "The real problem is the lack of housing and the fact that the city has turned into a huge bed and breakfast."
    Venice Day Trips, a tour operator offering cultural itineraries in Venice and the nearby region, thinks that an entry fee is not the right way to manage overtourism. "What we would like to see is a closed number [of tourists] with a clear booking process," said founder Rachel Erdman, adding that they usually advise clients against coming to Venice during peak season like summer months. "What we don''t really agree with is a tax to enter the city."
    However, trade associations seem hopeful about the entrance fee. As reported by Italian newspaper La Repubblica, the trade association of local artisans said that the entrance fee mechanisms will "probably need to be improved" but it is a good start to managing overtourism.
    What are the authorities saying?
    Venice''s municipal authorities have responded to criticism by saying that for now the entry fee scheme is in its experimental phase. "We want to test this out," Venturini said. "We want to see if charging €5 can convince some people to choose off-peak days to come to Venice."
    Do other cities have an entrance fee?
    Tourism taxes are not a novelty. According to Megan Epler Wood, managing director at the Sustainable Tourism Asset Management Program (STAMP) at Cornell University, other destinations have introduced taxes as a means to manage overtourism. For example, in 2016 the Balearic Islands introduced an "eco tax" to finance the preservation of the archipelago''s environmental and cultural assets; while Belize has been charging visitors since the 1990s to finance the preservation of its coral reef and a wide range of biodiversity assets. Other destinations that charge tourists include Bali, Barcelona, France, Austria, Croatia, Costa Rica, New Zealand and most recently Iceland.
    However, no country has ever created an entry fee like Venice. Most destinations include a tourist tax as part of accommodation bills or as a cost tacked to a plane ticket or tourist visa. This will be the first time that day trippers need to pay to enter a city.
    The final goal of the tax is also different. In the case of the Balearic Islands or Belize, taxes are specifically collected to finance sustainable tourism projects. Instead, the Venice entry fee is not going to a specific fund. Instead, Venturini noted that the money collected from visitors will only be used to cover the cost of the booking system.
    Why not put a cap on tourist numbers?
    Many destinations impacted by over tourism like Machu Picchu or Antarctica have put a daily cap on the number of people allowed to come in a single day. However, Venice, as Venturini explained, is a city and not a tourism site and putting a cap on visitors would go against Italy''s constitutional right of free movement.
    How can travellers visit Venice more sustainably?
    According to Valetia Duflot, founder of Venezia Autentica, an organisation that promotes sustainable tourism in Venice, it just requires a bit of research. She suggests staying for a few nights – that way you get to see Venice when day trippers are gone – and if possible book locally owned accommodation, spend money on locally-owned restaurants and souvenirs, and chose fully licensed local guides.
    Chiuch adds that part of the answer lies in creating awareness. "I always tell visitors about Venice''s challenges like the negative impact of cruise ships," she said, "and I give tips on how to get off the beaten path and avoid stopping in congested areas."
    She also thinks that promoting sustainable practices can make visitors more aware of their role in preserving the city. "I always tell visitors that Venice is part of our collective human heritage," she said, "so it is our collective responsibility to preserve its beauty."',

    '2023-04-29'),

    (3, 'The art of building a news website',

    'a database, rest api and a frontend: how integrate all 3 components of a website',
    
    'The way to integrate all these 3 components is quite simpel. You code a database, you code some API''s you code a frontend. simple.',

    '2026-12-3'); */


/*  INSERT INTO Category (categoryID, Name, active)
    VALUES
    (1, "travel", true),
    (2, "computer science", false); */  

/* INSERT INTO ArticleWriters(authorID, articleID)
    VALUES
    (1,1),
    (1,2),
    (2,3),
    (3,3),
    (4,3); */

/* INSERT INTO Art_Cat(ArticleID, CategoryID)
    VALUES 
    (1,1),
    (2,1),
    (3,2); */