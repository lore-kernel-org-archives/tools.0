Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615789;
	b=H0Np7GIpzN8rxQFVlGjTX0GxOCm5B1QxUQesUpgMLCkz2ca6zLNQoqLYc4lDSKynlnAL
	 e1DKfiZxUtCv/emo2li8kgYW4yaKdPOvGwd6TQXzylxq9eX3IHe4a+49dPP2XqBow2mj0
	 12vTkmcGztbEfpVNp7Yc/t1NSxZy+isZOz3h6UxJdmxjBfVYBEXonJcHuO/mFn9zuoIOl
	 41RN+jtSxTueouC8jmdUxCKPJNnAzKctNXrLXdXd/GQ7C9IKokany5BLGXTMV9Y2gwENQ
	 rPHxNtwqI5GKCN/6S8pCWAeJcW8eCsxrSq5jjnwltZ9Z/YrTwmnfuLtmWdCQ4r/k4fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615789;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=sDlDDtmTzNirPZdSI5jLRG270BmIg2sK+Xd4ux+cFN0=;
	b=qT9ywLWEQrRb05W5OXY8sl9Dl86lcs25swr3IJP3SurSQkIRMtGcG/NfmwiFiKOSASbr
	 s0KyKnGFC6skAPUEacaEPtrWlO1nZmzTHStyYFHNfpufT1BMu3qV23s48sJJmLg8HH2wy
	 dD0WsukcDEuAqrKG1x+yPIw2XWWhl/ScZtzOjd+hOOo1/Mq29xA/WGh35V4o5iKBbfqwD
	 kuhTmZL9FvRrkF6Ox+LtNaeeiKIADqkngkI/U13537o9zipSvHn8rEa1MkRUbFK8dqker
	 AIH+vlGg5xvGIEb4NdrWjj96qPOZfysLee5nzYFOSdEYIMkRzK5N7nuoPRxhG1DEb3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0pAHLyh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189BC606A322
	for <tools@linux.kernel.org>; Mon,  7 Dec 2026 03:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0pAHLyh
