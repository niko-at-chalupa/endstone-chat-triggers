from endstone.plugin import Plugin

from endstone_chat_triggers.events.twitchapi.events import TwitchFollowEvent


class ReproPlugin(Plugin):
    api_version = "0.11"
    depend = ["chat_triggers"]

    def on_enable(self):
        # 100 ticks (about 5 seconds), so every plugin has finished enabling.
        self.server.scheduler.run_task(self, self._fire, delay=100)

    def _fire(self):
        chat_triggers = self.server.plugin_manager.get_plugin("chat_triggers")
        event = TwitchFollowEvent.model_validate(
            {
                "type": "follow",
                "message": [
                    {
                        "user_id": "1",
                        "user_name": "ReproUser",
                        "user_login": "reprouser",
                        "followed_at": "2026-01-01T00:00:00Z",
                    }
                ],
            }
        )
        self.logger.info("REPRO: firing TwitchFollowEvent")
        # The public get_chat_triggers_api() looks up the wrong plugin name,
        # so reach for the handler directly.
        chat_triggers._stream_event_handler.call_event(event)
        self.logger.info("REPRO: done")
