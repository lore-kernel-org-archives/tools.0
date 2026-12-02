Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796202211;
	b=Fhu9YP6TwLjgR1CtKGIsSjG7R63EHE/ah9tLVEvO1CDo3yI59MpU+TwXCd3GZdpKGcDj
	 IPQhSY+G4AEK2U8dClMJEd1dfa77s2X8JwYY1xic3uRRH8n41A7DjIWozN0AB7S+Uu0PI
	 vilBFoKubLqjvs0uGpEKmQ8nkd5xdvECO17O2bG5e7Z6wgoj+JVjk9i2cJah6bv1ZLzKJ
	 YUMj8W24EFF0eyKmzSUMLyH422UR1ot20M2/iTGAk+RH+UPHByub+f/y5HQDby0FiqSrF
	 s8Wj9yNqlJju3xMyen6dgYBZBOVHnVlMM9ahlb8ScrckIUU5FYrA0hBGfh6vB7VPlsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202211;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Zone-Loop:x-campaign-type:x-transaction-id:x-swg-uid:X-Mailer:
	 Message-ID:x-swg-bid:Feedback-ID:x-campaign-id:x-client-id:
	 X-Originating-IP:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=C5yozTO7F+kJRswBkOHpLi4T/Y9TYXouNF/dQfddd8U=;
	b=SdeRoop5zKPuvLXyDGkdjdo80Dl2ypHluhsK8omMYkSo4dJqdDtT0C6ImaYCte+ZYscy
	 Q/EH6MVbP7rpTimaE6uYtL7yQ6E1omq5+7oEPXZbdXZAt0KBRK9PutBv48BkKh7BrKpQJ
	 APpngi/eOpoQjJ7pJ7FYnXHjozdIGIdt3QQvseuAXflxCa8YPjv2jUmoVY0PlHJHto3wy
	 YLT67NowAyOPrIZU/IVzA2dsARj1JAERwcSmqAJiDbOEulGsaslkFMnA0abjyeuMs08a+
	 BzX0S3Ecg2KTdqvi9X8NgdEwt8Gcfi+3RRMEYQAYZvZJs0oHKloC+jrDZSJoAeuXqtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=XSx5uCB9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA3D606A683
	for <tools@linux.kernel.org>; Wed,  2 Dec 2026 09:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=XSx5uCB9
Received: by smtp.kernel.org (Postfix)
	id 579CD1F00897; Wed,  2 Dec 2026 09:03:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.255.28.35
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796202210;
	b=Pph9FAcbjkVYLIoykoP8JBCSVCvq6BPCy3pirv8/hEczPYIawe+nyT2bg3g09QvT4AHc
	 Um4dKdmPLWq/HcvT9OrRxAlzYTo4x6uvvcaQmcZA1doTwSZS8Rn3fhH/RAJLXhJN7hK62
	 xbOl18k9YtBZWtQJO+CRB8+gDopqjmoA3n8o5rAbPeeqmdz8l+lan6A+iRZSdESInGdBC
	 Lyt0hzdvBnK60lEaq0L3G/YKIn8KivqCNAJel09gTtcNPW8LwQm/0SIfyQr0G66fj1HWI
	 lzglkRmP4KQ+/xGp0Lp817ZnqnQbVVo3is5wCqW2dsR8fuDFwH6nDpDQYS0xMfZeXMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796202210;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:x-campaign-type:
	 x-transaction-id:x-swg-uid:X-Mailer:Message-ID:x-swg-bid:Feedback-ID:
	 x-campaign-id:x-client-id:X-Originating-IP:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:
	 X-Bm-Milter-Handled:X-Bm-Transport-Timestamp;
	bh=C5yozTO7F+kJRswBkOHpLi4T/Y9TYXouNF/dQfddd8U=;
	b=EhPpk6l8sEwoF3JPx7p5MODOJuPqNe4M8919Z+rzoQjy7hFkRXqniRCGhudwhOrwTq/t
	 nwIjDbkRj9MMCddJQBsGw2D7AXx3OsHUKMb3zgo2Ox3v7/9V2o51+Sh+5Ukue9lVU+cHP
	 KevnqpWJwmKP0R9yszDJ+8clgFP0ujtyiTPTINJf1HI6O5/3OWn034AjF8+/1TESJx2ZC
	 HZH5+D8yUH3kK4PrZHCxMYtxiZ7nxijBs81odMEi4osxK/Q+0o1NXqhsrvNjhyujil2vb
	 TZkD4Sx961VezWaKCo8RHPb4r5nLzmbybrRgftGgzRgCQ+nZ2t0OLqumcakybr60uVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=XSx5uCB9;
	dmarc=pass header.from=vates.tech;
	spf=pass smtp.mailfrom=swg.vates.tech;
	arc=none smtp.remote-ip=185.255.28.35