Received: by smtp.kernel.org (Postfix)
	id F1F911F00A17; Mon,  7 Dec 2026 03:56:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615788;
	b=MlZcj8Tt6rXpXqE2XfpQDzRQGF6lfr/p7J0slNvDfA27/3sEdlQn3cj0xqEuiXXNe7JK
	 YuRV9MXLfaoeDCVt+H5NuFZQT0rSn1s5sT4FrZEtJJkbmnRcw9sHq73uJW1veGl5xvuc6
	 Gy4StGhAvh2LVOxJlEsn+YoBNsvIsL2K7IQ2i4wXOdvRFGLT6hV+W9URGJDM+pabUm98P
	 jz/9Z7S8pWoDGMJddYuYMmMhCvu8LPRpG6imMlQVXwy/ShWc6H2VtGdSRrBLEwGVP69Av
	 HPE6IlygwSxsgcyOI1tVIid2FtFuiU3sLj+cBHBMjGsCTIgHdZgCYuvzVZo5ttzJY9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=sDlDDtmTzNirPZdSI5jLRG270BmIg2sK+Xd4ux+cFN0=;
	b=OWLIAORjWBt3jWcRPq/aosa8erFH9mnzj3Xtlnt0tJYIrxlyfIjHPxlZtk6vgJntErOI
	 5OL6XW1RT20Q6iRIZ3lIEQ5Q1c4x5F4kJhLL/WCBatDhq8Ud8gQar5UVbUwom4tHM4Kr6
	 +ljj/Y/J275LFRFDvaG8I/NoZ0qlybPMuEhXqy7Vp1Ks70BAjZGO9vYr61Rm9/ptpMsbK
	 Fba7YCd37rUJc0wK1NYj4cqZ1CUhPzKkJ/gUJkmoTOF0KB5huOChhe6k17hWECzYKk/rN
	 CrJMvh2P3e9SHBytsdsc1B1ayFNxU17KUJE7VTyGgZ5gexafzvU78QpKSv2j6oGgilw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0pAHLyh;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E82B91F00A10
	for <tools@kernel.org>; Mon,  7 Dec 2026 03:56:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0pAHLyh
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E82B91F00A10
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so6134148eec.0
        for <tools@kernel.org>; Sun, 06 Dec 2026 19:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615787; x=1797220587; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDlDDtmTzNirPZdSI5jLRG270BmIg2sK+Xd4ux+cFN0=;
        b=f0pAHLyhuuJwCUwJUSjnjMhs2pp4j3rFFXyg3jB92pGMfgjzb2DXfE4lqKn6oW+KQh
         2GYsLaAlYUCQaCPCKRiqEqAtnhflSO4UaV0yYFgSJM1PiB4Bc/vkyTk+J953Yqbxs+zK
         7iL5UFG9kOtV707pQxr5l72Qv+Zr0sdxGPVHUJQvIUnHrFPZvx44qWznSqsi+gYiNxzz
         ug6oMvpq2JXVF/lV1TIYqQ6Czw8gPtuMo/EjlG+E0kHOPLK4NbsNNgBNa0HVKW0WmPee
         0sJlZ5BoKAgihVEXNbaUqryNSudYS7Q+pgTXV919TzksBzj+DBZJY8htTyM7tIJsoCz6
         Zx1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615787; x=1797220587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDlDDtmTzNirPZdSI5jLRG270BmIg2sK+Xd4ux+cFN0=;
        b=S3f8RyUISV2R+k3WsVE9CYlB0E0w7+24zsXosaHgn+Wtuo2hH5+aelXVbfk6WfcPMa
         GKhRQIwts5uJdUYfAIQucA0iMznPDQd5/ksrPPCidnJA0PPEaoI/R2DID5F6d3H3HXWy
         9o9lYNpCNsH9t4im4Y/EdwEMqtlTBD1f6Knioa3rMFwmTW5JugpF0piPOrNLwj2gAdSj
         zvUV9S8/zC/VV1KrGCDqBxRqQwO8I81auN6gSUTg7NAqTI6schK1XtiGSMiGj2p/RHEi
         Aa5/0ngVuOGUYw7sHbLFjK+nWjq/iu3nzZPtnbJoQOPDS8e6O6VTUGccQbTxNR8tSDu+
         82jA==
X-Gm-Message-State: AB4q+uFIqQ5uc7BKYJV/quirrWrroKQ0+ZDwkGbNgXsvcC+Lo65n/6xx
	2YWaR6eAxnZ8cHWZvvJnrNmLJP3VrzQFP/6PPi1jHRn8Gpqf5J1zKhvuAdch9Q==
X-Gm-Gg: AZFdTZczu47uB6RZvO2yByd8vDYlKfOD56RaGe7phu54/deJikmaJhz2C1G180Zqqil
	JEegCBLwVsyTsejqGr8EUo4ftn8chqG9S1K7O4Hyli2UT7BH/9vcUK36dHGWal2fe7hTf1R/f+1
	m+EKEDRa/38LAGEQq1RDtA4jR+vhEOdb+DriRkLACdX0/janf3S+Hd/v2T6RfI/j+n8fDQRqq1l
	IkFBmwXaWxxLdTWurFrv12DxhGPtFAq1NmgF7NddosZWv04y9ZJ3lSFbrl8jLv/qZi3mQ0EGxJf
	vdZAktW+plAW9wonC/sVHs60+rZITGzaGB4bFuzTyvHqJzL5M/k8yM0bEctMVtMZ5zvUWR30Y6/
	W02QB4FxltWnfCk5/EoNCFOyD1qZtSNrGyJb/meWXHp+8ihwG57clyJuhra7EvXz0XPJDV/N8mv
	46Y69PDAyInUQxECV59vkrnE81wQG19OAtu1nbG4DNF7+i66b8pJz2VEd4+HiCrt67cQ2SRgq7M
	Bi+2BcaYZyl1wL9sdGopKGaPtnzeGny8AprXxNI1HWB4TF9h5HwLbpI/p/xWm2kHKhWQCXNMAI1
	sabxa1hd5L3S1sfLxQXUn0eAHmSYVtGLC93ynP/taRpv0rhyhpt5SEuow4h/8cYPVDlbi831xx4
	fvxnE/Ljgn+QC//az0g==
