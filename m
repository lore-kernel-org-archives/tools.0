Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796453800;
	b=vDiAXCHF1h5gGR/qVJT6AMK3y4RQ3W/hQQf7xMz8pszRqgpybcBYFCEx5BG91no7flrM
	 IA5m6Co3iDUOLwwB4esyp8PUW1Q2KVaReapQVigVksNQLZtzZid2yRNHukkDSozxF/A6x
	 B6CHg0FNDCaIyWrHXpGCHuGzIx/s7XIUQwLB8E0ojMR4oZPggqXs4NwQNnMxAZ61YM5JH
	 rwTRNYXbsDOSoOA0Oxe5mMzR04wXlXVdtXHnp/nUBig3c9dYa46+hgEsUQymF+/S14BPt
	 /Gmlyp2LiZtvC+HViAGCcUuNBFYTGYAK9HvtSIRedEz60WdMA1J0pXH9nezQ7d4OFmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453800;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=vKQwmuitV0yWVPdAS8BbLiiNGOdI1okR2ILgTlNt8PI=;
	b=fjo+83N+tUm7fN6p1jbmYtvRlc3oFV3phduttsp7gPqso1b2lNOx1gf+Tzjfl0nuyfro
	 fzD2HCPZFCkgRMH19z08VFBzDyA+bbDkpU8Wgv3Ed0SdlHsPaaDBym3pEqs1vFEbUzgZN
	 ldtDK4+PC13XbzL0EKHum2hlhENNOvhGfifVPx9+V5f1hYmIFG5vqeO0xUipZINxZHTaw
	 XJWYHqoKuWwmcPOMnUfmN0SE/VChbhXcJhtKcEK6JjSA1WIEXJUfKsJnYFH9t651+2fep
	 HgWus5Hjiw+VhMbvYZ4ZzQGjEd7HgsAgB8Eu3m253+9XyxLOxP0Uu+F8mecR8Ax+MKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T1d/V3+O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E06606A322
	for <tools@linux.kernel.org>; Sat,  5 Dec 2026 06:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1d/V3+O
Received: by smtp.kernel.org (Postfix)
	id 440EA1F00A13; Sat,  5 Dec 2026 06:56:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796453800;
	b=tnPfouZWkzYZuHb9/XHa8zWwJFTMQa/hAQ8Qo6bI9MJVrdMT/T7Z6F9KMzACaRBqqXKH
	 Z4y+0xGyXTeZMmw3kYy/PXIqud4ssTgbqlZUROb6rBTIKF+Si+zg55W8y74ZbRfF6T/Px
	 PfwvtkY3Q/xq52W5oHY5WQCpfMpQhg3FDbH/V96LwcnI79TusiXplF78ubJzrf4voIBsA
	 Wgc8JfSTAwd6550w/t9B1p48++lWn+vC4v3SFI9PYVQwqvApt+FC6ilSieRyVU0yMlHb0
	 PoFGEwGGRItr+28uIj92bVkQ2ttGfxqgKWE/K3p3Rt4GT0mUwAtFEWLxZv5Vcp+K5LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796453800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vKQwmuitV0yWVPdAS8BbLiiNGOdI1okR2ILgTlNt8PI=;
	b=iu9VKpjwg+O/pRabuw8sZiPO6/ZOkWgatTpqNuUEDHF5/FX7+o4AHcKAFlgFx0bk6sGV
	 yJ4Uxg//WzN2u67tC2Y4IHgeXZj0b462m3+yrpT3ZQy1tL3vh7KjZFUWtyBx5wT+lQbzm
	 zo09K8IB/uy1N/q0I8YGW3SYK1NvRspYFku1VGnYpUoHQ5PYFDKW4FCiTQWCC1ifxtlcI
	 2cb1apdl0G3t99dgSPFTpcPSBL6muguugDFgNQN7aVyOy7Ve9JIRO1rNVNqi3hiC5sm5d
	 xiThasYSBuB9zO43BFASNDm2avUb+9XHvpppnQsogRSNYNwOvo2ll23su0agpoTlJUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T1d/V3+O";
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 59ACF1F0092B
	for <tools@kernel.org>; Sat,  5 Dec 2026 06:56:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1d/V3+O
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 59ACF1F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1939226c88.1
        for <tools@kernel.org>; Fri, 04 Dec 2026 22:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453796; x=1797058596; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKQwmuitV0yWVPdAS8BbLiiNGOdI1okR2ILgTlNt8PI=;
        b=T1d/V3+OyQ3lGmpwVVg+2w2ju0HxTwqqrs5ABVz4c79gmrEoIzmp6+2kCB83TcuDTW
         Iby6029a1pZn83jNG2KUVA2zAkORZ2zWKUih+7jIxQ119i4hd6XE3mpDjwOVva+B8RER
         oA/zqvsC3EDOdLL4cma2n4QrI2m+pQSE91fjjK2BaXpeZ7/UgGL+/A9m3hCJbppIHHwn
         bdoKxbwbPBXxrp54SDx3GpExEqrigvt7tNoz4jUoZttoy3R/Mytwvjv676g0S7Lz1mR3
         pCSwYd0hq3KbQefakA0SreWUTNVO/zmGGw77iO/Hw6TQU+iOGv7sBzzbkA3JAFkmVcHp
         HskQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453796; x=1797058596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKQwmuitV0yWVPdAS8BbLiiNGOdI1okR2ILgTlNt8PI=;
        b=zegB0eUHqYrR6KAZNq0Ywwi6saPPIxCm5JIbRnvwxweenTPLvHkkFhhuVuUM8L3nVH
         /l+zfmsm5F/no1R8pXMUCeXeL4eeyi5XeaMaYbKfTVYUtheSrykuiCmWZba+05/92Cch
         WQ6bB2pwpjMbRbwriLKH0+Jta6etJFP1tx/spAHkJ/jcAQx8Guc/4kmtkx34Yjwc5BL6
         bvGQ5Su6mUbuEAFcWobDCopsasRV2aufFbXryUilzmscMmYIsWGoeCxU83bucyFb2zfr
         WXgJ8fGIwvv6b3GF86kFVcmT+/BHCBP8Q/4qjMowe8UMhOBt6TLQlNaWV5f5WVsO8UfG
         595A==
X-Gm-Message-State: APuU4Z+u3m7TU4U9M+NPBe6CMKm23ed8C2tzIte7DUn9OtmhXr2suX5o
	8jIX/xxe1K1PA9sJDdX8u9KBSDiMsHCbqyBHWseqvELJBpzdLeOLCVrH/x9wpw==
X-Gm-Gg: AZFdTZcd9QD0DRnM0piFGqJQHROK7sGlPNGhcP/Fo+57CyEyqTN93XeHhh07S2DyOma
	XGbmDHZUiMwFyWzKMPjZWsSnb8kZY4YizYS4MyemJ4TH7FXradYuGoyTROvaRIBJiAkEThzwhx1
	pTagi3C6TJ+Tc/MIPpwidkFhH72vRyDXJglW7p9lgKn7KEI4JLz2NT0KbjcvREoJIlaI6bBsH8w
	BS63ouNNdx9746AtGSCFegS5eavtEhU5hq8Ql25i6YU2x7Nz3idamjJITIPWZcAbF2VHa0+XEpC
	eplRbWqpPmplXFum1eIc9MvRLQdrU3oVVV211VSU+7cDuSOyc1Txru/4KhX6mn8csVyV1HJukrL
	37r7HGXd9gOLLB6uCidiE8yq2bZLZg3JJ2O7eQ8vNDCfALwQ0r/zh+463W5PrHa9FjP6OrOh5zp
	hW7ODiIAAK0tGBCQoJ8gdzZvlKsCEE3lg83NrglbGeDWDUWSe8mgJyie9E7uvNyOCNIhc3fbx5D
	mxZlJIXmRzNGzyvMi+vMCvi1c/MFyuSBsZDwxvKE0WsZKLI3QMSl7wwS8EWefFjIZ6tksJzkqu+
	ZrjOJn2TpMuqlep3WoucgLW6rN2fnngaxbFJ02K8yijp9hv4UBoVw17a4tPB6TstHuLwGxpf9R9
	xdMZulaqOj+S0PiXhQw==
X-Received: by 2002:a05:7022:b19d:10b0:1b5:dc1b:2b68 with SMTP id a92af1059eb24-1b5dc1b2c18mr2267333c88.34.1796453796085;
        Fri, 04 Dec 2026 22:56:36 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm12389873c88.3.2026.12.04.22.56.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:56:34 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:56:17 -0800
Subject: [PATCH kgl 2/4] Defer Gmail OAuth loading until delivery and
 isolate target failures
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
Message-Id: <20261204-delivery-rules-v1-2-80af76016200@gmail.com>
References: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
In-Reply-To: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Previously, stored OAuth tokens were loaded and validated during
configuration startup. This triggered disk access, network token
refreshes, and interactive browser prompts even on idle pulls when no
messages were pending delivery. An unhandled connection failure on one
target also aborted the entire delivery process, preventing other
healthy targets from receiving messages.

Defer token loading and refresh until deliveries actually begin,
eliminating unnecessary network and disk operations when no deliveries
are required. Consolidate target disconnect handling in a clean exit
path when pull, digest, and track operations finish.

Isolate target and digest authentication or configuration failures
during pull so healthy destinations continue processing normally while
unattempted commits are left intact instead of falsely marked failed.
Compare recorded feed state against each delivery position before
skipping unchanged feeds so subsequent pulls still resume stranded
deliveries even when no new upstream commits arrive. Expose interactive
re-authentication uniformly for the GUI, pre-validate thread-tracking
destinations before mutating state, and ensure pull, digest, yank, and
thread tracking handle lazy connection errors without unhandled
exceptions.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 src/korgalore/cli.py                  | 519 +++++++++++++++++++++++-----------
 src/korgalore/gmail_target.py         |   5 +
 src/korgalore/google_creds.py         | 142 +++++-----
 src/korgalore/gui.py                  |  53 ++--
 src/korgalore/imap_target.py          |   5 +
 src/korgalore/jmap_target.py          |  13 +
 src/korgalore/pi_feed.py              |  42 +++
 tests/test_cli_misc.py                |  48 +++-
 tests/test_digest_cli.py              |  62 ++++
 tests/test_gmail_target.py            |  17 +-
 tests/test_google_creds.py            | 104 +++++--
 tests/test_gui.py                     |  53 ++++
 tests/test_imap_target.py             |  19 ++
 tests/test_jmap_target.py             |   4 +
 tests/test_pi_feed.py                 |  36 +++
 tests/test_pull.py                    | 241 +++++++++++++++-
 tests/test_tracked_thread_delivery.py | 113 +++++++-
 17 files changed, 1182 insertions(+), 294 deletions(-)

diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index 68f5e2d..1e4e3f2 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -17,8 +17,9 @@ from datetime import UTC, datetime
 from email import policy
 from email.message import EmailMessage
 from email.parser import BytesParser
+from functools import wraps
 from pathlib import Path
-from typing import Any, TextIO
+from typing import Any, ParamSpec, TextIO, TypeVar
 
 import click
 import click_log  # type: ignore[import-untyped]
@@ -331,15 +332,6 @@ def get_target(ctx: click.Context, identifier: str) -> Any:
         raise click.Abort()
 
     ctx.obj['targets'][identifier] = service
-
-    # Check if Gmail target needs authentication (in non-interactive/GUI mode)
-    # Note: IMAP OAuth2 targets handle this during connect() instead, which
-    # allows the 'auth' command to work properly.
-    if isinstance(service, GmailTarget) and service.needs_auth:
-        raise AuthenticationError(
-            f"Gmail target '{identifier}' requires authentication.", target_id=identifier, target_type='gmail'
-        )
-
     return service
 
 
@@ -747,6 +739,8 @@ def deliver_commit(
         )
         feed.mark_successful_delivery(delivery_name, epoch, commit, message=raw_message, was_failing=was_failing)
         return msgid
+    except (AuthenticationError, ConfigurationError):
+        raise
     except Exception as e:
         logger.debug('Failed to deliver commit %s from epoch %d: %s', commit, epoch, str(e))
         feed.mark_failed_delivery(delivery_name, epoch, commit)
@@ -1226,21 +1220,59 @@ def start_digest_worker(ctx: click.Context) -> None:
     spawn_digest_worker(ctx.obj['data_dir'], ctx.obj.get('cfgpath'))
 
 
