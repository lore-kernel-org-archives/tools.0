Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615788;
	b=xZQUF8OF7+RuhmteSzB7N5EBYuTqYanMkztEaJHSjsN3tWA6owV/BB6zu4hVeNY8wgww
	 Ot7iKQ40I+wVYaw0mqdGRF5krlbZupXB/iP0QkZ1omg1Yg1s96ZVtBoIRchYsjMkPJGn0
	 +NIEoHvQ7mBgOcOWtG7LFeIuEnqg9PsA4TgF5aqQfV10MG8XptloxQPXIErvbtR/zq+SR
	 i0VLY/65ex1LE4tcl9GfE623aYVytZ7BghSu9tDTBcNrZJTQ9j8Mgk1PMNwE/W8F1NeUe
	 zEt+IKuE/g1LZKLPOaWHgWeD8TNvjBRgTFuUgq7w8gkUYD+jim2QwEa6z1e53SEKbTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615788;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=j4ROgMoz3jF05T94/PDS0ubDnbrd57KIKr7iv5OWDcA=;
	b=ok5TAMcDOk4jmPZMF5kSXwGCIi4LwWjg/vlvvacNADQPZtUqcbXuE8gV0XU6CJQhl2LR
	 vriOSGK6jnvQ3BJlYQG5lOkk1/+3egitgYBxRvVs3Yy/MLQSebNexRnhtgH1YQhugyRPu
	 YnOe8BrbTN/i2zbpxOQgfDDqxRELPN1W0T8bEJja4yuKkGpB87pcCWs0uN1qLg0nCOtKs
	 MriANSyUBKVlBlV2y0iXP/Zcf5si9HxkCDZTpKFjnjr9NOWGyzi6pxgSvemcsuHXCt26i
	 ha7c7I7efygj0WYVXawBzmBR+LHtS8MPJ3A6tugY36/b6X+jvk24uaaZiJ04ubH66YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YllqSZ33;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FB1606A31D
	for <tools@linux.kernel.org>; Mon,  7 Dec 2026 03:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YllqSZ33
Received: by smtp.kernel.org (Postfix)
	id 7F3811F00A14; Mon,  7 Dec 2026 03:56:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615788;
	b=epzx55eczMi2T8nvyidU77vEEA4IFSLd1zfKp/07GxiFFPNNw20MKNQe91dVA1v4Sie+
	 cuz+Na/ie97KoyH1fhcSpWBI4o+y1Vf5FzYbCjRAy0MDgmLbhfD0kagYfgAFFd58qI+3+
	 z1NwxbKwFyf5nqtjiuCu+Af4TQcMcNMlF92iLiLjYt3UdZhNqK/Tmn06TiYmeJ7twwA8Y
	 s0nX84Wt4T3HKks9uvd+okOKZ8Y8OWCQqAjTipSLphB00MAlFpz6CJlOQhy32q2eXZCgc
	 CN95I/dJzYfSOPcOWJ7S97MdPlnbpBc4GY47xeiVvuD4wF/0z+aBDTC0EnHnCCulz5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=j4ROgMoz3jF05T94/PDS0ubDnbrd57KIKr7iv5OWDcA=;
	b=mkOyd9yNkLUdBEdzWNU5b4IIxMXMP3fUCJr0kVsATuOoo67D5fkhUfLw80UZmJFw23bu
	 W4dz/g5d1NTk20aJhwBMKkcbMiwXVSc7q8+HVOYcofketvZmKikvY7gKsfjzqYHev9iA+
	 5uA25nUCJHgvVTz2P6+TRDlr/XpbZGFHY/G/+glVSp38RRfj0SIkjmLjJ2b83tf3tykdw
	 +aWw2EQl17V+7QROotdWtrbjimopy+MkT6j9PjiTAZGJrJ6AwIVGf2/ihqsCin8dLx0Ve
	 qJ1BzzNN5RBm0iG5qRhKTrAsspNBxCJx57mzdM09HU4B5Arvd6PUrligytIvag3wyNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YllqSZ33;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB77B1F0093B
	for <tools@kernel.org>; Mon,  7 Dec 2026 03:56:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YllqSZ33
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org BB77B1F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso4929500eec.0
        for <tools@kernel.org>; Sun, 06 Dec 2026 19:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615786; x=1797220586; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4ROgMoz3jF05T94/PDS0ubDnbrd57KIKr7iv5OWDcA=;
        b=YllqSZ33e/k0KIkuYqN2rDiKM2gf4QES38z67LlUZZkwm+p0xSkPdhFnZNS8E8wxNH
         4ApCeeWzAibkeUyey/7NH/OFZJiBrCZ7EkgTusn3RCgUC8VkpUTZ1NQdctwMxULFatWd
         hQEqOMOA3+pZHSNXxAmTGZ7yH/QwbBanVN+ulaN86ySyYTAdLd6Q1ZVr1/23iL4NHQHQ
         U/04qPnqn9Ylic5V8aRQz8RfGDZu4AQQPrPOh3pkWm71gYgwFwkT3CwYLu4dbVzI7jRl
         4Gsi4GLWmUJ32aBqoKvbl/ccaEMnxace+ta11vG1uwr0nUQm4QNHclK2qvKymdxcaVmX
         VxXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615786; x=1797220586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j4ROgMoz3jF05T94/PDS0ubDnbrd57KIKr7iv5OWDcA=;
        b=Ujh4XuOWCHcwQpE4z3Eu/E87vUsNzjrCxZG2efVJkatGcY+CP/pbkyQ8RKNhuG3VTA
         fDRbZmszWJlr6pL/3Q6j7lHtXYxyMXP2W7s38JhV6wCuI7ghwl4lHGFdKiEyolMm+mC7
         ZjFwEyHXiy0rSPgkQyCOxsFC/yupivYppbh4GvNmWHSvye+4avEUMaZcLqI5KFBk8KWQ
         1ugVPMsyJCAo1BAEdOP5DoY9QblRcSbJD3hMpUzWlMLOnmEYhkS89L8/AFjPG8dTkJMT
         bONjU0pjEi6XHxHC4kKtKy7dZpt3L8+k8sZ1Teg8jNTCFAVi07RJKJWpWk9Cn7/FrU2D
         YjQw==