X-Received: by 2002:a05:693c:8641:20b0:387:491d:728d with SMTP id 5a478bee46e88-3875200e26dmr10620067eec.1.1796615786858;
        Sun, 06 Dec 2026 19:56:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:8fc2:4cfc:baab:4039])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40762404eec.11.2026.12.06.19.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:56:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 06 Dec 2026 19:56:11 -0800
Subject: [PATCH kgl 2/6] Parse only RFC 5322 headers on delivery and
 metadata paths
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-perf-v1-2-f35288175d42@gmail.com>
References: <20261206-perf-v1-0-f35288175d42@gmail.com>
In-Reply-To: <20261206-perf-v1-0-f35288175d42@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Message delivery, Message-ID extraction, date selection, bozofilter
filtering, delivery state indexing, and yank logging only inspect
RFC 5322 headers, yet previously parsed full MIME trees and patch
payloads on every message.

Introduce a header-only parser and a cached header view on parsed
messages while keeping full MIME parsing available when bodies are
needed. Switch Message-ID lookup, delivery_date(), sent_date, and
other header-only call sites across delivery, state indexing,
bozofilter checks, and yanking to parse only headers.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 src/korgalore/cli.py     | 18 +++++-----
 src/korgalore/message.py | 37 ++++++++++++++++---
 src/korgalore/pi_feed.py |  9 ++---
 tests/test_message.py    | 93 ++++++++++++++++++++++++++++++++++++++++++++++--
 4 files changed, 138 insertions(+), 19 deletions(-)

diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index 3861c62..08cea73 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -69,7 +69,7 @@ from korgalore.maintainers import (
     get_subsystem,
     normalize_subsystem_name,
 )
-from korgalore.message import DEFAULT_MESSAGE_DATE
+from korgalore.message import DEFAULT_MESSAGE_DATE, parse_headers
 from korgalore.pi_feed import PIFeed
 from korgalore.pipe_target import PipeTarget
 from korgalore.rules import DeliveryRule, evaluate_rules, parse_rules
