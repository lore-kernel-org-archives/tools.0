Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615794;
	b=LTxKnLcjx5k4PCgBTdMdjBFxAEhO7WP0UGYDqFXhzIcStKk/iafqi6b7m+MyzZDU3HL8
	 oJDpr9uLOZ2FncM3m9e8KjhRUaBSeCQzGQ5rUrCxFwnpEXAfqRN4TE/5PCvQJMUzzPEz2
	 RBPUvxiTnKqKpnJ4O8eiaTeheEoqJkDDBTzYzPZ/MCRQ87nF4CE/XjuxaGfFLYqNJ3DOp
	 XUCLvon7Nz4HTbq7cnN5pGSskKWFobToRi/WuswFnB/XTDuhkh7qa//LgAkrAfzS7+H5Q
	 D0/hxQlPSPzOh64i0KgGgCJ4+OPAxPk6B6ckP1eV8EMvELAh6mLnVtKg5y6yqI50m3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615794;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=21+AF+6/cqjKMEBZQzqfJmlkWirJK1+3MnHowlPgjyI=;
	b=pRThnaA63FnZJPmRBlObzn52hwhLPd62v4XQyg9JEYkFoKtuMijSeCTNbywLc1CcorlH
	 5EmmInA0whFTTyZUqSaAQ5cMWUVDbq7iUu8Bg36yL1SF80iSGjOwlgfAGf1qwsYDuL44v
	 GOxyLs4uoagnt8aeWFGPJQp2NRVLFoVclIwnbbH0RyrQsyj20MH4c5csUzTh3IxXEOXNH
	 iMADZuhszi21x/M19AS+lo3Da26BDdqXnRCjlBZtucSG5osZPtr0eX69S42uB73xyyMLp
	 oHqEJ8mCn5Fnj6e+TV7l6Ksfwfe/QtuVK7TGUgBn1KtLVe4rUVnu6bqWaw/3IL16wHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeWHUw1n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED745606A31F
	for <tools@linux.kernel.org>; Mon,  7 Dec 2026 03:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeWHUw1n
Received: by smtp.kernel.org (Postfix)
	id AEB961F00A11; Mon,  7 Dec 2026 03:56:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615793;
	b=E1XgLoETQMuD3zrBrWBOXGG1hu3t3QKrDy///LH7x//DH/H8JSGOzMd8ziK16YC+t1u7
	 EEkbuOVKZNitZGZCqOAKrV/DB5db3u3pygy3Jgq3gfXUzh84gW8A6MR8s/gvEluyz9CEm
	 yUk973eHc4jcdJIoUBQST2KnQv5/5k5z7sCcKExkw5q10tFIFlwsBzAcscUrum9aG7dak
	 QW3LyScLY7u9FqXzU5wiECNO0riSeecwyMklbIMQk6ajC3S+a37NGqmtOO59MTjlNk07t
	 vaDz+8LaCv6rhUPxle2K0u9YCgbNX16z3Cfa44RBmME4PWbvP2PM7lvFfPjjHDtXjAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=21+AF+6/cqjKMEBZQzqfJmlkWirJK1+3MnHowlPgjyI=;
	b=v1fB6RdlsjCJjnUxBKXESkVT8eSDppdJPnhf5AxTKEjDQI+1YpUq/dSBGm7DZVIZfttb
	 68raE+ixa7dJPPffBnEgm5qBieTnA1P9khlNiPN2WsVLnaFwYOPB/sZAYSftn0/k5ZYgX
	 3523bBe9rDOjQhsuQWqZcg8Afp1e/Z/BjyScZEyFb6KlrAsPa7m15H/49nHLIZiW6VNOx
	 qRZKyvt7DJk3VbrkgS+dLWcZKTW2QftubolFcTU0YeAbhlnLYqUpwzUAgIyqL8gGXPajc
	 Ps/5bIdsNCGzXSDfoaepyHlFoc0s/h6MhNHhkrJ158+Xw133zvsOw6kFdUrgIqIzB9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeWHUw1n;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BA451F0093B
	for <tools@kernel.org>; Mon,  7 Dec 2026 03:56:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeWHUw1n
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 5BA451F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so4688225eec.1
        for <tools@kernel.org>; Sun, 06 Dec 2026 19:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615790; x=1797220590; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21+AF+6/cqjKMEBZQzqfJmlkWirJK1+3MnHowlPgjyI=;
        b=WeWHUw1nCFInHnXShs0AVc2rnzuFMtqUQc69HtJaIBv2qaEc6t5dNEKp+uX2QqZnmx
         2WSIcVTbRwdUbDJzAcFpxAypsbeMt9ZcxHUECrf5Od2QpoXFq1vZ3V7eqWEzUYRCcPa0
         i4TPusAoAlgMermvDd0YnAoqD3tpdb9aMzKxtCMgoOpfWwTOyKgt9OkiD5EgUQac9NUF
         SKP/ln7VdaBEzfOwLzuJbe4IXzSeiEUeVaqhHSJ9GoCQ1T2jir2mzhzQco6t/MaVZF8x
         HqFmoETcvzYCa+cUC958EfHVSeZUQxtXIpdcFBHjJJVkyUt+c6gaxkEuBdlu1K9TYlsQ
         dRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615790; x=1797220590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21+AF+6/cqjKMEBZQzqfJmlkWirJK1+3MnHowlPgjyI=;
        b=X/y2CPp/sQgTmSdPRMXrKuzpMgfSkX5jwjIf/WuYV4md0dDpPa6pI5IHRyUau+AToV
         17c5E/LDmQBaF7xv3ioNM7bx+4aMspsZO7T8UBbHfv+EKSgkZ/xEnjBvzH6ZnncuPGmc
         6ZLig3LaLa26wTkeSfDoVUvQYaFVu5le9lQS+KQHGEgoCdHDSitGG3xdkvuNj9zcU2iC
         c1Z4FD1O/HfOQOik9/ZIGxsB/fQ7KpxOWPriJIzajkN/lAhhWw2ty0q6NqVBRCIu9HZV
         80LHvOGYVQTilbrEbudPqShBmbbtC2kRwWlWLUt8/k067Hwo+Cg2BsVmK/ieOVImYugb
         dw+w==
X-Gm-Message-State: APuU4Z8lqt1ihhqfDUogL1c2XHUcK5OIbgvNoSvHTvk1gDIWCJ29GpVq
	DIVWcwegGyV9ZiAMqEpApSfzNgk3HA7JZ29ixnwUvbSQH61Cbl0Xp+IefHAcRQ==
X-Gm-Gg: AZFdTZfHrlBSTHcoROfDKAZjFQpQULoTHoVX3k7qUU/OYHu2dZkuTg5b4HBmMXqrF08
	wxhS8I8nGjlBEhBkcyHZLJBR9tco4BAIUfTC9+WoiRxgw9oYlt6Z0jiBd1Q4yS/ELxKNSFcEU3S
	jxViN6IFmQytQNohyF+KASmm24ispCldQHc66d2GXsXhJGhwRlNYU9anK7NoKOxVFNxf05v3A8V
	ZHu/4rnD/roHsBSMhBaCPCulpKqf1hc/tzpvGExCHfC3wmWTpBM/mXxrwUZnVIqIH5w9yRhY8tt
	ryfJ6fepp5roPBtgs+EfJHPsaEjUzeAxSSuWBu7V9y9ZXKisGPqDroYVJVVJdnVoL5g2NuZUYWJ
	9ri1724Ya010V2WfR6CsdZ36FdM9Z3qNY79u6x+YaHn3a0Wq0WxFS3J5ewQzbVCJ54Wz2x1WM0q
	/c6HeTJpGmzmhYO6vsaa+xNq0sA+ljupNQ081PoUru2UZ4YsqxDdFM9pHhgiElj7qUGqi+yPDk6
	REVfxXohfTbQbZzm055Lg3i+5FAoaMaN5QmA/Ts8lvrerk9r7TFJQfOqK8pzHhXAw6+G80K3Uqt
	7iBvy9q03xAbMfpO5ei+S1lhWlZr7tKJ3fp3+jshHWx2wB5qIBhQIJfuiWNTbsilEe3qKBXqoDN
	GclETFbSLdA90YFLJBg==
X-Received: by 2002:a05:7301:da85:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38751fc3beamr10059663eec.4.1796615789944;
        Sun, 06 Dec 2026 19:56:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:8fc2:4cfc:baab:4039])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40762404eec.11.2026.12.06.19.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:56:29 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 06 Dec 2026 19:56:14 -0800
Subject: [PATCH kgl 5/6] Pipeline Gmail pull deliveries with ordered FIFO
 settlement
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
Message-Id: <20261206-perf-v1-5-f35288175d42@gmail.com>
References: <20261206-perf-v1-0-f35288175d42@gmail.com>
In-Reply-To: <20261206-perf-v1-0-f35288175d42@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Delivering messages sequentially to Gmail leaves HTTPS round-trip
latency idle between imports, making large catch-up pulls and
multi-delivery batches network-bound.