X-Gm-Message-State: AB4q+uFlb+4yrl8W1Puvg/w6rg6HQ6+kEAF0kEj5rn6bW5C/AfQ964Qj
	0Wdk3RwcE1ZwuV+kHIFV8ZGdM0Fb+y2Q85bT8I0UzISfXH+4rpKd0IfABqU71g==
X-Gm-Gg: AZFdTZcrOFfb+PMbeufqd3aqYQgNFr0QVQhYSOnygItwB5B30CSCaJopOsk5kUcyEkT
	/Ol+DCQalz37Do14PiwYbMG/9OEkiIAyRumiNd61Xx8H7onF3tcIENyPqJNVTHS5FhMiFlJlu23
	bG27PkX3RZgec58z4cdqA7/idTsnXo9v1jM+ccBxLx3ZRgQhyUaNVZ9GrlIMSs3D2RYcR6aapXI
	LphMgpX9z+wk2wLwePDNQ+TLRVXIbaUM9r5tKqnSrg15yvgVHc6WjuFzgqTsNOQQ/B/CiLUkLCG
	IqL5f6AA/HWMV9E806kKg4Ov2eDnF0DsXyL7CAXfDUGFPU13BYt/ygAX6p7g7MadjBWS393yZWN
	sU+0oWn6wNQo21/pfygp+LXT1bYuJt0KdAn5qrkz/sQQkYKpkvVDR++ny60O5sOmx0rcerlxc/9
	AnMo7JEBb9veHp7WXXlUDd6kvrkg5Ce9smrFLDEVqV0U11Bone0VL/VDU/neQaOc30Hw85ZThB5
	plSCU4pIITvPNrjfw/nUFTiLYW88ux5BqxI5AQ151ti//yhspdq5tB3RgPhKGHu6QVN4IMfQWeJ
	2s+uWCFBiV3//LJ5lZxpM0y8Mff+njmGYCRCAOGv8J53vMH07kYfLbJxOdEWXh3KyAZMVL42aiJ
	PGaJj7n+umArHCqM3Cw==
X-Received: by 2002:a05:693c:83da:20b0:386:95e7:8497 with SMTP id 5a478bee46e88-387521cb576mr9096611eec.28.1796615785574;
        Sun, 06 Dec 2026 19:56:25 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:8fc2:4cfc:baab:4039])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40762404eec.11.2026.12.06.19.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:56:25 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 06 Dec 2026 19:56:10 -0800
Subject: [PATCH kgl 1/6] Collapse per-commit git invocations from four to
 one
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
Message-Id: <20261206-perf-v1-1-f35288175d42@gmail.com>
References: <20261206-perf-v1-0-f35288175d42@gmail.com>
In-Reply-To: <20261206-perf-v1-0-f35288175d42@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Delivering each public-inbox commit previously spawned four git
subprocesses per message to check commit existence, verify the presence
of a message blob, extract message contents, and query the commit
timestamp when updating delivery state. Retrying or recovering no-op
commits also repeated redundant existence checks and failed when a
message object was absent.

Read message blobs directly first and inspect the commit tree only when
missing so normal deliveries require a single git process while missing
commits and corrupt trees or objects still raise errors rather than
being skipped as no-ops. Gather commit timestamps during revision walks
in a lock-scoped cache compatible with older git releases, forward
already-known no-op status and parsed metadata into state recording, and
handle no-op commits safely during rebase recovery, retries, and failed
entry expiration.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 src/korgalore/cli.py      |  43 ++++++-----
 src/korgalore/pi_feed.py  | 190 +++++++++++++++++++++++++++++++++-------------
 tests/test_cli_misc.py    |   3 +-
 tests/test_pi_feed_git.py | 190 +++++++++++++++++++++++++++++++++++++++++++++-
 tests/test_pull.py        |  20 +++--
 5 files changed, 359 insertions(+), 87 deletions(-)

diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index bd8ee69..3861c62 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -70,6 +70,7 @@ from korgalore.maintainers import (
     normalize_subsystem_name,
 )
 from korgalore.message import DEFAULT_MESSAGE_DATE