Received: from prod-mta-13-02.swg-srv.net (prod-mta-13-02.swg-srv.net [185.255.28.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 169961F0093B
	for <tools@kernel.org>; Wed,  2 Dec 2026 09:03:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=XSx5uCB9
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 169961F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=vates.tech
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=swg.vates.tech
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=C5yozTO7F+kJRswBkOHpLi4T/Y9TYXouNF/dQfddd8U=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=XSx5uCB9r4KdiLtp/TPFaGw/EbTwv7kSb3jDe3TcZqvjwLhklD5vcq2HdyEY6fdfEO0wRCwjV
 gHJ63GXzZfYdNU9hvNzXfbfKoRL67RdbeoUk7IZmhGAzgnMJ/DBUO9ipTgtaOcDJ8LCLJ+T2PSa
 Wt8iElxvh0R/ylmC5WAnFHCg3uYmfjmxoT6h+oQSv723Rgn0aF57/tBPiKw80q3AV/hv9DAyW4X
 nFtyIS2Fzp+x1kLa+/OIqKIdlH0aNnNcJNSdHwtAIIwQWCjboenAKiOT3ka8HQPUn4+0GN6KdfY
 UyDvtu/h1eDWQjQaq8VruYN/3ni0gGFDLZiFVgYsCK8Q==
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id 1a235fe5529000637a.001
 for <tools@kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 09:03:10 +0000
X-Zone-Loop: fd3064190c6ad43ab89398ef2c5efe2dcccc3ce6f00e
x-campaign-type: default
x-transaction-id: 3a153a19-eb71-489a-be4e-5e1c8e51ca4e
x-swg-uid: 01-a6037371-ada7-4735-9dad-214739582f59
X-Mailer: Sweego
Message-ID:
 <1796202190.8631fc262581453bbf619ec5b2062170.1a235fe5529000637a@vates.tech>
x-swg-bid: 1796202190.8631fc262581453bbf619ec5b2062170.1a235fe5529000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr [2.7.177.32])
	(Authenticated sender: baptiste.le-duc)
	by mail2.vates.fr (Postfix) with ESMTPSA id 7A0838236B;
	Wed,  2 Dec 2026 10:03:09 +0100 (CET)
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Date: Wed, 02 Dec 2026 10:03:04 +0100
Subject: [PATCH b4] review: append patches that reach lore after the branch
 was created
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2oE+oqi/Ii4m6a2NaAyZ+IDSf
 zfRzYVzOZyFFMlD6dgslPDy6h+hQLdpyM0SLmA/Fqa+7XddGa4S3iwxIox8kwyOkt0M5UNrDPb
 dYIftRCUQEyb/+cVPZA2d/58+7RUu12q1rCjYJglurtddNCPRun4BHhruEJsAAAA=
X-Change-ID: 20261202-review-append-late-patches-9044e813b35f
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202184; l=10720;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=6LQ5nlZ2reNh/4d4C+n/zR4wMof2bb93cCI3wJUddIA=;
 b=a19h/OawDgrmp4/z0KU3uqrjndK9evgVuVsjucp7rx+2O6jmdN2PRJF3VOmMYb30qcJRt4x5B
 D3BifzWoc9zD/quZWumBTuauBDmCQYdh9oukJT34ZmGz9iUwwdD6OVw
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796202189563

A series tracked while its patches are still reaching lore (sent a few
minutes apart, or not archived yet) gets a review branch with only the
patches already there. An update then refreshes the follow-ups of
those patches, but never adds the missing ones, so the branch stays
partial until the series is forgotten and tracked again.

When the tracking data says the series is incomplete, apply the
patches that have arrived since on top of the last patch of the branch
and move the tracking commit on top of them. Only patches following
the ones already on the branch are appended: a gap in the middle would
need the branch to be rebuilt, so it is left as it is.

Assisted-by: claude-opus-5-5
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 src/b4/review/_review.py | 114 ++++++++++++++++++++++++++++++++++++++---------
 src/tests/test_review.py |  44 ++++++++++++++++++
 2 files changed, 137 insertions(+), 21 deletions(-)

diff --git a/src/b4/review/_review.py b/src/b4/review/_review.py
index 28271c0..264a851 100644
--- a/src/b4/review/_review.py
+++ b/src/b4/review/_review.py
@@ -322,6 +322,24 @@ def get_reference_message(lser: 'b4.LoreSeries') -> 'b4.LoreMessage':
     return ref_msg
 
 
+def _patch_meta(pmsg: b4.LoreMessage, linkmask: str) -> Dict[str, Any]:
+    """Build the tracking metadata of one patch of the series."""
+    _gh, _msg, _tr, pbasement, _sig = b4.LoreMessage.get_body_parts(pmsg.body)
+    pmeta: Dict[str, Any] = {
+        'title': pmsg.full_subject,
+        'link': linkmask % pmsg.msgid,
+        'header-info': _collect_reply_headers(pmsg),
+        'followups': _collect_followups(pmsg, linkmask),
+    }
+    if pbasement.strip():
+        # Keep only the notes before the diff (diffstat, changelog, etc.)
+        diff_start = b4.DIFF_RE.search(pbasement)
+        notes = pbasement[: diff_start.start()] if diff_start else pbasement
+        if notes.strip():
+            pmeta['basement'] = notes
+    return pmeta
+
+
 def create_review_branch(
     topdir: str,
     branch_name: str,
@@ -407,24 +425,9 @@ def create_review_branch(
     cover_reply_headers = _collect_reply_headers(clmsg) if clmsg else {}
 
     # Build per-patch metadata
-    patches_meta = list()
-    for pmsg in lser.patches[1:]:
-        if pmsg is None:
-            continue
-        _gh, _msg, _tr, pbasement, _sig = b4.LoreMessage.get_body_parts(pmsg.body)
-        pmeta: Dict[str, Any] = {
-            'title': pmsg.full_subject,
-            'link': linkmask % pmsg.msgid,
-            'header-info': _collect_reply_headers(pmsg),
-            'followups': _collect_followups(pmsg, linkmask),
-        }
-        if pbasement.strip():
-            # Keep only the notes before the diff (diffstat, changelog, etc.)
-            diff_start = b4.DIFF_RE.search(pbasement)
-            notes = pbasement[: diff_start.start()] if diff_start else pbasement
-            if notes.strip():
-                pmeta['basement'] = notes
-        patches_meta.append(pmeta)
+    patches_meta = [
+        _patch_meta(pmsg, linkmask) for pmsg in lser.patches[1:] if pmsg is not None
+    ]
 
     # Build tracking metadata
     tracked_at = datetime.datetime.now(datetime.timezone.utc).isoformat()
@@ -824,6 +827,7 @@ def save_tracking_ref(
     cover_text: str,
     tracking: Dict[str, Any],
     expected_tip: Optional[str] = None,
+    parent: Optional[str] = None,
 ) -> bool:
     """Amend the tracking commit at the tip of a ref without checkout.
 
@@ -834,6 +838,9 @@ def save_tracking_ref(
     With *expected_tip*, the save fails rather than overwrite a branch that
     no longer points there: *tracking* was read from that tip, and anything
     saved since would be lost.
+
+    With *parent*, the tracking commit is put on top of that commit instead,
+    e.g. after patches were appended to the series.
     """
     if not branch.startswith(REVIEW_BRANCH_PREFIX):
         logger.critical(
@@ -842,11 +849,11 @@ def save_tracking_ref(
         return False
     commit_msg = cover_text + '\n\n' + make_review_magic_json(tracking)
     base = expected_tip or branch
-    ecode, out = b4.git_run_command(topdir, ['rev-parse', f'{base}^{{tree}}'])
+    ecode, out = b4.git_run_command(topdir, ['rev-parse', f'{parent or base}^{{tree}}'])
     if ecode > 0:
         return False
     tree = out.strip()
-    ecode, out = b4.git_run_command(topdir, ['rev-parse', f'{base}~1'])
+    ecode, out = b4.git_run_command(topdir, ['rev-parse', parent or f'{base}~1'])
     if ecode > 0:
         return False
     parent = out.strip()
@@ -2883,6 +2890,61 @@ def _prev_thread_msgids(topdir: str, change_id: str) -> Optional[Set[str]]:
     return msgids
 
 
+def _append_arrived_patches(
+    topdir: str,
+    branch: str,
+    lser: b4.LoreSeries,
+    tracking: Dict[str, Any],
+    linkmask: str,
+) -> Optional[str]:
+    """Apply the patches that reached lore after *branch* was created.
+
+    A series tracked while its patches were still arriving gets a branch
+    with only the first of them.  Apply the ones that have arrived since on
+    top of the last patch, add them to *tracking*, and return the new last
+    patch commit for the tracking commit to sit on.  Return None when there
+    is nothing to append, or when the missing patches aren't at the end of
+    the branch: those can't be added without rebuilding it.
+    """
+    patches = tracking.get('patches', [])
+    have = len(patches)
+    links = [linkmask % p.msgid if p else None for p in lser.patches[1 : have + 1]]
+    if links != [m.get('link') for m in patches]:
+        return None
+    arrived = []
+    for pmsg in lser.patches[have + 1 :]:
+        if pmsg is None:
+            break
+        arrived.append(pmsg)
+    if not arrived:
+        return None
+
+    am_msgs = lser.get_am_ready(
+        noaddtrailers=True,
+        cherrypick=list(range(have + 1, have + len(arrived) + 1)),
+    )
+    ifh = io.BytesIO()
+    b4.save_git_am_mbox(am_msgs, ifh)
+    b4.git_fetch_am_into_repo(
+        topdir,
+        ambytes=ifh.getvalue(),
+        at_base=f'{branch}~1',
+        origin=tracking.get('series', {}).get('link'),
+        am_flags=['-3'],
+    )
+    ecode, out = b4.git_run_command(topdir, ['rev-parse', 'FETCH_HEAD^{}'])
+    if ecode > 0:
+        raise RuntimeError('Unable to resolve FETCH_HEAD')
+
+    patches.extend(_patch_meta(pmsg, linkmask) for pmsg in arrived)
+    tracking['patches'] = patches
+    tracking['series']['complete'] = len(patches) == lser.expected
+    logger.info(
+        'Appended %d patch(es) that reached lore late to %s', len(arrived), branch
+    )
+    return out.strip()
+
+
 def update_series_tracking(
     series: Dict[str, Any],
     identifier: str,
@@ -3106,6 +3168,16 @@ def update_series_tracking(
             result['error'] = f'Could not find series v{wantver} in retrieved messages'
             return result
 
+        new_tip = None
+        if not t_series.get('complete', True):
+            try:
+                new_tip = _append_arrived_patches(
+                    topdir, branch, lser, tracking, linkmask
+                )
+            except (Exception, SystemExit) as ex:
+                result['error'] = f'Could not append late patches to {branch}: {ex}'
+                return result
+
         # Collect fresh cover followups
         clmsg = (
             lser.patches[0] if lser.has_cover and lser.patches[0] is not None else None
@@ -3160,7 +3232,7 @@ def update_series_tracking(
             logger.debug('Could not refresh known-revisions: %s', ex)
 
         # Save using ref update (no checkout needed)
-        if not save_tracking_ref(topdir, branch, cover_text, tracking):
+        if not save_tracking_ref(topdir, branch, cover_text, tracking, parent=new_tip):
             result['error'] = 'Error saving tracking data'
             return result
 
diff --git a/src/tests/test_review.py b/src/tests/test_review.py
index 3edc47d..00ba451 100644
--- a/src/tests/test_review.py
+++ b/src/tests/test_review.py
@@ -3,8 +3,10 @@ import copy
 import email.message
 import email.utils
 import importlib.util
+import io
 import json
 import logging
+import mailbox
 import os
 from typing import Any, Dict, Iterator, List, Optional, Tuple, Union
 from unittest import mock
@@ -5654,3 +5656,45 @@ class TestCreateReviewBranchNoCheckout:
         with pytest.raises(SystemExit):
             self._create(gitdir, branch, sideways.strip())
         assert not b4.git_branch_exists(gitdir, branch)
+
+
+def test_update_appends_patches_that_arrived_late(sampledir: str, gitdir: str) -> None:
+    """Patches that reach lore after the review branch was created are
+    appended to it by the next update instead of being left out for good."""
+    msgs = list(mailbox.mbox(os.path.join(sampledir, 'shazam-git1-just-series.mbox')))
+
+    def _series(count: int) -> 'b4.LoreSeries':
+        lmbx = b4.LoreMailbox()
+        for msg in msgs[: count + 1]:
+            lmbx.add_message(msg)
+        lser = lmbx.get_series(1)
+        assert lser is not None
+        return lser
+
+    linkmask = 'https://example.com/%s'
+    partial = _series(2)
+    assert not partial.complete
+    ifh = io.BytesIO()
+    b4.save_git_am_mbox(partial.get_am_ready(noaddtrailers=True), ifh)
+    b4.git_fetch_am_into_repo(gitdir, ambytes=ifh.getvalue(), at_base='HEAD')
+    branch = 'b4/review/late-patches'
+    review.create_review_branch(
+        gitdir, branch, 'HEAD', partial, 'https://example.com/x', linkmask
+    )
+
+    cover_text, trk = review.load_tracking(gitdir, branch)
+    tip = _review._append_arrived_patches(gitdir, branch, _series(4), trk, linkmask)
+    assert tip is not None
+    assert review.save_tracking_ref(gitdir, branch, cover_text, trk, parent=tip)
+
+    _cover, trk = review.load_tracking(gitdir, branch)
+    assert [p['title'] for p in trk['patches']] == [m['Subject'] for m in msgs[1:]]
+    assert trk['series']['complete']
+    ecode, out = b4.git_run_command(gitdir, ['log', '--format=%s', f'HEAD..{branch}~1'])
+    assert ecode == 0
+    assert out.splitlines() == [
+        'Minor typo changes imitation',
+        'Add some paragraphs to lipsum',
+        'Add more lines to file 1',
+        'Remove line 2 from file2',
+    ]

---
base-commit: 9efdc3c47439006a0bd2e34e976c3c009bea3418
change-id: 20261202-review-append-late-patches-9044e813b35f

Best regards,
--  
Baptiste Le Duc <baptiste.le-duc@vates.tech>

