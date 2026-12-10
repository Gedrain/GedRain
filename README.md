![The Empress and Lilith flank the SQL query “SELECT * FROM alter_egos;” on the GedRain profile banner.](assets/gedrain-alter-egos.png)

# Nikolay (GedRain)

I develop backend services, communication software, and tools for games. My work includes a plugin that exports Final Fantasy XIV characters to Blender and the client and server software for NOTFOUND VPN. I began programming at age 14 and have a particular interest in Linux and open-source software.

## Selected projects

### [Iznanka for Final Fantasy XIV](https://github.com/Gedrain/Iznanka-Releases)

Iznanka combines combat rotation settings, chat translation, and character export in a single Dalamud plugin. Its Meddle integration lets users select a character in the game and export the model, including its clothing and weapons, to Blender.

### [CICADAMATA Russian localization](https://github.com/Gedrain/CICADAMATA-RU)

I worked with the NOTFOUNDVPN team on the Russian translation of CICADAMATA. The project includes a translation glossary and installers for Windows, Linux, and Steam Deck.

### [NekoCore](https://github.com/Gedrain/NekoCore)

NekoCore is a prototype communication platform that users can install as a web application. It builds on my earlier work on PIXELchat and Nekochat, where I explored server architecture and client design.

## Technical background

I use Python and Go for backend development and automation, PostgreSQL for data storage, and Docker for deployment. I build web applications with JavaScript and TypeScript and Android interfaces with Kotlin and Jetpack Compose. My game development work includes C++, Godot, and GDScript.

NOTFOUND VPN grew out of networking experiments within PIXELchat and expanded to four servers in its first week. I developed the server and client software, managed subscriptions, and provided user support. After the service closed, I documented its history and operating costs. [Read the project retrospective](https://iznanka.tech/).

In 2024, I worked at AiLabs, a studio specializing in artificial intelligence and digital art. I also volunteer in the Moscow region and serve as an ambassador for the Professionalitet vocational education program.

## Contact

```sql
WITH contacts(channel, address) AS (
  VALUES ('Email',    'white-rabbit@iznanka.tech'),
         ('Telegram', 'https://t.me/Gedrain'),
         ('Discord',  'gedrain')
)
SELECT address FROM contacts WHERE channel = 'Email';
```

For project inquiries or collaboration proposals, contact me by [email](mailto:white-rabbit@iznanka.tech) or [Telegram](https://t.me/Gedrain). My Discord username is `gedrain`.

## The visitor register

Someone has signed the register six times, each time under a different interest. Read the initials in arrival order.

```sql
WITH register(arrival, interest) AS (
  VALUES (4, 'Localization'), (1, 'Final Fantasy XIV'),
         (6, 'Web applications'), (3, 'Linux'),
         (2, 'Open source'), (5, 'Operating costs')
)
SELECT 1 AS fragment, lower(group_concat(initial, '')) AS word
FROM (
  SELECT substr(interest, 1, 1) AS initial
  FROM register ORDER BY arrival
);
```

Run each query in an empty SQLite database. Collect one row from this register and one each from [Iznanka](https://github.com/Gedrain/Iznanka-Releases#the-export-receipt), [CICADAMATA](https://github.com/Gedrain/CICADAMATA-RU#the-terminal-glossary), [NekoCore](https://github.com/Gedrain/NekoCore#the-recovered-thread), and [elkollege](https://github.com/Gedrain/elkollege#the-way-back). Sort the five words by fragment number, join them with hyphens, and open `archive/<five-words>.md` in this repository.
