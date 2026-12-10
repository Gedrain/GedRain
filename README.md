![The Empress and Lilith flank the SQL query “SELECT * FROM alter_egos;” on the GedRain profile banner.](assets/gedrain-alter-egos.png)

<p><a name="nikolay-gedrain"></a><strong>Nikolay (GedRain)</strong> · Backend services and game tools<br>
  <a href="#selected-projects">Projects</a> · <a href="#contact">Contact</a> · <a href="#the-visitor-register">Visitor register</a></p>

<h1><picture>
  <source media="(max-width: 700px)" srcset="assets/gedrain-db-title-mobile.png">
  <img src="assets/gedrain-db-title.png" width="100%" alt="gedrain.db — the SQLite profile catalogue">
</picture></h1>

A SQLite catalogue of my characters, projects, and contact channels. [Download gedrain.db](assets/gedrain.db?raw=true) · [Read the schema and data](assets/gedrain.sql)

<h2><em>Refraction</em> <sub><samp> / PORTRAIT STUDIES</samp></sub></h2>

```sql
SELECT plate, study, subject
FROM gallery
WHERE plate < 3
ORDER BY plate;
```

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="assets/portrait-crimson.webp" width="100%" alt="Lilith lifts a gloved hand to her round red glasses. A ruby pool of light falls below the lens, beneath her crown of roses and thorns."><br>
      <strong><samp>01 / CRIMSON</samp></strong><br><em>Lilith</em>
    </td>
    <td width="50%" valign="top">
      <img src="assets/portrait-silver.webp" width="100%" alt="The Empress turns over one shoulder. A strip of silver from the glass catches her hair and the black filigree on her cheek."><br>
      <strong><samp>02 / SILVER</samp></strong><br><em>The Empress</em>
    </td>
  </tr>
</table>

![Lilith and the Empress turn away from one another on opposite sides of a single pane of glass. Their fingertips meet where the ruby and silver light cross.](assets/portrait-alter-egos.webp)

<details>
  <summary><strong><samp>03 / ALTER EGOS</samp></strong> · View detail</summary>
  <p align="center"><img src="assets/refraction-contact-detail.webp" width="536" alt="Detail of the same photograph. Lilith’s gloved fingertip and the Empress’s bare fingertip line up on opposite sides of the beveled glass."></p>
</details>

## Selected projects

- [**Iznanka for Final Fantasy XIV**](https://github.com/Gedrain/Iznanka-Releases) — a Dalamud plugin with combat rotation settings, chat translation, and character export to Blender via Meddle.
- [**CICADAMATA Russian localization**](https://github.com/Gedrain/CICADAMATA-RU) — a translation made with the NOTFOUNDVPN team, with a glossary and installers for Windows, Linux, and Steam Deck.
- [**NekoCore**](https://github.com/Gedrain/NekoCore) — an installable communication web app prototype that builds on PIXELchat and Nekochat.

<details>
  <summary>Query projects and contacts</summary>

Open the downloaded catalogue with `sqlite3 -readonly gedrain.db`.

```sql
-- Find the Blender project.
SELECT name, url
FROM projects
WHERE description
  LIKE '%Blender%';

-- Look up a contact channel.
SELECT address
FROM contacts
WHERE channel = 'Telegram';
```

</details>

## Technical background

I use Python and Go for backend development and automation, PostgreSQL for data storage, and Docker for deployment. I build web applications with JavaScript and TypeScript and Android interfaces with Kotlin and Jetpack Compose. My game development work includes C++, Godot, and GDScript.

<details>
  <summary>Background and earlier work</summary>

I develop backend services, communication software, and tools for games. My work includes a plugin that exports Final Fantasy XIV characters to Blender and the client and server software for NOTFOUND VPN. I began programming at age 14 and have a particular interest in Linux and open-source software.

NOTFOUND VPN grew out of networking experiments within PIXELchat and expanded to four servers in its first week. I developed the server and client software, managed subscriptions, and provided user support. After the service closed, I documented its history and operating costs. [Read the project retrospective](https://iznanka.tech/).

In 2024, I worked at AiLabs, a studio specializing in artificial intelligence and digital art. I also volunteer in the Moscow region and serve as an ambassador for the Professionalitet vocational education program.

</details>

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