+@contextmanager
+def record_target_failure(
+    failed_targets: dict[str, Exception],
+    target_id: str,
+    action: str,
+    *,
+    catch: tuple[type[Exception], ...] = (AuthenticationError, ConfigurationError),
+) -> Generator[None, None, None]:
+    """Catch fatal target errors, log them, and record them in ``failed_targets``."""
+    try:
+        yield
+    except catch as e:
+        logger.error("Failed %s for target '%s': %s", action, target_id, e)
+        failed_targets[target_id] = e
+
+
+def raise_first_target_failure(failed_targets: Mapping[str, Exception]) -> None:
+    """Raise the first AuthenticationError or ConfigurationError recorded in ``failed_targets``."""
+    for exc_type in (AuthenticationError, ConfigurationError):
+        err = next((e for e in failed_targets.values() if isinstance(e, exc_type)), None)
+        if err is not None:
+            raise err
+
+
 def run_due_digests(
     ctx: click.Context,
     delivery_names: list[str],
     force: bool = False,
     status_callback: Callable[[str], None] | None = None,
+    failed_targets: dict[str, Exception] | None = None,
 ) -> dict[str, list[str]]:
     """Send the digests that are due, logging failures and moving on.
 
     Feeds must already be locked and updated. Digests that need the digest
     worker are only collected here, and the worker is started for them.
 
+    Args:
+        ctx: Click context containing schedules, deliveries, and config.
+        delivery_names: Digest delivery names to inspect and run if due.
+        force: Send due/unscheduled digests regardless of cadence when True.
+        status_callback: Optional progress callback invoked per digest.
+        failed_targets: Optional mapping of target identifiers to errors,
+                        used both to skip digests targeting already-failed
+                        destinations and to record new authentication or
+                        configuration errors in pull mode.
+
     Returns:
         A mapping of delivery name to the Message-IDs of the digest parts
         sent. Digests that sent nothing are left out.
     """
+    own_failed_targets = failed_targets is None
+    if failed_targets is None:
+        failed_targets = {}
     schedules: dict[str, DigestSchedule] = ctx.obj.get('digest_schedules', {})
     bozo_set = ctx.obj.get('bozofilter', set())
     sent: dict[str, list[str]] = {}
