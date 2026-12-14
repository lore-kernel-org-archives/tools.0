Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276095;
	b=2I5qaXr+cJzokZU59vuM4C4Q1hBHr2f8dxbGyPNZSO1TpaEKfBV/hBmnkenwPG9ksy+J
	 InjWxG0Dtzszjs/+p20EQ5pe+or06Xj0cM2NzMy3o8HmNLxFDXc5VJKBWqEtYb1rYqJF7
	 qJWmPUpXfyXt3VxucQyLPicJzw0ybEE6dC80qMHX6qjr0Xw3T50CSCwq05cvBtyJugzHG
	 IW4bdAss+iA5ZSmVpTIymocGObctQneR6DkNCCDGGs2t60U7tvO4v3qd0MbtLM00pOAlz
	 PK+7a2QgoTxRHUtIKtDWsLRlIbAzQiGCanG//ZYm3oEIvy2bdICuiggRcxwYoxD6POg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276095;
	h=Received:Delivered-To:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fTnMH/zqYbkiGPBwXxXZSLPVWmMFdALSpG0Rfd2RCGI=;
	b=0mmCcwMzqcQZq5HIfzQ2iVWpkuy39ujb50flftNj2t351l0RzyRAjcvm5M4a23uG1qgK
	 epZoxmucEAkxcrCdXHVlFVyZ1FAM5BGvt0GYYaC667LTJnZK+2cJryvWshHZsidlr/Mge
	 2kEeiX8Uq8+MNCVj6hJdYJGTfhdAlzNqY09eKJM4qhHAqCq6wWaGMPPTMcmcf4OK13fxA
	 wiP1atJLmszU9HJo63ok+iJg5eoOI0tUFHGmu+ydkyf6M/NdUiNxFQK65ikklUZFHHNNo
	 615LbDsnR8B4ck5DVRyEdn/W4TaiVEViwPFtnfbYzJiuC12CvLRp5ccXkZ10nnjqf2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJcvJJVG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F12F606A31D
	for <tools@linux.kernel.org>; Mon, 14 Dec 2026 19:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJcvJJVG
Received: by smtp.kernel.org (Postfix)
	id 19A1D1F01564; Mon, 14 Dec 2026 19:21:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441C91F00936;
	Mon, 14 Dec 2026 19:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276095;
	bh=fTnMH/zqYbkiGPBwXxXZSLPVWmMFdALSpG0Rfd2RCGI=;
	h=From:Date:Subject:To:Cc;
	b=IJcvJJVGmdt5YriR0kYjaHq41CmkDZ5EGvK7+5fec5a4OMcRVvfz+ib2Do/P+LbaQ
	 sahrd1by7QH1p2hWBopMKRHcRlGn/9WJEURbn2LkEo1Ide34AZQt3d5KbT608QMaPZ
	 rhI/GGiKQp7x1v07FbVdpQmJKcYHXy96y5/6GwwWL2DCjt+WzaQOCyxrTWkdTUgw8z
	 ormxtMEZHClQ/63ULZr8lL5tsayIk9GJt9Nf2EZjFnkVl8SkkHAIFleFTaZ4FcUWMO
	 PRB9w0wq/1M20CQmE86LqqAOOopLxNU4zpBYEncaGFc2GvYTvQHFDXD5xUy9O+mpKm
	 P6JRFCTIjGJKA==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 14 Dec 2026 19:21:30 +0000
Subject: [PATCH b4] review: Add --force-new to track a posting as a
 separate series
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
Message-Id: <20261214-force-new-v1-1-5de403af2def@kernel.org>
X-B4-Tracking: v=1; b=H4sIALpBIGsC/yWMTQqDMBQGryLf2kATQ0CvUrrIz4u+LqIk1RbEu
 xvrcoZhdhTKTAVDsyPTxoXnVEG2Dfxk00iCQ2WohzJSSS3inD2JRF+hbG/7GIIxukPtl0yRf//
 XE07jdbuyujf5zzXBcZxczIOScQAAAA==
X-Change-ID: 20261214-force-new-2a9a9fdd6643
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: tools@kernel.org, Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9572; i=broonie@kernel.org;
 h=from:subject:message-id; bh=0TGJE1c+ocj6skT5ItoVM8DrJNBSzK3Blu6D9SRQLHk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVHHfP1Xmy6I3U9e3P4tPO3+Y3nMjyJaHM6NmmrUbnP
 tzNM5nr1VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICbPJORYdHhXdUHE7r3v91n
 G/Eg0+WmxKyYrbd1Oi3/zs87IJZ+zJjhf7a5w2vfsCx1qbmx0bNT79x2uPToWGv3a7u2TZM7lNz
 ieQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

Revision matching can mistake an unrelated posting for an update to a
tracked series.  While we should improve the duplicate detection to
avoid this situation where possible this isn't immediately helpful to
users so provide a --force-new option which lets them force tracking of
a series separately.

