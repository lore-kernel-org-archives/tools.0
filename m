Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615795;
	b=Ct4CzqlJcVKnGuIRq/rDVl1Fjen4hIscVu3fi4qA3VSJ6qH0yKb4JfNfnyxomym1n0tD
	 zwa8UB/d/cGsdHjfiCf7psy4RjD0zCQijJjjBKbtICbUL6lTHC8QW2jLugR6yV1HP150x
	 bnpbIbBg6KThOYD84+2ULXjwmIhg2I/cKKOhutk/jkBfXoCJR/90QXc+haKPMiwE3FVUm
	 of/hvfbBqzSBZKFkbRI+pJnbmuO6gLxL2GIf/vbzD+LymIFi2D4I5KnnBleXN1tjTtUfG
	 Tj0KtgTcZgT79heB7dfErpNi7ArULbuctFk8Kd/6SrRQ5GvKNUAHt6eouh8CSCLF+CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615795;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=64zsV9+zy31shcqh4jxvdCnLervHby2UbQGrsFFyGGM=;
	b=OwE0Juq5GmSxDJb64nbRObYWlilsUw0UZVTSV9ZBdLxkihFg4c1WsSb9LSiZ6bgMwc0F
	 1nTGNL2+rDvluPOw9WtE0jvbiOEAhZCw+xi2oYQnfYv3edM/WluKSSYEzPEwfLytax8gK
	 o5Z1hX+Hd6juo3A05/BFn3SA3KvAmfYFAwS6IXL/X6mwUPFtciWGYpZErat6embfKr6mQ
	 lBofxWI0fMlPURnjHKM7vhkuYNURnWfJdDA8JJhGkSNrTqnPP7aM039JKixB+La4rTTrj
	 R0bfdnB3ByZksObJ9qo+Q8Wl8lZWltmDP+2Uxb5LqozLMiN2qON6q+QmBk7YkiRDUJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOttI4xb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF82606A31D
	for <tools@linux.kernel.org>; Mon,  7 Dec 2026 03:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOttI4xb
Received: by smtp.kernel.org (Postfix)
	id F0D031F0093B; Mon,  7 Dec 2026 03:56:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615794;
	b=ivJ0q7qS2zKxkDeQaOZL59O58YBvIjx9P8IGOhGVIWcoP0Gstfc/rda7+FC+qR+2sf17
	 /OQQOdQNnvBi4bfNvYIfMPbbaqRh6OrJ9NNJE5JR5gfchFNZ6a2YsIJxbIOtGBLMJ4gv7
	 HCaJ5aO7oGroknb9B1beBg6z4CDxfPMPVwnu5MGmQvwJiJIUQLfQYn5yZ9vlm4KGAOB4Z
	 yFxokzoMbVgD7uG+h7nu3u5U2mpqN9H5djnC9hx/tsGoJgj191ewTfvhyITxdcz76uLvB
	 3Uquh0gGZelqvDCBnfCXcBRWD8UrELQ/Rlk74nEZEFnOodePmZb/TZISKha0SFhg4SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=64zsV9+zy31shcqh4jxvdCnLervHby2UbQGrsFFyGGM=;
	b=kXtfecCTGDeypogph6itlmZHooODJ0DHTZpjL9LFReSEuT2HrmWJBYpDllGHV5Vx3YxS
	 y9WiBVO3mH5QAJqWRCsYh3v4u5eOY26E4d72wbp1rxPOOHmOQdeRtthkqWTXV0a08QU7x
	 q5Iya74zB9cfyL/JiJ++p10/ZowAJ1XNU1yH5rTPzXta3H47ro0epELBexIbCLOiuIGpC
	 DLCmplamME4J4BCvn/LUkZ+GTdetee3M29wEU2wLGrpz11bRLGMGvJVO9zfzigXIo/4Xg
	 FooO07Y3vpL43Xk2pEaCc/X56iCdKfnrfBUATHN0AtiC1Orlwp3fCOeY0m4ZfLLmzyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOttI4xb;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 911C51F00A10
	for <tools@kernel.org>; Mon,  7 Dec 2026 03:56:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOttI4xb
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 911C51F00A10
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387504e1934so3050005eec.1
        for <tools@kernel.org>; Sun, 06 Dec 2026 19:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615792; x=1797220592; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64zsV9+zy31shcqh4jxvdCnLervHby2UbQGrsFFyGGM=;
        b=vOttI4xbtx3NkVPNpgoLbGK1uLZx98shb5FsQ9CC18Sh0MsWemdQm+zq8OCYT7nyWe
         81BD8ZpaXtWU1zdk+xfoi0XX8g2N0xCKEuzAGgJ5hPLvNi4kjnT8JWL4DATP6dl1LCkh
         te6FiMqEFiFrpEM95+Yidn4jZfQ3fVZV05pj3+HRirIHlLOwup7r+0qREfldunT73qMd
         myov8RSiYhZmm05Qy6tBe/NjtYSXwdN+Yl0GjYLdXTzWqWB76eTOqZb6i4fL75EruEIi
         /le9nQJiHKl2dWr2qZyaqE5CMwrji+22bLK5vBeq+HOq74iKiEac3I4ZNpMEInRuhteI
         t7yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615792; x=1797220592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=64zsV9+zy31shcqh4jxvdCnLervHby2UbQGrsFFyGGM=;
        b=YphiaG2L6V9UdHt8ckEzajTHctur2l7ROxla51/C2rbg7QZayusZEs6UT0TFt2HBkO
         TTLxR7JhHeRIC+ldZVLyF4BT0pkrs5BUxHDrd7pOg5t5BE3AddzfKpK3OV47xkm54eiv
         NoScs9F65KhU0eb02SO6l0FmPVClhrvuJ16zZC8f6tA6cPrBY5eoeRBlVghto1b7sYsU
         dUFFjmJpu5CtxRxox1m0zI5pYRIIu/w0M0dYxKdBJ/XjziUKN52nUNPjKg1RcPPERFzF
         BXg90GyGz0sUVX3I0Vur614vABW6GEsHwc03+qaTdlgwd5QiYQB8vLXH2KxXSzYi1G5i
         31Hw==
X-Gm-Message-State: AB4q+uHEy00OVLgAl1TCbZoMGkC9jIOh5GrOP04mN4TPIJxySijY8Gun
	hDCf/FBydwHXq69pWhxUZR/Aa6GV6xnCskohCZsfpfkKBMWuVUDki5vp5jjoFg==
X-Gm-Gg: AZFdTZcc4Ei92vXeVqFTD+kPTKAXR/efF0cy02T9Md5PfzA6f6Qp9w8Lfo2ZvRmcdaU
	WwH5HKuCKO1fsPmGZvCEEZ9pB4v0dSAn3AvPO0YJxT3XYlY5JdeKRZXO3WB3/tDBp8o6NhVEEno
	CsnR+sCU0pei5eGtnoR5Xu5qwN508JZRZgIymwDShdQFNJ19JoPcl2t6Nr2Yuzg1oSQ3kIInF4r
	qydX7YCTTSYJmrUB6o9c+QkYf9Z4uUKBrb1tMuAPnGQ6+QjfHXgXU1TB7NlpsmKDCzq51MYmJ7W
	UCr84FYxX89N5t16A4rnQVZZygo0vNhAVm6QeWgIzEbwyZElPnmIPYwFqGZjAUJe5FjLqx6S8EZ
	czZ0wXdycBl+eGt7bvWEi7tf1Y7QKFnfvgY9KeSoiFkGKqzHxonLUNDunCsRbQwMNV5SGZtOXWz
	r5Tyd9tPW7G+j+uLVcvO0d7ZJXLxT/wIWXc4E/haqbGLHf4B8bSFlZfrHqDQdwLZD7NUOF4ZFrm
	kekXXw+ZE3Z9cYhZBX0LJJlRuN+CmaKjeTzORrykOEK+DKLK+kmlJFSYPFc4S/punUhtPh6CmRw
	Zs4ywijXad+pLnuu71UE597YnWpXaxl3sMa17NnG+/BaZrU3gP2GtCUbl17qvKNcGQGk3BveJv+
	qLaWNK1qpv0PfWc23MA==
X-Received: by 2002:a05:693c:8209:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-387521558a9mr10545871eec.15.1796615791099;
        Sun, 06 Dec 2026 19:56:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:8fc2:4cfc:baab:4039])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40762404eec.11.2026.12.06.19.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:56:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 06 Dec 2026 19:56:15 -0800
Subject: [PATCH kgl 6/6] Cache manifest validators and parallelize Lore
 feed updates
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-perf-v1-6-f35288175d42@gmail.com>
References: <20261206-perf-v1-0-f35288175d42@gmail.com>
In-Reply-To: <20261206-perf-v1-0-f35288175d42@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Every update cycle previously downloaded and decompressed the full
gzipped manifest archive for every remote Lore feed even when nothing
changed, and queried all configured Lore feeds serially on one thread.

Persist HTTP ETag and Last-Modified validators alongside the originating
mirror identity so subsequent manifest checks issue conditional GET
requests and short-circuit on HTTP 304 Not Modified without gzip
decompression or git invocations. Discard cached validators when the
active mirror changes or a 304 arrives from another origin, and defer
committing updated epoch lists and manifest validators until epoch
fetches and new-epoch clones complete cleanly.