Add a Gmail target concurrency configuration option allowing 1 to 4
concurrent workers and defaulting to 2, and pipeline multi-message
Gmail delivery batches using an ordered FIFO sliding window. Feed reads,
header parsing, bozofilter filtering, label resolution, and rule
evaluation stay on the main thread while only remote imports execute in
the worker pool. Drain in-flight entries before dispatching duplicate
normalized Message-IDs, and settle checkpoint updates, tracking,
progress, and failure isolation in strict chronological order. Settle
completed prefix uploads when a worker fails or interrupts while
halting further deliveries to a failed delivery.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 docs/configuration.rst        |   3 +
 korgalore-example.toml        |   2 +
 man/korgalore.toml.5          |   5 +
 src/korgalore/cli.py          | 605 ++++++++++++++++++++++++++++++++++--------
 src/korgalore/gmail_target.py |  16 ++
 src/korgalore/message.py      |  64 +++--
 tests/test_gmail_target.py    |  21 ++
 tests/test_message.py         |   6 +-
 tests/test_pull.py            | 453 +++++++++++++++++++++++++++++++
 tests/test_target_config.py   |  15 ++
 10 files changed, 1054 insertions(+), 136 deletions(-)

diff --git a/docs/configuration.rst b/docs/configuration.rst
index 98f543d..1c696a5 100644
--- a/docs/configuration.rst
+++ b/docs/configuration.rst
@@ -440,6 +440,9 @@ Gmail Target Parameters
   and ``https://www.googleapis.com/auth/gmail.insert``, plus
   ``https://www.googleapis.com/auth/gmail.modify`` when
   `Conditional Delivery Rules`_ are configured).
+* ``concurrency``: (Optional) Integer from ``1`` to ``4`` specifying the maximum
+  number of concurrent message uploads per pull (default: ``2``). Setting ``1``
+  disables pipelining and delivers messages sequentially.
 * ``message_date``: (Optional) ``'date'``, ``'received'`` or ``'import'``
   (default: ``'date'``). See `Message Dates`_
 * ``never_mark_spam``: (Optional) Set to ``true`` to stop Gmail from putting
diff --git a/korgalore-example.toml b/korgalore-example.toml
index bd03410..3233376 100644
--- a/korgalore-example.toml
+++ b/korgalore-example.toml
@@ -5,6 +5,8 @@ type = 'gmail'
 credentials = '/path/to/personal-credentials.json'
 # Alternatively, obtain tokens from an external command:
 # token_command = 'oama access personal'
+# Optional: concurrent Gmail upload workers (1-4, default: 2)
+# concurrency = 2
 # Prevent Gmail from marking imported messages as spam (default: false):
 # never_mark_spam = true
 
diff --git a/man/korgalore.toml.5 b/man/korgalore.toml.5
index 26f6712..dc6d0d6 100644
--- a/man/korgalore.toml.5
+++ b/man/korgalore.toml.5
@@ -47,6 +47,11 @@ korgalore (\fIhttps://www.googleapis.com/auth/gmail.labels\fR and
 \fIhttps://www.googleapis.com/auth/gmail.modify\fR when \fBrules\fR are
 configured).
 .TP
+.B concurrency
+(Optional) Integer from \fI1\fR to \fI4\fR specifying the maximum
+number of concurrent Gmail message uploads per pull (default: \fI2\fR).
+Setting \fI1\fR disables pipelining.
+.TP
 .B message_date
 (Optional) The date that Gmail keeps for each message. \fI'date'\fR and
 \fI'received'\fR both use the \fIDate:\fR header, because Gmail can't use
diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index 2beea60..ae0569d 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -10,7 +10,9 @@ import sys
 import tomllib
 import urllib.parse
 import uuid
+from collections import deque
 from collections.abc import Callable, Generator, Mapping, Sequence
+from concurrent.futures import Future, ThreadPoolExecutor
 from contextlib import ExitStack, contextmanager, suppress
 from dataclasses import dataclass
 from datetime import UTC, datetime
@@ -55,7 +57,7 @@ from korgalore.digest import (
     strip_reply_prefixes,
 )
 from korgalore.dummy_target import DummyTarget
-from korgalore.gmail_target import GmailTarget, make_gmail_credentials
+from korgalore.gmail_target import DEFAULT_GMAIL_CONCURRENCY, GmailTarget, make_gmail_credentials
 from korgalore.imap_target import ImapTarget
 from korgalore.jmap_target import JmapTarget
 from korgalore.lei_feed import LeiFeed
@@ -69,7 +71,7 @@ from korgalore.maintainers import (
     get_subsystem,
     normalize_subsystem_name,
 )
-from korgalore.message import DEFAULT_MESSAGE_DATE, parse_headers
+from korgalore.message import DEFAULT_MESSAGE_DATE, get_normalized_msgid, parse_headers
 from korgalore.pi_feed import PIFeed
 from korgalore.pipe_target import PipeTarget
 from korgalore.rules import DeliveryRule, evaluate_rules, parse_rules
@@ -494,6 +496,7 @@ def get_gmail_target(
             message_date=details.get('message_date', DEFAULT_MESSAGE_DATE),
             never_mark_spam=details.get('never_mark_spam', False),
             requires_modify=requires_modify,
+            concurrency=details.get('concurrency', DEFAULT_GMAIL_CONCURRENCY),
         )
     except ConfigurationError as fe:
         logger.critical('Error: %s', str(fe))
