Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615790;
	b=PTTkc2Ab7PYGiIgoxLRi5OLT3KmviwY1pZzgGYJ9y08RPW7R9YQjxkeQ8IbHIx5RwS8d
	 /X2mxRdIsz/Qu7lxDtvC8LLDNKs6dMb8rbHB5z/P++fFz87hp7egHCjh6HFq9ayRexYYi
	 LkQtH5dEV/g6nGyRbPwxFpyTuNSX+2hRZL3tx7GVS5a7kh9T49wOzxGYJamoNbbcay0uU
	 47I+iL7BJ49kxrj2An9LJVfhhjCrRu+BdbfLYiyHO9ZQlQ+muvjnSbBI67dXc/E/lrvh1
	 A+JisAdfNDl4Zq/lve7nJ2RXaXEvp5SQgm8y7WFIXhsZ3+lJ3RktCyX4UkvBOgP33CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615790;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=sD1HMSGhr/GUUcEhAOasVtouhgSCGR5s1ekl/S5m+o0=;
	b=mqujpuWYKtm8GMjtDjTandx5hi6S297IygntAT/kf9b9SumnRQRQ3qwcmIN7oZYZD47G
	 5Bp4+tOeZYl8eVFG+3IIpe9Boyv4kdpScjPS2TdF71LjdQOLn9DqyCJLxkJpydRYedg3f
	 r72d3ANLOvqKSNnEuxetSYM6MPPo94QHJAgDeHRHQ/uNVKc/Tfm/mEcY9WgqF7enWomPx
	 0T7IB1ySPVcuYKLbs9QmlMnh30qSsJMf5tMVsMvauLYhtfQhGJhFktkGFWXgt6s0vsRjH
	 x54R+6zbaDMU8lD08MfC3Bhl5UG974q0oFoUZczTptFkRvycgm1qsoYM41l50o6Qa0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCUTW6o9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB822606A322
	for <tools@linux.kernel.org>; Mon,  7 Dec 2026 03:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCUTW6o9
