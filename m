Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933161;
	b=GIX2ikpKQ2EpA77P8KPvqRGICzrTXa8wr06reqEWv3Zz6gczHuMtT1hzSWYy/iO2TQFV
	 8Sm9KgahuKsQlxnupKFl3bw39bSLZ6TgjarC8yYXVKOP9eaI5acnbyyPjcCj6iPQct7ln
	 5v2KMzk5beX5GCSfqgvYMOjc6YK392jLQYdvWwgbKVjR195x3HW04oqUFWThMCRH+vWyF
	 1oBOz+j1d1aAYlaJX67MBIyOQEELOgOK8SMOnKk5N9XnS3TEqGAABgWaVTyp47uOLQCzZ
	 cG5oVqKSMl3Ygr7gQ0hDHzyY7cvovYFgdJgHf1Ohjjj0hA5V9+loBjnPpEj0OQ2CNjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933161;
	h=Received:Delivered-To:Received:DMARC-Filter:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WsIgpYPKN0tWiFeMXemiw7fVL3AKe+GNSHjM3t0F6+w=;
	b=faDR8HXadWBGiN+kTCa/U9Tm3wgFYtf7c5ID6bNbmov1Rn4D27oL9/koRzAtYqCk+jvf
	 K1//eGQp34DKaVVSLgXZvS7oA7MB6VjIk/g4hrQhvF8jMKlHDa8sZaAt+YHFfm24GN8U1
	 LZEqTMgW5MI0ZYIiQediFOT7saPeUAsrfIrbylaIDVNKIk1kqqd+HvnPG94O68O2lhb3E
	 Uta4JR+bbTJT+EOLm1YH40m2LIMrbBW1XzWoXIfbxd0YmvP92ZYu7cVOfMzuTvsZeSHND
	 Z79BPQ3j+49WYMc5DguYe0pOwFVF48cdDl6pNt3U6F077ZZDn7okJUuQnabjtH1zZCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p3pjiXzf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED36606A33A
	for <tools@linux.kernel.org>; Thu, 10 Dec 2026 20:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p3pjiXzf