@@ -817,6 +820,115 @@ def retry_failed_commits(
     pi_feed.feed_unlock()
 
 
+@dataclass
+class PreparedCommitDelivery:
+    """Result of main-thread commit preparation prior to remote import."""
+
+    raw_message: bytes | None = None
+    msg: EmailMessage | None = None
+    msgid: str = ''
+    initial_labels: list[str] | None = None
+    skip_sentinel: str | None = None
+    prep_failed: bool = False
+    prep_error: Exception | None = None
+
+
+def prepare_commit_delivery(
+    target: Any,
+    feed: PIFeed,
+    epoch: int,
+    commit: str,
+    labels: Sequence[str] = (),
+    bozofilter: set[str] | None = None,
+    rules: Sequence[DeliveryRule] | None = None,
+) -> PreparedCommitDelivery:
+    """Read raw commit bytes, check filters, and evaluate arrival rules."""
+    # Skip public-inbox commits that carry no message (rm, purged, etc.)
+    # read_commit_message raises GitError when the commit object is missing
+    # locally (bad object), so the lookup stays inside try/except.
+    raw_message: bytes | None = None
+    msg: EmailMessage | None = None
+    try:
+        raw_message = feed.read_commit_message(epoch, commit)
+        if raw_message is None:
+            return PreparedCommitDelivery(skip_sentinel=SKIPPED_NOOP_COMMIT)
+        target.connect()
+        msg = parse_headers(raw_message)
+        msgid: str = msg.get('Message-ID', '')
+
+        if bozofilter:
+            from_header = msg.get('From', '')
+            if is_bozofied(from_header, bozofilter):
+                logger.debug('Skipping bozofied sender: %s', from_header)
+                return PreparedCommitDelivery(raw_message=raw_message, msg=msg, skip_sentinel=SKIPPED_BOZOFILTER)
+
+        initial_labels = evaluate_rules(rules, msg) or None if rules else None
+        if logger.isEnabledFor(logging.DEBUG):
+            subject = msg_get_subject(msg) or '(no subject)'
+            all_labels: list[str] = list(dict.fromkeys([*labels, *(initial_labels or [])]))
+            if all_labels:
+                logger.debug(' -> %s (labels: %s)', subject, ', '.join(all_labels))
+            else:
+                logger.debug(' -> %s', subject)
+
+        return PreparedCommitDelivery(
+            raw_message=raw_message,
+            msg=msg,
+            msgid=msgid,
+            initial_labels=initial_labels,
+        )
+    except (AuthenticationError, ConfigurationError):
+        raise
+    except Exception as e:
+        return PreparedCommitDelivery(
+            raw_message=raw_message,
+            msg=msg,
+            prep_failed=True,
+            prep_error=e,
+        )
+
+
+def record_commit_skip(
+    delivery_name: str,
+    feed: PIFeed,
+    epoch: int,
+    commit: str,
+    prep: PreparedCommitDelivery,
+    was_failing: bool = False,
+) -> str:
+    """Record a no-op or bozofiltered commit as handled and return its sentinel."""
+    if prep.skip_sentinel == SKIPPED_NOOP_COMMIT:
+        logger.debug('Skipping no-op commit %s in epoch %d', commit, epoch)
+        feed.mark_successful_delivery(delivery_name, epoch, commit, was_failing=was_failing, is_noop=True)
+        return SKIPPED_NOOP_COMMIT
+    feed.mark_successful_delivery(delivery_name, epoch, commit, message=prep.msg, was_failing=was_failing)
+    return SKIPPED_BOZOFILTER
+
+
+def record_commit_failure(
+    delivery_name: str,
+    feed: PIFeed,
+    epoch: int,
+    commit: str,
+    raw_message: bytes | None,
+    msg: EmailMessage | None,
+    error: Exception,
+    was_failing: bool = False,
+) -> None:
+    """Record a failed commit delivery attempt in feed state."""
+    logger.debug('Failed to deliver commit %s from epoch %d: %s', commit, epoch, str(error))
+    feed.mark_failed_delivery(delivery_name, epoch, commit)
+    # Only save delivery info if we successfully retrieved the message
+    # and this is not a retry of a previously failed delivery
+    if raw_message is not None and not was_failing:
+        feed.save_delivery_info(
+            delivery_name,
+            epoch,
+            latest_commit=commit,
+            message=msg if msg is not None else raw_message,
+        )
+
+
 def deliver_commit(
     delivery_name: str,
     target: Any,
@@ -846,66 +958,56 @@ def deliver_commit(
     Returns:
         The Message-ID of the delivered message on success, None on failure or skip.
     """
-    # Skip public-inbox commits that carry no message (rm, purged, etc.)
-    # read_commit_message raises GitError when the commit object is missing
-    # locally (bad object), so the lookup must be inside the try/except
-    # to avoid crashing the retry loop.
-    raw_message: bytes | None = None
-    msg: EmailMessage | None = None
-    try:
-        raw_message = feed.read_commit_message(epoch, commit)
-        if raw_message is None:
-            logger.debug('Skipping no-op commit %s in epoch %d', commit, epoch)
-            feed.mark_successful_delivery(delivery_name, epoch, commit, was_failing=was_failing, is_noop=True)
-            return SKIPPED_NOOP_COMMIT
-        target.connect()
-        msg = parse_headers(raw_message)
-        msgid: str = msg.get('Message-ID', '')
-
-        # Check bozofilter before delivering
-        if bozofilter:
-            from_header = msg.get('From', '')
-            if is_bozofied(from_header, bozofilter):
-                logger.debug('Skipping bozofied sender: %s', from_header)
-                # Mark as successful to avoid retrying
-                feed.mark_successful_delivery(delivery_name, epoch, commit, message=msg, was_failing=was_failing)
-                return SKIPPED_BOZOFILTER
-
-        initial_labels: list[str] | None = None
-        if rules:
-            initial_labels = evaluate_rules(rules, msg) or None
+    prep = prepare_commit_delivery(
+        target,
+        feed,
+        epoch,
+        commit,
+        labels=labels,
+        bozofilter=bozofilter,
+        rules=rules,
+    )
+    if prep.skip_sentinel is not None:
+        return record_commit_skip(delivery_name, feed, epoch, commit, prep, was_failing=was_failing)
+    if prep.prep_failed:
+        assert prep.prep_error is not None
+        record_commit_failure(
+            delivery_name,
+            feed,
+            epoch,
+            commit,
+            prep.raw_message,
+            prep.msg,
+            prep.prep_error,
+            was_failing=was_failing,
+        )
+        return None
 
-        if logger.isEnabledFor(logging.DEBUG):
-            subject = msg_get_subject(msg) or '(no subject)'
-            all_labels: list[str] = [*labels, *(initial_labels or [])]
-            if all_labels:
-                logger.debug(' -> %s (labels: %s)', subject, ', '.join(dict.fromkeys(all_labels)))
-            else:
-                logger.debug(' -> %s', subject)
+    assert prep.raw_message is not None
+    try:
         target.import_message(
-            raw_message,
+            prep.raw_message,
             labels=labels,
             feed_name=format_key_for_display(feed.feed_key),
             delivery_name=delivery_name,
             subfolder=subfolder,
-            initial_labels=initial_labels,
+            initial_labels=prep.initial_labels,
         )
-        feed.mark_successful_delivery(delivery_name, epoch, commit, message=msg, was_failing=was_failing)
-        return msgid
+        feed.mark_successful_delivery(delivery_name, epoch, commit, message=prep.msg, was_failing=was_failing)
+        return prep.msgid
     except (AuthenticationError, ConfigurationError):
         raise
     except Exception as e:
-        logger.debug('Failed to deliver commit %s from epoch %d: %s', commit, epoch, str(e))
-        feed.mark_failed_delivery(delivery_name, epoch, commit)
-        # Only save delivery info if we successfully retrieved the message
-        # and this is not a retry of a previously failed delivery
-        if raw_message is not None and not was_failing:
-            feed.save_delivery_info(
-                delivery_name,
-                epoch,
-                latest_commit=commit,
-                message=msg if msg is not None else raw_message,
-            )
+        record_commit_failure(
+            delivery_name,
+            feed,
+            epoch,
+            commit,
+            prep.raw_message,
+            prep.msg,
+            e,
+            was_failing=was_failing,
+        )
         return None
 
 
@@ -2364,6 +2466,262 @@ def labels(ctx: click.Context, target: str, ids: bool = False) -> None:
         raise click.Abort() from e
 
 
+@dataclass
+class PendingDelivery:
+    """In-flight or buffered delivery awaiting ordered FIFO settlement."""
+
+    delivery_name: str
+    feed: LeiFeed | LoreFeed
+    epoch: int
+    commit: str
+    prep: PreparedCommitDelivery
+    clean_msgid: str | None = None
+    future: Future[Any] | None = None
+
+
+def cancel_pending_futures(fifo: deque[PendingDelivery]) -> None:
+    """Cancel any unstarted worker futures remaining in a FIFO window."""
+    for pending in fifo:
+        if pending.future is not None:
+            pending.future.cancel()
+
+
+class PipelineSettlementState:
+    """Tracks ordered settlement state across a pipelined target batch."""
+
+    def __init__(
+        self,
+        changes: dict[str, int],
+        unique_msgids: set[str],
+        progress_update: Callable[[str], None] | None = None,
+    ) -> None:
+        self.changes = changes
+        self.unique_msgids = unique_msgids
+        self.progress_update = progress_update
+        self.consecutive_failures = 0
+        self.fatal_error: AuthenticationError | ConfigurationError | None = None
+        self.halted_deliveries: set[str] = set()
+        self.prev_dname: str | None = None
+        self.prev_feed: LeiFeed | LoreFeed | None = None
+
+    def _flush_on_delivery_switch(self, dname: str, feed: LeiFeed | LoreFeed) -> None:
+        if self.prev_dname is not None and dname != self.prev_dname and self.prev_feed is not None:
+            self.prev_feed.flush_delivery_info(self.prev_dname)
+        self.prev_dname = dname
+        self.prev_feed = feed
+
+    def _advance_progress(self, delivery_name: str) -> None:
+        if self.progress_update is not None:
+            self.progress_update(delivery_name)
+
+    def settle(self, entry: PendingDelivery) -> None:
+        """Settle one FIFO entry in strict chronological order."""
+        if entry.delivery_name in self.halted_deliveries:
+            if entry.future is not None:
+                entry.future.cancel()
+            return
+
+        prep = entry.prep
+        if prep.skip_sentinel is not None:
+            self._flush_on_delivery_switch(entry.delivery_name, entry.feed)
+            record_commit_skip(entry.delivery_name, entry.feed, entry.epoch, entry.commit, prep)
+            self._advance_progress(entry.delivery_name)
+            return
+
+        if prep.prep_failed:
+            self._flush_on_delivery_switch(entry.delivery_name, entry.feed)
+            assert prep.prep_error is not None
+            record_commit_failure(
+                entry.delivery_name,
+                entry.feed,
+                entry.epoch,
+                entry.commit,
+                prep.raw_message,
+                prep.msg,
+                prep.prep_error,
+            )
+            entry.feed.flush_delivery_info(entry.delivery_name)
+            self.consecutive_failures += 1
+            self._advance_progress(entry.delivery_name)
+            return
+
+        assert entry.future is not None
+        if entry.future.cancelled():
+            self.halted_deliveries.add(entry.delivery_name)
+            return
+
+        try:
+            entry.future.result()
+        except (AuthenticationError, ConfigurationError) as e:
+            if self.fatal_error is None:
+                self.fatal_error = e
+            self.halted_deliveries.add(entry.delivery_name)
+            return
+        except Exception as e:
+            self._flush_on_delivery_switch(entry.delivery_name, entry.feed)
+            record_commit_failure(
+                entry.delivery_name,
+                entry.feed,
+                entry.epoch,
+                entry.commit,
+                prep.raw_message,
+                prep.msg,
+                e,
+            )
+            entry.feed.flush_delivery_info(entry.delivery_name)
+            self.consecutive_failures += 1
+            self._advance_progress(entry.delivery_name)
+            return
+
+        self._flush_on_delivery_switch(entry.delivery_name, entry.feed)
+        entry.feed.mark_successful_delivery(entry.delivery_name, entry.epoch, entry.commit, message=prep.msg)
+        self.consecutive_failures = 0
+        self.changes[entry.delivery_name] = self.changes.get(entry.delivery_name, 0) + 1
+        if prep.msgid:
+            self.unique_msgids.add(prep.msgid)
+        self._advance_progress(entry.delivery_name)
+
+    def drain_while(
+        self,
+        fifo: deque[PendingDelivery],
+        predicate: Callable[[], bool],
+        target_name: str,
+    ) -> bool:
+        """Settle FIFO head entries while ``predicate()`` holds.
+
+        Returns True when dispatch must abort due to a fatal error or
+        repeated delivery failures.
+        """
+        while fifo and predicate() and self.fatal_error is None and self.consecutive_failures < 5:
+            self.settle(fifo.popleft())
+        if self.fatal_error is not None or self.consecutive_failures >= 5:
+            cancel_pending_futures(fifo)
+            if self.consecutive_failures >= 5 and self.fatal_error is None:
+                logger.error('Aborting deliveries to target "%s" due to repeated failures.', target_name)
+            return True
+        return False
+
+
+def deliver_target_pipelined(
+    ctx: click.Context,
+    target_name: str,
+    run_list: Sequence[tuple[str, Any, LeiFeed | LoreFeed, int, str, list[str], str | None]],
+    concurrency: int,
+    changes: dict[str, int],
+    unique_msgids: set[str],
+    failed_targets: dict[str, Exception],
+    status_callback: Callable[[str], None] | None,
+    progress_update: Callable[[str], None] | None = None,
+) -> None:
+    """Pipeline target imports with a bounded, strictly ordered FIFO sliding window."""
+    bozo_set: set[str] = ctx.obj.get('bozofilter', set())
+    state = PipelineSettlementState(changes, unique_msgids, progress_update=progress_update)
+    fifo: deque[PendingDelivery] = deque()
+    dispatched_dname: str | None = None
+
+    with ThreadPoolExecutor(max_workers=concurrency) as executor:
+        try:
+            for dname, target, feed, epoch, commit, labels, subfolder in run_list:
+                if state.drain_while(fifo, lambda: len(fifo) >= concurrency, target_name):
+                    break
+
+                if dname != dispatched_dname:
+                    if status_callback:
+                        status_callback(f'Delivering {format_key_for_display(dname)}...')
+                    dispatched_dname = dname
+
+                rules = get_rules_for_delivery(ctx, dname, target_name)
+                try:
+                    prep = prepare_commit_delivery(
+                        target,
+                        feed,
+                        epoch,
+                        commit,
+                        labels=labels,
+                        bozofilter=bozo_set,
+                        rules=rules,
+                    )
+                except (AuthenticationError, ConfigurationError) as e:
+                    state.fatal_error = e
+                    break
+
+                if prep.skip_sentinel is None and not prep.prep_failed:
+                    translate_fn = getattr(target, 'translate_labels', None)
+                    if callable(translate_fn):
+                        try:
+                            if labels:
+                                translate_fn(labels)
+                            if prep.initial_labels:
+                                translate_fn(prep.initial_labels)
+                        except (AuthenticationError, ConfigurationError) as e:
+                            state.fatal_error = e
+                            break
+                        except Exception as e:
+                            prep.prep_failed = True
+                            prep.prep_error = e
+
+                clean_msgid: str | None = None
+                if prep.skip_sentinel is None and not prep.prep_failed and prep.msg is not None:
+                    clean_msgid = get_normalized_msgid(prep.msg)
+                    if clean_msgid is not None and state.drain_while(
+                        fifo,
+                        lambda: any(pending.clean_msgid == clean_msgid for pending in fifo),
+                        target_name,
+                    ):
+                        break
+
+                future: Future[Any] | None = None
+                if prep.skip_sentinel is None and not prep.prep_failed:
+                    assert prep.raw_message is not None
+                    future = executor.submit(
+                        target.import_message,
+                        prep.raw_message,
+                        labels=labels,
+                        feed_name=format_key_for_display(feed.feed_key),
+                        delivery_name=dname,
+                        subfolder=subfolder,
+                        initial_labels=prep.initial_labels,
+                    )
+
+                fifo.append(
+                    PendingDelivery(
+                        delivery_name=dname,
+                        feed=feed,
+                        epoch=epoch,
+                        commit=commit,
+                        prep=prep,
+                        clean_msgid=clean_msgid,
+                        future=future,
+                    )
+                )
+
+            aborted = state.fatal_error is not None or state.consecutive_failures >= 5
+            if aborted:
+                cancel_pending_futures(fifo)
+            while fifo:
+                state.settle(fifo.popleft())
+                if not aborted and (state.fatal_error is not None or state.consecutive_failures >= 5):
+                    aborted = True
+                    if state.consecutive_failures >= 5 and state.fatal_error is None and fifo:
+                        logger.error('Aborting deliveries to target "%s" due to repeated failures.', target_name)
+                    cancel_pending_futures(fifo)
+        except BaseException:
+            cancel_pending_futures(fifo)
+            while fifo:
+                head = fifo.popleft()
+                if head.delivery_name in state.halted_deliveries:
+                    continue
+                if head.future is not None and (not head.future.done() or head.future.cancelled()):
+                    state.halted_deliveries.add(head.delivery_name)
+                    continue
+                state.settle(head)
+            raise
+
+    if state.fatal_error is not None:
+        logger.error("Failed delivering for target '%s': %s", target_name, state.fatal_error)
+        failed_targets[target_name] = state.fatal_error
+
+
 def run_locked_pull(
     ctx: click.Context,
     no_update: bool,
@@ -2487,66 +2845,97 @@ def run_locked_pull(
         for _, _, feed, _, _, _, _ in run_list:
             unique_feeds[id(feed)] = feed
 
-        with (
-            ExitStack() as stack,
-            click.progressbar(
-                run_list,
-                label='Delivering to ' + target_name,
-                show_pos=True,
-                item_show_func=lambda x: (x is not None and format_key_for_display(x[0])) or None,
-                file=progress_file(ctx.obj['hide_bar']),
-            ) as bar,
-        ):
+        active_target = target_service if target_service is not None else run_list[0][1]
+        raw_concurrency = getattr(active_target, 'concurrency', 1)
+        target_concurrency = (
+            raw_concurrency if isinstance(raw_concurrency, int) and not isinstance(raw_concurrency, bool) else 1
+        )
+        use_pipelining = target_concurrency > 1 and len(run_list) > 1
+
+        with ExitStack() as stack:
             for feed in unique_feeds.values():
                 stack.enter_context(feed.batch_delivery_updates())
 
-            # We bail on a target if we have more than 5 consecutive failures
-            consecutive_failures = 0
-            prev_dname: str | None = None
-            prev_feed: LeiFeed | LoreFeed | None = None
-            for dname, target, feed, epoch, commit, labels, subfolder in bar:
-                if dname != prev_dname:
-                    if prev_feed is not None and prev_dname is not None:
-                        prev_feed.flush_delivery_info(prev_dname)
-                    if status_callback:
-                        status_callback(f'Delivering {format_key_for_display(dname)}...')
-                    prev_dname = dname
-                    prev_feed = feed
-                if consecutive_failures >= 5:
-                    logger.error('Aborting deliveries to target "%s" due to repeated failures.', target_name)
-                    break
-                rules = get_rules_for_delivery(ctx, dname, target_name)
-                msgid: str | None = None
-                with record_target_failure(failed_targets, target_name, 'delivering'):
-                    msgid = deliver_commit(
-                        dname,
-                        target,
-                        feed,
-                        epoch,
-                        commit,
-                        labels,
-                        was_failing=False,
-                        bozofilter=bozo_set,
-                        subfolder=subfolder,
-                        rules=rules,
+            if use_pipelining:
+
+                def show_pipelined_delivery(item: str | None) -> str | None:
+                    if item is None:
+                        return None
+                    return format_key_for_display(item)
+
+                with click.progressbar(
+                    length=len(run_list),
+                    label='Delivering to ' + target_name,
+                    show_pos=True,
+                    item_show_func=show_pipelined_delivery,
+                    file=progress_file(ctx.obj['hide_bar']),
+                ) as pipelined_bar:
+                    deliver_target_pipelined(
+                        ctx=ctx,
+                        target_name=target_name,
+                        run_list=run_list,
+                        concurrency=target_concurrency,
+                        changes=changes,
+                        unique_msgids=unique_msgids,
+                        failed_targets=failed_targets,
+                        status_callback=status_callback,
+                        progress_update=lambda dname: pipelined_bar.update(1, dname),
                     )
-                if target_name in failed_targets:
-                    break
-
-                if msgid is None:
-                    feed.flush_delivery_info(dname)
-                    consecutive_failures += 1
-                    continue
-                if msgid in (SKIPPED_BOZOFILTER, SKIPPED_NOOP_COMMIT):
-                    # Filtered or no-op commit - not a failure, just skip
-                    continue
-
-                consecutive_failures = 0
-                if dname not in changes:
-                    changes[dname] = 0
-                changes[dname] += 1
-                if msgid:
-                    unique_msgids.add(msgid)
+            else:
+                with click.progressbar(
+                    run_list,
+                    label='Delivering to ' + target_name,
+                    show_pos=True,
+                    item_show_func=lambda x: (x is not None and format_key_for_display(x[0])) or None,
+                    file=progress_file(ctx.obj['hide_bar']),
+                ) as bar:
+                    # We bail on a target if we have more than 5 consecutive failures
+                    consecutive_failures = 0
+                    prev_dname: str | None = None
+                    prev_feed: LeiFeed | LoreFeed | None = None
+                    for dname, target, feed, epoch, commit, labels, subfolder in bar:
+                        if dname != prev_dname:
+                            if prev_feed is not None and prev_dname is not None:
+                                prev_feed.flush_delivery_info(prev_dname)
+                            if status_callback:
+                                status_callback(f'Delivering {format_key_for_display(dname)}...')
+                            prev_dname = dname
+                            prev_feed = feed
+                        if consecutive_failures >= 5:
+                            logger.error('Aborting deliveries to target "%s" due to repeated failures.', target_name)
+                            break
+                        rules = get_rules_for_delivery(ctx, dname, target_name)
+                        msgid: str | None = None
+                        with record_target_failure(failed_targets, target_name, 'delivering'):
+                            msgid = deliver_commit(
+                                dname,
+                                target,
+                                feed,
+                                epoch,
+                                commit,
+                                labels,
+                                was_failing=False,
+                                bozofilter=bozo_set,
+                                subfolder=subfolder,
+                                rules=rules,
+                            )
+                        if target_name in failed_targets:
+                            break
+
+                        if msgid is None:
+                            feed.flush_delivery_info(dname)
+                            consecutive_failures += 1
+                            continue
+                        if msgid in (SKIPPED_BOZOFILTER, SKIPPED_NOOP_COMMIT):
+                            # Filtered or no-op commit - not a failure, just skip
+                            continue
+
+                        consecutive_failures = 0
+                        if dname not in changes:
+                            changes[dname] = 0
+                        changes[dname] += 1
+                        if msgid:
+                            unique_msgids.add(msgid)
 
     if digest_names:
         sent = run_due_digests(ctx, digest_names, status_callback=status_callback, failed_targets=failed_targets)
diff --git a/src/korgalore/gmail_target.py b/src/korgalore/gmail_target.py
index 1d2056d..f6d9c8f 100644
--- a/src/korgalore/gmail_target.py
+++ b/src/korgalore/gmail_target.py
@@ -23,6 +23,8 @@ logger = logging.getLogger('korgalore')
 
 # Number of built-in retries for googleapiclient HttpRequest.execute()
 GMAIL_NUM_RETRIES = 3
+DEFAULT_GMAIL_CONCURRENCY = 2
+MAX_GMAIL_CONCURRENCY = 4
 
 
 class ThreadSafeCredentials(BaseCredentials):
@@ -145,6 +147,7 @@ class GmailTarget:
         message_date: str = DEFAULT_MESSAGE_DATE,
         never_mark_spam: object = False,
         requires_modify: bool = False,
+        concurrency: object = DEFAULT_GMAIL_CONCURRENCY,
     ) -> None:
         """Initialize a GmailTarget instance.
 
@@ -161,6 +164,10 @@ class GmailTarget:
             requires_modify: Whether initial-arrival rules or ``initial_labels``
                 require ``gmail.modify`` scope to search and relabel
                 existing messages.
+            concurrency: Maximum number of concurrent upload requests allowed
+                when pipelining pull deliveries (1 to 4). Typed as object
+                because it comes straight from the config file and is checked
+                here.
 
         Raises:
             ConfigurationError: If an option has the wrong value.
@@ -174,6 +181,15 @@ class GmailTarget:
             raise ConfigurationError(f"Gmail target '{identifier}': 'never_mark_spam' must be a boolean.")
         self.never_mark_spam = never_mark_spam
         self.requires_modify = requires_modify
+        if isinstance(concurrency, bool) or not isinstance(concurrency, int):
+            raise ConfigurationError(
+                f"Gmail target '{identifier}': 'concurrency' must be an integer between 1 and {MAX_GMAIL_CONCURRENCY}."
+            )
+        if concurrency < 1 or concurrency > MAX_GMAIL_CONCURRENCY:
+            raise ConfigurationError(
+                f"Gmail target '{identifier}': 'concurrency' must be between 1 and {MAX_GMAIL_CONCURRENCY}."
+            )
+        self.concurrency: int = concurrency
         self.service: Resource | None = None
         self._pending_service: Resource | None = None
         self._owner_thread_id: int | None = None
diff --git a/src/korgalore/message.py b/src/korgalore/message.py
index d19b10d..a1e407e 100644
--- a/src/korgalore/message.py
+++ b/src/korgalore/message.py
@@ -1,5 +1,6 @@
 """Raw email message wrapper with lazy parsing and common operations."""
 
+import contextlib
 from datetime import UTC, datetime
 from email.message import EmailMessage
 from email.parser import BytesHeaderParser
@@ -63,6 +64,39 @@ def parse_headers(raw: bytes) -> EmailMessage:
     return msg
 
 
+def _extract_header_msgid(hdrs: EmailMessage) -> str | None:
+    """Extract raw Message-ID header, keeping angle brackets when well-formed."""
+    # get_clean_msgid() pulls the ID out of the angle brackets, so a header
+    # carrying a trailing comment (Gnus writes those) yields the ID alone
+    # instead of the whole header value. Our callers search on the bracketed
+    # form, so put the brackets back.
+    msgid = get_clean_msgid(hdrs)
+    if msgid:
+        return f'<{msgid}>'
+    # No brackets to extract from. The header is malformed, but it still
+    # identifies the message, so fall back to the bare value rather than
+    # giving up and letting the duplicate check be skipped. Deliberately
+    # not wrapped in brackets: the IMAP and JMAP lookups match on the
+    # header as written, so invented brackets would stop matching the very
+    # message we are looking for.
+    raw: object = hdrs.get('Message-ID')
+    if raw and isinstance(raw, str) and raw.strip():
+        return raw.strip()
+    return None
+
+
+def _strip_msgid_brackets(msgid: str | None) -> str | None:
+    """Strip surrounding whitespace and angle brackets from a Message-ID string."""
+    if msgid is None:
+        return None
+    return msgid.strip().strip('<>').strip() or None
+
+
+def get_normalized_msgid(hdrs: EmailMessage) -> str | None:
+    """Extract the normalized, unbracketed Message-ID value from parsed headers."""
+    return _strip_msgid_brackets(_extract_header_msgid(hdrs))
+
+
 class RawMessage:
     """Wrapper for raw email bytes with lazy parsing.
 
@@ -128,38 +162,14 @@ class RawMessage:
         """
         if not self._message_id_extracted:
             self._message_id_extracted = True
-            try:
-                # get_clean_msgid() pulls the ID out of the angle brackets,
-                # so a header carrying a trailing comment (Gnus writes
-                # those) yields the ID alone instead of the whole header
-                # value. Our callers search on the bracketed form, so put
-                # the brackets back.
-                hdrs = self.headers
-                msgid = get_clean_msgid(hdrs)
-                if msgid:
-                    self._message_id = f'<{msgid}>'
-                else:
-                    # No brackets to extract from. The header is malformed,
-                    # but it still identifies the message, so fall back to
-                    # the bare value rather than giving up and letting the
-                    # duplicate check be skipped. Deliberately not wrapped
-                    # in brackets: the IMAP and JMAP lookups match on the
-                    # header as written, so invented brackets would stop
-                    # matching the very message we are looking for.
-                    raw: object = hdrs.get('Message-ID')
-                    if raw and isinstance(raw, str) and raw.strip():
-                        self._message_id = raw.strip()
-            except Exception:
-                # If parsing fails, leave message_id as None
-                pass
+            with contextlib.suppress(Exception):
+                self._message_id = _extract_header_msgid(self.headers)
         return self._message_id
 
     @property
     def bare_message_id(self) -> str | None:
         """Return the Message-ID without angle brackets, or None if there is none."""
-        if self.message_id is None:
-            return None
-        return self.message_id.strip('<>').strip() or None
+        return _strip_msgid_brackets(self.message_id)
 
     def delivery_date(self, message_date: str) -> datetime | None:
         """Return the date a target should store, as an aware UTC datetime.
diff --git a/tests/test_gmail_target.py b/tests/test_gmail_target.py
index f4cfc5c..80f08c9 100644
--- a/tests/test_gmail_target.py
+++ b/tests/test_gmail_target.py
@@ -12,6 +12,7 @@ from googleapiclient.errors import HttpError  # type: ignore[import-untyped]
 
 from korgalore import AuthenticationError, ConfigurationError, InsufficientScopesError, RemoteError
 from korgalore.gmail_target import (
+    DEFAULT_GMAIL_CONCURRENCY,
     MODIFY_SCOPES,
     SCOPES,
     GmailTarget,
@@ -469,6 +470,26 @@ class TestMakeGmailCredentials:
         assert not has_gmail_scopes(SCOPES, MODIFY_SCOPES)
 
 
+class TestGmailConcurrencyConfig:
+    """Tests for Gmail target concurrency validation."""
+
+    def test_valid_concurrency_values(self) -> None:
+        target, creds = make_target()
+        assert target.concurrency == DEFAULT_GMAIL_CONCURRENCY == 2
+        for val in range(1, 5):
+            assert GmailTarget('g1', creds=creds, concurrency=val).concurrency == val
+
+    @pytest.mark.parametrize(
+        'bad_value',
+        [None, True, False, 0, 5, '2', 2.0, [2]],
+        ids=['none', 'bool-true', 'bool-false', 'zero', 'above-max', 'str', 'float', 'list'],
+    )
+    def test_invalid_concurrency_raises_configuration_error(self, bad_value: Any) -> None:
+        _, creds = make_target()
+        with pytest.raises(ConfigurationError, match='concurrency'):
+            GmailTarget('g1', creds=creds, concurrency=bad_value)
+
+
 class TestGmailTargetDedupAndScopes:
     """Tests for intra-pull dedup cache and scope handling."""
 
diff --git a/tests/test_message.py b/tests/test_message.py
index daa7b90..c2d73b7 100644
--- a/tests/test_message.py
+++ b/tests/test_message.py
@@ -9,7 +9,7 @@ import pytest
 from liblore.utils import get_clean_msgid, msg_get_subject
 
 from korgalore import ConfigurationError
-from korgalore.message import RawMessage, check_message_date, parse_headers
+from korgalore.message import RawMessage, check_message_date, get_normalized_msgid, parse_headers
 from korgalore.rules import evaluate_rules, parse_rules
 from tests.target_helpers import DATED_MESSAGE, RECEIVED_AT, SENT_AT, UNDATED_MESSAGE
 
@@ -82,12 +82,16 @@ class TestRawMessage:
             pytest.param(b'Message-ID: <abc@example.com>\r\n\r\nBody', 'abc@example.com', id='brackets-dropped'),
             pytest.param(b'Message-ID: bare@example.com\r\n\r\nBody', 'bare@example.com', id='bracketless'),
             pytest.param(b'Message-ID: <>\r\n\r\nBody', None, id='empty-brackets-is-none'),
+            pytest.param(b'Message-ID: <   > comment\r\n\r\nBody', None, id='whitespace-brackets-is-none'),
+            pytest.param(b'Message-ID:  <foo \r\n\r\nBody', 'foo', id='unclosed-left-bracket-trimmed'),
+            pytest.param(b'Message-ID: foo> \r\n\r\nBody', 'foo', id='unclosed-right-bracket-trimmed'),
             pytest.param(b'From: test@example.com\r\n\r\nBody', None, id='missing-is-none'),
         ],
     )
     def test_bare_message_id(self, raw: bytes, expected: str | None) -> None:
         """The per-pull dedup caches key on the ID without brackets."""
         assert RawMessage(raw).bare_message_id == expected
+        assert get_normalized_msgid(parse_headers(raw)) == expected
 
     def test_parsed_property(self) -> None:
         """Parsed property returns EmailMessage object."""
diff --git a/tests/test_pull.py b/tests/test_pull.py
index 255da9e..1adb236 100644
--- a/tests/test_pull.py
+++ b/tests/test_pull.py
@@ -10,6 +10,7 @@ failures don't count.
 
 import json
 import logging
+import threading
 from collections.abc import Iterator
 from datetime import UTC, datetime
 from pathlib import Path
@@ -19,6 +20,7 @@ from unittest.mock import MagicMock, patch
 import click
 import pytest
 from click.testing import CliRunner
+from google.auth.credentials import Credentials as BaseCredentials
 from google.auth.exceptions import TransportError
 
 from korgalore import (
@@ -41,6 +43,7 @@ from korgalore.cli import (
     run_locked_pull,
     update_all_feeds,
 )
+from korgalore.gmail_target import GmailTarget
 from korgalore.lore_feed import LoreFeed
 from korgalore.maildir_target import MaildirTarget
 from korgalore.pi_feed import PIFeed
@@ -929,3 +932,453 @@ class TestRunLockedPullBatching:
         assert write.call_count == 1
         info = json.loads((repo.feed_dir / 'korgalore.d-lkml.info').read_text())
         assert info['epochs']['0']['last'] == commits[-1]
+
+
+def make_gmail_target(identifier: str = 'g1', concurrency: int = 3) -> GmailTarget:
+    creds = MagicMock(spec=BaseCredentials)
+    creds.valid = True
+    creds.token = 'test-token'
+    target = GmailTarget(identifier, creds=creds, concurrency=concurrency)
+    target._label_map = {'INBOX': 'INBOX', 'MyLabel': 'Label_123'}
+    target.service = MagicMock()
+    return target
+
+
+def _setup_pipelined_gmail_pull(
+    tmp_path: Path,
+    messages: list[tuple[bytes, datetime, str]] | int,
+    *,
+    concurrency: int = 3,
+    prefix: str = 'msg',
+    bozofilter: set[str] | None = None,
+) -> tuple[InboxRepo, list[str], PIFeed, GmailTarget, click.Context]:
+    """Create a repo/feed/GmailTarget/ctx bundle seeded at commits[1] for pipelined pull tests."""
+    when = datetime(2026, 1, 15, 12, 0, tzinfo=UTC)
+    raw_items = (
+        [
+            (f'Subject: Msg {i}\nMessage-ID: <{prefix}{i}@example.com>\n\nBody\n'.encode(), when, 'm')
+            for i in range(messages)
+        ]
+        if isinstance(messages, int)
+        else messages
+    )
+    repo = InboxRepo(tmp_path / 'lkml')
+    commits = repo.add_many(raw_items)
+    feed = make_pi_feed(repo.feed_dir, key='lkml', highest_epoch=None, top_commit=None, subject=None)
+    feed.save_delivery_info('d-lkml', 0, latest_commit=commits[1])
+    target = make_gmail_target(concurrency=concurrency)
+    obj: dict[str, Any] = {
+        'config': {'deliveries': {'d-lkml': {}}, 'targets': {'g1': {'type': 'gmail', 'concurrency': concurrency}}},
+        'feeds': {'lkml': feed},
+        'deliveries': {'d-lkml': (feed, target, ['INBOX'], None)},
+        'targets': {'g1': target},
+        'hide_bar': True,
+    }
+    if bozofilter is not None:
+        obj['bozofilter'] = bozofilter
+    return repo, commits, feed, target, make_ctx(obj)
+
+
+class TestRunLockedPullPipelinedGmail:
+    """run_locked_pull() pipelines Gmail imports with strict FIFO non-loss invariants."""
+
+    def test_concurrency_one_uses_sequential_deliver_commit(self, tmp_path: Path) -> None:
+        _, _, feed, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path, 4, concurrency=1, prefix='seq', bozofilter=set()
+        )
+
+        feed.feed_lock()
+        try:
+            with (
+                patch('korgalore.cli.deliver_commit', wraps=deliver_commit) as spy_deliver,
+                patch.object(target, 'import_message', return_value={'id': 'ok'}),
+            ):
+                changes, _, _ = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert changes == {'d-lkml': 2}
+        assert spy_deliver.call_count == 2
+
+    def test_pipelined_gmail_executes_concurrently_up_to_limit(self, tmp_path: Path) -> None:
+        # Also leave 'bozofilter' omitted from ctx.obj to cover the default-empty fallback.
+        repo, commits, feed, target, ctx = _setup_pipelined_gmail_pull(tmp_path, 7, concurrency=3, prefix='conc')
+        assert 'bozofilter' not in ctx.obj
+
+        lock = threading.Lock()
+        active = 0
+        peak_active = 0
+        seen = 0
+        barrier = threading.Barrier(3)
+
+        def fake_import(*_args: Any, **_kwargs: Any) -> dict[str, str]:
+            nonlocal active, peak_active, seen
+            with lock:
+                seen += 1
+                idx = seen
+                active += 1
+                peak_active = max(peak_active, active)
+            try:
+                if idx <= 3:
+                    barrier.wait(timeout=5.0)
+                return {'id': f'msg-{idx}'}
+            finally:
+                with lock:
+                    active -= 1
+
+        feed.feed_lock()
+        try:
+            with patch.object(target, 'import_message', side_effect=fake_import):
+                changes, msgids, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert changes == {'d-lkml': 5}
+        assert len(msgids) == 5
+        assert failed_targets == {}
+        assert peak_active == 3
+        info = json.loads((repo.feed_dir / 'korgalore.d-lkml.info').read_text())
+        assert info['epochs']['0']['last'] == commits[-1]
+
+    def test_pipelined_gmail_settles_info_in_strict_chronological_order(self, tmp_path: Path) -> None:
+        _, commits, feed, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path, 5, concurrency=2, prefix='ord', bozofilter=set()
+        )
+
+        c3_finished = threading.Event()
+        recorded_commits: list[str] = []
+        recorded_before_c2_returned: list[str] | None = None
+        orig_mark = feed.mark_successful_delivery
+
+        def spy_mark(delivery_name: str, epoch: int, commit: str, **kwargs: Any) -> None:
+            recorded_commits.append(commit)
+            orig_mark(delivery_name, epoch, commit, **kwargs)
+
+        def fake_import(raw_msg: bytes, **_kwargs: Any) -> dict[str, str]:
+            nonlocal recorded_before_c2_returned
+            if b'<ord2@example.com>' in raw_msg:
+                assert c3_finished.wait(timeout=5.0)
+                recorded_before_c2_returned = list(recorded_commits)
+                return {'id': 'm2'}
+            if b'<ord3@example.com>' in raw_msg:
+                c3_finished.set()
+                return {'id': 'm3'}
+            return {'id': 'm4'}
+
+        feed.feed_lock()
+        try:
+            with (
+                patch.object(target, 'import_message', side_effect=fake_import),
+                patch.object(feed, 'mark_successful_delivery', side_effect=spy_mark),
+            ):
+                changes, _, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert changes == {'d-lkml': 3}
+        assert failed_targets == {}
+        assert recorded_before_c2_returned == []
+        assert recorded_commits == commits[2:]
+
+    def test_pipelined_gmail_drains_fifo_for_duplicate_normalized_msgid(self, tmp_path: Path) -> None:
+        when = datetime(2026, 1, 15, 12, 0, tzinfo=UTC)
+        _, commits, feed, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path,
+            [
+                (b'Subject: Seed 0\nMessage-ID: <seed0@example.com>\n\nSeed 0\n', when, 'm'),
+                (b'Subject: Seed 1\nMessage-ID: <seed1@example.com>\n\nSeed 1\n', when, 'm'),
+                (b'Subject: First\nMessage-ID: <dup@example.com>\n\nShared\n', when, 'm'),
+                (b'Subject: Second\nMessage-ID: <dup@example.com> (gnus comment)\n\nShared\n', when, 'm'),
+                (b'Subject: Third\nMessage-ID: <unique@example.com>\n\nOther\n', when, 'm'),
+            ],
+            concurrency=4,
+            bozofilter=set(),
+        )
+        mock_service: Any = target.service
+        mock_import = mock_service.users().messages().import_
+        mock_import.return_value.execute.return_value = {'id': 'gmail-1'}
+
+        settled_first_with_import_count: int | None = None
+        orig_mark = feed.mark_successful_delivery
+        import_count = 0
+
+        def wrapped_import(*args: Any, **kwargs: Any) -> Any:
+            nonlocal import_count
+            import_count += 1
+            return GmailTarget.import_message(target, *args, **kwargs)
+
+        def spy_mark(delivery_name: str, epoch: int, commit: str, **kwargs: Any) -> None:
+            nonlocal settled_first_with_import_count
+            if commit == commits[2]:
+                settled_first_with_import_count = import_count
+            orig_mark(delivery_name, epoch, commit, **kwargs)
+
+        feed.feed_lock()
+        try:
+            with (
+                patch.object(target, 'import_message', side_effect=wrapped_import),
+                patch.object(feed, 'mark_successful_delivery', side_effect=spy_mark),
+            ):
+                changes, _, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert changes == {'d-lkml': 3}
+        assert failed_targets == {}
+        assert settled_first_with_import_count == 1
+        assert mock_import.return_value.execute.call_count == 2
+
+    def test_pipelined_gmail_auth_error_never_advances_trailing_entries(self, tmp_path: Path) -> None:
+        when = datetime(2026, 1, 15, 12, 0, tzinfo=UTC)
+        repo, commits, feed, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path,
+            [
+                (b'Subject: S0\nMessage-ID: <a0@example.com>\n\nBody\n', when, 'm'),
+                (b'Subject: S1\nMessage-ID: <a1@example.com>\n\nBody\n', when, 'm'),
+                (b'Subject: FailAuth\nMessage-ID: <a2@example.com>\n\nBody\n', when, 'm'),
+                (b'Subject: Noop\n\n', when, 'd'),
+                (b'From: bozo@example.com\nSubject: Bozo\nMessage-ID: <a4@example.com>\n\nBody\n', when, 'm'),
+                (b'Subject: Trailing\nMessage-ID: <a5@example.com>\n\nBody\n', when, 'm'),
+            ],
+            concurrency=4,
+            bozofilter={'bozo@example.com'},
+        )
+
+        def fake_import(raw_msg: bytes, **_kwargs: Any) -> dict[str, str]:
+            if b'<a2@example.com>' in raw_msg:
+                raise AuthenticationError('token expired', target_id='g1', target_type='gmail')
+            return {'id': 'm-ok'}
+
+        feed.feed_lock()
+        try:
+            with patch.object(target, 'import_message', side_effect=fake_import):
+                changes, _, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert changes == {}
+        assert isinstance(failed_targets['g1'], AuthenticationError)
+        info = json.loads((repo.feed_dir / 'korgalore.d-lkml.info').read_text())
+        assert info['epochs']['0']['last'] == commits[1]
+        assert not (repo.feed_dir / 'korgalore.d-lkml.failed').exists()
+
+    def test_pipelined_gmail_repeated_failures_drain_inflight_without_loss(
+        self, tmp_path: Path, caplog: pytest.LogCaptureFixture
+    ) -> None:
+        repo, commits, feed, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path, 10, concurrency=2, prefix='f', bozofilter=set()
+        )
+
+        # Commits 2..6 fail (5 consecutive failures); commit 7 (already in-flight in the 2-wide
+        # window while commit 6 executes) succeeds and must still be checkpointed before stopping
+        # dispatch of commits 8 and 9.
+        c6_entered = threading.Event()
+        c7_finished = threading.Event()
+        attempted_msgids: list[str] = []
+        lock = threading.Lock()
+
+        def fake_import(raw_msg: bytes, **_kwargs: Any) -> dict[str, str]:
+            for idx in range(2, 10):
+                tag = f'<f{idx}@example.com>'
+                if tag.encode() in raw_msg:
+                    with lock:
+                        attempted_msgids.append(tag)
+                    if idx < 6:
+                        raise RemoteError(f'transient failure {idx}')
+                    if idx == 6:
+                        c6_entered.set()
+                        assert c7_finished.wait(timeout=5.0)
+                        raise RemoteError('transient failure 6')
+                    if idx == 7:
+                        assert c6_entered.wait(timeout=5.0)
+                        c7_finished.set()
+                        return {'id': 'ok-7'}
+                    raise AssertionError(f'Unexpected dispatch after 5 consecutive failures: {tag}')
+            raise AssertionError('Unknown commit')
+
+        feed.feed_lock()
+        try:
+            with (
+                patch.object(target, 'import_message', side_effect=fake_import),
+                caplog.at_level(logging.ERROR, logger='korgalore'),
+            ):
+                changes, msgids, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert failed_targets == {}
+        assert set(attempted_msgids) == {f'<f{i}@example.com>' for i in range(2, 8)}
+        assert '<f8@example.com>' not in attempted_msgids
+        assert '<f9@example.com>' not in attempted_msgids
+        assert changes == {'d-lkml': 1}
+        assert msgids == {'<f7@example.com>'}
+        assert feed.get_failed_commits_for_delivery('d-lkml') == [(0, c) for c in commits[2:7]]
+        assert 'Aborting deliveries to target "g1" due to repeated failures.' in caplog.text
+        info = json.loads((repo.feed_dir / 'korgalore.d-lkml.info').read_text())
+        assert info['epochs']['0']['last'] == commits[7]
+
+    def test_pipelined_gmail_prepare_auth_error_settles_prior_fifo_commit(self, tmp_path: Path) -> None:
+        """Already-submitted FIFO commits before a prepare AuthenticationError still settle."""
+        repo, commits, feed, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path, 5, concurrency=3, prefix='pa', bozofilter=set()
+        )
+
+        c2_done = threading.Event()
+        orig_read = feed.read_commit_message
+
+        def fake_import(raw_msg: bytes, **_kwargs: Any) -> dict[str, str]:
+            assert b'<pa2@example.com>' in raw_msg
+            c2_done.set()
+            return {'id': 'ok-pa2'}
+
+        def spy_read(epoch: int, commit: str) -> bytes | None:
+            if commit == commits[3]:
+                assert c2_done.wait(timeout=5.0)
+                raise AuthenticationError('token expired in prepare', target_id='g1', target_type='gmail')
+            if commit == commits[4]:
+                raise AssertionError('Should not prepare commit after AuthenticationError')
+            return orig_read(epoch, commit)
+
+        feed.feed_lock()
+        try:
+            with (
+                patch.object(target, 'import_message', side_effect=fake_import),
+                patch.object(feed, 'read_commit_message', side_effect=spy_read),
+            ):
+                changes, msgids, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed.feed_unlock()
+
+        assert changes == {'d-lkml': 1}
+        assert msgids == {'<pa2@example.com>'}
+        assert isinstance(failed_targets['g1'], AuthenticationError)
+        info = json.loads((repo.feed_dir / 'korgalore.d-lkml.info').read_text())
+        assert info['epochs']['0']['last'] == commits[2]
+
+    def test_pipelined_gmail_cross_delivery_config_error_settles_unaffected(self, tmp_path: Path) -> None:
+        """ConfigurationError on one delivery settles unaffected completed deliveries in FIFO."""
+        when = datetime(2026, 1, 15, 12, 0, tzinfo=UTC)
+        repo_ok, ok_commits, feed_ok, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path / 'ok', 3, concurrency=3, prefix='ok', bozofilter=set()
+        )
+        repo_bad = InboxRepo(tmp_path / 'bad')
+        bad_commits = repo_bad.add_many(
+            [(f'Subject: Bad {i}\nMessage-ID: <bad{i}@example.com>\n\nBody\n'.encode(), when, 'm') for i in range(4)]
+        )
+        feed_bad = make_pi_feed(repo_bad.feed_dir, key='bad', highest_epoch=None, top_commit=None, subject=None)
+        feed_bad.save_delivery_info('d-bad', 0, latest_commit=bad_commits[1])
+
+        ctx.obj['config']['deliveries'] = {'d-ok': {}, 'd-bad': {}}
+        ctx.obj['feeds'] = {'ok': feed_ok, 'bad': feed_bad}
+        ctx.obj['deliveries'] = {
+            'd-ok': (feed_ok, target, ['INBOX'], None),
+            'd-bad': (feed_bad, target, ['MissingLabel'], None),
+        }
+        feed_ok.save_delivery_info('d-ok', 0, latest_commit=ok_commits[1])
+
+        uploaded: list[str] = []
+
+        def fake_import(raw_msg: bytes, **kwargs: Any) -> dict[str, str]:
+            uploaded.append(kwargs['delivery_name'])
+            assert kwargs['delivery_name'] == 'd-ok'
+            return {'id': 'ok-2'}
+
+        feed_ok.feed_lock()
+        feed_bad.feed_lock()
+        try:
+            with patch.object(target, 'import_message', side_effect=fake_import):
+                changes, msgids, failed_targets = run_locked_pull(ctx, no_update=True, force=True)
+        finally:
+            feed_bad.feed_unlock()
+            feed_ok.feed_unlock()
+
+        assert uploaded == ['d-ok']
+        assert changes == {'d-ok': 1}
+        assert msgids == {'<ok2@example.com>'}
+        assert isinstance(failed_targets['g1'], ConfigurationError)
+        assert (
+            json.loads((repo_ok.feed_dir / 'korgalore.d-ok.info').read_text())['epochs']['0']['last'] == ok_commits[2]
+        )
+        assert (
+            json.loads((repo_bad.feed_dir / 'korgalore.d-bad.info').read_text())['epochs']['0']['last']
+            == bad_commits[1]
+        )
+
+    @pytest.mark.parametrize(
+        ('exc_factory', 'exc_type'),
+        [
+            (KeyboardInterrupt, KeyboardInterrupt),
+            (lambda: SystemExit(1), SystemExit),
+            (lambda: RuntimeError('callback boom'), RuntimeError),
+        ],
+        ids=['keyboard-interrupt', 'system-exit', 'runtime-error'],
+    )
+    def test_pipelined_gmail_base_exception_cancels_target_and_settles_done_head(
+        self, tmp_path: Path, exc_factory: Any, exc_type: type[BaseException]
+    ) -> None:
+        """KeyboardInterrupt, SystemExit, or callback error aborts pipeline and flushes done head."""
+        when = datetime(2026, 1, 15, 12, 0, tzinfo=UTC)
+        repo, commits, feed, target, ctx = _setup_pipelined_gmail_pull(
+            tmp_path / 'lkml', 4, concurrency=4, prefix='be', bozofilter=set()
+        )
+        repo_next = InboxRepo(tmp_path / 'next')
+        next_commits = repo_next.add_many(
+            [(f'Subject: Next {i}\nMessage-ID: <nx{i}@example.com>\n\nBody\n'.encode(), when, 'm') for i in range(3)]
+        )
+        feed_next = make_pi_feed(repo_next.feed_dir, key='next', highest_epoch=None, top_commit=None, subject=None)
+        feed_next.save_delivery_info('d-next', 0, latest_commit=next_commits[1])
+
+        ctx.obj['config']['deliveries'] = {'d-lkml': {}, 'd-next': {}}
+        ctx.obj['feeds']['next'] = feed_next
+        ctx.obj['deliveries']['d-next'] = (feed_next, target, ['INBOX'], None)
+
+        c2_future_done = threading.Event()
+        c3_sleeping = threading.Event()
+        unblock_c3 = threading.Event()
+        from concurrent.futures import ThreadPoolExecutor as RealExecutor
+
+        orig_submit = RealExecutor.submit
+        submitted_count = 0
+
+        def spy_submit(exec_self: RealExecutor, fn: Any, *args: Any, **kwargs: Any) -> Any:
+            nonlocal submitted_count
+            fut = orig_submit(exec_self, fn, *args, **kwargs)
+            submitted_count += 1
+            if submitted_count == 1:
+                fut.add_done_callback(lambda _: c2_future_done.set())
+            return fut
+
+        def fake_import(raw_msg: bytes, **_kwargs: Any) -> dict[str, str]:
+            if b'<be2@example.com>' in raw_msg:
+                return {'id': 'm2'}
+            if b'<be3@example.com>' in raw_msg:
+                c3_sleeping.set()
+                unblock_c3.wait(timeout=5.0)
+                return {'id': 'm3-unreachable'}
+            raise AssertionError('Unexpected import after abort')
+
+        def status_cb(msg: str) -> None:
+            if 'd-next' in msg:
+                assert c2_future_done.wait(timeout=5.0)
+                assert c3_sleeping.wait(timeout=5.0)
+                raise exc_factory()
+
+        feed.feed_lock()
+        feed_next.feed_lock()
+        try:
+            with (
+                patch.object(RealExecutor, 'submit', spy_submit),
+                patch.object(target, 'import_message', side_effect=fake_import),
+                pytest.raises(exc_type),
+            ):
+                run_locked_pull(ctx, no_update=True, force=True, status_callback=status_cb)
+        finally:
+            unblock_c3.set()
+            feed_next.feed_unlock()
+            feed.feed_unlock()
+
+        info = json.loads((repo.feed_dir / 'korgalore.d-lkml.info').read_text())
+        assert info['epochs']['0']['last'] == commits[2]
+        assert not (repo.feed_dir / 'korgalore.d-lkml.failed').exists()
+        next_info = json.loads((repo_next.feed_dir / 'korgalore.d-next.info').read_text())
+        assert next_info['epochs']['0']['last'] == next_commits[1]
diff --git a/tests/test_target_config.py b/tests/test_target_config.py
index fda0c1f..188ac94 100644
--- a/tests/test_target_config.py
+++ b/tests/test_target_config.py
@@ -80,3 +80,18 @@ class TestNeverMarkSpamFromConfig:
     ) -> None:
         """Without this, the option could be documented and validated but never read."""
         assert build_target(tmp_path, 'gmail', settings).never_mark_spam is expected
+
+
+class TestConcurrencyFromConfig:
+    """Tests for the concurrency key of Gmail targets."""
+
+    @pytest.mark.parametrize(('settings', 'expected'), [({}, 2), ({'concurrency': 4}, 4)], ids=['default', 'set'])
+    def test_concurrency_setting_reaches_the_target(
+        self, tmp_path: Path, settings: dict[str, Any], expected: int
+    ) -> None:
+        assert build_target(tmp_path, 'gmail', settings).concurrency == expected
+
+    @pytest.mark.parametrize('bad_value', [True, 5], ids=['bool', 'above-max'])
+    def test_invalid_concurrency_aborts(self, tmp_path: Path, bad_value: Any) -> None:
+        with pytest.raises(click.Abort):
+            build_target(tmp_path, 'gmail', {'concurrency': bad_value})

-- 
2.56.1.987.g2ec0ab4260-goog

