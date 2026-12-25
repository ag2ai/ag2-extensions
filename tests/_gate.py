# Copyright (c) 2026, AG2ai, Inc., AG2ai open-source projects maintainers and core contributors
#
# SPDX-License-Identifier: Apache-2.0

import asyncio
from typing import TYPE_CHECKING

from ag2 import testing

if not TYPE_CHECKING and hasattr(testing, "Gate"):
    Gate = testing.Gate
else:
    # AG2 1.4.4 predates testing.Gate. These tests only pause one SDK call at a time.
    class Gate:
        def __init__(self) -> None:
            self._entered = asyncio.Event()
            self._released = asyncio.Event()

        async def pause(self) -> None:
            self._entered.set()
            await self._released.wait()

        async def wait_until_running(self) -> None:
            await asyncio.wait_for(self._entered.wait(), timeout=5)

        def release(self) -> None:
            self._released.set()