Received: by smtp.kernel.org (Postfix)
	id 46A6C1F00A10; Mon,  7 Dec 2026 03:56:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615790;
	b=Vjr7/Ue+KeYn74uG8vADFTzh0VbHsZmXpBVz4ecqXsSGxurXuWrOhroGR4mjiu9KhVOD
	 ffE027wfg3rtpDeUTTXBFIumzO6B6Ik4yE8VT1c6FPG1DpJhcj2c6ZsHtcqq1eW1TGGIH
	 tii/VxmUkrUyuY9RmCWf1nyc7bMPeLY3JYroe2KXK0LRC17UlSGoGQXzp1/sS8ATFI033
	 6TbXgyExEP6LvfwSzSzeIyf4OJWLFwKoK8+bTKb2UeVi+uj0kYcvFHT0fU2fMgBqFiZBe
	 U2tFBUkBMCKKiaF4EWWNm0i1BIIH1aWlsWN+CL8FjzepZ44gEz45Cgf4c8vu2cbl0Qg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=sD1HMSGhr/GUUcEhAOasVtouhgSCGR5s1ekl/S5m+o0=;
	b=BulWJm5CNsJRBt5h2TAETGu7G8ieEHl/VaO4ppqCMNGNlB01N36nKy7FXNjmp5pXmM9q
	 dUrdGBC1n6yYEtuyAteFFBmKd9ozJ1+0pqhQ/iot4Y3dPIpdP6HgUPdeO357BFqstbx00
	 kW/A7LAQIe8RuxMFobC1YeYRV7mGDInGbpllpkVrZwjK8zzR3Yge/4ytGRIMchA6LK2Ee
	 n04E4XBtREKeGb9B/Jjy65JFQQZovd3rsWH2yxdG5a/RoUWEpE5p4LsMsR1UcoAZn8iQC
	 UQgpyrb+8XHrsXJYFAwDl6/y0V/FjBgmKoLpj712wmxt2LRSW+MTj/lQ5AyzqIOWYVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCUTW6o9;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E38B41F0093B
	for <tools@kernel.org>; Mon,  7 Dec 2026 03:56:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCUTW6o9
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E38B41F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so4688188eec.1
        for <tools@kernel.org>; Sun, 06 Dec 2026 19:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615788; x=1797220588; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sD1HMSGhr/GUUcEhAOasVtouhgSCGR5s1ekl/S5m+o0=;
        b=KCUTW6o9DsrOnXwVsSPkErTq/hrcSzPUkqs9CgdJSr3n3vQbtMQLTCQ9pcbqThGXEP
         CyCIWV+94oSZ6EPdORYMYmnli1K14MCTT3MYA/reQteg88WLK7YNxMPL34+ujfQ9Kliq
         1POEMgwfPZKgdXZzrcUhT3rY5NotBfuuJXPNrSavd2ZC9bqigvFrWd1WFnY9c2ZjFiPX
         J2riJb5VQ6PjbdGNdNP88UOFdGdsPSTshAuu1x57Ysp3Ro1RFjsaPfzaJicg4i0Qva+4
         i4n43ahYvFMIfxlYevhM0TE60mj/RwxW9vkOU6PYIAaA7b20D3O0ImCNtAvS71CXYYMQ
         e5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615788; x=1797220588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sD1HMSGhr/GUUcEhAOasVtouhgSCGR5s1ekl/S5m+o0=;
        b=YY0frQ7p2rCKdk2WSi0dar/IpteLuKYxNc/YjM7jg730kt9zZWk8ABOJHOiJowS4MI
         0lSwism9fw/FDc6bPOd60naoMCqmZazoGNdcNicYnD8fGgQjaL0szec3Tb6zircq0fRr
         owCUZudWIsy2uj5F8fU3JZwOXpn5HwYc3kjTtELJeopo71rx9VlzlId1ZP9JB78VyzPY
         sCkd5Y2aSyrOEElYuO4aigBm48aIIp+F53MiFWRZsH4gUkdQzKGCzG45d1cfDrCokJSC
         SdMzrJQmRjAfrO0BDzCMsHAo3FHOsPHHMXprsdxzcRpRJbjy4q0CZA7eAK7WLLv36l87
         NiNQ==
X-Gm-Message-State: AB4q+uF1sl58iWxu9YevehDIdF6ZQLXAp7NlGf2B3i0cUQCShBSSIr5L
	0w2FY4gOksNSVi8RlUudnd8XimU7U4ZxeyRpZ+Uhqd/wjjwfTkP+DRIcrAYz7w==
X-Gm-Gg: AZFdTZeKe3zpz1wYzi1Do7qS1FYDJiEheaBRmwkE0VHPbJvQbH+81Dvof4qM3mGEsbr
	YW6Z8zFPcYxCKnVUvUcsgzko6IToZ4lP5BLliZaCOQGqw1o3yMYZpdn/v1p0q1C71ksoNrkGDl/
	2w4kUDK1OwwlV48Fn+MwJFjfta1/REF7ERjTNr6Z/ppYIhmohcDypJPgQBvFWq0O5N9uMse44JT
	P7KjU6jdflL2OGnKWhUfwH3ZEUBz4AUwYpihsGUJeg8t4qRtc+8vHM9TGn40vmgjHrhRhiScGgA
	agPA/vVL2CO3qMW9tXYuySp4A/sjAIOk+gIrmmnlmIV+O9dvP3FIKDozJOnZPqXPPF+JPKpLBNn
	rl2n7suCPv5k+CloX+PKpTCfA+/7DGUzriKjMgBthHkKgWCMfD8vPwM4vel+4sERPFy0SvWJruU
	+Y6lyJD2C3tHpxQrJDGwZdUER/1WgggLgOV4ef+WxGncQbX8hLyzB0tE9CvbVMjuvO78l3JlRNP
	z39gS8lYWZCOy2/H+uyxYs93HtzgYm2LEyyELMpW0PzDF4lsVVzSO2kgOrxRCQuO9GOUrhnVZ+q
	lGLaEwDl9MDFXiXftB6OToOf9uMJeT6IELEUgfK5hljyWliXn6qOiaPtAPFnMC6uoVE1nFzCDu3
	P3OXzFTUWKjgImwBJgvg=