Disambiguate conflicting change-ids with a numeric suffix, but reject
duplicate primary message-ids.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 docs/maintainer/review.rst        |  6 ++++++
 src/b4/command.py                 |  5 +++++
 src/b4/man/b4.1                   |  3 ++-
 src/b4/man/b4.1.rst               |  3 ++-
 src/b4/review/tracking.py         | 41 ++++++++++++++++++++++++++++---------
 src/tests/test_review_tracking.py | 43 +++++++++++++++++++++++++++++++++++++++
 6 files changed, 89 insertions(+), 12 deletions(-)

diff --git a/docs/maintainer/review.rst b/docs/maintainer/review.rst
index 5921f981..247e0eb1 100644
--- a/docs/maintainer/review.rst
+++ b/docs/maintainer/review.rst
@@ -61,6 +61,12 @@ B4 fetches the series from lore, discovers all available revisions
 Press ``Ctrl-C`` at any point to cancel the network operation; b4
 exits cleanly with status 130.
 
+If b4 mistakes a posting for a revision of another series, use
+``b4 review track --force-new <msgid>``. This tracks only the selected
+revision, skips revision discovery, and adds a numeric suffix to the
+change-id if it is already in use. It does not duplicate a series already
+tracked by the same cover or first patch message-id.
+
 Tracking unthreaded series
 ^^^^^^^^^^^^^^^^^^^^^^^^^^
 When a submitter sends patches without proper threading (each patch as a
diff --git a/src/b4/command.py b/src/b4/command.py
index 73edeb17..28db5683 100644
--- a/src/b4/command.py
+++ b/src/b4/command.py
@@ -584,6 +584,11 @@ def setup_parser() -> argparse.ArgumentParser:
         default=None,
         help='Project identifier (required if not in an enrolled repository)',
     )
