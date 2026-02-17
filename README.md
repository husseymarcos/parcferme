# ParcFermé

**A spoiler-free hub for motorsport fans.** Find official replay links and community ratings for F1, WEC, IMSA and more—without seeing who won.

---

## Project Philosophy

Racing is best when the outcome is unknown. ParcFermé exists so you can decide *whether* to watch a race and *where* to watch it, without results, standings, or thumbnails giving the show away.

We treat spoilers as a first-class constraint: the product is designed around the idea that **your first visit should never reveal what happened**. You get a "Community Pulse" score so you know if a race is worth your time, plus direct links to official replays—nothing more until you choose to look.

---

## How It Works

### Blind Dashboard (default)

When you use ParcFermé in **blind** mode:

- **No results.** Race cards show series, event name, date, and a **Community Pulse** rating (e.g. 8/10)—nothing about finishing order, podiums, or DNFs.
- **No spoiler thumbnails or titles.** Replay links are presented without revealing outcomes.
- **One decision:** "Is this race worth watching?" You get signal (the rating) without spoilers.

This is the default experience: choose your race, see the pulse, open the replay, then watch.

### Revealed Results (opt-in)

When you're done watching or don’t care about spoilers:

- You can **reveal** a race to see full results, standings, and any spoiler-rich content.
- The product remembers your choice so you can mix blind browsing with revealed results for past events.

So: **Blind by default, reveal when you want.** The dashboard stays a safe, spoiler-free surface until you decide otherwise.

---

## Tech Stack

| Layer        | Technology |
|-------------|------------|
| **Backend** | [Elixir](https://elixir-lang.org/) · [Phoenix](https://www.phoenixframework.org/) 1.8 · [Ecto](https://hexdocs.pm/ecto) |
| **Frontend**| [Phoenix LiveView](https://hexdocs.pm/phoenix_live_view) · [Tailwind CSS](https://tailwindcss.com/) · [Heroicons](https://heroicons.com/) |
| **Database**| [PostgreSQL](https://www.postgresql.org/) |
| **HTTP**    | [Req](https://hexdocs.pm/req) |
| **Email**   | [Swoosh](https://hexdocs.pm/swoosh) (optional) |

---

## Local Development

### Prerequisites

- [Elixir](https://elixir-lang.org/install.html) 1.15+
- [PostgreSQL](https://www.postgresql.org/download/) (or use Docker below)
- [Node.js](https://nodejs.org/) (for Tailwind and esbuild assets)

### Database with Docker (recommended)

Start PostgreSQL in the background:

```bash
docker compose up -d
```

Then run setup and start the app (see below). Default dev config expects `postgres` / `postgres` on `localhost:5432` with database `parcferme_dev`.

### Setup and run

1. **Install dependencies and create DB**

   ```bash
   mix setup
   ```

   This runs `deps.get`, `ecto.create`, `ecto.migrate`, `run priv/repo/seeds.exs`, and builds assets.

2. **Start the server**

   ```bash
   mix phx.server
   ```

   Or inside an IEx session:

   ```bash
   iex -S mix phx.server
   ```

3. **Open the app**

   Visit [http://localhost:4000](http://localhost:4000).

### Other commands

| Command        | Description                                      |
|----------------|--------------------------------------------------|
| `mix ecto.reset` | Drop DB, recreate, migrate, run seeds          |
| `mix test`       | Run test suite                                 |
| `mix precommit`  | Compile, format, unlock unused deps, run tests |

---

## Production

For production deployment, see the [Phoenix deployment guides](https://hexdocs.pm/phoenix/deployment.html). Ensure your production config uses a real database URL, secret key base, and appropriate SSL/origin checks.

---

*ParcFermé — because the best part of a race is not knowing how it ends.*
