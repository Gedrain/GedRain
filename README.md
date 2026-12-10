![The Empress and Lilith flank the SQL query “SELECT * FROM alter_egos;” on the GedRain profile banner.](assets/gedrain-alter-egos.png)

# Nikolay (GedRain)

I develop backend services, communication software, and tools for games. My work includes a plugin that exports Final Fantasy XIV characters to Blender and the client and server software for NOTFOUND VPN. I began programming at age 14 and have a particular interest in Linux and open-source software.

<h2 align="center">ALTER EGOS / PORTRAIT STUDIES</h2>

<p align="center">
  <img src="assets/portrait-silver.webp" width="49%" alt="Lilith in three-quarter view, with silver-rimmed ears and black filigree on her cheeks.">
  <img src="assets/portrait-crimson.webp" width="49%" alt="The Empress looking into the lens through red glasses, crowned with roses and thorns.">
  <br>
  <sub><strong>01 / SILVER</strong> &nbsp;·&nbsp; <strong>02 / CRIMSON</strong></sub>
</p>

<p align="center">
  <img src="assets/portrait-alter-egos.webp" width="100%" alt="The Empress and Lilith stand nearly back to back in profile, sharing ruby and silver light.">
  <br>
  <sub><strong>03 / ALTER EGOS</strong></sub>
</p>

## Selected projects

- [**Iznanka for Final Fantasy XIV**](https://github.com/Gedrain/Iznanka-Releases) — a Dalamud plugin with combat rotation settings, chat translation, and character export to Blender via Meddle.
- [**CICADAMATA Russian localization**](https://github.com/Gedrain/CICADAMATA-RU) — a translation made with the NOTFOUNDVPN team, with a glossary and installers for Windows, Linux, and Steam Deck.
- [**NekoCore**](https://github.com/Gedrain/NekoCore) — an installable communication web app prototype that builds on PIXELchat and Nekochat.

## Technical background

I use Python and Go for backend development and automation, PostgreSQL for data storage, and Docker for deployment. I build web applications with JavaScript and TypeScript and Android interfaces with Kotlin and Jetpack Compose. My game development work includes C++, Godot, and GDScript.

NOTFOUND VPN grew out of networking experiments within PIXELchat and expanded to four servers in its first week. I developed the server and client software, managed subscriptions, and provided user support. After the service closed, I documented its history and operating costs. [Read the project retrospective](https://iznanka.tech/).

In 2024, I worked at AiLabs, a studio specializing in artificial intelligence and digital art. I also volunteer in the Moscow region and serve as an ambassador for the Professionalitet vocational education program.

## Contact

For project inquiries or collaboration proposals, contact me by [white-rabbit@iznanka.tech](mailto:white-rabbit@iznanka.tech) or [Telegram](https://t.me/Gedrain). My Discord username is `gedrain`.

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
