# Conditions crash repro

Runs Endstone with ChatTriggers and a small helper plugin that fires a fake
`TwitchFollowEvent` about 5 seconds after startup.

From the repository root (x86_64 Linux):

```sh
podman build -f repro/Containerfile -t ct-repro .
podman run --rm -it ct-repro
```

The first run downloads the Bedrock Dedicated Server, which means accepting
Mojang's EULA and privacy policy (`--yes` does this for you).

## What to look for

After `REPRO: firing TwitchFollowEvent`:

- Bug present: `Error while calling stream event handler` followed by a
  Pydantic `ValidationError` for `ResolvedCondition.actual`.
- Bug absent: `REPRO steps ran` or `REPRO fail steps ran`.