X-Received: by 2002:a05:7301:7d0d:b0:387:217d:98d with SMTP id 5a478bee46e88-38752151bfdmr9253236eec.32.1796615787832;
        Sun, 06 Dec 2026 19:56:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:8fc2:4cfc:baab:4039])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40762404eec.11.2026.12.06.19.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:56:27 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 06 Dec 2026 19:56:12 -0800
Subject: [PATCH kgl 3/6] Batch delivery state checkpoints during bulk pulls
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
Message-Id: <20261206-perf-v1-3-f35288175d42@gmail.com>
References: <20261206-perf-v1-0-f35288175d42@gmail.com>
In-Reply-To: <20261206-perf-v1-0-f35288175d42@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

During catch-up pulls, saving delivery state previously parsed,
re-serialized, and atomically rewrote the JSON checkpoint file after
every message. For large backlogs this caused thousands of temporary
file creations, fsync metadata updates, and directory renames per run.

Keep standalone state writes write-through by default, and add an opt-in
batching context to buffer per-delivery state updates in memory using
isolated snapshots so caller reads cannot mutate buffered entries. Flush
buffered state atomically every 25 updates, every 5 seconds, whenever
digest state is recorded, before writing failed-commit records, on
explicit delivery switches, upon context exit including errors or
interrupts, and before releasing the feed lock, and wrap the bulk pull
delivery loop in this batching context.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 src/korgalore/cli.py     |  36 ++++++++++----
 src/korgalore/pi_feed.py |  99 ++++++++++++++++++++++++++++++++++++--
 tests/test_pi_feed.py    | 120 ++++++++++++++++++++++++++++++++++++++++++++++-
 tests/test_pull.py       |  61 +++++++++++++++++++++++-
 4 files changed, 299 insertions(+), 17 deletions(-)

diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index 08cea73..2beea60 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -11,7 +11,7 @@ import tomllib
 import urllib.parse
 import uuid
 from collections.abc import Callable, Generator, Mapping, Sequence
-from contextlib import contextmanager, suppress
+from contextlib import ExitStack, contextmanager, suppress
 from dataclasses import dataclass
 from datetime import UTC, datetime
 from email import policy
