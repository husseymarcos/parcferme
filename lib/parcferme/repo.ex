defmodule Parcferme.Repo do
  use Ecto.Repo,
    otp_app: :parcferme,
    adapter: Ecto.Adapters.Postgres
end