+from korgalore.pi_feed import PIFeed
 from korgalore.pipe_target import PipeTarget
 from korgalore.rules import DeliveryRule, evaluate_rules, parse_rules
 from korgalore.summarizer import (
@@ -794,16 +795,16 @@ def retry_failed_commits(
     logger.info('Retrying %d previously failed commits', len(failed_commits))
 
     for epoch, commit_hash in failed_commits:
-        if pi_feed.is_noop_commit(epoch, commit_hash):
-            logger.debug('Skipping no-op commit %s on retry', commit_hash)
-            pi_feed.mark_successful_delivery(delivery_name, epoch, commit_hash)
-            continue
         try:
-            raw_message = pi_feed.get_message_at_commit(epoch, commit_hash)
+            raw_message = pi_feed.read_commit_message(epoch, commit_hash)
         except (StateError, GitError) as e:
             # XXX: did the feed get rebased? Skip for now, but handle later.
             logger.debug('Skipping retry of commit %s: %s', commit_hash, str(e))
             continue
+        if raw_message is None:
+            logger.debug('Skipping no-op commit %s on retry', commit_hash)
+            pi_feed.mark_successful_delivery(delivery_name, epoch, commit_hash, was_failing=True, is_noop=True)
+            continue
 
         try:
             target_service.import_message(raw_message, labels=labels, subfolder=subfolder)
@@ -819,7 +820,7 @@ def retry_failed_commits(
 def deliver_commit(
     delivery_name: str,
     target: Any,
-    feed: LeiFeed | LoreFeed,
+    feed: PIFeed,
     epoch: int,
     commit: str,
     labels: list[str],
@@ -846,16 +847,17 @@ def deliver_commit(
         The Message-ID of the delivered message on success, None on failure or skip.
     """
     # Skip public-inbox commits that carry no message (rm, purged, etc.)
-    # is_noop_commit raises GitError when the commit object is missing
-    # locally (bad object), so the check must be inside the try/except
+    # read_commit_message raises GitError when the commit object is missing
+    # locally (bad object), so the lookup must be inside the try/except
     # to avoid crashing the retry loop.
     raw_message: bytes | None = None
+    msg: EmailMessage | None = None
     try:
-        if feed.is_noop_commit(epoch, commit):
+        raw_message = feed.read_commit_message(epoch, commit)
+        if raw_message is None:
             logger.debug('Skipping no-op commit %s in epoch %d', commit, epoch)
-            feed.mark_successful_delivery(delivery_name, epoch, commit, was_failing=was_failing)
+            feed.mark_successful_delivery(delivery_name, epoch, commit, was_failing=was_failing, is_noop=True)
             return SKIPPED_NOOP_COMMIT
-        raw_message = feed.get_message_at_commit(epoch, commit)
         target.connect()
         msg = parse_message(raw_message)
         msgid: str = msg.get('Message-ID', '')
@@ -866,9 +868,7 @@ def deliver_commit(
             if is_bozofied(from_header, bozofilter):
                 logger.debug('Skipping bozofied sender: %s', from_header)
                 # Mark as successful to avoid retrying
-                feed.mark_successful_delivery(
-                    delivery_name, epoch, commit, message=raw_message, was_failing=was_failing
-                )
+                feed.mark_successful_delivery(delivery_name, epoch, commit, message=msg, was_failing=was_failing)
                 return SKIPPED_BOZOFILTER
 
         initial_labels: list[str] | None = None
@@ -890,7 +890,7 @@ def deliver_commit(
             subfolder=subfolder,
             initial_labels=initial_labels,
         )
-        feed.mark_successful_delivery(delivery_name, epoch, commit, message=raw_message, was_failing=was_failing)
+        feed.mark_successful_delivery(delivery_name, epoch, commit, message=msg, was_failing=was_failing)
         return msgid
     except (AuthenticationError, ConfigurationError):
         raise
@@ -900,7 +900,12 @@ def deliver_commit(
         # Only save delivery info if we successfully retrieved the message
         # and this is not a retry of a previously failed delivery
         if raw_message is not None and not was_failing:
-            feed.save_delivery_info(delivery_name, epoch, latest_commit=commit, message=raw_message)
+            feed.save_delivery_info(
+                delivery_name,
+                epoch,
+                latest_commit=commit,
+                message=msg if msg is not None else raw_message,
+            )
         return None
 
 
@@ -1050,12 +1055,12 @@ def read_digest_period(
     messages: list[bytes] = []
     for epoch, commit in commits:
         try:
-            if feed.is_noop_commit(epoch, commit):
-                continue
-            raw_message = feed.get_message_at_commit(epoch, commit)
+            raw_message = feed.read_commit_message(epoch, commit)
         except (GitError, StateError) as e:
             logger.warning('Digest %s: skipping commit %s: %s', delivery_name, commit, e)
             continue
+        if raw_message is None:
+            continue
         if bozofilter and is_bozofied(parse_message(raw_message).get('From', ''), bozofilter):
             continue
         messages.append(raw_message)
diff --git a/src/korgalore/pi_feed.py b/src/korgalore/pi_feed.py
index 0418786..326be1f 100644
--- a/src/korgalore/pi_feed.py
+++ b/src/korgalore/pi_feed.py
@@ -45,6 +45,7 @@ class PIFeed:
     def __init__(self, feed_key: str, feed_dir: Path) -> None:
         self._branch_cache: dict[str, str] = {}
         self._empty_repo_cache: dict[int, bool] = {}
+        self._commit_date_cache: dict[tuple[int, str], str] = {}
         self.feed_key: str = feed_key
         self.feed_dir: Path = feed_dir
         self.feed_type: str = 'unknown'
@@ -234,19 +235,29 @@ class PIFeed:
         epochs = self.find_epochs()
         return max(epochs)
 
+    def _parse_rev_list_with_dates(self, epoch: int, output: bytes) -> list[str]:
+        """Parse rev-list lines formatted as ``<sha> <date>`` and cache dates."""
+        commits: list[str] = []
+        if not output:
+            return commits
+        for line in output.decode().splitlines():
+            if not line or line.startswith('commit '):
+                continue
+            commit, _, commit_date = line.partition(' ')
+            commits.append(commit)
+            if commit_date:
+                self._commit_date_cache[(epoch, commit)] = commit_date.strip()
+        return commits
+
     def get_all_commits_in_epoch(self, epoch: int) -> list[str]:
         """Return all commits in an epoch in chronological order."""
         gitdir = self.get_gitdir(epoch)
         branch = self._get_default_branch(gitdir)
-        gitargs = ['rev-list', '--reverse', branch]
+        gitargs = ['rev-list', '--reverse', '--format=%H %ci', branch]
         retcode, output, error = run_git_command(str(gitdir), gitargs)
         if retcode != 0:
             raise GitError(f'Git rev-list failed (exit {retcode}): {error.decode()}')
-        if len(output):
-            commits = output.decode().splitlines()
-        else:
-            commits = []
-        return commits
+        return self._parse_rev_list_with_dates(epoch, output)
 
     def recover_after_rebase(self, delivery_name: str, epoch: int) -> str:
         """Recover delivery state after a feed rebase by matching commit metadata."""
@@ -267,7 +278,14 @@ class PIFeed:
         # Try to find the new hash of this commit in the log by matching the subject and
         # message-id.
         gitdir = self.get_gitdir(epoch)
-        gitargs = ['rev-list', '--reverse', '--since-as-filter', commit_date_str, 'HEAD']
+        gitargs = [
+            'rev-list',
+            '--reverse',
+            '--format=%H %ci',
+            '--since-as-filter',
+            commit_date_str,
+            'HEAD',
+        ]
         retcode, output, _err = run_git_command(str(gitdir), gitargs)
         if retcode != 0:
             # Not sure what happened here, just give up and return the latest commit
@@ -275,7 +293,7 @@ class PIFeed:
             latest_commit = self.get_top_commit(epoch)
             return latest_commit
 
-        possible_commits = output.decode().splitlines()
+        possible_commits = self._parse_rev_list_with_dates(epoch, output)
         if not possible_commits:
             # Just record the latest info, then
             self.save_delivery_info(delivery_name, epoch)
@@ -284,35 +302,59 @@ class PIFeed:
 
         first_commit = possible_commits[0]
         last_commit = ''
-        # Holds the parsed message for whichever commit we settle on. Tracking
-        # it separately from the loop variable keeps it unambiguously bound on
-        # both paths out of the loop.
+        found_match = False
         matched_msg: EmailMessage | None = None
-        for commit in possible_commits:
-            raw_message = self.get_message_at_commit(epoch, commit)
-            msg = parse_message(raw_message)
-            subject = msg_get_subject(msg) or '(no subject)'
-            msgid = msg.get('Message-ID', '(no message-id)')
+        matched_is_noop = False
+        first_msg: EmailMessage | None = None
+        first_is_noop = False
+        stored_subject = clean_header(info.get('subject'))
+        stored_msgid = info.get('msgid')
+
+        for idx, commit in enumerate(possible_commits):
+            raw_message = self.read_commit_message(epoch, commit)
+            if raw_message is None:
+                msg: EmailMessage | None = None
+                is_noop = True
+                subject = '(noop)'
+                msgid = '(noop)'
+            else:
+                msg = parse_message(raw_message)
+                is_noop = False
+                subject = msg_get_subject(msg) or '(no subject)'
+                msgid = msg.get('Message-ID', '(no message-id)')
+
+            if idx == 0:
+                first_msg = msg
+                first_is_noop = is_noop
+
             # msg_get_subject() collapses internal whitespace runs, which
             # state files written before it holding a tab- or double-space
             # subject would no longer match. Clean the stored side too;
             # clean_header() is idempotent, so this is a no-op for state
             # written by the current code.
-            if subject == clean_header(info.get('subject')) and msgid == info.get('msgid'):
+            if subject == stored_subject and msgid == stored_msgid:
                 logger.debug('Found matching commit: %s', commit)
                 last_commit = commit
                 matched_msg = msg
+                matched_is_noop = is_noop
+                found_match = True
                 break
-        if matched_msg is None:
+        if not found_match:
             logger.error('Could not find exact commit after rebase.')
             logger.error('Returning first possible commit after date: %s', first_commit)
             last_commit = first_commit
-            raw_message = self.get_message_at_commit(epoch, last_commit)
-            matched_msg = parse_message(raw_message)
+            matched_msg = first_msg
+            matched_is_noop = first_is_noop
         else:
             logger.debug('Recovered exact matching commit after rebase: %s', last_commit)
 
-        self.save_delivery_info(delivery_name, epoch, latest_commit=last_commit, message=matched_msg)
+        self.save_delivery_info(
+            delivery_name,
+            epoch,
+            latest_commit=last_commit,
+            message=matched_msg,
+            is_noop=matched_is_noop,
+        )
         return last_commit
 
     def get_latest_commits_for_delivery(self, delivery_name: str) -> list[tuple[int, str]]:
@@ -341,14 +383,11 @@ class PIFeed:
             # means.
             logger.debug('Since commit %s not found, trying to recover after rebase.', since_commit)
             since_commit = self.recover_after_rebase(delivery_name, highest_known_epoch)
-        gitargs = ['rev-list', '--reverse', f'{since_commit}..HEAD']
+        gitargs = ['rev-list', '--reverse', '--format=%H %ci', f'{since_commit}..HEAD']
         retcode, output, error = run_git_command(str(gitdir), gitargs)
         if retcode != 0:
             raise GitError(f'Git rev-list failed (exit {retcode}): {error.decode()}')
-        if len(output):
-            new_commits = [(highest_known_epoch, x) for x in output.decode().splitlines()]
-        else:
-            new_commits = []
+        new_commits = [(highest_known_epoch, x) for x in self._parse_rev_list_with_dates(highest_known_epoch, output)]
 
         # Now check if the underlying repo has rolled over to the new epoch
         highest_found_epoch = self.get_highest_epoch()
@@ -375,13 +414,42 @@ class PIFeed:
                 continue
             gitdir = self.get_gitdir(epoch)
             branch = self._get_default_branch(gitdir)
-            gitargs = ['rev-list', '--reverse', f'--since-as-filter={since.isoformat()}', branch]
+            gitargs = [
+                'rev-list',
+                '--reverse',
+                '--format=%H %ci',
+                f'--since-as-filter={since.isoformat()}',
+                branch,
+            ]
             retcode, output, error = run_git_command(str(gitdir), gitargs)
             if retcode != 0:
                 raise GitError(f'Git rev-list failed (exit {retcode}): {error.decode()}')
-            commits.extend((epoch, commit) for commit in output.decode().splitlines())
+            commits.extend((epoch, commit) for commit in self._parse_rev_list_with_dates(epoch, output))
         return commits
 
+    def read_commit_message(self, epoch: int, commitish: str) -> bytes | None:
+        """Retrieve raw message bytes from a commit, or None for no-op commits.
+
+        Reads the ``m`` blob in a single git invocation for normal message
+        commits. Only when git exits with 128 does it inspect the commit tree
+        for an ``m`` entry: if the commit exists with no ``m`` entry, this is a
+        no-op commit (``rm`` or ``purged``) and None is returned; if the commit
+        is missing or an ``m`` entry exists but cannot be read as a blob,
+        GitError is raised.
+        """
+        gitdir = self.get_gitdir(epoch)
+        retcode, output, error = run_git_command(str(gitdir), ['cat-file', 'blob', f'{commitish}:m'])
+        if retcode == 0:
+            return output
+        if retcode == 128:
+            ls_ret, ls_out, _ls_err = run_git_command(str(gitdir), ['ls-tree', f'{commitish}^{{commit}}', '--', 'm'])
+            if ls_ret != 0:
+                raise GitError(f'Bad object {commitish} in epoch {epoch}')
+            if ls_out.strip():
+                raise GitError(f'Git cat-file failed for {commitish}:m in epoch {epoch}: {error.decode()}')
+            return None
+        raise GitError(f'Git cat-file failed (exit {retcode}): {error.decode()}')
+
     def is_noop_commit(self, epoch: int, commitish: str) -> bool:
         """Check if a commit has no 'm' file and should be skipped.
 
@@ -429,9 +497,12 @@ class PIFeed:
         try:
             return COMMIT_SUBJECT_CACHE[commitish]
         except KeyError:
-            raw_msg = self.get_message_at_commit(epoch, commitish)
-            msg = parse_message(raw_msg)
-            subject: str = msg_get_subject(msg) or '(no subject)'
+            raw_msg = self.read_commit_message(epoch, commitish)
+            if raw_msg is None:
+                subject = '(noop)'
+            else:
+                msg = parse_message(raw_msg)
+                subject = str(msg_get_subject(msg) or '(no subject)')
             COMMIT_SUBJECT_CACHE[commitish] = subject
             return subject
 
@@ -518,6 +589,7 @@ class PIFeed:
             lockfh.close()
             del LOCKED_FEEDS[key]
             self._empty_repo_cache.clear()
+            self._commit_date_cache.clear()
             logger.debug("Released lock for feed '%s'.", key)
         except KeyError as e:
             raise PublicInboxError(f"Feed '{key}' is not locked.") from e
@@ -533,8 +605,9 @@ class PIFeed:
         delivery_name: str,
         epoch: int,
         commit_hash: str,
-        message: bytes | None = None,
+        message: bytes | EmailMessage | None = None,
         was_failing: bool = False,
+        is_noop: bool = False,
     ) -> None:
         """Mark a commit as successfully delivered and remove from failed list if present."""
         # We've successfully delivered a message, so remove it from the
@@ -559,7 +632,7 @@ class PIFeed:
             # to be re-delivered on the next pull.
             return
 
-        self.save_delivery_info(delivery_name, epoch, commit_hash, message=message)
+        self.save_delivery_info(delivery_name, epoch, commit_hash, message=message, is_noop=is_noop)
 
     def cleanup_failed_state(self, delivery_name: str) -> None:
         # Remove the failed state file if it's empty
@@ -620,6 +693,7 @@ class PIFeed:
         latest_commit: str | None = None,
         message: bytes | EmailMessage | None = None,
         digest_sent: datetime | None = None,
+        is_noop: bool = False,
     ) -> None:
         """Save delivery progress state to disk.
 
@@ -639,7 +713,7 @@ class PIFeed:
         if not latest_commit:
             latest_commit = self.get_top_commit(epoch)
 
-        entry = self.make_delivery_entry(epoch, latest_commit, message)
+        entry = self.make_delivery_entry(epoch, latest_commit, message, is_noop=is_noop)
         self.save_delivery_entry(delivery_name, {'epoch': epoch, 'entry': entry}, digest_sent=digest_sent)
 
     def make_delivery_entry(
@@ -647,33 +721,41 @@ class PIFeed:
         epoch: int,
         commit: str,
         message: bytes | EmailMessage | None = None,
+        is_noop: bool = False,
     ) -> dict[str, str]:
         """Build the state entry that points a delivery at this commit."""
-        gitdir = self.get_gitdir(epoch)
-        gitargs = ['show', '-s', '--format=%ci', commit]
-        retcode, output, error = run_git_command(str(gitdir), gitargs)
-        if retcode != 0:
-            raise GitError(f'Git show failed (exit {retcode}): {error.decode()}')
-        commit_date = output.decode()
-        # Seed both fields, because neither branch below is guaranteed to set
-        # them: a commit whose 'm' file exists but is empty is not a no-op, so
-        # get_message_at_commit() returns b'' and the parsing block is skipped
-        # entirely. The state file needs both keys regardless.
+        commit_date = self._commit_date_cache.get((epoch, commit))
+        if commit_date is None:
+            gitdir = self.get_gitdir(epoch)
+            gitargs = ['show', '-s', '--format=%ci', commit]
+            retcode, output, error = run_git_command(str(gitdir), gitargs)
+            if retcode != 0:
+                raise GitError(f'Git show failed (exit {retcode}): {error.decode()}')
+            commit_date = output.decode()
+        # Seed both fields, because a commit whose 'm' file exists but is
+        # empty is not a no-op and returns b'', leaving header parsing skipped.
+        # The state file needs both keys regardless.
         subject = '(no subject)'
         msgid = '(no message-id)'
-        if not message and self.is_noop_commit(epoch, commit):
+        if is_noop:
             subject = '(noop)'
             msgid = '(noop)'
-        elif not message:
-            message = self.get_message_at_commit(epoch, commit)
-
-        if message:
-            if isinstance(message, bytes):
-                msg = parse_message(message)
+        else:
+            if message is None:
+                message = self.read_commit_message(epoch, commit)
+            if message is None:
+                subject = '(noop)'
+                msgid = '(noop)'
+            elif isinstance(message, bytes):
+                if message:
+                    msg = parse_message(message)
+                    subject = msg_get_subject(msg) or '(no subject)'
+                    msgid = msg.get('Message-ID', '(no message-id)')
             else:
-                msg = message
-            subject = msg_get_subject(msg) or '(no subject)'
-            msgid = msg.get('Message-ID', '(no message-id)')
+                # EmailMessage has __len__ equal to its header count, so an
+                # empty EmailMessage() is falsy; avoid truthiness checks here.
+                subject = msg_get_subject(message) or '(no subject)'
+                msgid = message.get('Message-ID', '(no message-id)')
 
         return {
             'last': commit,
diff --git a/tests/test_cli_misc.py b/tests/test_cli_misc.py
index eb5440c..60a215e 100644
--- a/tests/test_cli_misc.py
+++ b/tests/test_cli_misc.py
@@ -89,8 +89,7 @@ def test_pull_token_command_nonexistent_executable_aborts() -> None:
     mock_feed = MagicMock()
     mock_feed.feed_key = 'test-feed'
     mock_feed.get_latest_commits_for_delivery.return_value = [(0, 'deadbeef')]
-    mock_feed.is_noop_commit.return_value = False
-    mock_feed.get_message_at_commit.return_value = b'From: test@example.com\n\nBody\n'
+    mock_feed.read_commit_message.return_value = b'From: test@example.com\n\nBody\n'
 
     creds = make_gmail_credentials(
         'test-target',
diff --git a/tests/test_pi_feed_git.py b/tests/test_pi_feed_git.py
index 0bfcb7f..cb6de0b 100644
--- a/tests/test_pi_feed_git.py
+++ b/tests/test_pi_feed_git.py
@@ -9,11 +9,12 @@ import logging
 from datetime import UTC, datetime
 from pathlib import Path
 from typing import Any
-from unittest.mock import patch
+from unittest.mock import MagicMock, patch
 
 import pytest
 
 from korgalore import GitError, run_git_command
+from korgalore.cli import SKIPPED_NOOP_COMMIT, deliver_commit, retry_failed_commits
 from korgalore.pi_feed import PIFeed
 from tests.conftest import make_pi_feed
 from tests.digest_helpers import InboxRepo
@@ -331,3 +332,190 @@ class TestCorruptDeliveryState:
         assert not feed.has_delivery_pointer('test-delivery')
         assert feed.load_digest_sent('test-delivery') is None
         assert feed.get_digest_history_start('test-delivery') is None
+
+
+class TestReadCommitMessageAndDeliveryCalls:
+    """Tests for read_commit_message(), commit date caching, and git call counts."""
+
+    def test_read_commit_message_variants(self, tmp_path: Path) -> None:
+        repo = InboxRepo(tmp_path / 'test-feed')
+        msg_c, empty_c, rm_c = repo.add_many(
+            [
+                (b'Subject: hello\nMessage-ID: <h@example.com>\n\nbody\n', WHEN, 'm'),
+                (b'', WHEN, 'm'),
+                (b'deleted body\n', WHEN, 'd'),
+            ]
+        )
+        feed = real_feed(repo.feed_dir)
+
+        raw = feed.read_commit_message(0, msg_c)
+        assert raw is not None and b'Subject: hello' in raw
+        assert feed.read_commit_message(0, empty_c) == b''
+        assert feed.read_commit_message(0, rm_c) is None
+        with pytest.raises(GitError):
+            feed.read_commit_message(0, BAD_COMMIT)
+
+    def test_deliver_commit_git_call_counts(self, tmp_path: Path) -> None:
+        """deliver_commit runs 1 git call for normal/empty commits and 2 for rm no-ops."""
+        repo = InboxRepo(tmp_path / 'test-feed')
+        c0, c_msg, c_rm, c_empty = repo.add_many(
+            [
+                (b'Subject: base\nMessage-ID: <base@example.com>\n\nbase\n', WHEN, 'm'),
+                (b'Subject: msg1\nMessage-ID: <m1@example.com>\n\nbody\n', LATER, 'm'),
+                (b'rm blob\n', LATER, 'd'),
+                (b'', LATER, 'm'),
+            ]
+        )
+        feed = real_feed(repo.feed_dir)
+        feed.save_delivery_info('test-delivery', 0, latest_commit=c0)
+        feed.feed_lock()
+        try:
+            commits = feed.get_latest_commits_for_delivery('test-delivery')
+            assert commits == [(0, c_msg), (0, c_rm), (0, c_empty)]
+
+            target = MagicMock()
+            with patch('korgalore.pi_feed.run_git_command', wraps=run_git_command) as git:
+                res1 = deliver_commit('test-delivery', target, feed, 0, c_msg, ['INBOX'])
+                assert res1 == '<m1@example.com>'
+                assert git.call_count == 1
+
+                git.reset_mock()
+                res2 = deliver_commit('test-delivery', target, feed, 0, c_rm, ['INBOX'])
+                assert res2 == SKIPPED_NOOP_COMMIT
+                assert git.call_count == 2
+                epochs_rm = read_epochs(feed)
+                assert epochs_rm['0']['subject'] == '(noop)'
+                assert epochs_rm['0']['msgid'] == '(noop)'
+                assert epochs_rm['0']['commit_date']
+
+                git.reset_mock()
+                res3 = deliver_commit('test-delivery', target, feed, 0, c_empty, ['INBOX'])
+                assert res3 == ''
+                assert git.call_count == 1
+                epochs_empty = read_epochs(feed)
+                assert epochs_empty['0']['subject'] == '(no subject)'
+                assert epochs_empty['0']['msgid'] == '(no message-id)'
+        finally:
+            feed.feed_unlock()
+
+        assert feed._commit_date_cache == {}
+
+
+class TestRebaseRecoveryNoopCommits:
+    """recover_after_rebase() handles rm/d-only no-op commits without StateError."""
+
+    def test_intervening_rm_commit_before_match(self, tmp_path: Path) -> None:
+        repo = InboxRepo(tmp_path / 'test-feed')
+        rm_commit, target_commit = repo.add_many(
+            [
+                (b'deleted content\n', WHEN, 'd'),
+                (b'Subject: Target msg\nMessage-ID: <target@example.com>\n\nbody\n', WHEN, 'm'),
+            ]
+        )
+        feed = real_feed(repo.feed_dir)
+        feed.save_delivery_info('test-delivery', 0, latest_commit=target_commit)
+
+        recovered = feed.recover_after_rebase('test-delivery', 0)
+        assert recovered == target_commit
+        assert recovered != rm_commit
+
+    def test_saved_noop_state_matches_noop_commit(self, tmp_path: Path) -> None:
+        repo = InboxRepo(tmp_path / 'test-feed')
+        msg_commit, rm_commit = repo.add_many(
+            [
+                (b'Subject: Msg\nMessage-ID: <msg@example.com>\n\nbody\n', WHEN, 'm'),
+                (b'deleted content\n', WHEN, 'd'),
+            ]
+        )
+        feed = real_feed(repo.feed_dir)
+        feed.save_delivery_info('test-delivery', 0, latest_commit=rm_commit, is_noop=True)
+
+        recovered = feed.recover_after_rebase('test-delivery', 0)
+        assert recovered == rm_commit
+        assert recovered != msg_commit
+        epochs = read_epochs(feed)
+        assert epochs['0']['subject'] == '(noop)'
+        assert epochs['0']['msgid'] == '(noop)'
+
+    def test_fallback_to_first_noop_commit_does_not_crash(self, tmp_path: Path) -> None:
+        repo = InboxRepo(tmp_path / 'test-feed')
+        rm_commit, other_commit = repo.add_many(
+            [
+                (b'deleted content\n', WHEN, 'd'),
+                (b'Subject: Other\nMessage-ID: <other@example.com>\n\nbody\n', WHEN, 'm'),
+            ]
+        )
+        feed = real_feed(repo.feed_dir)
+        feed.save_delivery_info('test-delivery', 0, latest_commit=other_commit)
+        state_file = repo.feed_dir / 'korgalore.test-delivery.info'
+        state = json.loads(state_file.read_text())
+        state['epochs']['0']['subject'] = 'Missing Subject'
+        state['epochs']['0']['msgid'] = '<missing@example.com>'
+        state_file.write_text(json.dumps(state))
+
+        recovered = feed.recover_after_rebase('test-delivery', 0)
+        assert recovered == rm_commit
+        assert read_epochs(feed)['0']['subject'] == '(noop)'
+
+    def test_tree_or_missing_blob_at_m_raises_git_error(self, tmp_path: Path) -> None:
+        """A commit with a subtree or missing loose blob at 'm' is not treated as a no-op."""
+        repo = InboxRepo(tmp_path / 'test-feed')
+        repo.add(b'Subject: seed\nMessage-ID: <seed@example.com>\n\nseed\n', WHEN)
+
+        # Create a commit where 'm' is a tree (directory), not a blob.
+        inner_blob = repo._git('hash-object', '-w', '--stdin', stdin=b'nested file\n')
+        inner_tree = repo._git('mktree', stdin=f'100644 blob {inner_blob}\tentry\n'.encode())
+        outer_tree = repo._git('mktree', stdin=f'040000 tree {inner_tree}\tm\n'.encode())
+        tree_commit = repo._git('commit-tree', outer_tree, '-m', 'tree at m')
+
+        # Create a commit with a loose blob at 'm', then delete the loose object from disk.
+        bad_commit = repo.add(b'Subject: corrupt loose blob\n\nunique-missing-blob-payload\n', WHEN)
+        missing_blob = repo._git('rev-parse', f'{bad_commit}:m')
+        loose_path = repo.gitdir / 'objects' / missing_blob[:2] / missing_blob[2:]
+        loose_path.unlink()
+
+        feed = real_feed(repo.feed_dir)
+        with pytest.raises(GitError):
+            feed.read_commit_message(0, tree_commit)
+        with pytest.raises(GitError):
+            feed.read_commit_message(0, bad_commit)
+
+    def test_parse_rev_list_with_dates_ignores_commit_headers(self, tmp_path: Path) -> None:
+        """_parse_rev_list_with_dates handles standard 'commit <sha>' header lines."""
+        repo = InboxRepo(tmp_path / 'test-feed')
+        feed = real_feed(repo.feed_dir)
+        sha1 = 'a' * 40
+        sha2 = 'b' * 40
+        output = (
+            f'commit {sha1}\n{sha1} 2026-01-15 12:00:00 +0000\ncommit {sha2}\n{sha2} 2026-01-16 13:30:00 +0000\n'
+        ).encode()
+
+        commits = feed._parse_rev_list_with_dates(0, output)
+
+        assert commits == [sha1, sha2]
+        assert feed._commit_date_cache == {
+            (0, sha1): '2026-01-15 12:00:00 +0000',
+            (0, sha2): '2026-01-16 13:30:00 +0000',
+        }
+
+    def test_get_subject_and_retry_on_noop_commit(self, tmp_path: Path) -> None:
+        """Expiring/retrying an old failed no-op commit clears .failed without rewinding .info."""
+        repo = InboxRepo(tmp_path / 'test-feed')
+        rm_commit, head_commit = repo.add_many(
+            [
+                (b'deleted body\n', WHEN, 'd'),
+                (b'Subject: Head msg\nMessage-ID: <head@example.com>\n\nbody\n', LATER, 'm'),
+            ]
+        )
+        lore_feed = repo.feed()
+        lore_feed.save_delivery_info('lkml-deliv', 0, latest_commit=head_commit)
+        lore_feed.mark_failed_delivery('lkml-deliv', 0, rm_commit)
+
+        assert lore_feed.get_subject_at_commit(0, rm_commit) == '(noop)'
+
+        lore_feed.feed_lock()
+        retry_failed_commits(repo.feed_dir, lore_feed, MagicMock(), ['INBOX'], 'lkml-deliv')
+
+        assert lore_feed.get_failed_commits_for_delivery('lkml-deliv') == []
+        epochs = read_epochs(lore_feed, delivery='lkml-deliv')
+        assert epochs['0']['last'] == head_commit
diff --git a/tests/test_pull.py b/tests/test_pull.py
index 1ebeadc..f22e97b 100644
--- a/tests/test_pull.py
+++ b/tests/test_pull.py
@@ -649,7 +649,7 @@ class TestDeliverBadObjectCommit:
     def test_bad_object_during_retry_records_failure(self) -> None:
         """deliver_commit marks a bad-object commit as failed, not crashed."""
         feed = MagicMock()
-        feed.is_noop_commit.side_effect = GitError('Bad object: deadbeef')
+        feed.read_commit_message.side_effect = GitError('Bad object: deadbeef')
 
         result = deliver_commit('test-delivery', MagicMock(), feed, 0, 'deadbeef' * 5, ['label'], was_failing=True)
 
@@ -671,12 +671,14 @@ class TestRetryNoopDoesNotRewindPointer:
     def test_noop_retry_passes_was_failing(self) -> None:
         """deliver_commit passes was_failing to mark_successful_delivery for noops."""
         feed = MagicMock()
-        feed.is_noop_commit.return_value = True
+        feed.read_commit_message.return_value = None
 
         result = deliver_commit('test-delivery', MagicMock(), feed, 0, 'abc123', ['label'], was_failing=True)
 
         assert result == SKIPPED_NOOP_COMMIT
-        feed.mark_successful_delivery.assert_called_once_with('test-delivery', 0, 'abc123', was_failing=True)
+        feed.mark_successful_delivery.assert_called_once_with(
+            'test-delivery', 0, 'abc123', was_failing=True, is_noop=True
+        )
 
 
 class TestDeliveryRulesExecution:
@@ -687,8 +689,7 @@ class TestDeliveryRulesExecution:
 
         feed = MagicMock()
         feed.feed_key = 'lkml'
-        feed.is_noop_commit.return_value = False
-        feed.get_message_at_commit.return_value = (
+        feed.read_commit_message.return_value = (
             b'From: alice@example.com\r\nTo: bob@kernel.org\r\nMessage-ID: <m1@example.org>\r\n\r\nBody'
         )
         target = MagicMock()
@@ -703,8 +704,7 @@ class TestDeliveryRulesExecution:
 
         feed = MagicMock()
         feed.feed_key = 'lkml'
-        feed.is_noop_commit.return_value = False
-        feed.get_message_at_commit.return_value = (
+        feed.read_commit_message.return_value = (
             b'From: alice@example.com\r\nTo: list@vger.kernel.org\r\nMessage-ID: <m2@example.org>\r\n\r\nBody'
         )
         target = MagicMock()
@@ -719,8 +719,7 @@ class TestDeliveryRulesExecution:
         from korgalore.rules import parse_rules
 
         feed = _make_feed('lkml')
-        feed.is_noop_commit.return_value = False
-        feed.get_message_at_commit.return_value = (
+        feed.read_commit_message.return_value = (
             b'From: dev@example.org\r\n'
             b'To: me@kernel.org\r\n'
             b'Subject: [PATCH] Fix bug\r\n'
@@ -730,8 +729,7 @@ class TestDeliveryRulesExecution:
         feed.get_latest_commits_for_delivery.return_value = [(0, 'c1')]
 
         tracked_feed = _make_feed('track-abc')
-        tracked_feed.is_noop_commit.return_value = False
-        tracked_feed.get_message_at_commit.return_value = (
+        tracked_feed.read_commit_message.return_value = (
             b'From: dev@example.org\r\nTo: me@kernel.org\r\nMessage-ID: <reply@example.org>\r\n\r\nBody'
         )
         tracked_feed.get_failed_commits_for_delivery.return_value = [(0, 'retry-1')]

-- 
2.56.1.987.g2ec0ab4260-goog