Received: by smtp.kernel.org (Postfix)
	id 2CF951F00A04; Thu, 10 Dec 2026 20:06:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=95.215.58.115
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796933159;
	b=NZ5Q5B+vBzEfHDZDOYHkFW+BcpcWQeOqs1Ix2zZ2L2QdKHpID6agGzoxZvuTtuEFubEJ
	 8KNID60EuJntTrrUD6fiLJ/gogudGgN8RCejABKZuW0nQ5ZMGX+jC4rTNljY5IKz7piQH
	 MuRv2LxnM0SjTBcNc2qZF7wdbD5kchkyP/of+G2fVjIeHOxWo/bbj5MiQTHtAncnORCPN
	 evPriZoaSF1fdiC/fTM7W1n2vsXpTTnVFfFqAmNb13JU4hD7arL8xXcxuN/FIX61Qgq69
	 LkU/ATnMOXU4DLRITnKThGiyU4QtylJR9kpv6PLcbiGxhnPK27kxwLmCblnOr+SRLYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796933159;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WsIgpYPKN0tWiFeMXemiw7fVL3AKe+GNSHjM3t0F6+w=;
	b=rRIb6m5tbg8iYsk2HQTX0zTKLap7PnezOTIKNxRHgjNm3A9RpD0xn8WXdbMnFP0BT8vF
	 Cft1YQ4GGLZIUxew23Oi+ytpFAGlQt91KukC86gRB/AZ+Wn1Ohq7eNHTPrEQDSm0g/ujS
	 aDmAxUdJrQ4SCb+aUa9/S9jxlYxR1jreNBdsxd1uZw1IsCdNYU2nTgxeTf71N7zbjCxva
	 lRe8k4hXvxMXM3aAhEQQ0Ha6b23N5JGla3Er6u6QPv1sHLeuq/7S17TjEYu+X64rDecEn
	 mDZiiTof60newn88w1fKdlBRXruAzswybkp+zVIW8lRJxIXrTVrZXT8PACqyotgIKZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p3pjiXzf;
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.115
Received: from mta1.migadu.com (out-115.mta1.migadu.com [95.215.58.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 149641F00936
	for <tools@kernel.org>; Thu, 10 Dec 2026 20:05:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p3pjiXzf
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 149641F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: tools@kernel.org
DKIM-Signature: a=rsa-sha256; bh=6UbPpszV9whJ2v3ik2ahYY0oghTPuMyHDV/dhK3OdEI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796933155; v=1; x=1797537955;
 b=p3pjiXzfxDDEGoDEqN452Xg8Z/TC29Kh+pGdmKEIEORmG5YbZfXVGcIoNObMyJGGEzzB6muD
 Zz3l68JMX5YmtRjA+p9bnv1ouYiZaLa3KVTLR4kt/g1HqV9dIerf9ysCvIxnnRSbDqLWcZmpMMv
 WQTh92Lcl4B2d7Ns208lKAsM=
X-Envelope-To: tools@kernel.org
Received: by smtp.migadu.com with ESMTPS id c6c3521f06579eb0;
	Thu, 10 Dec 2026 20:05:55 +0000
X-Mizu-Trace-ID: c6c3521f06579eb0
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
To: tools@kernel.org
Cc: Siratul Islam <siratul.islam@linux.dev>
Subject: [PATCH] review: show follow-up threads in the review sidebar
Date: Fri, 11 Dec 2026 02:04:43 +0600
Message-ID: <20261210200445.30346-1-siratul.islam@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The review sidebar showed all followups as siblings
even followups to followups. This patch reuses the lite viewer's
thread layout for the review sidebar.

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 src/b4/review_tui/_common.py     | 19 +++++++++++++++++++
 src/b4/review_tui/_lite_app.py   | 30 +++++-------------------------
 src/b4/review_tui/_review_app.py | 26 ++++++++++++++++++++------
 src/tests/test_tui_review.py     | 32 +++++++++++++++++++++++++++++++-
 4 files changed, 75 insertions(+), 32 deletions(-)

diff --git a/src/b4/review_tui/_common.py b/src/b4/review_tui/_common.py
index c634d64..951f066 100644
--- a/src/b4/review_tui/_common.py
+++ b/src/b4/review_tui/_common.py
@@ -15,6 +15,7 @@ from typing import (
     Any,
     Callable,
     Dict,
+    Iterator,
     List,
     Optional,
     Protocol,
@@ -137,6 +138,24 @@ if TYPE_CHECKING:
     from b4.review_tui._modals import CheckLoadingScreen
 
 _WorkerResult = TypeVar('_WorkerResult')
+_Node = TypeVar('_Node')
+
+
+def thread_tree_rows(
+    siblings: List[_Node],
+    children: Callable[[_Node], List[_Node]],
+    prefix: Optional[str] = None,
+) -> Iterator[Tuple[_Node, str]]:
+    """DFS-flatten the tree, yielding each node with its tree art."""
+    for i, node in enumerate(siblings):
+        is_last = i == len(siblings) - 1
+        if prefix is None:
+            branch = child_prefix = ''
+        else:
+            branch = prefix + ('\u2514\u2500>' if is_last else '\u251c\u2500>')
+            child_prefix = prefix + ('  ' if is_last else '\u2502 ')
+        yield node, branch
+        yield from thread_tree_rows(children(node), children, child_prefix)
 
 
 def mark_outgoing_seen(
diff --git a/src/b4/review_tui/_lite_app.py b/src/b4/review_tui/_lite_app.py
index 4460b4d..490ca89 100644
--- a/src/b4/review_tui/_lite_app.py
+++ b/src/b4/review_tui/_lite_app.py
@@ -33,6 +33,7 @@ from b4.review_tui._common import (
     run_lore_worker,
     send_suspended,
     suspend_and_edit,
+    thread_tree_rows,
 )
 from b4.review_tui._modals import FollowupReplyPreviewScreen
 
@@ -56,29 +57,6 @@ class ThreadNode:
     is_answered: bool = False
 
 
-def _flatten_tree(
-    roots: List[ThreadNode],
-    prefix: str = '',
-    is_root: bool = True,
-) -> List[ThreadNode]:
-    """DFS-flatten a list of roots into a list with tree_art set."""
-    result: List[ThreadNode] = []
-    for i, node in enumerate(roots):
-        is_last = i == len(roots) - 1
-        if is_root:
-            node.tree_art = ''
-        else:
-            node.tree_art = prefix + ('\u2514\u2500>' if is_last else '\u251c\u2500>')
-        result.append(node)
-        if node.children:
-            if is_root:
-                child_prefix = ''
-            else:
-                child_prefix = prefix + ('  ' if is_last else '\u2502 ')
-            result.extend(_flatten_tree(node.children, child_prefix, is_root=False))
-    return result
-
-
 def build_thread_tree(lmbx: b4.LoreMailbox) -> List[ThreadNode]:
     """Build a flat, DFS-ordered thread list from a LoreMailbox.
 
@@ -111,9 +89,11 @@ def build_thread_tree(lmbx: b4.LoreMailbox) -> List[ThreadNode]:
 
     _sort_recursive(roots)
 
-    flat = _flatten_tree(roots)
-    for i, node in enumerate(flat):
+    flat: List[ThreadNode] = []
+    for i, (node, branch) in enumerate(thread_tree_rows(roots, lambda n: n.children)):
         node.depth = i  # store position for reference
+        node.tree_art = branch
+        flat.append(node)
     return flat
 
 
diff --git a/src/b4/review_tui/_review_app.py b/src/b4/review_tui/_review_app.py
index 6172e4b..064fa7f 100644
--- a/src/b4/review_tui/_review_app.py
+++ b/src/b4/review_tui/_review_app.py
@@ -54,6 +54,7 @@ from b4.review_tui._common import (
     send_suspended,
     suspend_and_edit,
     suspended,
+    thread_tree_rows,
     worker_cancelled,
 )
 from b4.review_tui._modals import (
@@ -110,14 +111,14 @@ class PatchListItem(ListItem):
 class FollowupItem(ListItem):
     """A follow-up entry in the patch list sidebar."""
 
-    def __init__(self, name: str, display_idx: int, msgid: str) -> None:
+    def __init__(self, label: str, display_idx: int, msgid: str) -> None:
         super().__init__()
         self.display_idx = display_idx
         self.msgid = msgid
-        self._display_name = name
+        self._label_text = label
 
     def compose(self) -> ComposeResult:
-        st = Static(f'\u00a0\u00a0\u00a0\u00a0{self._display_name}', markup=False)
+        st = Static(self._label_text, markup=False)
         st.styles.text_style = 'dim'
         yield st
 
@@ -483,10 +484,23 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
         fc_list = self._followup_comments.get(display_idx, [])
         if not fc_list:
             return
-        for e in fc_list:
+        # Entries arrive in date order, which is also the order of siblings.
+        visible = {e['msgid'] for e in fc_list}
+        roots: List[Dict[str, Any]] = []
+        children: Dict[str, List[Dict[str, Any]]] = {}
+        for entry in fc_list:
+            lmsg = entry.get('lmsg')
+            parent = lmsg.in_reply_to if lmsg else None
+            if parent and parent in visible:
+                children.setdefault(parent, []).append(entry)
+            else:
+                roots.append(entry)
+
+        for e, branch in thread_tree_rows(
+            roots, lambda entry: children.get(entry['msgid'], []), prefix='  '
+        ):
             name = str(e.get('fromname') or e.get('fromemail') or '(unknown)')
-            msgid = str(e.get('msgid', ''))
-            lv.append(FollowupItem(name, display_idx, msgid))
+            lv.append(FollowupItem(f'{branch} {name}', display_idx, e['msgid']))
 
     def _refresh_patch_item(self, display_idx: int) -> None:
         """Refresh a single patch list item's label."""
diff --git a/src/tests/test_tui_review.py b/src/tests/test_tui_review.py
index dbe19ba..4cb352a 100644
--- a/src/tests/test_tui_review.py
+++ b/src/tests/test_tui_review.py
@@ -36,7 +36,7 @@ from b4.review_tui._common import filter_range_diff_for_commit
 from b4.review_tui._modals import ConfirmScreen, NoteScreen, SendScreen
 from b4.review_tui._review_app import FollowupItem, PatchListItem, ReviewApp
 
-from .helpers.mail import followup_thread
+from .helpers.mail import followup_thread, make_msg
 from .helpers.tracking import create_review_branch
 from .helpers.tui import (
     CUT_BUFFER,
@@ -1752,6 +1752,36 @@ class TestPatchListItemPreMountStyling:
 class TestLoadFollowupMsgs:
     """What the follow-up pane gets from a thread."""
 
+    @pytest.mark.asyncio
+    async def test_sidebar_groups_replies_under_their_parent(self, gitdir: str) -> None:
+        branch, _shas = _create_review_branch_with_patches(
+            gitdir, 'sidebar-thread', ['patch 1']
+        )
+        app = ReviewApp(_build_session(gitdir, branch))
+        patch_id = app._patches[0]['header-info']['msgid']
+        replies = [('Alice', patch_id), ('Bob', patch_id), ('Carol', 'Alice@x')]
+        msgs = [
+            make_msg(
+                f'{name}@x',
+                'Re: [PATCH] patch 1',
+                from_addr=f'{name} <{name}@x>',
+                in_reply_to=parent,
+                date=f'Fri, 11 Dec 2026 12:0{minute}:00 +0000',
+            )
+            for minute, (name, parent) in enumerate(replies)
+        ]
+        async with app.run_test(size=(120, 30)) as pilot:
+            await pilot.pause()
+            app._load_followup_msgs(msgs)
+            await pilot.pause()
+            rows = app.query_one('#patch-list', ListView).query(FollowupItem)
+            labels = [(row.msgid, static_text(row.query_one(Static))) for row in rows]
+            assert labels == [
+                ('Alice@x', '  \u251c\u2500> Alice'),
+                ('Carol@x', '  \u2502 \u2514\u2500> Carol'),
+                ('Bob@x', '  \u2514\u2500> Bob'),
+            ]
+
     @pytest.mark.asyncio
     async def test_every_reply_loaded(self, gitdir: str) -> None:
         """What each entry holds is covered by TestParseFollowupComments;
-- 
2.56.1