@@ -859,7 +859,7 @@ def deliver_commit(
             feed.mark_successful_delivery(delivery_name, epoch, commit, was_failing=was_failing, is_noop=True)
             return SKIPPED_NOOP_COMMIT
         target.connect()
-        msg = parse_message(raw_message)
+        msg = parse_headers(raw_message)
         msgid: str = msg.get('Message-ID', '')
 
         # Check bozofilter before delivering
@@ -991,7 +991,7 @@ def look_up_root_subjects(delivery_name: str, feed: LeiFeed | LoreFeed, messages
         except liblore.LibloreError as e:
             logger.warning('Digest %s: cannot look up the first messages of threads: %s', delivery_name, e)
             break
-        subject = clean_header(parse_message(raw).get('Subject'))
+        subject = clean_header(parse_headers(raw).get('Subject'))
         if subject and strip_reply_prefixes(subject) == subject:
             subjects[msgid] = subject
     return subjects
@@ -1061,7 +1061,7 @@ def read_digest_period(
             continue
         if raw_message is None:
             continue
-        if bozofilter and is_bozofied(parse_message(raw_message).get('From', ''), bozofilter):
+        if bozofilter and is_bozofied(parse_headers(raw_message).get('From', ''), bozofilter):
             continue
         messages.append(raw_message)
 
@@ -2788,7 +2788,7 @@ def perform_yank(
 
             for raw_message in messages:
                 try:
-                    msg = parse_message(raw_message)
+                    msg = parse_headers(raw_message)
                     subject = msg_get_subject(msg) or '(no subject)'
                     logger.debug('Uploading: %s', subject)
                     ts.import_message(raw_message, labels=labels_list)
@@ -2800,7 +2800,7 @@ def perform_yank(
             return uploaded, failed
         msgid = get_msgid_from_url(msgid_or_url)
         raw_message = node.get_message_by_msgid(msgid)
-        msg = parse_message(raw_message)
+        msg = parse_headers(raw_message)
         subject = msg_get_subject(msg) or '(no subject)'
         logger.debug('Uploading: %s', subject)
         ts.import_message(raw_message, labels=labels_list)
@@ -2869,7 +2869,7 @@ def yank(ctx: click.Context, target: str | None, labels: tuple[str, ...], thread
         ) as bar:
             for raw_message in bar:
                 try:
-                    msg = parse_message(raw_message)
+                    msg = parse_headers(raw_message)
                     subject = msg_get_subject(msg) or '(no subject)'
                     logger.debug('Uploading: %s', subject)
                     ts.import_message(raw_message, labels=labels_list)
@@ -2893,7 +2893,7 @@ def yank(ctx: click.Context, target: str | None, labels: tuple[str, ...], thread
             raise click.Abort() from e
 
         # Parse to get the subject for logging
-        msg = parse_message(raw_message)
+        msg = parse_headers(raw_message)
         subject = msg_get_subject(msg) or '(no subject)'
         logger.debug('Message subject: %s', subject)
 
@@ -3085,7 +3085,7 @@ def track_add(ctx: click.Context, msgid_or_url: str, target: str | None, labels:
         try:
             node = get_lore_node(ctx)
             raw_message = node.get_message_by_msgid(msgid)
-            msg = parse_message(raw_message)
+            msg = parse_headers(raw_message)
             subject = msg_get_subject(msg) or '(no subject)'
         except liblore.RemoteError:
             logger.warning('Could not fetch message to get subject')
diff --git a/src/korgalore/message.py b/src/korgalore/message.py
index 5b47882..d19b10d 100644
--- a/src/korgalore/message.py
+++ b/src/korgalore/message.py
@@ -2,11 +2,13 @@
 
 from datetime import UTC, datetime
 from email.message import EmailMessage
+from email.parser import BytesHeaderParser
 from email.utils import formatdate, parsedate_to_datetime
 
 from liblore.utils import get_clean_msgid, msg_get_date, parse_message, wrap_header
 
 from korgalore import ConfigurationError, __version__
+from liblore import emlpolicy
 
 MESSAGE_DATES = ('date', 'received', 'import')
 DEFAULT_MESSAGE_DATE = 'date'
@@ -50,6 +52,17 @@ def check_message_date(identifier: str, message_date: str) -> str:
     return message_date
 
 
+def parse_headers(raw: bytes) -> EmailMessage:
+    """Parse only RFC 5322 headers from raw message bytes.
+
+    Uses ``BytesHeaderParser`` with ``emlpolicy`` so callers reading only
+    headers avoid decoding MIME structures and message bodies while
+    preserving RFC 2047 decoding and unfolding semantics.
+    """
+    msg: EmailMessage = BytesHeaderParser(policy=emlpolicy).parsebytes(raw)
+    return msg
+
+
 class RawMessage:
     """Wrapper for raw email bytes with lazy parsing.
 
@@ -70,6 +83,7 @@ class RawMessage:
             raw_message: Raw email bytes (RFC 2822/5322 format)
         """
         self._raw: bytes = raw_message
+        self._headers: EmailMessage | None = None
         self._parsed: EmailMessage | None = None
         self._message_id: str | None = None
         self._message_id_extracted: bool = False
@@ -79,6 +93,20 @@ class RawMessage:
         """Return the raw message bytes."""
         return self._raw
 
+    @property
+    def headers(self) -> EmailMessage:
+        """Parse and return an EmailMessage containing only headers.
+
+        If the full message was already parsed via ``parsed``, that object is
+        returned directly without reparsing. Otherwise, only the headers are
+        parsed and cached.
+        """
+        if self._parsed is not None:
+            return self._parsed
+        if self._headers is None:
+            self._headers = parse_headers(self._raw)
+        return self._headers
+
     @property
     def parsed(self) -> EmailMessage:
         """Parse and return the EmailMessage object.
@@ -106,7 +134,8 @@ class RawMessage:
                 # those) yields the ID alone instead of the whole header
                 # value. Our callers search on the bracketed form, so put
                 # the brackets back.
-                msgid = get_clean_msgid(self.parsed)
+                hdrs = self.headers
+                msgid = get_clean_msgid(hdrs)
                 if msgid:
                     self._message_id = f'<{msgid}>'
                 else:
@@ -117,7 +146,7 @@ class RawMessage:
                     # in brackets: the IMAP and JMAP lookups match on the
                     # header as written, so invented brackets would stop
                     # matching the very message we are looking for.
-                    raw: object = self.parsed.get('Message-ID')
+                    raw: object = hdrs.get('Message-ID')
                     if raw and isinstance(raw, str) and raw.strip():
                         self._message_id = raw.strip()
             except Exception:
@@ -166,7 +195,7 @@ class RawMessage:
         # liblore returns a Received stamp from a clock reset to zero
         # instead of falling back to Date, so skip it here the same way
         # 'date' mode skips an implausible Date.
-        when = msg_get_date(self.parsed)
+        when = msg_get_date(self.headers)
         if message_date == 'received' and when is not None and when <= EARLIEST_DATE:
             when = self.sent_date
         if when is None or when <= EARLIEST_DATE:
@@ -180,7 +209,7 @@ class RawMessage:
         Gmail dates a message by this header and accepts no timestamp from
         us, so its target needs the same value Gmail will use.
         """
-        header = self.parsed.get('Date')
+        header = self.headers.get('Date')
         if not header:
             return None
         try:
diff --git a/src/korgalore/pi_feed.py b/src/korgalore/pi_feed.py
index 326be1f..561e016 100644
--- a/src/korgalore/pi_feed.py
+++ b/src/korgalore/pi_feed.py
@@ -7,7 +7,7 @@ from fcntl import LOCK_EX, LOCK_NB, LOCK_UN, lockf
 from pathlib import Path
 from typing import Any
 
-from liblore.utils import clean_header, msg_get_subject, parse_message
+from liblore.utils import clean_header, msg_get_subject
 
 from korgalore import (
     FeedLockedError,
@@ -18,6 +18,7 @@ from korgalore import (
     atomic_write,
     run_git_command,
 )
+from korgalore.message import parse_headers
 
 logger = logging.getLogger('korgalore')
 
@@ -318,7 +319,7 @@ class PIFeed:
                 subject = '(noop)'
                 msgid = '(noop)'
             else:
-                msg = parse_message(raw_message)
+                msg = parse_headers(raw_message)
                 is_noop = False
                 subject = msg_get_subject(msg) or '(no subject)'
                 msgid = msg.get('Message-ID', '(no message-id)')
@@ -501,7 +502,7 @@ class PIFeed:
             if raw_msg is None:
                 subject = '(noop)'
             else:
-                msg = parse_message(raw_msg)
+                msg = parse_headers(raw_msg)
                 subject = str(msg_get_subject(msg) or '(no subject)')
             COMMIT_SUBJECT_CACHE[commitish] = subject
             return subject
@@ -748,7 +749,7 @@ class PIFeed:
                 msgid = '(noop)'
             elif isinstance(message, bytes):
                 if message:
-                    msg = parse_message(message)
+                    msg = parse_headers(message)
                     subject = msg_get_subject(msg) or '(no subject)'
                     msgid = msg.get('Message-ID', '(no message-id)')
             else:
diff --git a/tests/test_message.py b/tests/test_message.py
index b685813..daa7b90 100644
--- a/tests/test_message.py
+++ b/tests/test_message.py
@@ -6,10 +6,11 @@ from email.utils import parsedate_to_datetime
 from unittest.mock import patch
 
 import pytest
-from liblore.utils import get_clean_msgid
+from liblore.utils import get_clean_msgid, msg_get_subject
 
 from korgalore import ConfigurationError
-from korgalore.message import RawMessage, check_message_date
+from korgalore.message import RawMessage, check_message_date, parse_headers
+from korgalore.rules import evaluate_rules, parse_rules
 from tests.target_helpers import DATED_MESSAGE, RECEIVED_AT, SENT_AT, UNDATED_MESSAGE
 
 RECEIVED_ONLY = b'Received: by lore.example.org; Mon, 2 Nov 2026 10:00:00 +0000\n\nBody\n'
@@ -318,3 +319,91 @@ class TestRawMessageTraceHeader:
         assert all(line.startswith(' ') for line in lines[1:])
         for line in lines:
             assert len(line) <= 75, f'Line too long ({len(line)} chars): {line!r}'
+
+
+class TestParseHeadersAndRawMessageHeaders:
+    """Tests for header-only parsing via parse_headers() and RawMessage.headers."""
+
+    def test_parse_headers_rfc2047_folding_and_rules(self) -> None:
+        raw = (
+            b'From: =?utf-8?q?Alice_D=C3=A9v?= <alice@example.com>\r\n'
+            b'To: bob@kernel.org,\r\n'
+            b' carol@example.org\r\n'
+            b'Cc: dave@example.org\r\n'
+            b'Subject: =?utf-8?q?[PATCH]_R=C3=A9paration?=\r\n'
+            b' =?utf-8?q?_du_pilote?=\r\n'
+            b'Message-ID: <patch1@example.com> (gnus-comment)\r\n'
+            b'List-Id: <linux-kernel.vger.kernel.org>\r\n'
+            b'Content-Type: multipart/mixed; boundary="BOUNDARY"\r\n'
+            b'\r\n'
+            b'--BOUNDARY\r\n'
+            b'Content-Type: text/plain; charset="utf-8"\r\n'
+            b'Content-Transfer-Encoding: base64\r\n'
+            b'\r\n'
+            b'!!!NOT-VALID-BASE64-PAYLOAD!!!\r\n'
+            b'--BOUNDARY--\r\n'
+        )
+        hdrs = parse_headers(raw)
+
+        assert msg_get_subject(hdrs) == '[PATCH] Réparation du pilote'
+        assert get_clean_msgid(hdrs) == 'patch1@example.com'
+        assert 'Alice Dév' in str(hdrs.get('From', ''))
+        assert hdrs.is_multipart() is False
+
+        rules = parse_rules(
+            [
+                {
+                    'recipient': 'bob@kernel.org',
+                    'not_to': 'dave@example.org',
+                    'not_cc': 'bob@kernel.org',
+                    'subject': r'\[PATCH\] R.paration',
+                    'header': {'List-Id': r'<linux-kernel\.vger\.kernel\.org>'},
+                    'labels': ['INBOX'],
+                },
+                {
+                    'not_to': 'bob@kernel.org',
+                    'labels': ['SKIP_TO'],
+                },
+                {
+                    'not_cc': 'dave@example.org',
+                    'labels': ['SKIP_CC'],
+                },
+            ],
+            "delivery 'd'",
+        )
+        assert evaluate_rules(rules, hdrs) == ['INBOX']
+
+    def test_raw_message_headers_avoids_full_parse_and_reuses_parsed(self) -> None:
+        raw = (
+            b'From: sender@example.com\r\n'
+            b'Received: by lore.example.org; Mon, 2 Nov 2026 10:00:00 +0000\r\n'
+            b'Date: Mon, 2 Nov 2026 09:58:00 +0000\r\n'
+            b'Subject: =?utf-8?q?Hello?=\r\n'
+            b'Message-ID: <hdr1@example.com> (comment)\r\n'
+            b'Content-Type: multipart/mixed; boundary="B"\r\n'
+            b'\r\n'
+            b'--B\r\nContent-Type: text/plain\r\n\r\npart 1\r\n--B--\r\n'
+        )
+        msg = RawMessage(raw)
+
+        with patch('korgalore.message.parse_message') as full_parse:
+            assert msg.message_id == '<hdr1@example.com>'
+            hdrs1 = msg.headers
+            hdrs2 = msg.headers
+            assert hdrs1 is hdrs2
+            assert msg.message_id == '<hdr1@example.com>'
+            assert hdrs1.is_multipart() is False
+            assert msg.sent_date == SENT_AT
+            assert msg.delivery_date('date') == SENT_AT
+            assert msg.delivery_date('received') == RECEIVED_AT
+            assert full_parse.call_count == 0
+
+        # Calling parsed later still produces the full multipart message
+        full = msg.parsed
+        assert full.is_multipart() is True
+        assert full is not hdrs1
+
+        # Once parsed exists, headers returns _parsed directly
+        msg2 = RawMessage(raw)
+        parsed_first = msg2.parsed
+        assert msg2.headers is parsed_first

-- 
2.56.1.987.g2ec0ab4260-goog