Update multiple remote Lore feeds concurrently using a bounded worker
pool while probing multi-origin mirrors upfront and serializing first
HTTP session setup cleanly per shared node. Keep local search updates
and progress callbacks on the main thread, record outcomes in
configuration order, propagate cancellation errors without masking them,
and abort pending updates and active requests promptly on interrupt.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 src/korgalore/cli.py         | 161 ++++++++++++---
 src/korgalore/gui.py         |   3 +
 src/korgalore/lore_feed.py   | 299 +++++++++++++++++++++++++--
 tests/test_digest_history.py |   6 +-
 tests/test_gui.py            |  27 ++-
 tests/test_lore_manifest.py  | 476 ++++++++++++++++++++++++++++++++++++++++++-
 tests/test_pull.py           | 267 +++++++++++++++++++++++-
 7 files changed, 1186 insertions(+), 53 deletions(-)

diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index ae0569d..6c0043a 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -7,12 +7,13 @@ import os
 import re
 import subprocess
 import sys
+import threading
 import tomllib
 import urllib.parse
 import uuid
 from collections import deque
 from collections.abc import Callable, Generator, Mapping, Sequence
-from concurrent.futures import Future, ThreadPoolExecutor
+from concurrent.futures import Future, ThreadPoolExecutor, as_completed
 from contextlib import ExitStack, contextmanager, suppress
 from dataclasses import dataclass
 from datetime import UTC, datetime
@@ -61,7 +62,7 @@ from korgalore.gmail_target import DEFAULT_GMAIL_CONCURRENCY, GmailTarget, make_
 from korgalore.imap_target import ImapTarget
 from korgalore.jmap_target import JmapTarget
 from korgalore.lei_feed import LeiFeed