@@ -2483,20 +2483,35 @@ def run_locked_pull(
 
         logger.debug('Delivering %d messages to target: %s', len(run_list), target_name)
 
-        with click.progressbar(
-            run_list,
-            label='Delivering to ' + target_name,
-            show_pos=True,
-            item_show_func=lambda x: (x is not None and format_key_for_display(x[0])) or None,
-            file=progress_file(ctx.obj['hide_bar']),
-        ) as bar:
+        unique_feeds: dict[int, LeiFeed | LoreFeed] = {}
+        for _, _, feed, _, _, _, _ in run_list:
+            unique_feeds[id(feed)] = feed
+
+        with (
+            ExitStack() as stack,
+            click.progressbar(
+                run_list,
+                label='Delivering to ' + target_name,
+                show_pos=True,
+                item_show_func=lambda x: (x is not None and format_key_for_display(x[0])) or None,
+                file=progress_file(ctx.obj['hide_bar']),
+            ) as bar,
+        ):
+            for feed in unique_feeds.values():
+                stack.enter_context(feed.batch_delivery_updates())
+
             # We bail on a target if we have more than 5 consecutive failures
             consecutive_failures = 0
             prev_dname: str | None = None
+            prev_feed: LeiFeed | LoreFeed | None = None
             for dname, target, feed, epoch, commit, labels, subfolder in bar:
-                if status_callback and dname != prev_dname:
-                    status_callback(f'Delivering {format_key_for_display(dname)}...')
+                if dname != prev_dname:
+                    if prev_feed is not None and prev_dname is not None:
+                        prev_feed.flush_delivery_info(prev_dname)
+                    if status_callback:
+                        status_callback(f'Delivering {format_key_for_display(dname)}...')
                     prev_dname = dname
+                    prev_feed = feed
                 if consecutive_failures >= 5:
                     logger.error('Aborting deliveries to target "%s" due to repeated failures.', target_name)
                     break
@@ -2519,6 +2534,7 @@ def run_locked_pull(
                     break
 
                 if msgid is None:
+                    feed.flush_delivery_info(dname)
                     consecutive_failures += 1
                     continue
                 if msgid in (SKIPPED_BOZOFILTER, SKIPPED_NOOP_COMMIT):
diff --git a/src/korgalore/pi_feed.py b/src/korgalore/pi_feed.py
index 561e016..fc45297 100644
--- a/src/korgalore/pi_feed.py
+++ b/src/korgalore/pi_feed.py
@@ -1,6 +1,9 @@
 import contextlib
+import copy
 import json
 import logging
+import time
+from collections.abc import Generator
 from datetime import UTC, datetime, timedelta
 from email.message import EmailMessage
 from fcntl import LOCK_EX, LOCK_NB, LOCK_UN, lockf
@@ -47,6 +50,12 @@ class PIFeed:
         self._branch_cache: dict[str, str] = {}
         self._empty_repo_cache: dict[int, bool] = {}
         self._commit_date_cache: dict[tuple[int, str], str] = {}
+        self._batch_depth: int = 0
+        self._batch_max_updates: int = 25
+        self._batch_max_interval: float = 5.0
+        self._batch_states: dict[str, dict[str, Any]] = {}
+        self._batch_dirty_counts: dict[str, int] = {}
+        self._batch_last_flush: dict[str, float] = {}
         self.feed_key: str = feed_key
         self.feed_dir: Path = feed_dir
         self.feed_type: str = 'unknown'
@@ -586,14 +595,20 @@ class PIFeed:
         key = str(self.feed_dir)
         try:
             lockfh = LOCKED_FEEDS[key]
+        except KeyError as e:
+            raise PublicInboxError(f"Feed '{key}' is not locked.") from e
+        try:
+            self.flush_delivery_info()
+        finally:
             lockf(lockfh, LOCK_UN)
             lockfh.close()
             del LOCKED_FEEDS[key]
             self._empty_repo_cache.clear()
             self._commit_date_cache.clear()
+            self._batch_states.clear()
+            self._batch_dirty_counts.clear()
+            self._batch_last_flush.clear()
             logger.debug("Released lock for feed '%s'.", key)
-        except KeyError as e:
-            raise PublicInboxError(f"Feed '{key}' is not locked.") from e
 
     def get_failed_commits_for_delivery(self, delivery_name: str) -> list[tuple[int, str]]:
         """Return list of (epoch, commit) tuples that previously failed delivery."""
@@ -648,6 +663,9 @@ class PIFeed:
 
     def mark_failed_delivery(self, delivery_name: str, epoch: int, commit_hash: str) -> None:
         """Record a failed delivery attempt for later retry."""
+        # Persist any buffered delivery pointer before recording the failure so
+        # the .info and .failed files remain consistent on disk.
+        self.flush_delivery_info(delivery_name)
         # We've attempted to deliver a message, but it failed. Record this in the
         # korgalore.{delivery_name}.failed file.
         state_file = self._get_state_file_path(delivery_name, 'failed')
@@ -765,6 +783,50 @@ class PIFeed:
             'commit_date': commit_date,
         }
 
+    @contextlib.contextmanager
+    def batch_delivery_updates(
+        self,
+        max_updates: int = 25,
+        max_interval: float = 5.0,
+    ) -> Generator[None]:
+        """Buffer delivery state checkpoints across bulk deliveries.
+
+        While active, non-digest writes to ``korgalore.<delivery>.info`` stay
+        in memory and are flushed atomically every *max_updates* updates, after
+        *max_interval* seconds, on failure recording, on explicit flush, or
+        upon exiting the context manager.
+        """
+        if self._batch_depth == 0:
+            self._batch_max_updates = max_updates
+            self._batch_max_interval = max_interval
+        self._batch_depth += 1
+        try:
+            yield
+        finally:
+            self._batch_depth -= 1
+            if self._batch_depth == 0:
+                try:
+                    self.flush_delivery_info()
+                finally:
+                    self._batch_states.clear()
+                    self._batch_dirty_counts.clear()
+                    self._batch_last_flush.clear()
+
+    def flush_delivery_info(self, delivery_name: str | None = None) -> None:
+        """Flush buffered delivery state checkpoints atomically to disk."""
+        if delivery_name is not None:
+            targets = [delivery_name] if self._batch_dirty_counts.get(delivery_name, 0) > 0 else []
+        else:
+            targets = [name for name, count in self._batch_dirty_counts.items() if count > 0]
+        for dname in targets:
+            state_info = self._batch_states.get(dname)
+            if state_info is None:
+                continue
+            state_file = self._get_state_file_path(dname, 'info')
+            atomic_write(state_file, json.dumps(state_info, indent=2))
+            self._batch_dirty_counts[dname] = 0
+            self._batch_last_flush[dname] = time.monotonic()
+
     def save_delivery_entry(
         self,
         delivery_name: str,
@@ -777,14 +839,39 @@ class PIFeed:
         pointer as it is. This reads no git data, so a digest job can save
         the pointer it collected long after the feed has moved on.
         """
-        state_file = self._get_state_file_path(delivery_name, 'info')
-        state_info = self._read_delivery_info(delivery_name) or {'epochs': {}}
+        if self._batch_depth == 0:
+            state_file = self._get_state_file_path(delivery_name, 'info')
+            state_info = self._read_delivery_info(delivery_name) or {'epochs': {}}
+            if pointer is not None:
+                state_info.setdefault('epochs', {})[str(pointer['epoch'])] = pointer['entry']
+            if digest_sent is not None:
+                state_info['digest'] = {'last_sent': digest_sent.isoformat()}
+
+            atomic_write(state_file, json.dumps(state_info, indent=2))
+            return
+
+        if delivery_name not in self._batch_states:
+            state_info = self._read_delivery_info(delivery_name) or {'epochs': {}}
+            self._batch_states[delivery_name] = state_info
+            self._batch_dirty_counts[delivery_name] = 0
+            self._batch_last_flush[delivery_name] = time.monotonic()
+        else:
+            state_info = self._batch_states[delivery_name]
+
         if pointer is not None:
             state_info.setdefault('epochs', {})[str(pointer['epoch'])] = pointer['entry']
         if digest_sent is not None:
             state_info['digest'] = {'last_sent': digest_sent.isoformat()}
 
-        atomic_write(state_file, json.dumps(state_info, indent=2))
+        self._batch_dirty_counts[delivery_name] = self._batch_dirty_counts.get(delivery_name, 0) + 1
+        now = time.monotonic()
+        elapsed = now - self._batch_last_flush.get(delivery_name, now)
+        if (
+            digest_sent is not None
+            or self._batch_dirty_counts[delivery_name] >= self._batch_max_updates
+            or elapsed >= self._batch_max_interval
+        ):
+            self.flush_delivery_info(delivery_name)
 
     def get_delivery_info_for_epoch(self, delivery_name: str, epoch: int | None = None) -> dict[str, Any]:
         """Retrieve saved delivery state for a specific epoch."""
@@ -824,6 +911,8 @@ class PIFeed:
         recovered. The delivery is then a new one for every reader, and the
         user is warned only once.
         """
+        if delivery_name in self._batch_states:
+            return copy.deepcopy(self._batch_states[delivery_name])
         state_file = self._get_state_file_path(delivery_name, 'info')
         if not state_file.exists():
             return None
diff --git a/tests/test_pi_feed.py b/tests/test_pi_feed.py
index cc7a7b0..1e86858 100644
--- a/tests/test_pi_feed.py
+++ b/tests/test_pi_feed.py
@@ -16,13 +16,14 @@ import subprocess
 import sys
 from collections.abc import Generator
 from datetime import UTC, datetime, timedelta
+from fcntl import LOCK_UN
 from pathlib import Path
 from typing import Any
 from unittest.mock import patch
 
 import pytest
 
-from korgalore import FeedLockedError, PublicInboxError, StateCorruptError, StateError
+from korgalore import FeedLockedError, PublicInboxError, StateCorruptError, StateError, atomic_write
 from korgalore.pi_feed import LOCKED_FEEDS, RETRY_FAILED_INTERVAL, PIFeed
 from tests.conftest import make_pi_feed
 
@@ -437,3 +438,120 @@ class TestFeedState:
 
         assert state['epochs']['0']['latest_commit'] == 'abc123'
         assert mock_feed.load_feed_state() == state
+
+
+class TestDeliveryInfoBatching:
+    """Tests for batched delivery state checkpoints."""
+
+    @staticmethod
+    def make_pointer(epoch: int, commit: str, subject: str = 'Subj') -> dict[str, Any]:
+        return {
+            'epoch': epoch,
+            'entry': {
+                'last': commit,
+                'subject': subject,
+                'msgid': f'<{commit}@example.com>',
+                'commit_date': '2026-01-15 12:00:00 +0000',
+            },
+        }
+
+    def test_batch_reduces_writes_and_flushes_on_threshold_and_exit(
+        self, mock_feed: PIFeed, temp_feed_dir: Path
+    ) -> None:
+        with patch('korgalore.pi_feed.atomic_write', wraps=atomic_write) as write:
+            with mock_feed.batch_delivery_updates(max_updates=25, max_interval=60.0):
+                for idx in range(60):
+                    mock_feed.save_delivery_entry('deliv', self.make_pointer(0, f'c{idx}'))
+                assert write.call_count == 2
+            assert write.call_count == 3
+
+        info = json.loads((temp_feed_dir / 'korgalore.deliv.info').read_text())
+        assert info['epochs']['0']['last'] == 'c59'
+
+    def test_batch_flushes_on_interval(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        times = iter([100.0, 100.5, 106.0, 106.0])
+        with (
+            patch('korgalore.pi_feed.time.monotonic', side_effect=lambda: next(times)),
+            patch('korgalore.pi_feed.atomic_write', wraps=atomic_write) as write,
+        ):
+            with mock_feed.batch_delivery_updates(max_updates=100, max_interval=5.0):
+                mock_feed.save_delivery_entry('deliv', self.make_pointer(0, 'c0'))
+                assert write.call_count == 0
+                mock_feed.save_delivery_entry('deliv', self.make_pointer(0, 'c1'))
+                assert write.call_count == 1
+        assert json.loads((temp_feed_dir / 'korgalore.deliv.info').read_text())['epochs']['0']['last'] == 'c1'
+
+    def test_batch_preserves_epochs_on_rollover_and_digest(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        digest_time = datetime(2026, 2, 1, 9, 0, tzinfo=UTC)
+        mock_feed.save_delivery_entry('deliv', self.make_pointer(0, 'ep0-last'), digest_sent=digest_time)
+
+        with patch('korgalore.pi_feed.atomic_write', wraps=atomic_write) as write:
+            with mock_feed.batch_delivery_updates(max_updates=25, max_interval=60.0):
+                mock_feed.save_delivery_entry('deliv', self.make_pointer(1, 'ep1-c1'))
+                mock_feed.save_delivery_entry('deliv', self.make_pointer(1, 'ep1-c2'))
+                assert write.call_count == 0
+                # digest_sent flushes immediately
+                later_digest = datetime(2026, 2, 8, 9, 0, tzinfo=UTC)
+                mock_feed.save_delivery_entry('deliv', None, digest_sent=later_digest)
+                assert write.call_count == 1
+
+        info = json.loads((temp_feed_dir / 'korgalore.deliv.info').read_text())
+        assert info['epochs']['0']['last'] == 'ep0-last'
+        assert info['epochs']['1']['last'] == 'ep1-c2'
+        assert info['digest']['last_sent'] == later_digest.isoformat()
+
+    def test_mark_failed_delivery_flushes_prior_pointer_first(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        with mock_feed.batch_delivery_updates(max_updates=25, max_interval=60.0):
+            mock_feed.save_delivery_entry('deliv', self.make_pointer(0, 'c-ok'))
+            assert not (temp_feed_dir / 'korgalore.deliv.info').exists()
+            mock_feed.mark_failed_delivery('deliv', 0, 'c-bad')
+            info = json.loads((temp_feed_dir / 'korgalore.deliv.info').read_text())
+            assert info['epochs']['0']['last'] == 'c-ok'
+            assert mock_feed.get_failed_commits_for_delivery('deliv') == [(0, 'c-bad')]
+
+    @pytest.mark.parametrize('exc_cls', [RuntimeError, KeyboardInterrupt], ids=['runtime-error', 'keyboard-interrupt'])
+    def test_batch_flushes_on_exception_and_interrupt(
+        self, mock_feed: PIFeed, temp_feed_dir: Path, exc_cls: type[BaseException]
+    ) -> None:
+        with pytest.raises(exc_cls), mock_feed.batch_delivery_updates(max_updates=25, max_interval=60.0):
+            mock_feed.save_delivery_entry('deliv', self.make_pointer(0, 'c-before-abort'))
+            raise exc_cls('aborted')
+
+        info = json.loads((temp_feed_dir / 'korgalore.deliv.info').read_text())
+        assert info['epochs']['0']['last'] == 'c-before-abort'
+
+    def test_feed_unlock_flushes_before_releasing_lock(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        events: list[str] = []
+
+        def record_write(filepath: Path, content: str) -> None:
+            events.append(f'write:{filepath.name}')
+            atomic_write(filepath, content)
+
+        with patch('korgalore.pi_feed.lockf') as mock_lockf:
+            mock_feed.feed_lock()
+            mock_lockf.side_effect = lambda _fh, op: events.append(f'lockf:{op}')
+            with patch('korgalore.pi_feed.atomic_write', side_effect=record_write):
+                mock_feed.save_delivery_entry('deliv', self.make_pointer(0, 'c-outside'))
+                mock_feed._batch_states['deliv2'] = {'epochs': {'0': self.make_pointer(0, 'c-buffered')['entry']}}
+                mock_feed._batch_dirty_counts['deliv2'] = 1
+                mock_feed.feed_unlock()
+
+        assert events == ['write:korgalore.deliv.info', 'write:korgalore.deliv2.info', f'lockf:{LOCK_UN}']
+        info2 = json.loads((temp_feed_dir / 'korgalore.deliv2.info').read_text())
+        assert info2['epochs']['0']['last'] == 'c-buffered'
+
+    def test_load_delivery_info_uninitialized_inside_batch(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        """Calling load_delivery_info() on a new delivery inside batch mode buffers without crashing."""
+        with (
+            patch.object(mock_feed, 'get_highest_epoch', return_value=0),
+            patch.object(mock_feed, 'get_top_commit', return_value='c-init'),
+            patch.object(mock_feed, 'make_delivery_entry', return_value=self.make_pointer(0, 'c-init')['entry']),
+            mock_feed.batch_delivery_updates(max_updates=25, max_interval=60.0),
+        ):
+            assert not (temp_feed_dir / 'korgalore.new-deliv.info').exists()
+            loaded = mock_feed.load_delivery_info('new-deliv')
+            assert loaded['epochs']['0']['last'] == 'c-init'
+            assert not (temp_feed_dir / 'korgalore.new-deliv.info').exists()
+
+        on_disk = json.loads((temp_feed_dir / 'korgalore.new-deliv.info').read_text())
+        assert on_disk['epochs']['0']['last'] == 'c-init'
diff --git a/tests/test_pull.py b/tests/test_pull.py
index f22e97b..255da9e 100644
--- a/tests/test_pull.py
+++ b/tests/test_pull.py
@@ -8,6 +8,7 @@ exits with status 3 at the end when any feed failed to update. Delivery
 failures don't count.
 """
 
+import json
 import logging
 from collections.abc import Iterator
 from datetime import UTC, datetime
@@ -20,7 +21,15 @@ import pytest
 from click.testing import CliRunner
 from google.auth.exceptions import TransportError
 
-from korgalore import AuthenticationError, ConfigurationError, GitError, PublicInboxError, RemoteError, StateError
+from korgalore import (
+    AuthenticationError,
+    ConfigurationError,
+    GitError,
+    PublicInboxError,
+    RemoteError,
+    StateError,
+    atomic_write,
+)
 from korgalore.cli import (
     SKIPPED_NOOP_COMMIT,
     check_rule_labels,
@@ -29,6 +38,7 @@ from korgalore.cli import (
     perform_pull,
     pull,
     raise_first_target_failure,
+    run_locked_pull,
     update_all_feeds,
 )
 from korgalore.lore_feed import LoreFeed
@@ -870,3 +880,52 @@ class TestRuleLabelsCheckedAtConnect:
         assert changes == {'d1': 1}
         assert isinstance(ctx.obj['failed_targets']['bad'], ConfigurationError)
         assert [call.args[0] for call in pull_env.call_args_list] == ['d1']
+
+
+class TestRunLockedPullBatching:
+    """run_locked_pull() batches .info checkpoints per delivery during bulk pulls."""
+
+    def test_bulk_pull_batches_info_writes(self, tmp_path: Path) -> None:
+        when = datetime(2026, 1, 15, 12, 0, tzinfo=UTC)
+        repo = InboxRepo(tmp_path / 'lkml')
+        commits = repo.add_many(
+            [
+                (
+                    f'Subject: Msg {i}\nMessage-ID: <m{i}@example.com>\n\nBody {i}\n'.encode(),
+                    when,
+                    'm',
+                )
+                for i in range(12)
+            ]
+        )
+        feed = make_pi_feed(repo.feed_dir, key='lkml', highest_epoch=None, top_commit=None, subject=None)
+        # Start from commits[1] (which has a parent, avoiding root-commit rebase recovery)
+        feed.save_delivery_info('d-lkml', 0, latest_commit=commits[1])
+
+        target = MagicMock()
+        target.identifier = 't1'
+        ctx = make_ctx(
+            {
+                'config': {'deliveries': {'d-lkml': {}}, 'targets': {'t1': {'type': 'maildir'}}},
+                'feeds': {'lkml': feed},
+                'deliveries': {'d-lkml': (feed, target, ['INBOX'], None)},
+                'targets': {'t1': target},
+                'bozofilter': set(),
+                'hide_bar': True,
+            }
+        )
+
+        feed.feed_lock()
+        try:
+            with patch('korgalore.pi_feed.atomic_write', wraps=atomic_write) as write:
+                changes, msgids, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert changes == {'d-lkml': 10}
+        assert len(msgids) == 10
+        assert failed_targets == {}
+        # 10 deliveries buffered into a single atomic write on context exit
+        assert write.call_count == 1
+        info = json.loads((repo.feed_dir / 'korgalore.d-lkml.info').read_text())
+        assert info['epochs']['0']['last'] == commits[-1]

-- 
2.56.1.987.g2ec0ab4260-goog