@@ -1248,6 +1280,10 @@ def run_due_digests(
     waiting = False
     for dname in delivery_names:
         feed, target, labels, subfolder = ctx.obj['deliveries'][dname]
+        target_id = target.identifier
+        if target_id in failed_targets:
+            logger.warning("Skipping digest '%s' due to earlier target '%s' failure.", dname, target_id)
+            continue
         if status_callback:
             status_callback(f'Checking digest {format_key_for_display(dname)}...')
         schedule = schedules[dname]
@@ -1258,17 +1294,18 @@ def run_due_digests(
                 logger.error('Could not collect digest %s, will retry on the next run: %s', dname, e)
                 logger.debug('Traceback:', exc_info=True)
             continue
+        parts: list[EmailMessage] = []
         try:
-            parts = send_digest(dname, feed, target, labels, subfolder, schedule, bozo_set, force=force)
-        except AuthenticationError:
-            # The GUI shows an auth button for this, so let it through
-            raise
+            with record_target_failure(failed_targets, target_id, f"running digest '{dname}'"):
+                parts = send_digest(dname, feed, target, labels, subfolder, schedule, bozo_set, force=force)
         except Exception as e:
             logger.error('Could not send digest %s, will retry on the next run: %s', dname, e)
             logger.debug('Traceback:', exc_info=True)
             continue
         finally:
             used_targets[target.identifier] = target
+        if target_id in failed_targets:
+            continue
         for part in parts:
             logger.info('Sent digest %s: %s', dname, part['Subject'])
         if parts:
@@ -1279,6 +1316,8 @@ def run_due_digests(
             target.disconnect()
     if waiting:
         start_digest_worker(ctx)
+    if own_failed_targets:
+        raise_first_target_failure(failed_targets)
     return sent
 
 
@@ -1708,6 +1747,34 @@ def lock_all_feeds(ctx: click.Context) -> None:
         raise
 
 
+P = ParamSpec('P')
+R = TypeVar('R')
+
+
+def abort_on_target_error(func: Callable[P, R]) -> Callable[P, R]:
+    """Decorator converting target auth or configuration errors into ``click.Abort``.
+
+    Logs ``ConfigurationError`` and ``AuthenticationError`` once at command
+    level and exits cleanly with status 1 instead of printing a traceback.
+
+    Args:
+        func: Click command callback to wrap.
+
+    Returns:
+        Wrapped callback preserving the original function signature.
+    """
+
+    @wraps(func)
+    def wrapper(*args: P.args, **kwargs: P.kwargs) -> R:
+        try:
+            return func(*args, **kwargs)
+        except (ConfigurationError, AuthenticationError) as e:
+            logger.critical('Error: %s', e)
+            raise click.Abort() from e
+
+    return wrapper
+
+
 @contextmanager
 def abort_if_feed_locked() -> Generator[None, None, None]:
     """Turn a busy feed into a short error message instead of a traceback."""
@@ -1725,6 +1792,26 @@ def unlock_all_feeds(ctx: click.Context) -> None:
         feed.feed_unlock()
 
 
+def disconnect_all_targets(ctx: click.Context) -> None:
+    """Disconnect all cached target services in the context.
+
+    Iterates over a snapshot of instantiated targets and invokes any
+    ``disconnect()`` hook, logging failures at debug level so cleanup continues
+    across all remaining targets.
+
+    Args:
+        ctx: Click context holding cached target instances under ``targets``.
+    """
+    targets = ctx.obj.get('targets', {})
+    for target in list(targets.values()):
+        disconnect = getattr(target, 'disconnect', None)
+        if callable(disconnect):
+            try:
+                disconnect()
+            except Exception as e:
+                logger.debug('Failed to disconnect target %s: %s', target.identifier, e)
+
+
 def digest_history_needs(ctx: click.Context) -> dict[str, datetime]:
     """How far back each lore feed must keep its history for its digests.
 
@@ -1798,8 +1885,19 @@ def update_all_feeds(
     return updated_feeds, initialized_feeds
 
 
-def retry_all_failed_deliveries(ctx: click.Context) -> None:
-    """Retry all previously failed deliveries across all feeds."""
+def retry_all_failed_deliveries(
+    ctx: click.Context,
+    failed_targets: dict[str, Exception] | None = None,
+) -> None:
+    """Retry all previously failed deliveries across all feeds.
+
+    Args:
+        ctx: Click context containing mapped feeds and deliveries.
+        failed_targets: Optional per-target fatal error map updated when a
+                        target fails authentication or configuration.
+    """
+    if failed_targets is None:
+        failed_targets = {}
     bozo_set = ctx.obj.get('bozofilter', set())
 
     # 'deliveries' is a mapping: delivery_name -> tuple[feed, target, labels, subfolder]
@@ -1825,17 +1923,21 @@ def retry_all_failed_deliveries(ctx: click.Context) -> None:
         retry_list, label='Reattempting delivery', show_pos=True, file=progress_file(ctx.obj['hide_bar'])
     ) as bar:
         for delivery_name, target, feed, epoch, commit, labels, subfolder in bar:
-            deliver_commit(
-                delivery_name,
-                target,
-                feed,
-                epoch,
-                commit,
-                labels,
-                was_failing=True,
-                bozofilter=bozo_set,
-                subfolder=subfolder,
-            )
+            target_id = target.identifier
+            if target_id in failed_targets:
+                continue
+            with record_target_failure(failed_targets, target_id, 'retrying delivery'):
+                deliver_commit(
+                    delivery_name,
+                    target,
+                    feed,
+                    epoch,
+                    commit,
+                    labels,
+                    was_failing=True,
+                    bozofilter=bozo_set,
+                    subfolder=subfolder,
+                )
 
 
 @click.group()
@@ -2076,42 +2178,29 @@ def labels(ctx: click.Context, target: str, ids: bool = False) -> None:
         raise click.Abort() from e
 
 
-def perform_pull(
+def run_locked_pull(
     ctx: click.Context,
     no_update: bool,
     force: bool,
-    delivery_name: str | None,
     status_callback: Callable[[str], None] | None = None,
-) -> tuple[dict[str, int], set[str]]:
-    """Execute the pull logic and return changes.
+) -> tuple[dict[str, int], set[str], dict[str, Exception]]:
+    """Run feed updates, pending/new deliveries, and digests under feed locks.
+
+    Args:
+        ctx: Click context with mapped feeds, deliveries, and targets.
+        no_update: Skip updating feeds when True.
+        force: Run all non-digest deliveries even when feeds did not advance.
+        status_callback: Optional progress callback invoked by GUI syncs.
 
     Returns:
-        A tuple of (per-delivery counts dict, set of unique message-ids delivered).
-        Feeds that failed to update are left in ctx.obj['failed_feeds'].
+        Tuple of (per-delivery counts dict, delivered Message-IDs set, mapping of
+        target identifiers to fatal AuthenticationError or ConfigurationError).
     """
-    # Reset on every pull: the GUI calls us repeatedly with the same ctx
-    ctx.obj['failed_feeds'] = []
-    cfg = ctx.obj.get('config', {})
     bozo_set = ctx.obj.get('bozofilter', set())
+    failed_targets: dict[str, Exception] = {}
 
-    # Load deliveries to process
-    deliveries = cfg.get('deliveries', {})
-    if delivery_name:
-        if delivery_name not in deliveries:
-            logger.critical('Delivery "%s" not found in configuration.', delivery_name)
-            raise click.Abort()
-        deliveries = {delivery_name: deliveries[delivery_name]}
-
-    # Collect unique feeds from all deliveries
-    map_deliveries(ctx, deliveries)
-
-    # Map tracked threads as ephemeral deliveries (unless specific delivery requested)
-    if not delivery_name:
-        map_tracked_threads(ctx)
-
-    lock_all_feeds(ctx)
     # Retry all previously failed deliveries, if any
-    retry_all_failed_deliveries(ctx)
+    retry_all_failed_deliveries(ctx, failed_targets=failed_targets)
     if no_update:
         logger.debug('No-update flag set, skipping feed updates')
         updated_feeds: list[str] = []
@@ -2136,27 +2225,28 @@ def perform_pull(
                     logger.info('Initializing delivery state: %s', dname)
                     feed.save_delivery_info(dname)
 
+    # Digests are sent on their own schedule, not message by message. They
+    # are checked on every pull, because a digest can be due even when its
+    # feed has nothing new.
+    digest_names = list(ctx.obj.get('digest_schedules', {}))
     run_deliveries: list[str] = []
     if not force:
         logger.debug('Updated feeds: %s', ', '.join(updated_feeds))
-        for feed_key in updated_feeds:
-            run_deliveries.extend(feed_to_deliveries.get(feed_key, []))
+        updated_set = set(updated_feeds)
+        for dname, (feed, _, _, _) in ctx.obj['deliveries'].items():
+            if dname in digest_names:
+                continue
+            if feed.feed_key in updated_set or feed.has_pending_commits(dname):
+                run_deliveries.append(dname)
     else:
         # If force is specified, treat all feeds as updated
         logger.debug('Force flag set, treating all feeds as updated')
-        run_deliveries = list(ctx.obj['deliveries'].keys())
-
-    # Digests are sent on their own schedule, not message by message. They
-    # are checked on every pull, because a digest can be due even when its
-    # feed has nothing new.
-    digest_names = list(ctx.obj.get('digest_schedules', {}))
-    run_deliveries = [dname for dname in run_deliveries if dname not in digest_names]
+        run_deliveries = [dname for dname in ctx.obj['deliveries'] if dname not in digest_names]
 
     logger.debug('Deliveries to run: %s', ', '.join(run_deliveries))
 
     if not run_deliveries and not digest_names:
-        unlock_all_feeds(ctx)
-        return {}, set()
+        return {}, set(), failed_targets
 
     # Build a worklist of updates per target
     by_target: dict[str, list[str]] = {}
@@ -2171,6 +2261,11 @@ def perform_pull(
 
     # Process deliveries now
     for target_name, delivery_names in by_target.items():
+        if target_name in failed_targets:
+            logger.warning("Skipping target '%s' due to earlier failure.", target_name)
+            continue
+
+        target_service = ctx.obj['targets'].get(target_name)
         logger.debug('Processing deliveries for target: %s', target_name)
         run_list: list[tuple[str, Any, LeiFeed | LoreFeed, int, str, list[str], str | None]] = []
         for dname in delivery_names:
@@ -2184,6 +2279,18 @@ def perform_pull(
         if not run_list:
             logger.debug('No deliveries with new commits for target: %s', target_name)
             continue
+
+        if target_service is not None:
+            with record_target_failure(
+                failed_targets,
+                target_name,
+                'connecting',
+                catch=(AuthenticationError, ConfigurationError, RemoteError),
+            ):
+                target_service.connect()
+            if target_name in failed_targets:
+                continue
+
         logger.debug('Delivering %d messages to target: %s', len(run_list), target_name)
 
         with click.progressbar(
@@ -2203,17 +2310,22 @@ def perform_pull(
                 if consecutive_failures >= 5:
                     logger.error('Aborting deliveries to target "%s" due to repeated failures.', target_name)
                     break
-                msgid = deliver_commit(
-                    dname,
-                    target,
-                    feed,
-                    epoch,
-                    commit,
-                    labels,
-                    was_failing=False,
-                    bozofilter=bozo_set,
-                    subfolder=subfolder,
-                )
+                msgid: str | None = None
+                with record_target_failure(failed_targets, target_name, 'delivering'):
+                    msgid = deliver_commit(
+                        dname,
+                        target,
+                        feed,
+                        epoch,
+                        commit,
+                        labels,
+                        was_failing=False,
+                        bozofilter=bozo_set,
+                        subfolder=subfolder,
+                    )
+                if target_name in failed_targets:
+                    break
+
                 if msgid is None:
                     consecutive_failures += 1
                     continue
@@ -2228,31 +2340,69 @@ def perform_pull(
                 if msgid:
                     unique_msgids.add(msgid)
 
-        # Disconnect target if it supports it (e.g., IMAP)
-        target_service = ctx.obj['targets'].get(target_name)
-        if target_service is not None and hasattr(target_service, 'disconnect'):
-            target_service.disconnect()
-
     if digest_names:
-        try:
-            sent = run_due_digests(ctx, digest_names, status_callback=status_callback)
-        except AuthenticationError:
-            unlock_all_feeds(ctx)
-            raise
+        sent = run_due_digests(ctx, digest_names, status_callback=status_callback, failed_targets=failed_targets)
         for dname, digest_msgids in sent.items():
             changes[dname] = len(digest_msgids)
             unique_msgids.update(digest_msgids)
 
-    unlock_all_feeds(ctx)
+    return changes, unique_msgids, failed_targets
 
-    # Update tracking manifest activity for any tracked threads that had deliveries
-    update_tracked_thread_activity(ctx, changes)
 
-    # Close HTTP session and clear cached targets to avoid stale session references
-    close_requests_session()
-    ctx.obj['targets'] = {}
+def perform_pull(
+    ctx: click.Context,
+    no_update: bool,
+    force: bool,
+    delivery_name: str | None,
+    status_callback: Callable[[str], None] | None = None,
+) -> tuple[dict[str, int], set[str]]:
+    """Execute the pull logic and return changes.
 
-    return changes, unique_msgids
+    Returns:
+        A tuple of (per-delivery counts dict, set of unique message-ids delivered).
+        Feeds that failed to update are left in ctx.obj['failed_feeds'].
+
+    Raises:
+        AuthenticationError: If any target failed with an authentication error
+                             during deliveries or digests.
+        ConfigurationError: If any target failed with a configuration error.
+    """
+    # Reset on every pull: the GUI calls us repeatedly with the same ctx
+    ctx.obj['failed_feeds'] = []
+    cfg = ctx.obj.get('config', {})
+
+    # Load deliveries to process
+    deliveries = cfg.get('deliveries', {})
+    if delivery_name:
+        if delivery_name not in deliveries:
+            logger.critical('Delivery "%s" not found in configuration.', delivery_name)
+            raise click.Abort()
+        deliveries = {delivery_name: deliveries[delivery_name]}
+
+    # Collect unique feeds from all deliveries
+    map_deliveries(ctx, deliveries)
+
+    # Map tracked threads as ephemeral deliveries (unless specific delivery requested)
+    if not delivery_name:
+        map_tracked_threads(ctx)
+
+    lock_all_feeds(ctx)
+    try:
+        changes, unique_msgids, failed_targets = run_locked_pull(
+            ctx,
+            no_update=no_update,
+            force=force,
+            status_callback=status_callback,
+        )
+        # Update tracking manifest activity for any tracked threads that had deliveries
+        update_tracked_thread_activity(ctx, changes)
+        raise_first_target_failure(failed_targets)
+        return changes, unique_msgids
+    finally:
+        disconnect_all_targets(ctx)
+        unlock_all_feeds(ctx)
+        close_requests_session()
+        ctx.obj['targets'] = {}
 
 
 @main.command()
@@ -2266,6 +2416,7 @@ def perform_pull(
     help='exit with status 3 if any feed failed to update (all feeds and deliveries still run)',
 )
 @click.argument('delivery_name', type=str, required=False)
+@abort_on_target_error
 def pull(
     ctx: click.Context,
     max_mail: int,
@@ -2323,6 +2474,7 @@ def pull(
     help='show what the next digests would send to their summarizer, without calling it or sending anything',
 )
 @click.argument('delivery_names', type=str, nargs=-1)
+@abort_on_target_error
 def digest_cmd(
     ctx: click.Context,
     force: bool,
@@ -2365,6 +2517,7 @@ def digest_cmd(
         try:
             run_digest_worker(ctx, list(digests))
         finally:
+            disconnect_all_targets(ctx)
             ctx.obj['targets'] = {}
         return
 
@@ -2382,6 +2535,7 @@ def digest_cmd(
             if not sent:
                 logger.info('No digests were due.')
     finally:
+        disconnect_all_targets(ctx)
         unlock_all_feeds(ctx)
         close_requests_session()
         ctx.obj['targets'] = {}
@@ -2467,6 +2621,7 @@ def perform_yank(
 @click.option('--labels', '-l', multiple=True, help='Labels to apply (repeatable or comma-separated)')
 @click.option('--thread', '-T', is_flag=True, help='Fetch and upload the entire thread')
 @click.argument('msgid_or_url', type=str, nargs=1)
+@abort_on_target_error
 def yank(ctx: click.Context, target: str | None, labels: tuple[str, ...], thread: bool, msgid_or_url: str) -> None:
     """Yank a single message or entire thread to a target."""
     # Get the target service
@@ -2637,6 +2792,7 @@ def track(ctx: click.Context) -> None:
 @click.option('--target', '-t', default=None, help='Target for deliveries (default: first configured)')
 @click.option('--labels', '-l', multiple=True, help='Labels to apply (repeatable or comma-separated)')
 @click.pass_context
+@abort_on_target_error
 def track_add(ctx: click.Context, msgid_or_url: str, target: str | None, labels: tuple[str, ...]) -> None:
     """Start tracking a thread by message ID or lore URL."""
     config = ctx.obj.get('config', {})
@@ -2664,99 +2820,128 @@ def track_add(ctx: click.Context, msgid_or_url: str, target: str | None, labels:
         logger.info('Aborted.')
         return
 
-    # Create lei search directory
-    data_dir = ctx.obj.get('data_dir', get_xdg_data_dir())
-    import secrets
-
-    track_id = f'track-{secrets.token_hex(6)}'
-    lei_path = data_dir / 'lei' / track_id
+    # Resolve target and validate connectivity/labels before creating lei search or manifest state
+    try:
+        target_service = get_target(ctx, target)
 
-    logger.info('Creating lei search for thread: %s', msgid)
+        if labels:
+            labels_list = parse_labels(labels)
+        else:
+            labels_list = target_service.DEFAULT_LABELS
 
-    # Create the lei search
-    try:
-        retcode, output = create_lei_thread_search(msgid, lei_path)
-    except PublicInboxError as e:
-        logger.critical('Failed to create lei search: %s', str(e))
-        raise click.Abort() from e
+        try:
+            target_service.connect()
+            if labels_list and hasattr(target_service, 'translate_labels'):
+                target_service.translate_labels(labels_list)
+        except liblore.RemoteError as e:
+            logger.critical('Failed to connect to target "%s": %s', target, e)
+            raise click.Abort() from e
 
-    if retcode != 0:
-        logger.critical('Lei query failed: %s', output.decode())
-        raise click.Abort()
+        # Create lei search directory
+        data_dir = ctx.obj.get('data_dir', get_xdg_data_dir())
+        import secrets
 
-    # Populate the git repository with lei up
-    logger.info('Populating lei search repository...')
-    try:
-        retcode, output = update_lei_search(lei_path)
-    except PublicInboxError as e:
-        logger.critical('Failed to update lei search: %s', str(e))
-        raise click.Abort() from e
+        track_id = f'track-{secrets.token_hex(6)}'
+        lei_path = data_dir / 'lei' / track_id
 
-    if retcode != 0:
-        logger.critical('Lei update failed: %s', output.decode())
-        raise click.Abort()
+        logger.info('Creating lei search for thread: %s', msgid)
 
-    # Get the subject from the first message
-    subject = '(unknown subject)'
-    try:
-        node = get_lore_node(ctx)
-        raw_message = node.get_message_by_msgid(msgid)
-        msg = parse_message(raw_message)
-        subject = msg_get_subject(msg) or '(no subject)'
-    except liblore.RemoteError:
-        logger.warning('Could not fetch message to get subject')
+        # Create the lei search
+        try:
+            retcode, output = create_lei_thread_search(msgid, lei_path)
+        except PublicInboxError as e:
+            logger.critical('Failed to create lei search: %s', str(e))
+            raise click.Abort() from e
 
-    # Thread archives are named after a random track id, so the subject is
-    # the only thing that identifies them in a public-inbox listing.
-    write_archive_description(lei_path, subject)
+        if retcode != 0:
+            logger.critical('Lei query failed: %s', output.decode())
+            raise click.Abort()
 
-    # Get target instance for delivery and default labels
-    target_service = get_target(ctx, target)
+        # Populate the git repository with lei up
+        logger.info('Populating lei search repository...')
+        try:
+            retcode, output = update_lei_search(lei_path)
+        except PublicInboxError as e:
+            logger.critical('Failed to update lei search: %s', str(e))
+            raise click.Abort() from e
 
-    # Add to manifest with target-specific default labels if none specified
-    if labels:
-        labels_list = parse_labels(labels)
-    else:
-        labels_list = target_service.DEFAULT_LABELS
+        if retcode != 0:
+            logger.critical('Lei update failed: %s', output.decode())
+            raise click.Abort()
 
-    thread = manifest.add_thread(
-        track_id=track_id, msgid=msgid, subject=subject, target=target, labels=labels_list, lei_path=lei_path
-    )
+        # Get the subject from the first message
+        subject = '(unknown subject)'
+        try:
+            node = get_lore_node(ctx)
+            raw_message = node.get_message_by_msgid(msgid)
+            msg = parse_message(raw_message)
+            subject = msg_get_subject(msg) or '(no subject)'
+        except liblore.RemoteError:
+            logger.warning('Could not fetch message to get subject')
 
-    logger.info('Now tracking thread %s: %s', thread.track_id, subject)
-    logger.info('Target: %s, Labels: %s', target, ', '.join(labels_list))
+        # Thread archives are named after a random track id, so the subject is
+        # the only thing that identifies them in a public-inbox listing.
+        write_archive_description(lei_path, subject)
 
-    # Deliver initial messages to target
-    lei_url = f'lei:{lei_path}'
-    try:
-        lei_feed = LeiFeed(thread.track_id, lei_url)
-    except ConfigurationError as e:
-        logger.warning('Could not initialize lei feed for delivery: %s', str(e))
-        return
+        thread = manifest.add_thread(
+            track_id=track_id, msgid=msgid, subject=subject, target=target, labels=labels_list, lei_path=lei_path
+        )
 
-    # Get all commits in epoch 0 (lei thread searches won't exceed a single epoch)
-    commits = lei_feed.get_all_commits_in_epoch(0)
+        logger.info('Now tracking thread %s: %s', thread.track_id, subject)
+        logger.info('Target: %s, Labels: %s', target, ', '.join(labels_list))
 
-    if not commits:
-        logger.info('No messages found in thread yet.')
-        return
+        # Deliver initial messages to target
+        lei_url = f'lei:{lei_path}'
+        try:
+            lei_feed = LeiFeed(thread.track_id, lei_url)
+        except ConfigurationError as e:
+            logger.warning('Could not initialize lei feed for delivery: %s', str(e))
+            return
 
-    logger.info('Delivering %d messages to target...', len(commits))
+        # Get all commits in epoch 0 (lei thread searches won't exceed a single epoch)
+        commits = lei_feed.get_all_commits_in_epoch(0)
 
-    bozo_set = ctx.obj.get('bozofilter', set())
-    delivered = 0
-    for commit in commits:
-        result = deliver_commit(
-            thread.track_id, target_service, lei_feed, 0, commit, labels_list, was_failing=False, bozofilter=bozo_set
-        )
-        if result and result not in (SKIPPED_BOZOFILTER, SKIPPED_NOOP_COMMIT):
-            delivered += 1
+        if not commits:
+            logger.info('No messages found in thread yet.')
+            return
 
-    # Initialize feed state so subsequent pulls don't re-initialize
-    lei_feed.init_feed()
+        logger.info('Delivering %d messages to target...', len(commits))
 
-    manifest.update_activity(thread.track_id, delivered)
-    logger.info('Delivered %d messages.', delivered)
+        bozo_set = ctx.obj.get('bozofilter', set())
+        delivered = 0
+        for idx, commit in enumerate(commits):
+            try:
+                result = deliver_commit(
+                    thread.track_id,
+                    target_service,
+                    lei_feed,
+                    0,
+                    commit,
+                    labels_list,
+                    was_failing=False,
+                    bozofilter=bozo_set,
+                )
+            except (AuthenticationError, ConfigurationError):
+                # Keep unattempted commits recoverable on subsequent pulls before aborting
+                for failed_commit in commits[idx:]:
+                    lei_feed.mark_failed_delivery(thread.track_id, 0, failed_commit)
+                lei_feed.save_delivery_info(thread.track_id, 0, latest_commit=commits[-1])
+                lei_feed.init_feed()
+                if delivered:
+                    manifest.update_activity(thread.track_id, delivered)
+                raise
+            if result and result not in (SKIPPED_BOZOFILTER, SKIPPED_NOOP_COMMIT):
+                delivered += 1
+
+        # Initialize feed state so subsequent pulls don't re-initialize
+        lei_feed.init_feed()
+
+        manifest.update_activity(thread.track_id, delivered)
+        logger.info('Delivered %d messages.', delivered)
+    finally:
+        disconnect_all_targets(ctx)
+        close_requests_session()
+        ctx.obj['targets'] = {}
 
 
 @track.command('list')
diff --git a/src/korgalore/gmail_target.py b/src/korgalore/gmail_target.py
index f294f43..5a08f40 100644
--- a/src/korgalore/gmail_target.py
+++ b/src/korgalore/gmail_target.py
@@ -70,6 +70,11 @@ class GmailTarget:
         # asking for one would only send the user into a flow that cannot help.
         return isinstance(self.creds, OAuthFileCredentials) and self.creds.needs_auth
 
+    @property
+    def can_reauthenticate(self) -> bool:
+        """Return True if target credentials support interactive reauthentication."""
+        return isinstance(self.creds, OAuthFileCredentials)
+
     def connect(self) -> None:
         """Establish connection to the Gmail API service.
 
diff --git a/src/korgalore/google_creds.py b/src/korgalore/google_creds.py
index bf32deb..eb07c1d 100644
--- a/src/korgalore/google_creds.py
+++ b/src/korgalore/google_creds.py
@@ -39,19 +39,22 @@ class OAuthFileCredentials(BaseCredentials):
     ) -> None:
         """Initialize file-backed OAuth credentials for a Google target.
 
+        Stores configuration and paths only; token loading and network
+        refresh are deferred until ``refresh()`` is called during
+        ``connect()`` so idle pulls perform no credential I/O.
+
         Args:
             identifier: Unique identifier for this target.
             credentials_file: Path to the Google OAuth credentials JSON file.
             token_file: Path to store/load the OAuth token.
             scopes: OAuth scopes to request when running interactive auth.
             interactive: If True, run OAuth flow interactively when needed.
-                         If False, record ``needs_auth`` instead (for GUI mode).
+                         If False, raise ``AuthenticationError`` on
+                         ``refresh()`` instead (for GUI/unattended mode).
             target_type: Target type string reported in AuthenticationError.
 
         Raises:
-            ConfigurationError: If credentials file path is empty or missing.
-            AuthenticationError: If token is expired/revoked and re-auth is needed,
-                                 or if an interactive OAuth flow fails.
+            ConfigurationError: If credentials file path is empty.
         """
         self._creds: OAuthCredentials | None = None
         super().__init__()  # type: ignore[no-untyped-call]
@@ -67,59 +70,27 @@ class OAuthFileCredentials(BaseCredentials):
         self._credentials_file = Path(os.path.expandvars(credentials_file)).expanduser()
         self._token_file = Path(os.path.expandvars(os.fspath(token_file))).expanduser()
 
-        self._load_credentials()
-
-    def _load_credentials(self) -> None:
-        """Load or refresh OAuth credentials for API access.
+    def _load_token_file(self) -> bool:
+        """Load stored OAuth credentials from disk if not already loaded.
 
-        Attempts to load existing credentials from ``self._token_file``. If
-        not present or expired, refreshes with the stored refresh token or
-        initiates the OAuth flow using ``self._credentials_file``.
-
-        Raises:
-            ConfigurationError: If credentials file is not found.
-            AuthenticationError: If token is expired/revoked and re-auth is needed.
+        Returns:
+            True if credentials were loaded from disk during this call.
         """
+        if self._creds is not None or not self._token_file.exists():
+            return False
         # The file token.json stores the user's access and refresh tokens
-        if self._token_file.exists():
-            try:
-                self._creds = Credentials.from_authorized_user_file(str(self._token_file))  # type: ignore[no-untyped-call]
-            except Exception as e:
-                logger.warning('Failed to load OAuth token for %s from %s: %s', self.identifier, self._token_file, e)
-                self._creds = None
-
-        # If there are no (valid) credentials available, let the user log in
-        if not self._creds or not self._creds.valid:
-            if self._creds and self._creds.expired and self._creds.refresh_token:
-                try:
-                    self._creds.refresh(Request())  # type: ignore[no-untyped-call]
-                    self._save_token()
-                except RefreshError as e:
-                    logger.warning('OAuth token for target %s has expired or been revoked.', self.identifier)
-                    self._quarantine_token()
-                    self.needs_auth = True
-                    if not self._interactive:
-                        # In non-interactive mode, just return - caller will check needs_auth
-                        return
-                    raise AuthenticationError(
-                        f"OAuth token for '{self.identifier}' is invalid. Please re-authenticate.",
-                        target_id=self.identifier,
-                        target_type=self._target_type,
-                    ) from e
-            elif not self._credentials_file.exists():
-                raise ConfigurationError(
-                    f"Credentials file not found for target '{self.identifier}': {self._credentials_file}"
-                )
-            elif not self._interactive:
-                # In non-interactive mode (GUI), don't run OAuth flow
-                # Just mark as needing auth and return - caller will check needs_auth
-                self.needs_auth = True
-                return
-            else:
-                self.reauthenticate()
-                return
-
-        self.needs_auth = False
+        try:
+            self._creds = Credentials.from_authorized_user_file(str(self._token_file))  # type: ignore[no-untyped-call]
+            return True
+        except Exception as e:
+            logger.warning(
+                "Failed to load token file '%s' for target '%s': %s",
+                self._token_file,
+                self.identifier,
+                e,
+            )
+            self._creds = None
+            return False
 
     @property
     def token(self) -> str | None:
@@ -163,41 +134,60 @@ class OAuthFileCredentials(BaseCredentials):
             self._token_file.rename(invalid_token_file)
 
     def refresh(self, request: Any = None) -> None:
-        """Refresh the access token using the stored refresh token.
+        """Load stored credentials or refresh the access token.
+
+        On first call with an unloaded but still valid stored token, avoids
+        an unnecessary network refresh. Subsequent calls (such as when
+        ``google-auth`` retries after a mid-session HTTP 401) always refresh.
 
         Args:
             request: Optional Google auth transport request object.
 
         Raises:
-            ConfigurationError: If credentials file is missing during
-                                interactive re-authentication.
-            AuthenticationError: If refresh fails or no token is loaded in
-                                 non-interactive mode.
+            ConfigurationError: If client secrets file is missing when
+                                authentication is needed.
+            AuthenticationError: If refresh fails or authentication is needed
+                                 in non-interactive mode.
         """
-        if self._creds is None:
-            if self._interactive:
-                self.reauthenticate()
+        just_loaded = self._load_token_file()
+        if just_loaded and self._creds and self._creds.valid:
+            self.needs_auth = False
+            return
+
+        req = request or Request()
+        # If there are no (valid) credentials available, refresh or let the user log in
+        if self._creds and self._creds.refresh_token:
+            try:
+                self._creds.refresh(req)  # type: ignore[no-untyped-call]
+                self._save_token()
+                self.needs_auth = False
                 return
+            except RefreshError as e:
+                logger.warning('OAuth token for target %s has expired or been revoked.', self.identifier)
+                self._quarantine_token()
+                self._creds = None
+                if not self._interactive:
+                    self.needs_auth = True
+                    # In non-interactive mode (GUI), fail fast so the UI can prompt re-auth
+                    raise AuthenticationError(
+                        f"OAuth token for '{self.identifier}' is invalid. Please re-authenticate.",
+                        target_id=self.identifier,
+                        target_type=self._target_type,
+                    ) from e
+
+        if not self._credentials_file.exists():
+            raise ConfigurationError(
+                f"Credentials file not found for target '{self.identifier}': {self._credentials_file}"
+            )
+        if not self._interactive:
             self.needs_auth = True
+            # Never block unattended timers/GUI threads on a local browser server
             raise AuthenticationError(
                 f"Target '{self.identifier}' requires authentication.",
                 target_id=self.identifier,
                 target_type=self._target_type,
             )
-        req = request or Request()
-        try:
-            self._creds.refresh(req)  # type: ignore[no-untyped-call]
-        except RefreshError as e:
-            logger.warning('OAuth token for target %s has expired or been revoked.', self.identifier)
-            self._quarantine_token()
-            self.needs_auth = True
-            raise AuthenticationError(
-                f"Failed to refresh credentials for target '{self.identifier}': {e}",
-                target_id=self.identifier,
-                target_type=self._target_type,
-            ) from e
-        self._save_token()
-        self.needs_auth = False
+        self.reauthenticate()
 
     def reauthenticate(self) -> None:
         """Perform OAuth re-authentication flow.
diff --git a/src/korgalore/gui.py b/src/korgalore/gui.py
index 8744932..f6a4300 100644
--- a/src/korgalore/gui.py
+++ b/src/korgalore/gui.py
@@ -18,6 +18,7 @@ import liblore
 from korgalore import AuthenticationError, __version__
 from korgalore.bozofilter import ensure_bozofilter_exists, load_bozofilter
 from korgalore.cli import (
+    get_target,
     get_xdg_config_dir,
     load_config,
     perform_pull,
@@ -25,17 +26,27 @@ from korgalore.cli import (
     refresh_subfolder_templates,
     validate_config_file,
 )
-from korgalore.gmail_target import GmailTarget
 
 # Optional GTK/AppIndicator3 support, resolved at import time by gtk_compat,
 # which also handles the AyatanaAppIndicator3 naming used on some systems.
 # All four namespaces are None unless HAS_GTK is True.
 from korgalore.gtk_compat import HAS_GTK, AppIndicator3, Gio, GLib, Gtk
-from korgalore.imap_target import ImapTarget
 
 logger = logging.getLogger('korgalore.gui')
 
 
+def target_can_reauthenticate(target: Any) -> bool:
+    """Return True if target supports interactive browser re-authentication.
+
+    Args:
+        target: Target service instance or None.
+
+    Returns:
+        True when the target advertises interactive re-authentication support.
+    """
+    return bool(getattr(target, 'can_reauthenticate', False))
+
+
 class KorgaloreApp:
     """Korgalore Taskbar Application."""
 
@@ -547,9 +558,19 @@ class KorgaloreApp:
 
         except AuthenticationError as e:
             logger.error('Authentication required for %s: %s', e.target_id, str(e))
-            self.auth_needed_target = e.target_id
-            self.update_status(f'Auth required: {e.target_id}', 'dialog-password-symbolic')
-            GLib.idle_add(self._show_auth_button)
+            target = self.ctx.obj.get('targets', {}).get(e.target_id)
+            if target is None and e.target_id:
+                try:
+                    target = get_target(self.ctx, e.target_id)
+                except Exception:
+                    target = None
+            if target_can_reauthenticate(target):
+                self.auth_needed_target = e.target_id
+                self.update_status(f'Auth required: {e.target_id}', 'dialog-password-symbolic')
+                GLib.idle_add(self._show_auth_button)
+            else:
+                self.auth_needed_target = None
+                self.update_status(f'Auth failed: {e.target_id}', 'dialog-error-symbolic')
         except liblore.OperationCancelledError:
             # Raised when the nodes are cancelled mid-sync, either by quit()
             # shutting them down or by the network dropping. Neither is an
@@ -601,21 +622,19 @@ class KorgaloreApp:
         GLib.idle_add(lambda: self.item_auth.set_sensitive(False))
 
         try:
-            # Find the target in our context
+            # Find the target in our context, or instantiate it
             targets = self.ctx.obj.get('targets', {})
             target = targets.get(target_id)
-
             if target is None:
-                logger.error('Target %s not found in context', target_id)
-                self.update_status('Error: Target not found', 'dialog-error-symbolic')
-                return
-
-            # Check if target supports re-authentication
-            if isinstance(target, GmailTarget):
-                # Run the Gmail re-authentication flow (this opens a browser)
-                target.reauthenticate()
-            elif isinstance(target, ImapTarget) and target.auth_type == 'oauth2':
-                # Run the IMAP OAuth2 re-authentication flow (this opens a browser)
+                try:
+                    target = get_target(self.ctx, target_id)
+                except Exception as e:
+                    logger.error('Failed to get target %s: %s', target_id, e)
+                    self.update_status('Error: Target not found', 'dialog-error-symbolic')
+                    return
+
+            # Run the Gmail/IMAP OAuth2 re-authentication flow (this opens a browser)
+            if target_can_reauthenticate(target):
                 target.reauthenticate()
             else:
                 logger.error('Target %s does not support re-authentication', target_id)
diff --git a/src/korgalore/imap_target.py b/src/korgalore/imap_target.py
index a7baf7a..73bc280 100644
--- a/src/korgalore/imap_target.py
+++ b/src/korgalore/imap_target.py
@@ -125,6 +125,11 @@ class ImapTarget:
             return self._oauth2_authenticator.needs_auth
         return False
 
+    @property
+    def can_reauthenticate(self) -> bool:
+        """Return True if target uses interactive OAuth2 authentication."""
+        return self.auth_type == 'oauth2'
+
     def reauthenticate(self) -> None:
         """Perform OAuth2 re-authentication flow.
 
diff --git a/src/korgalore/jmap_target.py b/src/korgalore/jmap_target.py
index 6811766..35dc59e 100644
--- a/src/korgalore/jmap_target.py
+++ b/src/korgalore/jmap_target.py
@@ -404,3 +404,16 @@ class JmapTarget:
         """
         mailboxes = self.list_mailboxes()
         return [{'name': mb['name'], 'id': mb['id']} for mb in mailboxes]
+
+    def translate_labels(self, labels: list[str]) -> list[str]:
+        """Translate folder/label names to JMAP mailbox IDs.
+
+        Delegates to ``translate_folders`` for uniform target interface compatibility.
+
+        Args:
+            labels: List of mailbox/folder names to translate.
+
+        Returns:
+            List of corresponding JMAP mailbox IDs.
+        """
+        return self.translate_folders(labels)
diff --git a/src/korgalore/pi_feed.py b/src/korgalore/pi_feed.py
index b605a28..4e6c739 100644
--- a/src/korgalore/pi_feed.py
+++ b/src/korgalore/pi_feed.py
@@ -812,6 +812,48 @@ class PIFeed:
         info = self._read_delivery_info(delivery_name)
         return bool(info and info.get('epochs'))
 
+    def has_pending_commits(self, delivery_name: str) -> bool:
+        """Return whether recorded feed state is ahead of a delivery pointer.
+
+        Compares cached epoch and latest-commit metadata in ``korgalore.feed``
+        against the delivery's state file without spawning ``git`` on idle
+        pulls. When an earlier pull updated the feed repository and recorded
+        the new tip but aborted or skipped a target due to a transient error,
+        subsequent pulls with no new upstream commits still see pending work
+        and resume delivery automatically.
+
+        Args:
+            delivery_name: Delivery identifier whose state file is inspected.
+
+        Returns:
+            True if the feed has recorded epochs or commits beyond the
+            delivery's last recorded position, False otherwise.
+        """
+        info = self._read_delivery_info(delivery_name)
+        if not info:
+            return False
+        deliv_epochs = info.get('epochs')
+        if not isinstance(deliv_epochs, dict) or not deliv_epochs:
+            return False
+
+        feed_state_file = self._get_state_file_path(delivery_name=None, suffix='feed')
+        if not feed_state_file.exists():
+            return False
+        with feed_state_file.open() as gf:
+            feed_state = json.load(gf)
+        feed_epochs = feed_state.get('epochs') if isinstance(feed_state, dict) else None
+        if not isinstance(feed_epochs, dict) or not feed_epochs:
+            return False
+
+        highest_feed_epoch = max(int(e) for e in feed_epochs)
+        highest_deliv_epoch = max(int(e) for e in deliv_epochs)
+        if highest_feed_epoch != highest_deliv_epoch:
+            return highest_feed_epoch > highest_deliv_epoch
+
+        feed_latest = feed_epochs[str(highest_feed_epoch)].get('latest_commit')
+        deliv_last = deliv_epochs[str(highest_deliv_epoch)].get('last')
+        return bool(feed_latest and feed_latest != deliv_last)
+
     def load_digest_sent(self, delivery_name: str) -> datetime | None:
         """Return when the last digest of a delivery was sent, or None if never."""
         info = self._read_delivery_info(delivery_name)
diff --git a/tests/test_cli_misc.py b/tests/test_cli_misc.py
index 9c7ed0e..427e8c6 100644
--- a/tests/test_cli_misc.py
+++ b/tests/test_cli_misc.py
@@ -10,13 +10,16 @@ noise into somebody's debug log.
 """
 
 import io
-from unittest.mock import patch
+from pathlib import Path
+from unittest.mock import MagicMock, patch
 
 import click
 import pytest
+from click.testing import CliRunner
 
 from korgalore import format_key_for_display
-from korgalore.cli import get_target, progress_file
+from korgalore.cli import get_target, progress_file, pull
+from korgalore.gmail_target import GmailTarget, make_gmail_credentials
 from tests.digest_helpers import make_ctx
 
 
@@ -79,6 +82,47 @@ def test_hidden_bar_writes_nothing_to_stdout(capsys: pytest.CaptureFixture[str])
     assert 'Hiding' in stream.getvalue()
 
 
+def test_pull_token_command_nonexistent_executable_aborts() -> None:
+    runner = CliRunner()
+    mock_feed = MagicMock()
+    mock_feed.feed_key = 'test-feed'
+    mock_feed.get_latest_commits_for_delivery.return_value = [(0, 'deadbeef')]
+    mock_feed.is_noop_commit.return_value = False
+    mock_feed.get_message_at_commit.return_value = b'From: test@example.com\n\nBody\n'
+
+    creds = make_gmail_credentials(
+        'test-target',
+        {'token_command': '/nonexistent/korgalore-auth-token'},
+        Path('/nonexistent/korgalore'),
+    )
+    target = GmailTarget('test-target', creds)
+
+    ctx_obj = {
+        'config': {
+            'targets': {'test-target': {'type': 'gmail', 'token_command': '/nonexistent/korgalore-auth-token'}},
+            'deliveries': {'test-deliv': {'target': 'test-target', 'feeds': ['test-feed']}},
+        },
+        'feeds': {'test-feed': mock_feed},
+        'deliveries': {'test-deliv': (mock_feed, target, ['INBOX'], None)},
+        'targets': {'test-target': target},
+        'bozofilter': set(),
+        'hide_bar': True,
+    }
+
+    with (
+        patch('korgalore.cli.map_deliveries'),
+        patch('korgalore.cli.map_tracked_threads'),
+        patch('korgalore.cli.retry_all_failed_deliveries'),
+    ):
+        res = runner.invoke(pull, ['--no-update', '--force'], obj=ctx_obj)
+        assert res.exit_code == 1
+        assert res.exception is not None
+        assert isinstance(res.exception, SystemExit)
+        mock_feed.feed_lock.assert_called_once()
+        mock_feed.feed_unlock.assert_called_once()
+        mock_feed.mark_failed_delivery.assert_not_called()
+
+
 def test_get_target_interactive_when_tty_and_not_gui() -> None:
     ctx = make_ctx(
         {
diff --git a/tests/test_digest_cli.py b/tests/test_digest_cli.py
index c7d94f1..21942b7 100644
--- a/tests/test_digest_cli.py
+++ b/tests/test_digest_cli.py
@@ -67,6 +67,61 @@ class TestRunDueDigests:
         with patch('korgalore.cli.send_digest', side_effect=error), pytest.raises(AuthenticationError):
             run_due_digests(make_ctx(obj), ['gmail'])
 
+    @pytest.mark.parametrize(
+        'error',
+        [
+            ConfigurationError('missing label'),
+            AuthenticationError('expired', target_id='t1'),
+        ],
+        ids=['config-error', 'auth-error'],
+    )
+    def test_config_error_goes_to_caller_without_failed_targets(self, error: Exception) -> None:
+        """Standalone callers isolate target errors across digests and raise at the end."""
+        t1 = _target('t1')
+        t2 = _target('t2')
+        obj = self._obj({'bad': t1, 'bad2': t1, 'good': t2})
+        good_digest = {'Subject': 'ok digest', 'Message-ID': '<ok@x>'}
+
+        def fake_send(dname: str, *args: Any, **kwargs: Any) -> Any:
+            if dname == 'bad':
+                raise error
+            return [good_digest]
+
+        with (
+            patch('korgalore.cli.send_digest', side_effect=fake_send) as mock_send,
+            pytest.raises(type(error)) as exc_info,
+        ):
+            run_due_digests(make_ctx(obj), ['bad', 'bad2', 'good'])
+
+        assert exc_info.value is error
+        assert [call.args[0] for call in mock_send.call_args_list] == ['bad', 'good']
+        t1.disconnect.assert_called_once()
+        t2.disconnect.assert_called_once()
+
+    @pytest.mark.parametrize(
+        'error',
+        [
+            AuthenticationError('expired', target_id='t1'),
+            ConfigurationError('bad label'),
+        ],
+        ids=['auth-error', 'config-error'],
+    )
+    def test_errors_isolated_when_failed_targets_passed(self, error: Exception) -> None:
+        """With failed_targets, failing digests record target error and other targets still send."""
+        obj = self._obj({'bad': _target('t1'), 'good': _target('t2')})
+        failed_targets: dict[str, Exception] = {}
+
+        def fake_send(dname: str, *args: Any, **kwargs: Any) -> Any:
+            if dname == 'bad':
+                raise error
+            return [{'Subject': 'ok digest', 'Message-ID': '<ok@x>'}]
+
+        with patch('korgalore.cli.send_digest', side_effect=fake_send):
+            sent = run_due_digests(make_ctx(obj), ['bad', 'good'], force=True, failed_targets=failed_targets)
+
+        assert failed_targets == {'t1': error}
+        assert sent == {'good': ['<ok@x>']}
+
 
 LOCAL = {'type': 'openai', 'url': 'http://localhost:11434/v1', 'model': 'qwen3:32b'}
 REMOTE = {'type': 'openai', 'url': 'https://llm.example.org/v1', 'model': 'big'}
@@ -173,6 +228,7 @@ def _pull_obj() -> dict[str, Any]:
     feed.STATUS_UPDATED = PIFeed.STATUS_UPDATED
     feed.STATUS_INITIALIZED = PIFeed.STATUS_INITIALIZED
     feed.STATUS_NOCHANGE = PIFeed.STATUS_NOCHANGE
+    feed.has_pending_commits.return_value = False
     feed.get_latest_commits_for_delivery.return_value = [(0, 'abc')]
     target = _target('local')
     return {
@@ -305,6 +361,12 @@ class TestDigestCommand:
         assert result.exit_code != 0
         env['unlock'].assert_called_once()
 
+    def test_config_error_exits_1(self, env: dict[str, MagicMock]) -> None:
+        env['due'].side_effect = ConfigurationError('missing label')
+        result = invoke_digest(cli_obj())
+        assert result.exit_code == 1
+        env['unlock'].assert_called_once()
+
     def test_no_digests_configured(self, env: dict[str, MagicMock]) -> None:
         obj = cli_obj()
         del obj['config']['deliveries'][DNAME]
diff --git a/tests/test_gmail_target.py b/tests/test_gmail_target.py
index 42b161f..35c37c2 100644
--- a/tests/test_gmail_target.py
+++ b/tests/test_gmail_target.py
@@ -106,6 +106,17 @@ class TestGmailTargetInit:
         with pytest.raises(AuthenticationError, match='does not support interactive reauthentication'):
             target.reauthenticate()
 
+    def test_can_reauthenticate(self, tmp_path: Path) -> None:
+        """can_reauthenticate is True for file credentials and False for token_command."""
+        creds_file = tmp_path / 'creds.json'
+        creds_file.write_text('{}')
+        file_creds = OAuthFileCredentials('file', str(creds_file), tmp_path / 'token.json', SCOPES)
+        cmd_creds = CommandCredentials('cmd', ['echo', 'tok'])
+
+        assert GmailTarget('file', file_creds).can_reauthenticate is True
+        assert GmailTarget('cmd', cmd_creds).can_reauthenticate is False
+        assert GmailTarget('base', MagicMock(spec=BaseCredentials)).can_reauthenticate is False
+
 
 class TestGmailTargetConnect:
     """Tests for GmailTarget connect method."""
@@ -434,7 +445,11 @@ class TestMakeGmailCredentials:
         mock_credentials.from_authorized_user_file.return_value = MagicMock(valid=True)
 
         creds = make_gmail_credentials('personal', {'credentials': str(tmp_path / 'creds.json')}, tmp_path)
+        assert isinstance(creds, OAuthFileCredentials)
+        valid_before = creds.valid
+        assert not valid_before
+        creds.refresh(None)
+        assert creds.valid
 
         mock_credentials.from_authorized_user_file.assert_called_once_with(str(default_token))
-        assert isinstance(creds, OAuthFileCredentials)
         assert creds._scopes == SCOPES
diff --git a/tests/test_google_creds.py b/tests/test_google_creds.py
index b1027b7..7907feb 100644
--- a/tests/test_google_creds.py
+++ b/tests/test_google_creds.py
@@ -26,7 +26,7 @@ class TestOAuthFileCredentials:
 
     @patch('korgalore.google_creds.Credentials')
     def test_loads_existing_valid_token(self, mock_credentials: MagicMock, tmp_path: Path) -> None:
-        """Loads credentials from the stored token when already valid."""
+        """Token loading waits for refresh(); valid token skips network refresh."""
         token = tmp_path / 'token.json'
         token.write_text('{}')
         mock_creds = MagicMock()
@@ -36,10 +36,15 @@ class TestOAuthFileCredentials:
 
         provider = OAuthFileCredentials('test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES)
 
+        valid_before = provider.valid
+        assert not valid_before
+        mock_credentials.from_authorized_user_file.assert_not_called()
+
+        provider.refresh()
         assert provider.valid
         assert provider.token == 'access-tok'
-        assert not provider.needs_auth
         mock_credentials.from_authorized_user_file.assert_called_once_with(str(token))
+        mock_creds.refresh.assert_not_called()
 
     @patch('korgalore.google_creds.Credentials')
     @patch('korgalore.google_creds.Request')
@@ -56,7 +61,8 @@ class TestOAuthFileCredentials:
         mock_creds.to_json.return_value = '{"token": "refreshed"}'
         mock_credentials.from_authorized_user_file.return_value = mock_creds
 
-        OAuthFileCredentials('test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES)
+        provider = OAuthFileCredentials('test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES)
+        provider.refresh()
 
         mock_creds.refresh.assert_called_once()
         assert token.read_text() == '{"token": "refreshed"}'
@@ -84,7 +90,7 @@ class TestOAuthFileCredentials:
         mock_credentials.from_authorized_user_file.return_value = mock_creds
 
         with pytest.raises(UnicodeEncodeError):
-            OAuthFileCredentials('test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES)
+            OAuthFileCredentials('test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES).refresh()
 
         assert token.read_text() == '{"token": "stale"}'
         assert [p.name for p in tmp_path.iterdir()] == ['token.json']
@@ -99,18 +105,40 @@ class TestOAuthFileCredentials:
 
         old_umask = os.umask(0)
         try:
-            OAuthFileCredentials('test', str(creds), token, scopes=TEST_SCOPES)
+            OAuthFileCredentials('test', str(creds), token, scopes=TEST_SCOPES).refresh()
         finally:
             os.umask(old_umask)
 
         assert (token.stat().st_mode & 0o777) == 0o600
 
+    @patch('korgalore.google_creds.Credentials')
+    @patch('korgalore.google_creds.Request')
+    def test_second_refresh_on_loaded_valid_creds_forces_token_refresh(
+        self, mock_request: MagicMock, mock_credentials: MagicMock, tmp_path: Path
+    ) -> None:
+        """A second refresh() after mid-session 401 refreshes even if locally valid."""
+        token = tmp_path / 'token.json'
+        token.write_text('{"token": "initial"}')
+        mock_creds = MagicMock()
+        mock_creds.valid = True
+        mock_creds.refresh_token = 'refresh_token_value'
+        mock_creds.to_json.return_value = '{"token": "forced-refresh"}'
+        mock_credentials.from_authorized_user_file.return_value = mock_creds
+
+        provider = OAuthFileCredentials('test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES)
+        provider.refresh()
+        mock_creds.refresh.assert_not_called()
+
+        provider.refresh()
+        mock_creds.refresh.assert_called_once()
+        assert token.read_text() == '{"token": "forced-refresh"}'
+
     @patch('korgalore.google_creds.Credentials')
     @patch('korgalore.google_creds.Request')
     def test_revoked_token_is_set_aside(
         self, mock_request: MagicMock, mock_credentials: MagicMock, tmp_path: Path
     ) -> None:
-        """A token that fails to refresh is renamed aside and needs_auth is flagged."""
+        """A revoked token is moved aside and raises AuthenticationError when non-interactive."""
         token = tmp_path / 'token.json'
         token.write_text('{"token": "revoked"}')
         invalid = tmp_path / 'token.json.invalid'
@@ -125,35 +153,47 @@ class TestOAuthFileCredentials:
         provider = OAuthFileCredentials(
             'test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES, interactive=False
         )
+        with pytest.raises(AuthenticationError, match='invalid'):
+            provider.refresh()
 
-        assert provider.needs_auth
         assert not token.exists()
         assert invalid.read_text() == '{"token": "revoked"}'
 
+    @patch('korgalore.google_creds.InstalledAppFlow')
     @patch('korgalore.google_creds.Credentials')
     @patch('korgalore.google_creds.Request')
-    def test_revoked_token_interactive_raises_authentication_error(
-        self, mock_request: MagicMock, mock_credentials: MagicMock, tmp_path: Path
+    def test_revoked_token_interactive_reauthenticates(
+        self, mock_request: MagicMock, mock_credentials: MagicMock, mock_flow_class: MagicMock, tmp_path: Path
     ) -> None:
-        """Interactive load raises AuthenticationError when token refresh is revoked."""
+        """Interactive refresh falls back to OAuth reauthentication when refresh is revoked."""
+        creds = tmp_path / 'creds.json'
+        creds.write_text('{}')
         token = tmp_path / 'token.json'
         token.write_text('{"token": "revoked"}')
-        mock_creds = MagicMock()
-        mock_creds.valid = False
-        mock_creds.expired = True
-        mock_creds.refresh_token = 'refresh_token_value'
-        mock_creds.refresh.side_effect = RefreshError
-        mock_credentials.from_authorized_user_file.return_value = mock_creds
+        old_creds = MagicMock()
+        old_creds.valid = False
+        old_creds.refresh_token = 'refresh_token_value'
+        old_creds.refresh.side_effect = RefreshError
+        mock_credentials.from_authorized_user_file.return_value = old_creds
+
+        fresh_creds = MagicMock()
+        fresh_creds.valid = True
+        fresh_creds.to_json.return_value = '{"token": "fresh"}'
+        mock_flow = MagicMock()
+        mock_flow.run_local_server.return_value = fresh_creds
+        mock_flow_class.from_client_secrets_file.return_value = mock_flow
 
-        with pytest.raises(AuthenticationError, match='invalid'):
-            OAuthFileCredentials('test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES, interactive=True)
+        provider = OAuthFileCredentials('test', str(creds), token, scopes=TEST_SCOPES, interactive=True)
+        provider.refresh()
 
-        assert not token.exists()
+        mock_flow.run_local_server.assert_called_once_with(port=0)
+        assert provider.valid
+        assert token.read_text() == '{"token": "fresh"}'
         assert token.with_name('token.json.invalid').exists()
 
     @patch('korgalore.google_creds.InstalledAppFlow')
     def test_runs_oauth_flow_and_saves_token_when_no_token(self, mock_flow_class: MagicMock, tmp_path: Path) -> None:
-        """Runs the OAuth flow interactively, saves the returned credentials, and marks auth done."""
+        """Runs the OAuth flow interactively and saves the returned credentials."""
         creds = tmp_path / 'creds.json'
         creds.write_text('{}')
         token = tmp_path / 'token.json'
@@ -165,18 +205,21 @@ class TestOAuthFileCredentials:
         mock_flow_class.from_client_secrets_file.return_value = mock_flow
 
         provider = OAuthFileCredentials('test', str(creds), token, scopes=TEST_SCOPES)
+        provider.refresh()
 
         mock_flow_class.from_client_secrets_file.assert_called_once_with(str(creds), TEST_SCOPES)
         mock_flow.run_local_server.assert_called_once_with(port=0)
         assert provider.valid
-        assert not provider.needs_auth
         assert token.read_text() == '{"token": "fresh"}'
         assert (token.stat().st_mode & 0o777) == 0o600
 
     def test_missing_credentials_file_raises(self, tmp_path: Path) -> None:
-        """Missing credentials file raises ConfigurationError."""
+        """Missing credentials file raises ConfigurationError when refresh() runs."""
+        provider = OAuthFileCredentials(
+            'test', str(tmp_path / 'creds.json'), tmp_path / 'token.json', scopes=TEST_SCOPES
+        )
         with pytest.raises(ConfigurationError) as exc_info:
-            OAuthFileCredentials('test', str(tmp_path / 'creds.json'), tmp_path / 'token.json', scopes=TEST_SCOPES)
+            provider.refresh()
         assert 'not found' in str(exc_info.value)
         assert 'creds.json' in str(exc_info.value)
 
@@ -190,19 +233,25 @@ class TestOAuthFileCredentials:
         mock_credentials.from_authorized_user_file.return_value = MagicMock(valid=True)
 
         with patch.dict('os.environ', {'HOME': str(tmp_path)}):
-            OAuthFileCredentials('test', '~/creds.json', '$HOME/token.json', scopes=TEST_SCOPES)
+            provider = OAuthFileCredentials('test', '~/creds.json', '$HOME/token.json', scopes=TEST_SCOPES)
+            valid_before = provider.valid
+            assert not valid_before
+            provider.refresh()
+            assert provider.valid
 
         mock_credentials.from_authorized_user_file.assert_called_once_with(str(token))
 
     def test_corrupt_token_file_falls_back_gracefully(self, tmp_path: Path) -> None:
-        """Corrupt or truncated token.json logs warning and leaves creds unloaded instead of crashing."""
+        """Corrupt or truncated token.json logs warning and raises AuthenticationError on refresh."""
         token = tmp_path / 'token.json'
         token.write_text('not valid json{')
         creds = tmp_path / 'creds.json'
         creds.write_text('{}')
 
         provider = OAuthFileCredentials('test', str(creds), token, scopes=TEST_SCOPES, interactive=False)
-        assert provider.needs_auth
+        assert not provider.valid
+        with pytest.raises(AuthenticationError, match='requires authentication'):
+            provider.refresh()
         assert not provider.valid
 
 
@@ -224,6 +273,7 @@ class TestOAuthFileCredentialsRefresh:
             provider = OAuthFileCredentials(
                 'test', str(tmp_path / 'creds.json'), token, scopes=TEST_SCOPES, interactive=False
             )
+            provider._load_token_file()
         return provider, mock_creds, token
 
     def test_refresh_saves_new_token(self, loaded: Loaded) -> None:
@@ -242,7 +292,7 @@ class TestOAuthFileCredentialsRefresh:
         provider, mock_creds, token = loaded
         mock_creds.refresh.side_effect = RefreshError
 
-        with pytest.raises(AuthenticationError, match='Failed to refresh'):
+        with pytest.raises(AuthenticationError, match='invalid'):
             provider.refresh(MagicMock())
 
         assert provider.needs_auth
diff --git a/tests/test_gui.py b/tests/test_gui.py
index f47fc09..55f8472 100644
--- a/tests/test_gui.py
+++ b/tests/test_gui.py
@@ -19,6 +19,12 @@ from unittest.mock import MagicMock, patch
 import pytest
 
 import liblore
+from korgalore import AuthenticationError
+from korgalore.gmail_target import SCOPES, GmailTarget
+from korgalore.google_creds import CommandCredentials, OAuthFileCredentials
+from korgalore.gui import target_can_reauthenticate
+from korgalore.imap_target import ImapTarget
+from korgalore.jmap_target import JmapTarget
 from tests.gui_helpers import make_app
 
 if TYPE_CHECKING:
@@ -373,3 +379,50 @@ class TestQuitStillShutsDown:
 
         node.shutdown.assert_called_once_with()
         node.cancel_active.assert_not_called()
+
+
+class TestTargetCanReauthenticate:
+    """Tests for GUI interactive reauthentication capability checks."""
+
+    def test_gmail_oauth_file_vs_token_command(self, tmp_path: Path) -> None:
+        creds = tmp_path / 'creds.json'
+        creds.write_text('{}')
+        oauth_target = GmailTarget(
+            'personal', OAuthFileCredentials('personal', str(creds), tmp_path / 'token.json', SCOPES)
+        )
+        cmd_target = GmailTarget('work', CommandCredentials('work', ['echo', 'tok']))
+
+        assert target_can_reauthenticate(oauth_target) is True
+        assert target_can_reauthenticate(cmd_target) is False
+
+    def test_imap_and_jmap_targets(self) -> None:
+        imap_oauth = ImapTarget('io', 'imap.example.com', 'u', auth_type='oauth2', client_id='cid', interactive=False)
+        imap_pw = ImapTarget('ip', 'imap.example.com', 'u', auth_type='password', password='pw')
+        jmap = JmapTarget('jmap', 'https://api.example.com/jmap/session', 'u', token='tok')
+
+        assert target_can_reauthenticate(imap_oauth) is True
+        assert target_can_reauthenticate(imap_pw) is False
+        assert target_can_reauthenticate(jmap) is False
+        assert target_can_reauthenticate(None) is False
+
+    def test_run_sync_auth_error_checks_can_reauthenticate(self) -> None:
+        cmd_target = GmailTarget('work', CommandCredentials('work', ['echo', 'tok']))
+        app = make_app(sync_interval=300)
+        statuses: list[str] = []
+
+        def _fail(*args: Any, **kwargs: Any) -> None:
+            raise AuthenticationError('bad token', target_id='work', target_type='gmail')
+
+        with (
+            patch.object(app, '_check_reload_config'),
+            patch('korgalore.gui.refresh_subfolder_templates'),
+            patch.object(app, 'update_status', side_effect=lambda text, icon=None: statuses.append(text)),
+            patch('korgalore.gui.perform_pull', side_effect=_fail),
+            patch('korgalore.gui.get_target', return_value=cmd_target),
+            patch('korgalore.gui.GLib') as mock_glib,
+        ):
+            app.run_sync()
+
+        assert app.auth_needed_target is None
+        assert statuses == ['Syncing...', 'Auth failed: work']
+        assert mock_glib.idle_add.call_count == 2  # only item_sync disable/re-enable
diff --git a/tests/test_imap_target.py b/tests/test_imap_target.py
index d280c1b..cfdab05 100644
--- a/tests/test_imap_target.py
+++ b/tests/test_imap_target.py
@@ -479,3 +479,22 @@ class TestImapTargetDeduplication:
     def test_check_message_exists_no_connection(self, imap: tuple[ImapTarget, MagicMock]) -> None:
         target, _ = imap
         assert target._check_message_exists('<test@example.com>', 'INBOX') is False
+
+
+class TestImapTargetCapabilities:
+    """Tests for target capability properties."""
+
+    def test_can_reauthenticate_by_auth_type(self) -> None:
+        """OAuth2 targets support interactive reauthentication; password targets do not."""
+        oauth_target = ImapTarget(
+            identifier='io',
+            server=SERVER,
+            username=USER,
+            auth_type='oauth2',
+            client_id='cid',
+            interactive=False,
+        )
+        pw_target = make_target()
+
+        assert oauth_target.can_reauthenticate is True
+        assert pw_target.can_reauthenticate is False
diff --git a/tests/test_jmap_target.py b/tests/test_jmap_target.py
index 2756601..520cf94 100644
--- a/tests/test_jmap_target.py
+++ b/tests/test_jmap_target.py
@@ -289,6 +289,10 @@ class TestJmapTargetMailboxes:
     def test_translate_folders(self, jmap_mailboxes: JmapTarget, folders: list[str]) -> None:
         assert jmap_mailboxes.translate_folders(folders) == ['mb-1', 'mb-2', 'mb-3']
 
+    def test_translate_labels_delegates_to_translate_folders(self, jmap_mailboxes: JmapTarget) -> None:
+        """translate_labels() delegates to translate_folders() for uniform target interface."""
+        assert jmap_mailboxes.translate_labels(['INBOX', 'Sent']) == ['mb-1', 'mb-2']
+
     def test_translate_unknown_folder_raises(self, jmap_mailboxes: JmapTarget) -> None:
         with pytest.raises(ConfigurationError) as exc_info:
             jmap_mailboxes.translate_folders(['nonexistent'])
diff --git a/tests/test_pi_feed.py b/tests/test_pi_feed.py
index fea7efb..111c924 100644
--- a/tests/test_pi_feed.py
+++ b/tests/test_pi_feed.py
@@ -283,6 +283,42 @@ class TestGetFailedCommits:
         assert mock_feed.get_failed_commits_for_delivery('test-delivery') == [(0, 'abc123'), (1, 'def456')]
 
 
+class TestHasPendingCommits:
+    """Tests for pure-JSON has_pending_commits method."""
+
+    def test_returns_false_without_state_files_or_git(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        """Missing state files return False with no file creation or git subprocesses."""
+        with patch('korgalore.pi_feed.run_git_command') as mock_git:
+            assert not mock_feed.has_pending_commits('test-delivery')
+        mock_git.assert_not_called()
+        assert not (temp_feed_dir / 'korgalore.test-delivery.info').exists()
+        assert not (temp_feed_dir / 'korgalore.feed').exists()
+
+    def test_same_commit_returns_false_even_with_failed_file(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        """Matching pointer and feed commit returns False; failed retries run separately."""
+        (temp_feed_dir / 'korgalore.feed').write_text(json.dumps({'epochs': {'0': {'latest_commit': 'aaa111'}}}))
+        (temp_feed_dir / 'korgalore.test-delivery.info').write_text(json.dumps({'epochs': {'0': {'last': 'aaa111'}}}))
+        write_state(
+            temp_feed_dir / 'korgalore.test-delivery.failed',
+            [(0, 'abc123', OLD, 1)],
+        )
+        assert not mock_feed.has_pending_commits('test-delivery')
+
+    def test_lagging_commit_returns_true(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        """Returns True when feed latest_commit differs from delivery last commit."""
+        (temp_feed_dir / 'korgalore.feed').write_text(json.dumps({'epochs': {'0': {'latest_commit': 'bbb222'}}}))
+        (temp_feed_dir / 'korgalore.test-delivery.info').write_text(json.dumps({'epochs': {'0': {'last': 'aaa111'}}}))
+        assert mock_feed.has_pending_commits('test-delivery')
+
+    def test_newer_feed_epoch_returns_true(self, mock_feed: PIFeed, temp_feed_dir: Path) -> None:
+        """Returns True when feed highest epoch exceeds delivery highest epoch."""
+        (temp_feed_dir / 'korgalore.feed').write_text(
+            json.dumps({'epochs': {'0': {'latest_commit': 'aaa111'}, '1': {'latest_commit': 'ccc333'}}})
+        )
+        (temp_feed_dir / 'korgalore.test-delivery.info').write_text(json.dumps({'epochs': {'0': {'last': 'aaa111'}}}))
+        assert mock_feed.has_pending_commits('test-delivery')
+
+
 class TestCleanupFailedState:
     """Tests for cleanup_failed_state function."""
 
diff --git a/tests/test_pull.py b/tests/test_pull.py
index 4a94d40..ef11859 100644
--- a/tests/test_pull.py
+++ b/tests/test_pull.py
@@ -9,6 +9,8 @@ failures don't count.
 """
 
 from collections.abc import Iterator
+from datetime import UTC, datetime
+from pathlib import Path
 from typing import Any
 from unittest.mock import MagicMock, patch
 
@@ -16,7 +18,7 @@ import click
 import pytest
 from click.testing import CliRunner
 
-from korgalore import GitError, PublicInboxError, RemoteError, StateError
+from korgalore import AuthenticationError, ConfigurationError, GitError, PublicInboxError, RemoteError, StateError
 from korgalore.cli import (
     SKIPPED_NOOP_COMMIT,
     deliver_commit,
@@ -26,8 +28,10 @@ from korgalore.cli import (
     update_all_feeds,
 )
 from korgalore.lore_feed import LoreFeed
+from korgalore.maildir_target import MaildirTarget
 from korgalore.pi_feed import PIFeed
-from tests.digest_helpers import make_ctx
+from tests.conftest import make_pi_feed
+from tests.digest_helpers import DAILY, InboxRepo, make_ctx
 
 
 def _make_feed(feed_key: str, status: int = PIFeed.STATUS_UPDATED, error: Exception | None = None) -> MagicMock:
@@ -39,6 +43,7 @@ def _make_feed(feed_key: str, status: int = PIFeed.STATUS_UPDATED, error: Except
         feed.update_feed.side_effect = error
     else:
         feed.update_feed.return_value = status
+    feed.has_pending_commits.return_value = False
     feed.get_latest_commits_for_delivery.return_value = [(0, f'{feed_key}-commit')]
     feed.STATUS_UPDATED = PIFeed.STATUS_UPDATED
     feed.STATUS_INITIALIZED = PIFeed.STATUS_INITIALIZED
@@ -173,6 +178,238 @@ class TestPerformPull:
 
         assert ctx.obj['failed_feeds'] == []
 
+    def test_target_connect_error_isolated(self, pull_env: MagicMock) -> None:
+        """Target connect failure isolates to that target; others still succeed."""
+        feed1 = _make_feed('feed1')
+        feed2 = _make_feed('feed2')
+        t1 = MagicMock()
+        t1.identifier = 'target1'
+        t2 = MagicMock()
+        t2.identifier = 'target2'
+        t2.connect.side_effect = RemoteError('network down')
+
+        obj = {
+            'config': {'deliveries': {'d1': {}, 'd2': {}}},
+            'feeds': {'feed1': feed1, 'feed2': feed2},
+            'deliveries': {
+                'd1': (feed1, t1, [], None),
+                'd2': (feed2, t2, [], None),
+            },
+            'targets': {'target1': t1, 'target2': t2},
+            'bozofilter': set(),
+            'hide_bar': True,
+        }
+        ctx = make_ctx(obj)
+        changes, _ = perform_pull(ctx, no_update=False, force=False, delivery_name=None)
+        assert changes == {'d1': 1}
+        assert 'd2' not in changes
+        feed2.mark_failed_delivery.assert_not_called()
+
+    def test_target_auth_error_raised_after_unlock(self) -> None:
+        """Fatal AuthenticationError isolates target, unlocks feeds, then raises."""
+        feed1 = _make_feed('feed1')
+        feed2 = _make_feed('feed2')
+        t1 = MagicMock()
+        t1.identifier = 'target1'
+        t2 = MagicMock()
+        t2.identifier = 'target2'
+        t2.connect.side_effect = AuthenticationError('bad token', target_id='target2', target_type='gmail')
+
+        obj = {
+            'config': {'deliveries': {'d1': {}, 'd2': {}}},
+            'feeds': {'feed1': feed1, 'feed2': feed2},
+            'deliveries': {
+                'd1': (feed1, t1, [], None),
+                'd2': (feed2, t2, [], None),
+            },
+            'targets': {'target1': t1, 'target2': t2},
+            'bozofilter': set(),
+            'hide_bar': True,
+        }
+        ctx = make_ctx(obj)
+        mock_deliver = MagicMock(side_effect=lambda dname, *args, **kwargs: f'<{dname}@example.org>')
+        with (
+            patch('korgalore.cli.map_deliveries'),
+            patch('korgalore.cli.map_tracked_threads'),
+            patch('korgalore.cli.lock_all_feeds'),
+            patch('korgalore.cli.unlock_all_feeds') as mock_unlock,
+            patch('korgalore.cli.retry_all_failed_deliveries'),
+            patch('korgalore.cli.update_tracked_thread_activity'),
+            patch('korgalore.cli.close_requests_session'),
+            patch('korgalore.cli.get_tracking_manifest'),
+            patch('korgalore.cli.deliver_commit', mock_deliver),
+        ):
+            with pytest.raises(AuthenticationError):
+                perform_pull(ctx, no_update=False, force=False, delivery_name=None)
+
+            mock_unlock.assert_called_once_with(ctx)
+            feed2.mark_failed_delivery.assert_not_called()
+
+    def test_target_auth_error_preferred_over_config_error(self) -> None:
+        """AuthenticationError wins over ConfigurationError across failed targets."""
+        feed1 = _make_feed('feed1')
+        feed2 = _make_feed('feed2')
+        t1 = MagicMock()
+        t1.identifier = 'target1'
+        t1.connect.side_effect = ConfigurationError('bad config')
+        t2 = MagicMock()
+        t2.identifier = 'target2'
+        t2.connect.side_effect = AuthenticationError('bad token', target_id='target2', target_type='gmail')
+
+        obj = {
+            'config': {'deliveries': {'d1': {}, 'd2': {}}},
+            'feeds': {'feed1': feed1, 'feed2': feed2},
+            'deliveries': {
+                'd1': (feed1, t1, [], None),
+                'd2': (feed2, t2, [], None),
+            },
+            'targets': {'target1': t1, 'target2': t2},
+            'bozofilter': set(),
+            'hide_bar': True,
+        }
+        ctx = make_ctx(obj)
+        with (
+            patch('korgalore.cli.map_deliveries'),
+            patch('korgalore.cli.map_tracked_threads'),
+            patch('korgalore.cli.lock_all_feeds'),
+            patch('korgalore.cli.unlock_all_feeds'),
+            patch('korgalore.cli.retry_all_failed_deliveries'),
+            patch('korgalore.cli.update_tracked_thread_activity'),
+            patch('korgalore.cli.close_requests_session'),
+            patch('korgalore.cli.get_tracking_manifest'),
+        ):
+            with pytest.raises(AuthenticationError):
+                perform_pull(ctx, no_update=False, force=False, delivery_name=None)
+
+    def test_two_pull_pending_commits_recovered_without_feed_update(self, tmp_path: Path) -> None:
+        """Pull 2 delivers pending commits stranded when Pull 1 connect failed."""
+        feed_dir = tmp_path / 'feed'
+        repo = InboxRepo(feed_dir)
+        when = datetime(2026, 10, 1, 8, 0, tzinfo=UTC)
+        c1 = repo.add(b'From: a@example.com\nSubject: First\nMessage-ID: <1@example.com>\n\nFirst\n', when)
+        c2 = repo.add(b'From: b@example.com\nSubject: Second\nMessage-ID: <2@example.com>\n\nSecond\n', when)
+
+        feed = make_pi_feed(feed_dir, key='test-feed')
+        feed.save_delivery_info('d1', epoch=0, latest_commit=c1)
+        feed.save_feed_state(epoch=0, latest_commit=c2)
+
+        maildir = MaildirTarget('local', str(tmp_path / 'maildir'))
+
+        def make_pull_obj() -> dict[str, Any]:
+            return {
+                'config': {'deliveries': {'d1': {}}},
+                'feeds': {'test-feed': feed},
+                'deliveries': {'d1': (feed, maildir, [], None)},
+                'targets': {'local': maildir},
+                'bozofilter': set(),
+                'hide_bar': True,
+            }
+
+        with (
+            patch('korgalore.cli.map_deliveries'),
+            patch('korgalore.cli.map_tracked_threads'),
+            patch('korgalore.cli.update_tracked_thread_activity'),
+            patch('korgalore.cli.close_requests_session'),
+            patch.object(feed, 'update_feed', side_effect=[PIFeed.STATUS_UPDATED, PIFeed.STATUS_NOCHANGE], create=True),
+        ):
+            # Pull 1: feed reports updated, target connect fails before delivery
+            with patch.object(maildir, 'connect', side_effect=RemoteError('temporary failure')):
+                changes1, _ = perform_pull(make_ctx(make_pull_obj()), no_update=False, force=False, delivery_name=None)
+            assert changes1 == {}
+            assert feed.has_pending_commits('d1')
+
+            # Pull 2: feed has no new upstream commits, yet pending c2 is delivered
+            changes2, msgids2 = perform_pull(
+                make_ctx(make_pull_obj()), no_update=False, force=False, delivery_name=None
+            )
+            assert changes2 == {'d1': 1}
+            assert msgids2 == {'<2@example.com>'}
+            assert not feed.has_pending_commits('d1')
+
+    def test_digest_config_error_isolated_then_aborts_pull(self) -> None:
+        """A failing digest isolates its target so healthy digests run, then pull exits 1."""
+        feed1 = _make_feed('feed1')
+        feed2 = _make_feed('feed2')
+        t1 = MagicMock()
+        t1.identifier = 'target1'
+        t2 = MagicMock()
+        t2.identifier = 'target2'
+        obj = {
+            'config': {'deliveries': {'dig1': {}, 'dig2': {}}},
+            'feeds': {'feed1': feed1, 'feed2': feed2},
+            'deliveries': {
+                'dig1': (feed1, t1, [], None),
+                'dig2': (feed2, t2, [], None),
+            },
+            'digest_schedules': {'dig1': DAILY, 'dig2': DAILY},
+            'targets': {'target1': t1, 'target2': t2},
+            'bozofilter': set(),
+            'hide_bar': True,
+        }
+        sent_digests: list[str] = []
+
+        def fake_send_digest(dname: str, *args: Any, **kwargs: Any) -> list[dict[str, str]]:
+            if dname == 'dig1':
+                raise ConfigurationError('unknown label')
+            sent_digests.append(dname)
+            return [{'Subject': 'ok', 'Message-ID': '<d2@x>'}]
+
+        with (
+            patch('korgalore.cli.map_deliveries'),
+            patch('korgalore.cli.map_tracked_threads'),
+            patch('korgalore.cli.retry_all_failed_deliveries'),
+            patch('korgalore.cli.update_tracked_thread_activity'),
+            patch('korgalore.cli.close_requests_session'),
+            patch('korgalore.cli.get_tracking_manifest'),
+            patch('korgalore.cli.send_digest', side_effect=fake_send_digest),
+        ):
+            res = CliRunner().invoke(pull, ['--no-update'], obj=obj)
+
+        assert res.exit_code == 1
+        assert sent_digests == ['dig2']
+        feed1.feed_unlock.assert_called_once()
+        feed2.feed_unlock.assert_called_once()
+
+    def test_retry_all_failed_deliveries_without_failed_targets_skips_failed_target(self) -> None:
+        """retry_all_failed_deliveries isolates target errors even without passed failed_targets."""
+        from korgalore.cli import retry_all_failed_deliveries
+
+        feed1 = _make_feed('feed1')
+        feed1.get_failed_commits_for_delivery.return_value = [(0, 'c1'), (0, 'c2')]
+
+        feed2 = _make_feed('feed2')
+        feed2.get_failed_commits_for_delivery.return_value = [(0, 'c3')]
+
+        t1 = MagicMock()
+        t1.identifier = 'target1'
+        t2 = MagicMock()
+        t2.identifier = 'target2'
+
+        obj = {
+            'deliveries': {
+                'd1': (feed1, t1, [], None),
+                'd2': (feed2, t2, [], None),
+            },
+            'targets': {'target1': t1, 'target2': t2},
+            'bozofilter': set(),
+            'hide_bar': True,
+        }
+        ctx = make_ctx(obj)
+
+        delivered: list[str] = []
+
+        def fake_deliver_commit(dname: str, target: Any, *args: Any, **kwargs: Any) -> str:
+            if target.identifier == 'target1':
+                raise AuthenticationError('auth failed', target_id='target1')
+            delivered.append(dname)
+            return f'<{dname}@example.org>'
+
+        with patch('korgalore.cli.deliver_commit', side_effect=fake_deliver_commit):
+            retry_all_failed_deliveries(ctx)
+
+        # target1 failed on c1, so c2 was skipped; target2's c3 was successfully delivered
+        assert delivered == ['d2']
+
 
 class TestPullExitStatus:
     """The exit status of the pull command itself."""
diff --git a/tests/test_tracked_thread_delivery.py b/tests/test_tracked_thread_delivery.py
index da6b460..23308c5 100644
--- a/tests/test_tracked_thread_delivery.py
+++ b/tests/test_tracked_thread_delivery.py
@@ -8,9 +8,14 @@ can unpack them without a ValueError.
 from datetime import UTC, datetime
 from pathlib import Path
 from typing import Any
-from unittest.mock import MagicMock, patch
+from unittest.mock import MagicMock, call, patch
 
-from korgalore.cli import map_tracked_threads
+import pytest
+from click.testing import CliRunner
+
+from korgalore import AuthenticationError, ConfigurationError
+from korgalore.cli import map_tracked_threads, track_add
+from korgalore.gmail_target import GmailTarget
 from korgalore.tracking import TrackedThread, TrackStatus
 from tests.digest_helpers import make_ctx
 
@@ -87,3 +92,107 @@ class TestTrackedThreadDeliveryTuple:
 
         _, _, labels, _ = deliveries[tracked.track_id]
         assert labels == ['patch-review', 'urgent']
+
+
+class TestTrackAddPreFlightAndFailureHandling:
+    """Tests for pre-flight validation and mid-loop failure handling in track_add."""
+
+    @staticmethod
+    def make_ctx_obj(tmp_path: Path) -> dict[str, Any]:
+        return {
+            'config': {'targets': {'personal': {'type': 'gmail'}}},
+            'targets': {},
+            'feeds': {},
+            'deliveries': {},
+            'bozofilter': set(),
+            'data_dir': tmp_path / 'data',
+            'hide_bar': True,
+        }
+
+    @pytest.mark.parametrize(
+        ('connect_err', 'translate_err'),
+        [
+            (AuthenticationError('bad token', target_id='personal', target_type='gmail'), None),
+            (None, ConfigurationError('Label missing not found')),
+        ],
+        ids=['connect-auth-error', 'unknown-label-error'],
+    )
+    def test_preflight_failure_avoids_lei_and_manifest_pollution(
+        self,
+        tmp_path: Path,
+        connect_err: Exception | None,
+        translate_err: Exception | None,
+    ) -> None:
+        """Target connection or label failure aborts before lei search or manifest creation."""
+        target = MagicMock(spec=GmailTarget)
+        target.DEFAULT_LABELS = ['INBOX']
+        if connect_err is not None:
+            target.connect.side_effect = connect_err
+        if translate_err is not None:
+            target.translate_labels.side_effect = translate_err
+
+        manifest = MagicMock()
+        manifest.get_thread_by_msgid.return_value = None
+
+        obj = self.make_ctx_obj(tmp_path)
+        obj['targets'] = {'personal': target}
+
+        with (
+            patch('korgalore.cli.get_tracking_manifest', return_value=manifest),
+            patch('korgalore.cli.create_lei_thread_search') as mock_create,
+            patch('korgalore.cli.close_requests_session') as mock_close,
+        ):
+            res = CliRunner().invoke(
+                track_add,
+                ['--target', 'personal', '--labels', 'NonExistent', 'test@example.com'],
+                obj=obj,
+            )
+
+        assert res.exit_code == 1
+        mock_create.assert_not_called()
+        manifest.add_thread.assert_not_called()
+        mock_close.assert_called_once_with()
+        assert obj['targets'] == {}
+
+    def test_mid_loop_auth_error_records_remaining_commits_as_failed(self, tmp_path: Path) -> None:
+        """Auth failure mid-delivery marks unattempted commits failed and initializes feed state."""
+        target = MagicMock(spec=GmailTarget)
+        target.DEFAULT_LABELS = ['INBOX']
+        manifest = MagicMock()
+        manifest.get_thread_by_msgid.return_value = None
+        manifest.add_thread.return_value = _make_tracked_thread(tmp_path)
+
+        lei_feed = MagicMock()
+        lei_feed.get_all_commits_in_epoch.return_value = ['c1', 'c2', 'c3']
+
+        node = MagicMock()
+        node.get_message_by_msgid.return_value = b'Subject: Test thread\n\nBody\n'
+
+        obj = self.make_ctx_obj(tmp_path)
+        obj['targets'] = {'personal': target}
+
+        with (
+            patch('korgalore.cli.get_tracking_manifest', return_value=manifest),
+            patch('korgalore.cli.create_lei_thread_search', return_value=(0, b'')),
+            patch('korgalore.cli.update_lei_search', return_value=(0, b'')),
+            patch('korgalore.cli.get_lore_node', return_value=node),
+            patch('korgalore.cli.write_archive_description'),
+            patch('korgalore.cli.LeiFeed', return_value=lei_feed),
+            patch('korgalore.cli.close_requests_session') as mock_close,
+            patch(
+                'korgalore.cli.deliver_commit',
+                side_effect=['<m1@example.com>', AuthenticationError('expired', target_id='personal')],
+            ),
+        ):
+            res = CliRunner().invoke(track_add, ['--target', 'personal', 'test@example.com'], obj=obj)
+
+        assert res.exit_code == 1
+        assert lei_feed.mark_failed_delivery.call_args_list == [
+            call('track-abc123', 0, 'c2'),
+            call('track-abc123', 0, 'c3'),
+        ]
+        lei_feed.save_delivery_info.assert_called_once_with('track-abc123', 0, latest_commit='c3')
+        lei_feed.init_feed.assert_called_once_with()
+        manifest.update_activity.assert_called_once_with('track-abc123', 1)
+        mock_close.assert_called_once_with()
+        assert obj['targets'] == {}

-- 
2.56.1.987.g2ec0ab4260-goog