+    sp_rev_track.add_argument(
+        '--force-new',
+        action='store_true',
+        help='Track only this revision as a separate series, skipping revision discovery',
+    )
     sp_rev_track.add_argument(
         '--rethread',
         nargs='+',
diff --git a/src/b4/man/b4.1 b/src/b4/man/b4.1
index b9ea52c4..796173b5 100644
--- a/src/b4/man/b4.1
+++ b/src/b4/man/b4.1
@@ -358,8 +358,9 @@ For options and their descriptions, see \fBb4 review \-\-help\fP and
 .B \fBb4 review enroll\fP
 Enrol the current repository for review tracking.
 .TP
-.B \fBb4 review track <msgid>\fP
+.B \fBb4 review track [\-\-force\-new] <msgid>\fP
 Track a series by its message\-id, URL, or change\-id.
+Use \fB\-\-force\-new\fP to track only this revision as a separate series.
 .TP
 .B \fBb4 review track \-\-rethread <msgid1> <msgid2> [...]\fP
 Track a series that was sent without proper threading by stitching
diff --git a/src/b4/man/b4.1.rst b/src/b4/man/b4.1.rst
index 82c9516e..8a1529bb 100644
--- a/src/b4/man/b4.1.rst
+++ b/src/b4/man/b4.1.rst
@@ -306,8 +306,9 @@ For options and their descriptions, see ``b4 review --help`` and
 ``b4 review enroll``
   Enrol the current repository for review tracking.
 
-``b4 review track <msgid>``
+``b4 review track [--force-new] <msgid>``
   Track a series by its message-id, URL, or change-id.
+  Use ``--force-new`` to track only this revision as a separate series.
 
 ``b4 review track --rethread <msgid1> <msgid2> [...]``
   Track a series that was sent without proper threading by stitching
diff --git a/src/b4/review/tracking.py b/src/b4/review/tracking.py
index 3602d0d5..800e3d90 100644
--- a/src/b4/review/tracking.py
+++ b/src/b4/review/tracking.py
@@ -620,6 +620,7 @@ def cmd_track(cmdargs: argparse.Namespace) -> None:
     # Parse the series identifier (message-id, URL, or change-id)
     # Support reading from stdin if no series_id provided
     rethread = getattr(cmdargs, 'rethread', None)
+    force_new = getattr(cmdargs, 'force_new', False)
     if rethread:
         if cmdargs.series_id:
             logger.critical(
@@ -689,7 +690,7 @@ def cmd_track(cmdargs: argparse.Namespace) -> None:
         wanted_ver = max(lmbx.series.keys())
 
         # Discover all available revisions (newer and older)
-        if b4.can_network:
+        if b4.can_network and not force_new:
             msgs = b4.mbox.get_extra_series(msgs, direction=1, nocache=True)
             if wanted_ver > 1:
                 msgs = b4.mbox.get_extra_series(
@@ -754,16 +755,36 @@ def cmd_track(cmdargs: argparse.Namespace) -> None:
     config = b4.get_main_config()
     linkmask = str(config.get('linkmask', ''))
     conn = get_db(identifier)
-    # The sibling revisions discovered alongside this thread reveal a new
-    # version of a tracked series even when its synthesized change-id and
-    # fingerprint differ from the tracked version (bug 70fe607).
-    discovered: List[Tuple[Optional[str], Optional[str]]] = []
-    for v in sorted(lmbx.series.keys()):
-        v_msgid, _, _ = _raw_revision_ref(
-            lmbx, v, rethreaded=(was_rethreaded and v == revision)
+    if force_new:
+        lmbx.series = {revision: lser}
+        row = conn.execute(
+            'SELECT change_id FROM series WHERE message_id = ?', (message_id,)
+        ).fetchone()
+        if row is not None:
+            conn.close()
+            logger.critical('This message is already tracked as %s', row[0])
+            sys.exit(1)
+        original_id = change_id
+        suffix = 1
+        while conn.execute(
+            'SELECT 1 FROM series WHERE change_id = ?', (change_id,)
+        ).fetchone():
+            suffix += 1
+            change_id = f'{original_id}-{suffix}'
+        existing_change_id = None
+    else:
+        # The sibling revisions discovered alongside this thread reveal a new
+        # version of a tracked series even when its synthesized change-id and
+        # fingerprint differ from the tracked version (bug 70fe607).
+        discovered: List[Tuple[Optional[str], Optional[str]]] = []
+        for v in sorted(lmbx.series.keys()):
+            v_msgid, _, _ = _raw_revision_ref(
+                lmbx, v, rethreaded=(was_rethreaded and v == revision)
+            )
+            discovered.append((getattr(lmbx.series[v], 'fingerprint', None), v_msgid))
+        existing_change_id = find_tracked_series(
+            conn, change_id, fingerprint, discovered
         )
-        discovered.append((getattr(lmbx.series[v], 'fingerprint', None), v_msgid))
-    existing_change_id = find_tracked_series(conn, change_id, fingerprint, discovered)
 
     # The rethreaded revision can't be re-fetched from a single message-id, so
     # its member patches must be recorded under whichever change-id wins.
diff --git a/src/tests/test_review_tracking.py b/src/tests/test_review_tracking.py
index a6769dc5..f3182937 100644
--- a/src/tests/test_review_tracking.py
+++ b/src/tests/test_review_tracking.py
@@ -848,6 +848,49 @@ class TestCmdTrack:
         conn.close()
         assert revs == {2, 3}, f'expected v2+v3 under one change-id, got {revs}'
 
+    @pytest.mark.parametrize('new_id', ['original', 'different'])
+    def test_force_new(self, gitdir: str, new_id: str) -> None:
+        identifier = 'force-new'
+        review_tracking.cmd_enroll(
+            argparse.Namespace(repo_path=gitdir, identifier=identifier)
+        )
+        first = self._make_mock_lore_series(change_id='original')
+        second = self._make_mock_lore_series(
+            revision=2,
+            change_id=new_id,
+            cover_msgid='new@example.com',
+            first_patch_msgid='new-patch@example.com',
+        )
+        with (
+            mock.patch('b4.retrieve_messages', return_value=(None, [mock.Mock()])),
+            mock.patch('b4.LoreMailbox') as mailbox,
+            mock.patch('b4.can_network', False),
+        ):
+            mailbox.return_value.series = {1: first}
+            mailbox.return_value.get_series.return_value = first
+            self._track('cover@example.com', identifier)
+            mailbox.return_value.series = {1: first, 2: second}
+            mailbox.return_value.get_series.return_value = second
+            args = _track_cmdargs(
+                identifier, series_id='new@example.com', force_new=True
+            )
+            with (
+                mock.patch('b4.can_network', True),
+                mock.patch('b4.mbox.get_extra_series') as extra,
+            ):
+                review_tracking.cmd_track(args)
+                extra.assert_not_called()
+            with pytest.raises(SystemExit) as exc:
+                review_tracking.cmd_track(args)
+            assert exc.value.code == 1
+
+        expected_id = 'original-2' if new_id == 'original' else new_id
+        conn = review_tracking.get_db(identifier)
+        for table in ('series', 'revisions'):
+            rows = conn.execute(f'SELECT change_id, revision FROM {table}').fetchall()
+            assert {tuple(row) for row in rows} == {('original', 1), (expected_id, 2)}
+        conn.close()
+
     def _track(self, series_id: str, identifier: str) -> None:
         review_tracking.cmd_track(
             argparse.Namespace(

---
base-commit: f147aca922b2794175ed72a31df6a15a6f57d471
change-id: 20261214-force-new-2a9a9fdd6643

Best regards,
--  
Mark Brown <broonie@kernel.org>