-from korgalore.lore_feed import LoreFeed
+from korgalore.lore_feed import LoreFeed, reset_node_session_gate
 from korgalore.maildir_target import MaildirTarget
 from korgalore.maintainers import (
     DEFAULT_CATCHALL_LISTS,
@@ -107,6 +108,9 @@ MAINTAINERS_URL = 'https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linu
 # Maximum age of cached MAINTAINERS file in seconds (24 hours)
 MAINTAINERS_CACHE_MAX_AGE = 24 * 60 * 60
 
+# Maximum concurrent LoreFeed HTTP/git updates per pull
+FEED_UPDATE_MAX_WORKERS = 4
+
 
 def progress_file(hide_bar: bool) -> TextIO | None:
     """Pick the stream a progress bar should render to.
@@ -2118,6 +2122,26 @@ def digest_history_needs(ctx: click.Context) -> dict[str, datetime]:
     return needs
 
 
+def run_feed_update(
+    feed: LeiFeed | LoreFeed,
+    keep_history_since: datetime | None,
+    cancel_event: threading.Event | None = None,
+) -> int:
+    """Invoke feed.update_feed() with digest history retention when applicable."""
+    if cancel_event is not None and cancel_event.is_set():
+        raise liblore.OperationCancelledError('Feed update cancelled')
+    try:
+        if keep_history_since is not None and isinstance(feed, LoreFeed):
+            return feed.update_feed(keep_history_since=keep_history_since)
+        return feed.update_feed()
+    except (RemoteError, PublicInboxError, GitError):
+        raise
+    except BaseException:
+        if cancel_event is not None:
+            cancel_event.set()
+        raise
+
+
 def update_all_feeds(
     ctx: click.Context,
     status_callback: Callable[[str], None] | None = None,
@@ -2137,30 +2161,115 @@ def update_all_feeds(
     if status_callback:
         status_callback('Querying feeds...')
 
-    with click.progressbar(
-        feeds.keys(),
-        label='Updating feeds',
-        show_pos=True,
-        item_show_func=lambda x: format_key_for_display((x in feeds and str(feeds[x].feed_url)) or x),
-        file=progress_file(ctx.obj['hide_bar']),
-    ) as bar:
-        for feed_key in bar:
-            if status_callback:
-                status_callback(f'Querying {format_key_for_display(feed_key)}...')
-            feed = feeds[feed_key]
-            try:
-                if feed_key in history_needs and isinstance(feed, LoreFeed):
-                    status = feed.update_feed(keep_history_since=history_needs[feed_key])
-                else:
-                    status = feed.update_feed()
-            except (RemoteError, PublicInboxError, GitError) as e:
-                logger.warning('Failed to update %s: %s', feed_key, e)
-                failed_feeds.append(feed_key)
-                continue
-            if status & feed.STATUS_UPDATED:
-                updated_feeds.append(feed_key)
-            if status & feed.STATUS_INITIALIZED:
-                initialized_feeds.append(feed_key)
+    all_keys = list(feeds.keys())
+    lore_keys = [k for k in all_keys if isinstance(feeds[k], LoreFeed)]
+    other_keys = [k for k in all_keys if not isinstance(feeds[k], LoreFeed)]
+    outcomes: dict[str, tuple[int | None, Exception | None]] = {}
+
+    def show_feed(item: str | None) -> str | None:
+        if item is None:
+            return None
+        return format_key_for_display((item in feeds and str(feeds[item].feed_url)) or item)
+
+    if len(lore_keys) > 1:
+        unique_nodes: list[Any] = []
+        seen_node_ids: set[int] = set()
+        for feed_key in lore_keys:
+            node = getattr(feeds[feed_key], 'lore_node', None)
+            if node is not None and id(node) not in seen_node_ids:
+                seen_node_ids.add(id(node))
+                unique_nodes.append(node)
+
+        for node in unique_nodes:
+            reset_node_session_gate(node)
+            probe_fn = getattr(node, 'probe_origins', None)
+            origins = getattr(node, 'origins', None)
+            if (
+                callable(probe_fn)
+                and isinstance(origins, Sequence)
+                and not isinstance(origins, (str, bytes))
+                and len(origins) > 1
+            ):
+                probe_fn()
+
+        with click.progressbar(
+            length=len(all_keys),
+            label='Updating feeds',
+            show_pos=True,
+            item_show_func=show_feed,
+            file=progress_file(ctx.obj['hide_bar']),
+        ) as parallel_bar:
+            for feed_key in other_keys:
+                if status_callback:
+                    status_callback(f'Querying {format_key_for_display(feed_key)}...')
+                try:
+                    outcomes[feed_key] = (run_feed_update(feeds[feed_key], history_needs.get(feed_key)), None)
+                except (RemoteError, PublicInboxError, GitError) as e:
+                    outcomes[feed_key] = (None, e)
+                parallel_bar.update(1, feed_key)
+
+            cancel_event = threading.Event()
+            with ThreadPoolExecutor(max_workers=min(FEED_UPDATE_MAX_WORKERS, len(lore_keys))) as executor:
+                future_to_key = {
+                    executor.submit(run_feed_update, feeds[k], history_needs.get(k), cancel_event): k for k in lore_keys
+                }
+                try:
+                    for future in as_completed(future_to_key):
+                        feed_key = future_to_key[future]
+                        if status_callback:
+                            status_callback(f'Querying {format_key_for_display(feed_key)}...')
+                        try:
+                            outcomes[feed_key] = (future.result(), None)
+                        except (RemoteError, PublicInboxError, GitError) as e:
+                            outcomes[feed_key] = (None, e)
+                        parallel_bar.update(1, feed_key)
+                except BaseException as exc:
+                    cancel_event.set()
+                    for future in future_to_key:
+                        future.cancel()
+                    if isinstance(exc, KeyboardInterrupt):
+                        ctx_nodes = ctx.obj.get('lore_nodes')
+                        if isinstance(ctx_nodes, Mapping):
+                            for node in ctx_nodes.values():
+                                if id(node) not in seen_node_ids:
+                                    seen_node_ids.add(id(node))
+                                    unique_nodes.append(node)
+                        for node in unique_nodes:
+                            cancel_fn = getattr(node, 'cancel_active', None)
+                            if callable(cancel_fn):
+                                with suppress(Exception):
+                                    cancel_fn()
+                    for node in unique_nodes:
+                        reset_node_session_gate(node)
+                    raise
+    else:
+        with click.progressbar(
+            all_keys,
+            label='Updating feeds',
+            show_pos=True,
+            item_show_func=show_feed,
+            file=progress_file(ctx.obj['hide_bar']),
+        ) as seq_bar:
+            for feed_key in seq_bar:
+                if status_callback:
+                    status_callback(f'Querying {format_key_for_display(feed_key)}...')
+                try:
+                    outcomes[feed_key] = (run_feed_update(feeds[feed_key], history_needs.get(feed_key)), None)
+                except (RemoteError, PublicInboxError, GitError) as e:
+                    outcomes[feed_key] = (None, e)
+
+    for feed_key in all_keys:
+        status, err = outcomes[feed_key]
+        if err is not None:
+            logger.warning('Failed to update %s: %s', feed_key, err)
+            failed_feeds.append(feed_key)
+            continue
+        assert status is not None
+        feed = feeds[feed_key]
+        if status & feed.STATUS_UPDATED:
+            updated_feeds.append(feed_key)
+        if status & feed.STATUS_INITIALIZED:
+            initialized_feeds.append(feed_key)
 
     # Log initialization messages after progressbar completes
     for feed_key in initialized_feeds:
diff --git a/src/korgalore/gui.py b/src/korgalore/gui.py
index 1ee2f8e..00a88f1 100644
--- a/src/korgalore/gui.py
+++ b/src/korgalore/gui.py
@@ -32,6 +32,7 @@ from korgalore.cli import (
 # which also handles the AyatanaAppIndicator3 naming used on some systems.
 # All four namespaces are None unless HAS_GTK is True.
 from korgalore.gtk_compat import HAS_GTK, AppIndicator3, Gio, GLib, Gtk
+from korgalore.lore_feed import reset_node_session_gate
 
 logger = logging.getLogger('korgalore.gui')
 
@@ -227,6 +228,7 @@ class KorgaloreApp:
             except Exception as e:
                 # Never let teardown block the exit path.
                 logger.debug('Error shutting down LoreNode: %s', str(e))
+            reset_node_session_gate(node)
 
     def _cancel_lore_nodes(self) -> None:
         """Cancel in-flight LoreNode requests, leaving the nodes usable.
@@ -244,6 +246,7 @@ class KorgaloreApp:
             except Exception as e:
                 # A node we cannot cancel is no reason to skip the rest.
                 logger.debug('Error cancelling LoreNode requests: %s', str(e))
+            reset_node_session_gate(node)
 
     def update_status(self, text: str, icon_name: str | None = None) -> None:
         """Update UI status (thread-safe)."""
diff --git a/src/korgalore/lore_feed.py b/src/korgalore/lore_feed.py
index f040635..c5088f1 100644
--- a/src/korgalore/lore_feed.py
+++ b/src/korgalore/lore_feed.py
@@ -1,14 +1,19 @@
+import contextlib
 import io
 import json
 import logging
+import threading
+import urllib.parse
+from collections.abc import Sequence
 from datetime import UTC, datetime, timedelta
 from gzip import GzipFile
 from pathlib import Path
 from typing import Any
+from weakref import WeakKeyDictionary
 
 from korgalore import RemoteError, StateCorruptError, StateError, atomic_write, run_git_command
 from korgalore.pi_feed import PIFeed
-from liblore import LoreNode
+from liblore import LoreNode, OperationCancelledError
 
 logger = logging.getLogger('korgalore')
 
@@ -19,30 +24,166 @@ HISTORY_WINDOW = timedelta(weeks=1)
 HISTORY_MAX = timedelta(days=30)
 
 
-def _fetch_manifest(node: LoreNode, base_url: str) -> dict[str, Any]:
-    """Fetch and parse a public-inbox manifest.
+class NodeSessionGate:
+    """Serialize initial LoreNode session/probe setup without touching private attrs."""
 
-    Manifests describe the epochs a public-inbox archive is split into,
-    which is what drives epoch mirroring. They are fetched gzipped from
-    ``{base_url}/manifest.js.gz``.
+    def __init__(self) -> None:
+        self.init_lock = threading.Lock()
+        self.state_lock = threading.Lock()
+        self.ready = False
+        self.generation = 0
 
-    Args:
-        node: LoreNode to make the request with, giving mirror failover.
-        base_url: Base URL of the public-inbox archive.
+
+NODE_GATES: WeakKeyDictionary[Any, NodeSessionGate] = WeakKeyDictionary()
+NODE_GATES_LOCK = threading.Lock()
+
+
+def get_node_gate(node: Any) -> NodeSessionGate | None:
+    with NODE_GATES_LOCK:
+        try:
+            gate = NODE_GATES.get(node)
+            if gate is None:
+                gate = NodeSessionGate()
+                NODE_GATES[node] = gate
+            return gate
+        except TypeError:
+            return None
+
+
+def reset_node_session_gate(node: Any) -> None:
+    """Reset the first-request session gate for a LoreNode."""
+    with NODE_GATES_LOCK:
+        try:
+            gate = NODE_GATES.get(node)
+        except TypeError:
+            return
+    if gate is not None:
+        with gate.state_lock:
+            gate.ready = False
+            gate.generation += 1
+
+
+def node_request(node: LoreNode, method: str, url: str, **kwargs: Any) -> Any:
+    """Invoke node.request(), serializing the first request on each LoreNode."""
+    gate = get_node_gate(node)
+    if gate is None:
+        return node.request(method, url, **kwargs)
+    with gate.state_lock:
+        is_ready = gate.ready
+    if not is_ready:
+        with gate.init_lock:
+            with gate.state_lock:
+                is_ready = gate.ready
+                req_gen = gate.generation
+            if not is_ready:
+                try:
+                    response = node.request(method, url, **kwargs)
+                except OperationCancelledError:
+                    with gate.state_lock:
+                        if gate.generation == req_gen:
+                            gate.ready = False
+                            gate.generation += 1
+                    raise
+                with gate.state_lock:
+                    if gate.generation == req_gen:
+                        gate.ready = True
+                return response
+    with gate.state_lock:
+        req_gen = gate.generation
+    try:
+        return node.request(method, url, **kwargs)
+    except OperationCancelledError:
+        with gate.state_lock:
+            if gate.generation == req_gen:
+                gate.ready = False
+                gate.generation += 1
+        raise
+
+
+def extract_origin(url: Any) -> str | None:
+    """Return normalized scheme://netloc for a URL string, or None."""
+    if not isinstance(url, str):
+        return None
+    parsed = urllib.parse.urlparse(url)
+    if parsed.scheme and parsed.netloc:
+        return f'{parsed.scheme.lower()}://{parsed.netloc.lower()}'
+    return None
+
+
+def current_primary_origin(node: Any, fallback_url: str) -> str | None:
+    """Return the active primary origin for a LoreNode, falling back to fallback_url."""
+    origins = getattr(node, 'origins', None)
+    if isinstance(origins, Sequence) and not isinstance(origins, (str, bytes)) and origins:
+        origin = extract_origin(origins[0])
+        if origin is not None:
+            return origin
+    return extract_origin(fallback_url)
+
+
+def extract_validator_header(response: Any, name: str) -> str | None:
+    """Extract a non-empty HTTP validator header string if present."""
+    headers = getattr(response, 'headers', None)
+    if headers is None:
+        return None
+    raw: object = headers.get(name)
+    if isinstance(raw, str):
+        cleaned = raw.strip()
+        if cleaned:
+            return cleaned
+    return None
+
+
+def fetch_manifest_conditional(
+    node: LoreNode,
+    base_url: str,
+    *,
+    etag: str | None = None,
+    last_modified: str | None = None,
+    expected_origin: str | None = None,
+) -> tuple[dict[str, Any] | None, str | None, str | None, str | None]:
+    """Fetch a public-inbox manifest with optional HTTP conditional headers.
 
     Returns:
-        The parsed manifest, mapping epoch paths to their metadata.
+        Tuple of ``(manifest, etag, last_modified, origin)``. ``manifest`` is
+        ``None`` when conditional validators were sent and the server returned
+        HTTP 304 from a matching origin.
 
     Raises:
+        OperationCancelledError: If the underlying request was cancelled.
         RemoteError: If the manifest cannot be fetched, is not valid
             gzipped JSON, or is empty.
     """
     manifest_url = f'{base_url.rstrip("/")}/manifest.js.gz'
     logger.debug('Fetching manifest from %s', manifest_url)
 
+    cond_headers: dict[str, str] = {}
+    if etag:
+        cond_headers['If-None-Match'] = etag
+    if last_modified:
+        cond_headers['If-Modified-Since'] = last_modified
+
     try:
-        response = node.request('GET', manifest_url)
+        if cond_headers:
+            response = node_request(node, 'GET', manifest_url, headers=cond_headers)
+        else:
+            response = node_request(node, 'GET', manifest_url)
+        actual_origin = extract_origin(getattr(response, 'url', None)) or extract_origin(base_url)
+        if getattr(response, 'status_code', None) == 304 and cond_headers:
+            if expected_origin is not None and actual_origin != expected_origin:
+                logger.debug(
+                    'Ignoring 304 manifest response from %s (expected validator origin %s); refetching',
+                    actual_origin,
+                    expected_origin,
+                )
+                response = node_request(node, 'GET', manifest_url)
+                actual_origin = extract_origin(getattr(response, 'url', None)) or extract_origin(base_url)
+            else:
+                new_etag = extract_validator_header(response, 'ETag') or etag
+                new_last_mod = extract_validator_header(response, 'Last-Modified') or last_modified
+                return None, new_etag, new_last_mod, actual_origin
         response.raise_for_status()
+    except OperationCancelledError:
+        raise
     except Exception as e:
         raise RemoteError(f'Failed to fetch manifest from {manifest_url}: {e}') from e
 
@@ -57,6 +198,35 @@ def _fetch_manifest(node: LoreNode, base_url: str) -> dict[str, Any]:
     if not manifest:
         raise RemoteError(f'Empty manifest from {manifest_url}')
 
+    return (
+        manifest,
+        extract_validator_header(response, 'ETag'),
+        extract_validator_header(response, 'Last-Modified'),
+        actual_origin,
+    )
+
+
+def _fetch_manifest(node: LoreNode, base_url: str) -> dict[str, Any]:
+    """Fetch and parse a public-inbox manifest.
+
+    Manifests describe the epochs a public-inbox archive is split into,
+    which is what drives epoch mirroring. They are fetched gzipped from
+    ``{base_url}/manifest.js.gz``.
+
+    Args:
+        node: LoreNode to make the request with, giving mirror failover.
+        base_url: Base URL of the public-inbox archive.
+
+    Returns:
+        The parsed manifest, mapping epoch paths to their metadata.
+
+    Raises:
+        OperationCancelledError: If the underlying request was cancelled.
+        RemoteError: If the manifest cannot be fetched, is not valid
+            gzipped JSON, or is empty.
+    """
+    manifest, _, _, _ = fetch_manifest_conditional(node, base_url)
+    assert manifest is not None
     return manifest
 
 
@@ -134,6 +304,11 @@ class LoreFeed(PIFeed):
         """Fetch and parse the gzipped manifest from the Lore server."""
         return _fetch_manifest(self._node, self.feed_url)
 
+    @property
+    def lore_node(self) -> LoreNode:
+        """Return the LoreNode used for HTTP requests on this feed."""
+        return self._node
+
     def _git_mirror_config(self) -> dict[str, str]:
         """Return git config dict to redirect operations to the preferred mirror.
 
@@ -175,10 +350,8 @@ class LoreFeed(PIFeed):
         if retcode != 0:
             raise RemoteError(f'Git clone failed (exit {retcode}): {error.decode()}')
 
-    def get_manifest_epochs(self) -> list[tuple[int, str, str]]:
-        """Parse manifest to extract sorted list of (epoch, path, fingerprint) tuples."""
-        manifest = self.get_manifest()
-        # The keys are epoch paths, so we extract epoch numbers and paths
+    def _parse_manifest_epochs(self, manifest: dict[str, Any]) -> list[tuple[int, str, str]]:
+        """Extract sorted (epoch, path, fingerprint) tuples from a manifest."""
         epochs: list[tuple[int, str, str]] = []
         # The key ends in #.git, so grab the final path component and remove .git
         for epoch_path in manifest:
@@ -189,20 +362,82 @@ class LoreFeed(PIFeed):
                 epochs.append((epoch_num, epoch_path, fpr))
             except ValueError:
                 logger.warning('Invalid epoch string: %s in %s', epoch_str, self.feed_url)
-        # Sort epochs by their numeric value
         epochs.sort(key=lambda x: x[0])
         return epochs
 
+    def _load_manifest_meta(self) -> tuple[str | None, str | None, str | None]:
+        """Load cached manifest HTTP validators (ETag, Last-Modified, origin)."""
+        meta_file = self.feed_dir / 'manifest-meta.json'
+        if not meta_file.exists():
+            return None, None, None
+        try:
+            with meta_file.open() as mf:
+                data: object = json.load(mf)
+        except (OSError, ValueError):
+            return None, None, None
+        if not isinstance(data, dict):
+            return None, None, None
+        raw_etag: object = data.get('etag')
+        raw_last_mod: object = data.get('last_modified')
+        raw_origin: object = data.get('origin')
+        etag = raw_etag.strip() if isinstance(raw_etag, str) and raw_etag.strip() else None
+        last_mod = raw_last_mod.strip() if isinstance(raw_last_mod, str) and raw_last_mod.strip() else None
+        origin = extract_origin(raw_origin.strip()) if isinstance(raw_origin, str) and raw_origin.strip() else None
+        return etag, last_mod, origin
+
+    def _store_manifest_meta(
+        self,
+        etag: str | None,
+        last_modified: str | None,
+        origin: str | None = None,
+    ) -> None:
+        """Persist or clear cached manifest HTTP validators atomically."""
+        meta_file = self.feed_dir / 'manifest-meta.json'
+        if etag is None and last_modified is None:
+            with contextlib.suppress(OSError):
+                meta_file.unlink()
+            return
+        self.feed_dir.mkdir(parents=True, exist_ok=True)
+        payload = json.dumps({'etag': etag, 'last_modified': last_modified, 'origin': origin}, indent=2)
+        atomic_write(meta_file, payload)
+
+    def _fetch_conditional_epochs(
+        self,
+        *,
+        etag: str | None = None,
+        last_modified: str | None = None,
+        expected_origin: str | None = None,
+    ) -> tuple[list[tuple[int, str, str]] | None, str | None, str | None, str | None]:
+        """Fetch manifest conditionally and return parsed epochs plus validators and origin."""
+        manifest, new_etag, new_last_mod, origin = fetch_manifest_conditional(
+            self._node,
+            self.feed_url,
+            etag=etag,
+            last_modified=last_modified,
+            expected_origin=expected_origin,
+        )
+        if manifest is None:
+            return None, new_etag, new_last_mod, origin
+        return self._parse_manifest_epochs(manifest), new_etag, new_last_mod, origin
+
+    def get_manifest_epochs(self) -> list[tuple[int, str, str]]:
+        """Parse manifest to extract sorted list of (epoch, path, fingerprint) tuples."""
+        manifest, etag, last_mod, origin = fetch_manifest_conditional(self._node, self.feed_url)
+        assert manifest is not None
+        epochs = self._parse_manifest_epochs(manifest)
+        self.store_epochs_info(epochs)
+        self._store_manifest_meta(etag, last_mod, origin)
+        return epochs
+
     def store_epochs_info(self, epochs: list[tuple[int, str, str]]) -> None:
         """Record the manifest that the local epochs are now in sync with.
 
         Call this only after the fetch and the clone have succeeded, so
         that a failed update is retried on the next pull.
         """
+        self.feed_dir.mkdir(parents=True, exist_ok=True)
         epochs_file = self.feed_dir / 'epochs.json'
-        epochs_info = []
-        for enum, epath, fpr in epochs:
-            epochs_info.append({'epoch': enum, 'path': epath, 'fpr': fpr})
+        epochs_info = [{'epoch': enum, 'path': epath, 'fpr': fpr} for enum, epath, fpr in epochs]
         atomic_write(epochs_file, json.dumps(epochs_info, indent=2))
 
     def load_epochs_info(self) -> list[tuple[int, str, str]]:
@@ -280,7 +515,8 @@ class LoreFeed(PIFeed):
         """
         if not self.feed_dir.exists():
             self.feed_dir.mkdir(parents=True, exist_ok=True)
-        epochs = self.get_manifest_epochs()
+        epochs, _, _, _ = self._fetch_conditional_epochs()
+        assert epochs is not None
         epoch, _, _ = epochs[-1]
         self.clone_epoch(epoch)
         self.save_feed_state(epoch=epoch, success=True)
@@ -309,9 +545,28 @@ class LoreFeed(PIFeed):
     def _update_epochs(self, feed_state: dict[str, Any], keep_history_since: datetime | None) -> int:
         """Fetch and clone what the remote manifest has that we lack."""
         local_epoch_info = self.load_epochs_info()
-        remote_epoch_info = self.get_manifest_epochs()
+        cached_etag, cached_last_mod, cached_origin = self._load_manifest_meta()
+        primary_origin = current_primary_origin(self._node, self.feed_url)
+        send_etag: str | None = None
+        send_last_mod: str | None = None
+        send_expected_origin: str | None = None
+        if local_epoch_info and cached_origin is not None and primary_origin == cached_origin:
+            send_etag = cached_etag
+            send_last_mod = cached_last_mod
+            send_expected_origin = cached_origin
+        remote_epoch_info, new_etag, new_last_mod, response_origin = self._fetch_conditional_epochs(
+            etag=send_etag,
+            last_modified=send_last_mod,
+            expected_origin=send_expected_origin,
+        )
+        if remote_epoch_info is None:
+            logger.debug('Manifest not modified (304) for feed: %s', self.feed_dir)
+            if new_etag != cached_etag or new_last_mod != cached_last_mod or response_origin != cached_origin:
+                self._store_manifest_meta(new_etag, new_last_mod, response_origin)
+            return self.STATUS_NOCHANGE
         if local_epoch_info == remote_epoch_info:
             logger.debug('No new epochs found for feed: %s', self.feed_dir)
+            self._store_manifest_meta(new_etag, new_last_mod, response_origin)
             return self.STATUS_NOCHANGE
 
         # What is our highest epoch?
@@ -330,6 +585,7 @@ class LoreFeed(PIFeed):
         if highest_local_epoch == highest_remote_epoch:
             logger.debug('No new epochs detected for feed %s', self.feed_dir)
             self.store_epochs_info(remote_epoch_info)
+            self._store_manifest_meta(new_etag, new_last_mod, response_origin)
             return self.STATUS_UPDATED if updated else self.STATUS_NOCHANGE
 
         # In theory, we could have more than one new epoch, for example if
@@ -342,4 +598,5 @@ class LoreFeed(PIFeed):
         self.clone_epoch(epoch=highest_remote_epoch, shallow=False)
         self.save_feed_state(epoch=highest_remote_epoch, success=True)
         self.store_epochs_info(remote_epoch_info)
+        self._store_manifest_meta(new_etag, new_last_mod, response_origin)
         return self.STATUS_UPDATED
diff --git a/tests/test_digest_history.py b/tests/test_digest_history.py
index 844f966..e5f91a8 100644
--- a/tests/test_digest_history.py
+++ b/tests/test_digest_history.py
@@ -95,7 +95,11 @@ class TestFetchEpoch:
         with (
             patch.object(feed, 'load_feed_state', return_value={'epochs': {'0': {}}}),
             patch.object(feed, 'load_epochs_info', return_value=[(0, '/lkml/git/0.git', 'old')]),
-            patch.object(feed, 'get_manifest_epochs', return_value=[(0, '/lkml/git/0.git', 'new')]),
+            patch.object(
+                feed,
+                '_fetch_conditional_epochs',
+                return_value=([(0, '/lkml/git/0.git', 'new')], None, None, None),
+            ),
             patch.object(feed, 'feed_updated', return_value=True),
             patch.object(feed, 'save_feed_state'),
             patch.object(feed, 'store_epochs_info'),
diff --git a/tests/test_gui.py b/tests/test_gui.py
index 19097cb..975a36d 100644
--- a/tests/test_gui.py
+++ b/tests/test_gui.py
@@ -365,21 +365,46 @@ class TestSyncRescheduleAfterCancel:
         assert app.next_sync_time == pytest.approx(time.time() + 300, abs=5)
         assert not any(s.startswith('Error:') for s in statuses)
 
+    def test_cancel_lore_nodes_resets_session_gate_after_cancel_active(self, tmp_path: Path) -> None:
+        """_cancel_lore_nodes calls node.cancel_active() before reset_node_session_gate(node)."""
+        events: list[str] = []
+        node = _mock_node()
+        node.cancel_active.side_effect = lambda: events.append('cancel_active')
+        app = make_app(
+            nodes={'https://lore.kernel.org': node}, stop_event=MagicMock(), cfgpath=tmp_path / 'korgalore.toml'
+        )
+
+        with patch(
+            'korgalore.gui.reset_node_session_gate', side_effect=lambda _n: events.append('reset')
+        ) as mock_reset:
+            app._cancel_lore_nodes()
+
+        mock_reset.assert_called_once_with(node)
+        node.cancel_active.assert_called_once_with()
+        assert events == ['cancel_active', 'reset']
+
 
 class TestQuitStillShutsDown:
     """quit() keeps using the terminal shutdown(), not cancel_active()."""
 
     def test_shutdown_used_on_quit(self, tmp_path: Path) -> None:
+        events: list[str] = []
         node = _mock_node()
+        node.shutdown.side_effect = lambda: events.append('shutdown')
         app = make_app(
             nodes={'https://lore.kernel.org': node}, stop_event=MagicMock(), cfgpath=tmp_path / 'korgalore.toml'
         )
 
-        with patch('korgalore.gui.Gtk'):
+        with (
+            patch('korgalore.gui.Gtk'),
+            patch('korgalore.gui.reset_node_session_gate', side_effect=lambda _n: events.append('reset')) as mock_reset,
+        ):
             app.quit()
 
+        mock_reset.assert_called_once_with(node)
         node.shutdown.assert_called_once_with()
         node.cancel_active.assert_not_called()
+        assert events == ['shutdown', 'reset']
 
 
 class TestTargetCanReauthenticate:
diff --git a/tests/test_lore_manifest.py b/tests/test_lore_manifest.py
index 44b81dc..debe501 100644
--- a/tests/test_lore_manifest.py
+++ b/tests/test_lore_manifest.py
@@ -8,14 +8,19 @@ let a corrupt gzip escape as BadGzipFile and returned an empty dict for
 an empty manifest.
 """
 
+import json
 import re
+import threading
 from pathlib import Path
-from unittest.mock import MagicMock
+from typing import Any
+from unittest.mock import MagicMock, patch
 
 import pytest
+import requests
 
 from korgalore import RemoteError
-from korgalore.lore_feed import LoreFeed
+from korgalore.lore_feed import LoreFeed, get_node_gate, reset_node_session_gate
+from liblore import LoreNode, OperationCancelledError
 from tests.feed_helpers import gzipped_response, manifest_response
 
 
@@ -93,3 +98,470 @@ class TestGetManifest:
             RemoteError, match=re.escape('Failed to fetch manifest from https://lore.kernel.org/lkml/manifest')
         ):
             feed.get_manifest()
+
+
+def validator_manifest_response(
+    manifest_data: dict[str, Any],
+    *,
+    etag: str | None = None,
+    last_modified: str | None = None,
+    url: str | None = None,
+) -> MagicMock:
+    """Build a mock 200 OK manifest response with optional HTTP validators."""
+    response = manifest_response(manifest_data)
+    response.status_code = 200
+    if url is not None:
+        response.url = url
+    headers: dict[str, str] = {}
+    if etag is not None:
+        headers['ETag'] = etag
+    if last_modified is not None:
+        headers['Last-Modified'] = last_modified
+    response.headers = headers
+    return response
+
+
+def not_modified_response(
+    *,
+    etag: str | None = None,
+    last_modified: str | None = None,
+    url: str | None = None,
+) -> MagicMock:
+    """Build a mock 304 Not Modified response with an empty body."""
+    response = MagicMock()
+    response.status_code = 304
+    response.content = b''
+    if url is not None:
+        response.url = url
+    headers: dict[str, str] = {}
+    if etag is not None:
+        headers['ETag'] = etag
+    if last_modified is not None:
+        headers['Last-Modified'] = last_modified
+    response.headers = headers
+    return response
+
+
+class TestConditionalManifestCaching:
+    """Conditional manifest GETs and deferred epochs/validator commits."""
+
+    _DEFAULT_MANIFEST: dict[str, Any] = {'/lkml/git/0.git': {'fingerprint': 'aaa'}}
+
+    @staticmethod
+    def _init_and_sync_feed(feed: LoreFeed) -> None:
+        """Run init_feed + first update_feed so epochs.json and manifest-meta.json are seeded."""
+        with (
+            patch.object(feed, 'clone_epoch'),
+            patch.object(feed, 'fetch_epoch'),
+            patch.object(feed, 'feed_updated', return_value=False),
+            patch.object(feed, 'get_top_commit', return_value='a' * 40),
+        ):
+            assert feed.update_feed() == feed.STATUS_INITIALIZED
+            assert feed.update_feed() == feed.STATUS_NOCHANGE
+
+    def _make_cached_feed(
+        self,
+        tmp_path: Path,
+        *,
+        sync: bool = True,
+        etag: str | None = '"v1"',
+        last_modified: str | None = None,
+        url: str | None = None,
+    ) -> tuple[Path, LoreFeed, MagicMock]:
+        feed_dir = tmp_path / 'lkml'
+        resp = validator_manifest_response(
+            self._DEFAULT_MANIFEST,
+            etag=etag,
+            last_modified=last_modified,
+            url=url,
+        )
+        feed, mock_node = _make_feed(feed_dir, resp)
+        if sync:
+            self._init_and_sync_feed(feed)
+            mock_node.request.reset_mock()
+        return feed_dir, feed, mock_node
+
+    @staticmethod
+    def _read_meta(feed_dir: Path) -> dict[str, Any]:
+        meta: dict[str, Any] = json.loads((feed_dir / 'manifest-meta.json').read_text())
+        return meta
+
+    def test_init_feed_leaves_epochs_and_validators_unrecorded_until_first_update(self, tmp_path: Path) -> None:
+        """init_feed sends unconditional GET and defers epochs/validators until first update."""
+        feed_dir, feed, mock_node = self._make_cached_feed(
+            tmp_path, sync=False, last_modified='Mon, 01 Jan 2024 00:00:00 GMT'
+        )
+
+        with (
+            patch.object(feed, 'clone_epoch') as mock_clone,
+            patch.object(feed, 'get_top_commit', return_value='a' * 40),
+        ):
+            feed.init_feed()
+
+        mock_clone.assert_called_once_with(0)
+        mock_node.request.assert_called_once_with('GET', 'https://lore.kernel.org/lkml/manifest.js.gz')
+        assert not (feed_dir / 'epochs.json').exists()
+        assert not (feed_dir / 'manifest-meta.json').exists()
+
+        # First update_feed fetches unconditionally and commits epochs.json + manifest-meta.json
+        with (
+            patch.object(feed, 'fetch_epoch') as mock_fetch,
+            patch.object(feed, 'feed_updated', return_value=False),
+            patch.object(feed, 'get_top_commit', return_value='a' * 40),
+        ):
+            assert feed.update_feed() == feed.STATUS_NOCHANGE
+
+        mock_fetch.assert_called_once_with(0, None)
+        assert (feed_dir / 'epochs.json').exists()
+        assert self._read_meta(feed_dir) == {
+            'etag': '"v1"',
+            'last_modified': 'Mon, 01 Jan 2024 00:00:00 GMT',
+            'origin': 'https://lore.kernel.org',
+        }
+
+    def test_init_feed_does_not_commit_metadata_when_clone_fails(self, tmp_path: Path) -> None:
+        """If initial clone fails, neither epochs.json nor manifest-meta.json is committed."""
+        feed_dir, feed, _mock_node = self._make_cached_feed(
+            tmp_path, sync=False, last_modified='Mon, 01 Jan 2024 00:00:00 GMT'
+        )
+
+        with patch.object(feed, 'clone_epoch', side_effect=RemoteError('clone failed')):
+            with pytest.raises(RemoteError, match='clone failed'):
+                feed.init_feed()
+
+        assert not (feed_dir / 'epochs.json').exists()
+        assert not (feed_dir / 'manifest-meta.json').exists()
+
+    def test_update_feed_304_short_circuits_and_rotates_validators(self, tmp_path: Path) -> None:
+        """HTTP 304 skips gzip decode and git ops while persisting rotated validators."""
+        feed_dir, feed, mock_node = self._make_cached_feed(tmp_path, last_modified='Mon, 01 Jan 2024 00:00:00 GMT')
+        mock_node.request.return_value = not_modified_response(etag='"v2"')
+        with (
+            patch.object(feed, 'fetch_epoch') as mock_fetch,
+            patch.object(feed, 'clone_epoch') as mock_clone,
+        ):
+            status = feed.update_feed()
+
+        assert status == feed.STATUS_NOCHANGE
+        mock_fetch.assert_not_called()
+        mock_clone.assert_not_called()
+        mock_node.request.assert_called_once_with(
+            'GET',
+            'https://lore.kernel.org/lkml/manifest.js.gz',
+            headers={'If-None-Match': '"v1"', 'If-Modified-Since': 'Mon, 01 Jan 2024 00:00:00 GMT'},
+        )
+        assert self._read_meta(feed_dir) == {
+            'etag': '"v2"',
+            'last_modified': 'Mon, 01 Jan 2024 00:00:00 GMT',
+            'origin': 'https://lore.kernel.org',
+        }
+
+    def test_update_feed_unchanged_200_clears_missing_validators(self, tmp_path: Path) -> None:
+        """Unchanged 200 manifest returns STATUS_NOCHANGE without git fetch and drops absent validators."""
+        feed_dir, feed, mock_node = self._make_cached_feed(tmp_path)
+        assert (feed_dir / 'manifest-meta.json').exists()
+
+        mock_node.request.return_value = validator_manifest_response(self._DEFAULT_MANIFEST)
+        with patch.object(feed, 'fetch_epoch') as mock_fetch:
+            status = feed.update_feed()
+
+        assert status == feed.STATUS_NOCHANGE
+        mock_fetch.assert_not_called()
+        assert not (feed_dir / 'manifest-meta.json').exists()
+
+    def test_update_feed_defers_epochs_and_meta_until_fetch_and_clone_succeed(self, tmp_path: Path) -> None:
+        """Failure in fetch_epoch or subsequent clone_epoch keeps prior epochs.json and validators."""
+        feed_dir, feed, mock_node = self._make_cached_feed(tmp_path)
+
+        new_manifest = {
+            '/lkml/git/0.git': {'fingerprint': 'bbb'},
+            '/lkml/git/1.git': {'fingerprint': 'ccc'},
+        }
+        mock_node.request.return_value = validator_manifest_response(new_manifest, etag='"v2"')
+
+        # Failure during fetch_epoch preserves old validators and epochs.
+        with patch.object(feed, 'fetch_epoch', side_effect=RemoteError('fetch failed')):
+            with pytest.raises(RemoteError, match='fetch failed'):
+                feed.update_feed()
+        assert feed.load_epochs_info() == [(0, '/lkml/git/0.git', 'aaa')]
+        assert self._read_meta(feed_dir)['etag'] == '"v1"'
+
+        # fetch_epoch succeeds, but cloning epoch 1 fails: still keep old epochs and validators.
+        with (
+            patch.object(feed, 'fetch_epoch'),
+            patch.object(feed, 'feed_updated', return_value=True),
+            patch.object(feed, 'get_top_commit', return_value='b' * 40),
+            patch.object(feed, 'clone_epoch', side_effect=RemoteError('clone 1 failed')),
+        ):
+            with pytest.raises(RemoteError, match='clone 1 failed'):
+                feed.update_feed()
+        assert feed.load_epochs_info() == [(0, '/lkml/git/0.git', 'aaa')]
+        assert self._read_meta(feed_dir)['etag'] == '"v1"'
+
+        # Retry succeeds: epochs.json and manifest-meta.json advance together.
+        with (
+            patch.object(feed, 'fetch_epoch'),
+            patch.object(feed, 'feed_updated', return_value=False),
+            patch.object(feed, 'get_top_commit', return_value='b' * 40),
+            patch.object(feed, 'clone_epoch') as mock_clone,
+        ):
+            status = feed.update_feed()
+        assert status == feed.STATUS_UPDATED
+        mock_clone.assert_called_once_with(epoch=1, shallow=False)
+        assert feed.load_epochs_info() == [(0, '/lkml/git/0.git', 'bbb'), (1, '/lkml/git/1.git', 'ccc')]
+        assert self._read_meta(feed_dir)['etag'] == '"v2"'
+
+    @pytest.mark.parametrize('corrupt_content', ['not valid json{', '["list", "not", "dict"]'])
+    def test_corrupt_manifest_meta_falls_back_to_unconditional_get(self, tmp_path: Path, corrupt_content: str) -> None:
+        """Corrupt or wrong-typed manifest-meta.json falls back cleanly to unconditional GET."""
+        feed_dir, feed, mock_node = self._make_cached_feed(tmp_path)
+
+        (feed_dir / 'manifest-meta.json').write_text(corrupt_content)
+        mock_node.request.return_value = validator_manifest_response(self._DEFAULT_MANIFEST, etag='"v2"')
+
+        status = feed.update_feed()
+
+        assert status == feed.STATUS_NOCHANGE
+        mock_node.request.assert_called_once_with('GET', 'https://lore.kernel.org/lkml/manifest.js.gz')
+        assert self._read_meta(feed_dir)['etag'] == '"v2"'
+
+    @pytest.mark.parametrize('op', ['get_manifest', 'update_feed'])
+    def test_operation_cancelled_error_not_wrapped_as_remote_error(self, tmp_path: Path, op: str) -> None:
+        """liblore.OperationCancelledError propagates directly instead of becoming RemoteError."""
+        _, feed, mock_node = self._make_cached_feed(tmp_path, sync=(op == 'update_feed'))
+
+        mock_node.request.side_effect = OperationCancelledError('Request cancelled')
+        with pytest.raises(OperationCancelledError, match='Request cancelled'):
+            if op == 'get_manifest':
+                feed.get_manifest()
+            else:
+                feed.update_feed()
+
+    def test_update_feed_skips_validators_when_primary_origin_changes_or_missing_origin(self, tmp_path: Path) -> None:
+        """Primary origin change or legacy meta without origin triggers unconditional GET."""
+        feed_dir, feed, mock_node = self._make_cached_feed(
+            tmp_path, sync=False, url='https://lore.kernel.org/lkml/manifest.js.gz'
+        )
+        mock_node.origins = ['https://lore.kernel.org']
+        self._init_and_sync_feed(feed)
+
+        # Switch active primary origin to a mirror: must skip primary's cached ETag.
+        mock_node.request.reset_mock()
+        mock_node.origins = ['https://mirror.example.org', 'https://lore.kernel.org']
+        mock_node.request.return_value = validator_manifest_response(
+            self._DEFAULT_MANIFEST,
+            etag='"mirror-v1"',
+            url='https://mirror.example.org/lkml/manifest.js.gz',
+        )
+        assert feed.update_feed() == feed.STATUS_NOCHANGE
+        mock_node.request.assert_called_once_with('GET', 'https://lore.kernel.org/lkml/manifest.js.gz')
+        assert self._read_meta(feed_dir) == {
+            'etag': '"mirror-v1"',
+            'last_modified': None,
+            'origin': 'https://mirror.example.org',
+        }
+
+        # Legacy manifest-meta.json missing 'origin' must also force unconditional GET once.
+        (feed_dir / 'manifest-meta.json').write_text(json.dumps({'etag': '"legacy"', 'last_modified': None}))
+        mock_node.request.reset_mock()
+        mock_node.request.return_value = validator_manifest_response(
+            self._DEFAULT_MANIFEST,
+            etag='"mirror-v2"',
+            url='https://mirror.example.org/lkml/manifest.js.gz',
+        )
+        assert feed.update_feed() == feed.STATUS_NOCHANGE
+        mock_node.request.assert_called_once_with('GET', 'https://lore.kernel.org/lkml/manifest.js.gz')
+        assert self._read_meta(feed_dir)['origin'] == 'https://mirror.example.org'
+
+    def test_update_feed_304_from_different_origin_falls_back_to_unconditional_get(self, tmp_path: Path) -> None:
+        """A 304 served after failover to a different origin is discarded and refetched unconditionally."""
+        feed_dir, feed, mock_node = self._make_cached_feed(
+            tmp_path, sync=False, url='https://lore.kernel.org/lkml/manifest.js.gz'
+        )
+        mock_node.origins = ['https://lore.kernel.org']
+        self._init_and_sync_feed(feed)
+
+        updated_manifest = {'/lkml/git/0.git': {'fingerprint': 'bbb'}}
+        mock_node.request.reset_mock()
+        mock_node.request.side_effect = [
+            not_modified_response(etag='"bogus"', url='https://mirror.example.org/lkml/manifest.js.gz'),
+            validator_manifest_response(
+                updated_manifest,
+                etag='"mirror-v2"',
+                url='https://mirror.example.org/lkml/manifest.js.gz',
+            ),
+        ]
+        with (
+            patch.object(feed, 'fetch_epoch') as mock_fetch,
+            patch.object(feed, 'feed_updated', return_value=True),
+            patch.object(feed, 'save_feed_state'),
+        ):
+            status = feed.update_feed()
+
+        assert status == feed.STATUS_UPDATED
+        mock_fetch.assert_called_once_with(0, None)
+        assert mock_node.request.call_args_list == [
+            (('GET', 'https://lore.kernel.org/lkml/manifest.js.gz'), {'headers': {'If-None-Match': '"v1"'}}),
+            (('GET', 'https://lore.kernel.org/lkml/manifest.js.gz'), {}),
+        ]
+        assert self._read_meta(feed_dir) == {
+            'etag': '"mirror-v2"',
+            'last_modified': None,
+            'origin': 'https://mirror.example.org',
+        }
+
+    def test_get_manifest_epochs_updates_and_clears_manifest_meta(self, tmp_path: Path) -> None:
+        """get_manifest_epochs keeps manifest-meta.json in sync with epochs.json."""
+        feed_dir, feed, mock_node = self._make_cached_feed(
+            tmp_path,
+            sync=False,
+            last_modified='Mon, 01 Jan 2024 00:00:00 GMT',
+            url='https://lore.kernel.org/lkml/manifest.js.gz',
+        )
+
+        epochs = feed.get_manifest_epochs()
+
+        assert epochs == [(0, '/lkml/git/0.git', 'aaa')]
+        assert feed.load_epochs_info() == epochs
+        assert self._read_meta(feed_dir) == {
+            'etag': '"v1"',
+            'last_modified': 'Mon, 01 Jan 2024 00:00:00 GMT',
+            'origin': 'https://lore.kernel.org',
+        }
+
+        mock_node.request.return_value = validator_manifest_response(self._DEFAULT_MANIFEST)
+        feed.get_manifest_epochs()
+        assert not (feed_dir / 'manifest-meta.json').exists()
+
+    def test_concurrent_first_manifest_fetch_serializes_session_setup_and_resets_after_cancel(
+        self, tmp_path: Path
+    ) -> None:
+        """Shared LoreNode serializes first request to create one Session, then runs concurrently."""
+        from concurrent.futures import ThreadPoolExecutor
+
+        node = LoreNode('https://lore.kernel.org/all')
+        feed_a = LoreFeed('lkml', tmp_path / 'lkml', 'https://lore.kernel.org/lkml', lore_node=node)
+        feed_b = LoreFeed('netdev', tmp_path / 'netdev', 'https://lore.kernel.org/netdev', lore_node=node)
+        manifest = {'/lkml/git/0.git': {'fingerprint': 'aaa'}}
+
+        real_session_cls = requests.Session
+        lock = threading.Lock()
+        sessions_created = 0
+        in_flight = 0
+        max_in_flight = 0
+        first_entered = threading.Event()
+        second_barrier: threading.Barrier | None = None
+
+        def tracked_session() -> requests.Session:
+            nonlocal sessions_created
+            with lock:
+                sessions_created += 1
+            return real_session_cls()
+
+        def fake_session_request(_self: requests.Session, _method: str, url: str, **_kwargs: Any) -> MagicMock:
+            nonlocal in_flight, max_in_flight
+            with lock:
+                in_flight += 1
+                max_in_flight = max(max_in_flight, in_flight)
+                is_first = not first_entered.is_set()
+                first_entered.set()
+            try:
+                if is_first:
+                    # Yield slightly so a concurrent caller hits the gate lock if unserialized.
+                    threading.Event().wait(0.02)
+                if second_barrier is not None:
+                    second_barrier.wait()
+                return validator_manifest_response(manifest, url=url)
+            finally:
+                with lock:
+                    in_flight -= 1
+
+        with (
+            patch.object(real_session_cls, 'request', fake_session_request),
+            patch('liblore.node.requests.Session', side_effect=tracked_session),
+        ):
+            start_barrier = threading.Barrier(2, timeout=2.0)
+
+            def fetch_start(target: LoreFeed) -> dict[str, Any]:
+                start_barrier.wait()
+                return target.get_manifest()
+
+            with ThreadPoolExecutor(max_workers=2) as pool:
+                res_a, res_b = list(pool.map(fetch_start, [feed_a, feed_b]))
+
+            assert res_a == manifest
+            assert res_b == manifest
+            assert sessions_created == 1
+            assert max_in_flight == 1
+
+            # Subsequent requests run concurrently without serializing behind the gate lock.
+            max_in_flight = 0
+            second_barrier = threading.Barrier(2, timeout=2.0)
+            with ThreadPoolExecutor(max_workers=2) as pool:
+                res_a2, res_b2 = list(pool.map(lambda target: target.get_manifest(), [feed_a, feed_b]))
+            assert res_a2 == manifest
+            assert res_b2 == manifest
+            assert max_in_flight == 2
+            assert sessions_created == 1
+
+            # Cancelling resets the session gate so the next request creates a new session cleanly.
+            second_barrier = None
+            node.cancel_active()
+            reset_node_session_gate(node)
+            assert feed_a.get_manifest() == manifest
+            assert sessions_created == 2
+
+
+def test_reset_node_session_gate_does_not_block_and_ignores_stale_completion() -> None:
+    """reset_node_session_gate returns while initial request is blocked and prevents stale ready=True."""
+    from korgalore.lore_feed import node_request
+
+    class BlockingNode:
+        def __init__(self) -> None:
+            self.first_entered = threading.Event()
+            self.release_first = threading.Event()
+            self.calls = 0
+
+        def request(self, _method: str, _url: str, **_kwargs: Any) -> str:
+            self.calls += 1
+            if self.calls == 1:
+                self.first_entered.set()
+                assert self.release_first.wait(timeout=5.0)
+                return 'stale-response'
+            return 'fresh-response'
+
+    node: Any = BlockingNode()
+    gate = get_node_gate(node)
+    assert gate is not None
+
+    results: list[str] = []
+
+    def worker() -> None:
+        results.append(node_request(node, 'GET', 'https://lore.kernel.org/lkml/manifest.js.gz'))
+
+    t = threading.Thread(target=worker)
+    t.start()
+    assert node.first_entered.wait(timeout=5.0)
+
+    # Must return immediately without waiting for the blocked initial request.
+    reset_done = threading.Event()
+
+    def do_reset() -> None:
+        reset_node_session_gate(node)
+        reset_done.set()
+
+    rt = threading.Thread(target=do_reset)
+    rt.start()
+    assert reset_done.wait(timeout=1.0)
+    rt.join(timeout=1.0)
+
+    node.release_first.set()
+    t.join(timeout=5.0)
+
+    assert results == ['stale-response']
+    assert gate.ready is False
+    assert gate.generation == 1
+
+    fresh = node_request(node, 'GET', 'https://lore.kernel.org/lkml/manifest.js.gz')
+    assert fresh == 'fresh-response'
+    assert gate.ready is True
diff --git a/tests/test_pull.py b/tests/test_pull.py
index 1adb236..876aa8e 100644
--- a/tests/test_pull.py
+++ b/tests/test_pull.py
@@ -11,7 +11,7 @@ failures don't count.
 import json
 import logging
 import threading
-from collections.abc import Iterator
+from collections.abc import Iterator, Mapping
 from datetime import UTC, datetime
 from pathlib import Path
 from typing import Any
@@ -31,8 +31,10 @@ from korgalore import (
     RemoteError,
     StateError,
     atomic_write,
+    make_lore_node,
 )
 from korgalore.cli import (
+    FEED_UPDATE_MAX_WORKERS,
     SKIPPED_NOOP_COMMIT,
     check_rule_labels,
     deliver_commit,
@@ -44,9 +46,11 @@ from korgalore.cli import (
     update_all_feeds,
 )
 from korgalore.gmail_target import GmailTarget
+from korgalore.lei_feed import LeiFeed
 from korgalore.lore_feed import LoreFeed
 from korgalore.maildir_target import MaildirTarget
 from korgalore.pi_feed import PIFeed
+from liblore import LoreNode, OperationCancelledError
 from tests.conftest import make_pi_feed
 from tests.digest_helpers import DAILY, InboxRepo, make_ctx
 
@@ -63,6 +67,7 @@ def _make_feed(feed_key: str, status: int = PIFeed.STATUS_UPDATED, error: Except
     feed = MagicMock(spec=LoreFeed)
     feed.feed_key = feed_key
     feed.feed_url = f'https://example.com/{feed_key}'
+    feed.lore_node = MagicMock()
     if error is not None:
         feed.update_feed.side_effect = error
     else:
@@ -76,7 +81,7 @@ def _make_feed(feed_key: str, status: int = PIFeed.STATUS_UPDATED, error: Except
 
 
 def _make_obj(
-    feeds: dict[str, MagicMock], with_deliveries: bool = True, labels: list[str] | None = None
+    feeds: Mapping[str, Any], with_deliveries: bool = True, labels: list[str] | None = None
 ) -> dict[str, Any]:
     """Build ctx.obj with one delivery per feed, all to the same target."""
     target = MagicMock()
@@ -1382,3 +1387,261 @@ class TestRunLockedPullPipelinedGmail:
         assert not (repo.feed_dir / 'korgalore.d-lkml.failed').exists()
         next_info = json.loads((repo_next.feed_dir / 'korgalore.d-next.info').read_text())
         assert next_info['epochs']['0']['last'] == next_commits[1]
+
+
+class TestUpdateAllFeedsParallel:
+    """Bounded parallel LoreFeed updates in update_all_feeds()."""
+
+    @staticmethod
+    def _make_lore_feeds(tmp_path: Path, count: int, node: LoreNode) -> dict[str, LoreFeed]:
+        return {
+            f'lore-{i}': LoreFeed(
+                f'lore-{i}', tmp_path / f'lore-{i}', f'https://lore.kernel.org/list-{i}', lore_node=node
+            )
+            for i in range(count)
+        }
+
+    def test_parallel_lore_updates_bounded_to_max_workers(self) -> None:
+        """More than FEED_UPDATE_MAX_WORKERS LoreFeeds run in parallel, capped at 4 workers."""
+        assert FEED_UPDATE_MAX_WORKERS == 4
+        lock = threading.Lock()
+        active = 0
+        max_active = 0
+        entered = 0
+        barrier = threading.Barrier(FEED_UPDATE_MAX_WORKERS, timeout=2.0)
+
+        def slow_update() -> int:
+            nonlocal active, max_active, entered
+            with lock:
+                idx = entered
+                entered += 1
+                active += 1
+                max_active = max(max_active, active)
+            try:
+                if idx < FEED_UPDATE_MAX_WORKERS:
+                    barrier.wait()
+                return PIFeed.STATUS_UPDATED
+            finally:
+                with lock:
+                    active -= 1
+
+        feeds = {f'lore-{i}': _make_feed(f'lore-{i}') for i in range(6)}
+        for feed in feeds.values():
+            feed.update_feed.side_effect = slow_update
+
+        ctx = make_ctx(_make_obj(feeds))
+        updated, initialized = update_all_feeds(ctx)
+
+        assert max_active == FEED_UPDATE_MAX_WORKERS
+        assert updated == [f'lore-{i}' for i in range(6)]
+        assert initialized == []
+        assert ctx.obj['failed_feeds'] == []
+
+    def test_parallel_results_preserve_feed_insertion_order(self) -> None:
+        """updated_feeds, initialized_feeds, and failed_feeds follow feeds.keys() regardless of finish order."""
+        delta_done = threading.Event()
+        gamma_done = threading.Event()
+        beta_done = threading.Event()
+
+        def alpha_update() -> int:
+            assert beta_done.wait(timeout=2.0)
+            return PIFeed.STATUS_UPDATED
+
+        def beta_update() -> int:
+            assert delta_done.wait(timeout=2.0)
+            assert gamma_done.wait(timeout=2.0)
+            beta_done.set()
+            return PIFeed.STATUS_INITIALIZED
+
+        def gamma_update() -> int:
+            gamma_done.set()
+            raise RemoteError('gamma failed')
+
+        def delta_update() -> int:
+            delta_done.set()
+            return PIFeed.STATUS_UPDATED | PIFeed.STATUS_INITIALIZED
+
+        side_effects: dict[str, Any] = {
+            'alpha': alpha_update,
+            'beta': beta_update,
+            'gamma': gamma_update,
+            'delta': delta_update,
+        }
+        feeds = {name: _make_feed(name) for name in side_effects}
+        for name, fn in side_effects.items():
+            feeds[name].update_feed.side_effect = fn
+
+        ctx = make_ctx(_make_obj(feeds))
+        updated, initialized = update_all_feeds(ctx)
+
+        assert updated == ['alpha', 'delta']
+        assert initialized == ['beta', 'delta']
+        assert ctx.obj['failed_feeds'] == ['gamma']
+
+    @pytest.mark.parametrize('exc', [RemoteError('net'), PublicInboxError('pi'), GitError('git')])
+    def test_parallel_failures_recorded_in_feed_order(self, exc: Exception) -> None:
+        """All handled feed exceptions are caught per feed and placed in failed_feeds in config order."""
+        feeds = {
+            'first': _make_feed('first', PIFeed.STATUS_UPDATED),
+            'mid': _make_feed('mid', error=exc),
+            'last': _make_feed('last', PIFeed.STATUS_NOCHANGE),
+        }
+        ctx = make_ctx(_make_obj(feeds))
+        updated, initialized = update_all_feeds(ctx)
+
+        assert updated == ['first']
+        assert initialized == []
+        assert ctx.obj['failed_feeds'] == ['mid']
+
+    def test_mixed_lore_and_lei_runs_lei_and_callbacks_on_main_thread(self, tmp_path: Path) -> None:
+        """Multi-origin LoreNodes probe on main thread before workers; LeiFeed and callbacks stay on main thread."""
+        main_tid = threading.get_ident()
+        call_log: list[tuple[str, str, int]] = []
+        callback_tids: list[int] = []
+        log_lock = threading.Lock()
+
+        node_a = LoreNode('https://lore.kernel.org/all', fallback_urls=['https://mirror.example.org'])
+        node_b = LoreNode('https://lore.kernel.org/netdev', fallback_urls=['https://mirror.example.org'])
+        lore_a = LoreFeed('lore-a', tmp_path / 'a', 'https://lore.kernel.org/lkml', lore_node=node_a)
+        lore_b = LoreFeed('lore-b', tmp_path / 'b', 'https://lore.kernel.org/netdev', lore_node=node_b)
+        lei = MagicMock(
+            spec=LeiFeed,
+            feed_key='lei-local',
+            feed_url='lei:///tmp/lei-local',
+            STATUS_UPDATED=PIFeed.STATUS_UPDATED,
+            STATUS_INITIALIZED=PIFeed.STATUS_INITIALIZED,
+            STATUS_NOCHANGE=PIFeed.STATUS_NOCHANGE,
+        )
+
+        def record(name: str, kind: str) -> int:
+            tid = threading.get_ident()
+            with log_lock:
+                call_log.append((name, kind, tid))
+            return PIFeed.STATUS_UPDATED
+
+        lei.update_feed.side_effect = lambda: record('lei-local', 'update')
+        ctx = make_ctx(_make_obj({'lore-a': lore_a, 'lei-local': lei, 'lore-b': lore_b}, with_deliveries=False))
+        with (
+            patch.object(node_a, 'probe_origins', side_effect=lambda: record('lore-a', 'probe')),
+            patch.object(node_b, 'probe_origins', side_effect=lambda: record('lore-b', 'probe')),
+            patch.object(LoreFeed, 'update_feed', autospec=True, side_effect=lambda s: record(s.feed_key, 'update')),
+        ):
+            updated, _ = update_all_feeds(ctx, status_callback=lambda _msg: callback_tids.append(threading.get_ident()))
+
+        assert updated == ['lore-a', 'lei-local', 'lore-b']
+        assert all(tid == main_tid for tid in callback_tids)
+        assert ('lei-local', 'update', main_tid) in call_log
+
+        probe_indices = [i for i, (_, kind, _) in enumerate(call_log) if kind == 'probe']
+        lore_indices = [i for i, (n, kind, _) in enumerate(call_log) if kind == 'update' and n.startswith('lore-')]
+        assert len(probe_indices) == 2
+        assert all(call_log[i][2] == main_tid for i in probe_indices)
+        assert max(probe_indices) < min(lore_indices)
+        assert all(call_log[i][2] != main_tid for i in lore_indices)
+
+    def test_shared_lore_node_preinitialized_once_before_worker_threads(self, tmp_path: Path) -> None:
+        """Real LoreFeeds sharing one multi-origin LoreNode probe origins once on main thread."""
+        main_tid = threading.get_ident()
+        node = LoreNode('https://lore.kernel.org/all', fallback_urls=['https://mirror.example.org'])
+        probe_tids: list[int] = []
+        update_events: list[tuple[str, int, list[int]]] = []
+        lock = threading.Lock()
+
+        feeds = self._make_lore_feeds(tmp_path, 2, node)
+
+        def fake_update(self: LoreFeed) -> int:
+            with lock:
+                update_events.append((self.feed_key, threading.get_ident(), list(probe_tids)))
+            return LoreFeed.STATUS_NOCHANGE
+
+        ctx = make_ctx(_make_obj(feeds, with_deliveries=False))
+        with (
+            patch.object(node, 'probe_origins', side_effect=lambda: probe_tids.append(threading.get_ident())),
+            patch.object(LoreFeed, 'update_feed', autospec=True, side_effect=fake_update),
+        ):
+            updated, initialized = update_all_feeds(ctx)
+
+        assert (updated, initialized) == ([], [])
+        assert probe_tids == [main_tid]
+        assert len(update_events) == 2
+        assert all(tid != main_tid and seen_probes == [main_tid] for _, tid, seen_probes in update_events)
+
+    def test_parallel_operation_cancelled_stops_pending_workers_and_propagates(self) -> None:
+        """OperationCancelledError propagates out of update_all_feeds and aborts queued feeds."""
+        import korgalore.cli as cli_mod
+
+        executed: list[str] = []
+        lock = threading.Lock()
+        workers_ready = threading.Barrier(FEED_UPDATE_MAX_WORKERS, timeout=2.0)
+        cancel_events: list[threading.Event] = []
+        orig_run = cli_mod.run_feed_update
+
+        def wrapped_run(
+            feed: LeiFeed | LoreFeed,
+            keep_history_since: datetime | None,
+            cancel_event: threading.Event | None = None,
+        ) -> int:
+            if cancel_event is not None:
+                with lock:
+                    cancel_events.append(cancel_event)
+            return orig_run(feed, keep_history_since, cancel_event)
+
+        def make_update(name: str) -> Any:
+            def update() -> int:
+                with lock:
+                    executed.append(name)
+                    ev = cancel_events[0] if name != 'lore-0' else None
+                workers_ready.wait()
+                if name == 'lore-0':
+                    raise OperationCancelledError('Node shut down')
+                assert ev is not None and ev.wait(timeout=2.0)
+                return PIFeed.STATUS_NOCHANGE
+
+            return update
+
+        feeds = {f'lore-{i}': _make_feed(f'lore-{i}') for i in range(FEED_UPDATE_MAX_WORKERS + 2)}
+        for name, feed in feeds.items():
+            feed.update_feed.side_effect = make_update(name)
+
+        ctx = make_ctx(_make_obj(feeds))
+        with patch.object(cli_mod, 'run_feed_update', side_effect=wrapped_run):
+            with pytest.raises(OperationCancelledError, match='Node shut down'):
+                update_all_feeds(ctx)
+
+        assert ctx.obj['failed_feeds'] == []
+        assert len(executed) == FEED_UPDATE_MAX_WORKERS
+
+    def test_parallel_keyboard_interrupt_cancels_futures_and_calls_cancel_active(self, tmp_path: Path) -> None:
+        """KeyboardInterrupt aborts queued feeds and calls cancel_active() on all LoreNodes."""
+        node_used = make_lore_node('https://lore.kernel.org/all')
+        node_extra = make_lore_node('https://subspace.kernel.org/all')
+        executed: list[str] = []
+        lock = threading.Lock()
+        workers_ready = threading.Barrier(FEED_UPDATE_MAX_WORKERS, timeout=2.0)
+        aborted = threading.Event()
+        feeds = self._make_lore_feeds(tmp_path, FEED_UPDATE_MAX_WORKERS + 2, node_used)
+
+        def fake_update(self: LoreFeed) -> int:
+            with lock:
+                executed.append(self.feed_key)
+            workers_ready.wait()
+            if self.feed_key == 'lore-0':
+                raise KeyboardInterrupt
+            assert aborted.wait(timeout=2.0)
+            return LoreFeed.STATUS_NOCHANGE
+
+        obj = _make_obj(feeds, with_deliveries=False)
+        obj['lore_nodes'] = {'primary': node_used, 'extra': node_extra}
+        ctx = make_ctx(obj)
+
+        with (
+            patch.object(LoreFeed, 'update_feed', autospec=True, side_effect=fake_update),
+            patch.object(node_used, 'cancel_active', side_effect=aborted.set) as mock_cancel_used,
+            patch.object(node_extra, 'cancel_active') as mock_cancel_extra,
+        ):
+            with pytest.raises(KeyboardInterrupt):
+                update_all_feeds(ctx)
+
+        mock_cancel_used.assert_called_once_with()
+        mock_cancel_extra.assert_called_once_with()
+        assert len(executed) == FEED_UPDATE_MAX_WORKERS

-- 
2.56.1.987.g2ec0ab4260-goog

