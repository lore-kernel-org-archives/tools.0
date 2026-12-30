Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627258;
	b=zjkwGqJN+2l1Oj2hjZAbZ+P3nCf2NJsnSJKqUvNgs9KhbTuTrGAOxiKCb5HobMWjHKzF
	 XxqvlzUtY9+QbbTGeCyKo8NjaGi5VkDGwOIHIyzpTSgnxk1aZ4JVM1gF+6dErdVzTpxH3
	 1p266/6c6TTUJB3phgOpJlqM6ZHF2FHzaTwTNBhogVL+k2Q0NFovzdN/UV4CcU5l5ddZP
	 cJLa6Ih3b9oJbXEuQ/DQVdFPSWmXDtUZ1SfR3A6Ekf1TuOiTqHqaTIs85kJSW72USzWUN
	 KcsSsDpWndUZ3z7y2T22xOHrLAuKNG9DrLcp8FP6Qfy5faaQxpCr5F8wEZTxBn0pdPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627258;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Zone-Loop:x-campaign-type:x-transaction-id:x-swg-uid:X-Mailer:
	 Message-ID:x-swg-bid:Feedback-ID:x-campaign-id:x-client-id:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 X-Bm-Milter-Handled:X-Bm-Transport-Timestamp;
	bh=ysleFlPsb2TCL3w2BU45hrW0hNRAgJ3a93njiYYednQ=;
	b=oum2VQIFSsDrVaqPQt27VsSs3xVaE1LZrf3HluQqWrtV+zcUFQFesFhGo6Gj9PF/72La
	 wPfHeu64kogn7huyt1nN++zZKN0aI9Usa9jOMFwmDkuB2yi3QjEJxK9wQLDcmZyuja9l7
	 IQ/WhYcMDOsSp4GzbO3dsDx17gbKFoCNRvoqAijuL+iTxm+SZSil0eO9GoWT+ExKgaMH4
	 zLGosZwFsybfp1dzrcgg+V5dysPFYfQXgTo+qTXbgufpb6OelcNp6SN9T8YoDB7N6GdtC
	 F+x3hwqt0KXVpcbPdUiybCf1Gklk1zYHsuqbX5SchpyPQNTQQp8o28hDrOIdvXBEVZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PN7MLZXr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EA0606A31F
	for <tools@linux.kernel.org>; Wed, 30 Dec 2026 10:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PN7MLZXr
Received: by smtp.kernel.org (Postfix)
	id 88D481F000DA; Wed, 30 Dec 2026 10:40:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.255.28.18
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798627258;
	b=PegVN/NToAkxiS1jfwopbjd3ERFfaDnWd+etYC81Dl+RJqwK4HoSVKB/ZzqUHODjlEa+
	 1Htw+lEYtJCrLx65hZQkYecrYMzgMF1zjIM0WzDAtnGWRPLxywSAojQ+m95+4FZfMpAho
	 JMaZU51y2QcbAXUjWC/0oSEJrt8Q0nkje0/8opT7n3JruW9/TntMLuVsHFLKoEJQSoPuE
	 bm3OYlAoZOTNglvTdSCdl+bil6F1NgW0I92DHwIqC3WYIpBKMdmaE5eIMDp4QD0RqHY+z
	 xfm8DHYzMVMvaAeSM5kqrl6XDDcMOpMudaEysFAvHNLY4aX9PSzjqI2LJ13w0cMdiKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798627258;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:x-campaign-type:
	 x-transaction-id:x-swg-uid:X-Mailer:Message-ID:x-swg-bid:Feedback-ID:
	 x-campaign-id:x-client-id:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=ysleFlPsb2TCL3w2BU45hrW0hNRAgJ3a93njiYYednQ=;
	b=VM/a4TKHuAQXEZNV1ikAHQ853k128O5U6zsyv/1OnC3JjVe4Ubd+BX28730BliTGsW1w
	 3ZkHkd0Ei8OPeJVQDIGYhfPNvP8NxuywUDys8YUxf8zfUMR2ALCvraytbxC3a7+xPzCXL
	 1FV3hm8++APGEVA5yK3K27oiNppdtUuecST5fgYVtjhMoN2c6uw6+T3+Kp2or6aZK0Dt6
	 e9MHYmtN61SY1XmxldJg4CK29rnvYY0cmLwEMHEdErCKFdzsZs6ZL0v01dEpwaJ1cwRDT
	 Z9B0YWz8r2Z79b7wTuUDBftK93YAS1kFWrzRU6YyLEbubaIvfS4OCyGiMraCRpMk/8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PN7MLZXr;
	dmarc=pass header.from=vates.tech;
	spf=pass smtp.mailfrom=swg.vates.tech;
	arc=none smtp.remote-ip=185.255.28.18
Received: from prod-mta-13.swg-srv.net (prod-mta-13.swg-srv.net [185.255.28.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A89861F000D9
	for <tools@kernel.org>; Wed, 30 Dec 2026 10:40:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PN7MLZXr
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A89861F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=vates.tech
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=swg.vates.tech
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=ysleFlPsb2TCL3w2BU45hrW0hNRAgJ3a93njiYYednQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=PN7MLZXrw+bM7/Fre7/UFvEHxF0pi0VBZw5vIzmXrCkxY/Cv5jD8T21dwbdqqA1cILnNcmQKg
 lm32L3nBUERUWK3yKTjVTB3KU48N7B7lcDCupKf7Yc7aJ9aIj107dKtZWQwj0+NloyiUo/RQI1U
 scfSiRGtChtEQe0UAoB9PU5Dx/pe1T87aVf2HT5U2eI7s+tsN9TJ0fW/gtYTP92sY0BWijqfoiz
 lIIR/00OtqAMLiKxk3DIcK6TOHKPfwBVU9LVJATZX0eDdp3J0BkTjnPeTrRY7N6XPCeFzlswgd9
 lWWFeDJ+61uYqup8/ai5aH6Ue4jaGsIQLU5kEGNvgpKg==
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id 1a2c689b7ba0004b69.001
 for <tools@kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 10:40:43 +0000
X-Zone-Loop: 1a797b5676cb7350393e92d5436c63745ff74a8202f1
x-campaign-type: default
x-transaction-id: 71ffec74-9e14-4330-8951-fdbe5798ae5b
x-swg-uid: 01-1be12382-23d5-4e60-9422-3c41d93a2de9
X-Mailer: Sweego
Message-ID:
 <1798627244.8631fc262581453bbf619ec5b2062170.1a2c689b7ba0004b69@vates.tech>
x-swg-bid: 1798627244.8631fc262581453bbf619ec5b2062170.1a2c689b7ba0004b69
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr [2.7.177.32])
	(Authenticated sender: baptiste.le-duc)
	by mail2.vates.fr (Postfix) with ESMTPSA id 3D278920046;
	Wed, 30 Dec 2026 10:40:43 +0000 (UTC)
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Date: Wed, 30 Dec 2026 11:40:38 +0100
Subject: [PATCH b4 2/2] review: tui: allow to send only some of the review
 emails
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
References: <20261230-review-send-select-v1-0-540222732ebc@vates.tech>
In-Reply-To: <20261230-review-send-select-v1-0-540222732ebc@vates.tech>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798627237; l=26245;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=RDNTRLbhmArpoz9XLbUJ4I77Hx1M4KbIJHr5A0o0vvo=;
 b=xhVmF7TNTokNcwhA1N4+nf7kue6cThFMpt2emRu7tW4/j065zK43ThS++89NZ8peI4TRMfWg2
 MO7ivuZ0kgdCP8CJYjdpSDUuaH5Jiyn+JGMpw3n0N7XTq1DDV1qozrb
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798627243335

The send confirmation offers all the unsent emails of a series or none
of them. To send a single reply while another one is not ready yet, the
maintainer has to save the unready draft elsewhere, discard it, send,
and then restore it. Marking the patch as skipped does not help, as
skipped patches still send their replies.

Turn the list of emails in the confirmation into checkboxes. All emails
start selected, so confirming right away sends the same as before. An
email which is held back is not recorded as sent and its draft is not
marked done, so the next send offers it again.

Space now toggles an email rather than scrolling the dialog, and j/k
move between emails. PageUp and PageDown still scroll.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 docs/maintainer/review.rst       |  13 ++++-
 src/b4/review_tui/_modals.py     | 118 +++++++++++++++++++++++++++++----------
 src/b4/review_tui/_review_app.py |  70 ++++++++++++++---------
 src/tests/test_tui_modals.py     |  84 ++++++++++++++++++++++++++--
 src/tests/test_tui_review.py     |  35 ++++++++++--
 5 files changed, 254 insertions(+), 66 deletions(-)

diff --git a/docs/maintainer/review.rst b/docs/maintainer/review.rst
index 989c042..b0cefaf 100644
--- a/docs/maintainer/review.rst
+++ b/docs/maintainer/review.rst
@@ -881,8 +881,8 @@ any unsent replies, comments, or trailers on skipped patches are still
 included when previewing and sending review emails, so you can explain
 why you are not taking a patch. For the same reason, ``H`` keeps
 skipped patches with something left to send in the list, and the send
-confirmation marks their emails as ``(skipped)``. To hold back a draft
-on a skipped patch, delete the draft.
+confirmation marks their emails as ``(skipped)``. To hold one back,
+:ref:`deselect it there <review_send_select>`.
 
 When taking patches via cherry-pick, skipped and landed patches are
 pre-deselected in the patch selection dialog.
@@ -911,6 +911,15 @@ goes out. If you cancel, if sending fails, or if you run with
 review mode, you can also press ``e`` to go to email mode and read the
 emails first.
 
+.. _review_send_select:
+
+**Sending only some of the emails**
+
+The confirmation lists every email with a checkbox, and all of them
+start selected. Move with ``j`` and ``k``, and press ``Space`` to
+deselect an email you do not want to send yet. It stays unsent, a draft
+stays a draft, and the next ``Ctrl-y`` offers it again.
+
 **Follow-up messages**
 
 Press ``f`` to load and display follow-up messages for the series being
diff --git a/src/b4/review_tui/_modals.py b/src/b4/review_tui/_modals.py
index 3018292..3ee46b5 100644
--- a/src/b4/review_tui/_modals.py
+++ b/src/b4/review_tui/_modals.py
@@ -658,22 +658,42 @@ class FollowupReplyPreviewScreen(ModalScreen[Optional[str]]):
         self.dismiss(None)
 
 
-class SendScreen(ModalScreen[str]):
-    """Modal confirmation screen showing a summary of emails to send.
+class SendOption(ListItem):
+    """One email in the send dialog, which can be held back."""
+
+    def __init__(self, summary: Text) -> None:
+        super().__init__()
+        self._summary = summary
+        self.selected = True
+
+    def _content(self) -> Text:
+        return Text.assemble(f'[{"x" if self.selected else " "}] ', self._summary)
+
+    def compose(self) -> ComposeResult:
+        yield Label(self._content(), markup=False)
+
+    def toggle(self) -> None:
+        self.selected = not self.selected
+        self.query_one(Label).update(self._content())
+
+
+class SendScreen(JKListNavMixin, ModalScreen[str]):
+    """Modal confirmation screen to pick which emails to send.
 
     Dismisses with 'send', 'cancel', or 'preview' (show the emails first).
+    *held_back* has the Message-Ids of the emails not to send.
     """
 
+    _list_id = '#send-list'
+
     BINDINGS = [
         Binding('y', 'confirm', 'Confirm'),
         Binding('e', 'preview', 'Show emails'),
         Binding('escape', 'cancel', 'Cancel'),
         Binding('q', 'cancel', 'Cancel', show=False),
-        Binding('j', 'scroll_down', 'Scroll down', show=False),
-        Binding('k', 'scroll_up', 'Scroll up', show=False),
-        Binding('down', 'scroll_down', 'Scroll down', show=False),
-        Binding('up', 'scroll_up', 'Scroll up', show=False),
-        Binding('space', 'page_down', 'Page down', show=False),
+        Binding('space', 'toggle_item', 'Toggle', show=False),
+        Binding('j', 'cursor_down', 'Down', show=False),
+        Binding('k', 'cursor_up', 'Up', show=False),
         Binding('backspace', 'page_up', 'Page up', show=False),
         Binding('pagedown', 'page_down', 'Page down', show=False),
         Binding('pageup', 'page_up', 'Page up', show=False),
@@ -691,6 +711,17 @@ class SendScreen(ModalScreen[str]):
         padding: 1 2;
         overflow-y: auto;
     }
+    #send-list {
+        height: auto;
+        background: $surface;
+    }
+    #send-list SendOption {
+        height: auto;
+        padding-bottom: 1;
+    }
+    #send-list Label {
+        width: 1fr;
+    }
     #send-hint {
         height: 1;
         dock: bottom;
@@ -702,7 +733,7 @@ class SendScreen(ModalScreen[str]):
         self,
         msgs: List[email.message.EmailMessage],
         skipped_msgids: Optional[Set[str]] = None,
-        mark_done: Optional[List[Tuple[str, str]]] = None,
+        mark_done: Optional[List[Tuple[str, str, str]]] = None,
         offer_preview: bool = False,
     ) -> None:
         super().__init__()
@@ -710,9 +741,11 @@ class SendScreen(ModalScreen[str]):
         # Message-Ids of replies to skipped patches, which are easy to
         # forget about since skipped patches are dimmed in the list
         self._skipped_msgids = skipped_msgids or set()
-        # (label, note) of drafts that sending marks done; the note flags
-        # drafts that mean more than "has comments"
+        # (label, note, Message-Id) of drafts that sending marks done; the
+        # note flags drafts that mean more than "has comments". A draft with
+        # nothing to send has no Message-Id.
         self._mark_done = mark_done or []
+        self.held_back: Set[str] = set()
         # Only review mode has an email mode to send the maintainer to
         self._offer_preview = offer_preview
 
@@ -751,35 +784,70 @@ class SendScreen(ModalScreen[str]):
             text.append(f'\n          {", ".join(recip_parts)}')
         return text
 
-    def compose(self) -> ComposeResult:
+    def _title(self) -> Text:
+        """Say what y does with the current selection."""
+        total = len(self._msgs)
+        count = f'{total - len(self.held_back)} of {total}' if self.held_back else ''
+        mark_done = [d for d in self._mark_done if d[2] not in self.held_back]
         text = Text()
-        if self._mark_done:
-            text.append('Mark these as done and send your reply?', style='bold')
+        if mark_done:
+            what = f'send {count} review email(s)' if count else 'send your reply'
+            text.append(f'Mark these as done and {what}?', style='bold')
             text.append('\n')
-            for label, note in self._mark_done:
+            for label, note, _msgid in mark_done:
                 text.append(f'\n  {label}')
                 if note:
                     text.append(f' ({note})', style='bold yellow')
-            text.append('\n')
         else:
-            text.append(f'Send {len(self._msgs)} review email(s)?', style='bold')
+            text.append(f'Send {count or total} review email(s)?', style='bold')
         text.append('\n')
-        for msg in self._msgs:
-            text.append('\n  ')
-            text.append(self._summarise(msg))
-            text.append('\n')
+        return text
+
+    def compose(self) -> ComposeResult:
         with Vertical(id='send-dialog'):
-            yield Static(text, markup=False)
-            hints = ['y send']
+            yield Static(self._title(), id='send-title', markup=False)
+            yield ListView(
+                *[SendOption(self._summarise(msg)) for msg in self._msgs],
+                id='send-list',
+            )
+            hints = ['space toggle', 'y send']
             if self._offer_preview:
                 hints.append('e show emails')
             hints.append('Escape cancel')
             yield Static('  |  '.join(hints), id='send-hint')
 
+    def on_mount(self) -> None:
+        self.query_one('#send-list', ListView).focus()
+
     def _get_dialog(self) -> Vertical:
         return self.query_one('#send-dialog', Vertical)
 
+    def on_list_view_highlighted(self, event: ListView.Highlighted) -> None:
+        # The dialog scrolls, not the list. Its first row brings the title
+        # back into view.
+        if event.list_view.index == 0:
+            self._get_dialog().scroll_home(animate=False)
+        elif event.item is not None:
+            event.item.scroll_visible(animate=False)
+
+    def on_list_view_selected(self, event: ListView.Selected) -> None:
+        """Enter or a click on an email toggles it."""
+        event.stop()
+        self.action_toggle_item()
+
+    def action_toggle_item(self) -> None:
+        lv = self.query_one('#send-list', ListView)
+        item = lv.highlighted_child
+        if lv.index is None or not isinstance(item, SendOption):
+            return
+        item.toggle()
+        self.held_back ^= {str(self._msgs[lv.index]['Message-Id'])}
+        self.query_one('#send-title', Static).update(self._title())
+
     def action_confirm(self) -> None:
+        if len(self.held_back) == len(self._msgs):
+            self.notify('No emails selected')
+            return
         self.dismiss('send')
 
     def action_preview(self) -> None:
@@ -788,12 +856,6 @@ class SendScreen(ModalScreen[str]):
     def action_cancel(self) -> None:
         self.dismiss('cancel')
 
-    def action_scroll_down(self) -> None:
-        self._get_dialog().scroll_down()
-
-    def action_scroll_up(self) -> None:
-        self._get_dialog().scroll_up()
-
     def action_page_down(self) -> None:
         self._get_dialog().scroll_page_down()
 
diff --git a/src/b4/review_tui/_review_app.py b/src/b4/review_tui/_review_app.py
index 6172e4b..79bcf4d 100644
--- a/src/b4/review_tui/_review_app.py
+++ b/src/b4/review_tui/_review_app.py
@@ -1870,8 +1870,17 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
         """
         self._save_tracking()
 
-        drafts: List[Tuple[int, Dict[str, Any]]] = []
-        mark_done: List[Tuple[str, str]] = []
+        to_send = b4.review.collect_review_emails(
+            self._series,
+            self._patches,
+            self._cover_text,
+            self._topdir,
+            self._commit_shas,
+        )
+        msgids = {id(review): str(msg['Message-Id']) for review, msg in to_send}
+
+        drafts: List[Tuple[int, Dict[str, Any], str]] = []
+        mark_done: List[Tuple[str, str, str]] = []
         total = len(self._commit_shas)
         all_targets = [(0, self._series)] + [
             (i + 1, p) for i, p in enumerate(self._patches)
@@ -1879,16 +1888,12 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
         for display_idx, target in all_targets:
             if b4.review._get_patch_state(target, self._usercfg) == 'draft':
                 label = 'cover' if display_idx == 0 else f'{display_idx}/{total}'
-                drafts.append((display_idx, target))
-                mark_done.append((label, b4.review._draft_note(target, self._usercfg)))
+                note = b4.review._draft_note(target, self._usercfg)
+                review = b4.review._get_my_review(target, self._usercfg)
+                msgid = msgids.get(id(review), '')
+                drafts.append((display_idx, target, msgid))
+                mark_done.append((label, note, msgid))
 
-        to_send = b4.review.collect_review_emails(
-            self._series,
-            self._patches,
-            self._cover_text,
-            self._topdir,
-            self._commit_shas,
-        )
         msgs = [msg for _review, msg in to_send]
         if not msgs:
             self.notify('No review data to send.')
@@ -1905,8 +1910,18 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
                 return
             if answer != 'send':
                 return
+            # What was held back stays unsent, and is offered by the next send
+            chosen = [
+                (review, msg)
+                for review, msg in to_send
+                if str(msg['Message-Id']) not in screen.held_back
+            ]
+            chosen_msgs = [msg for _review, msg in chosen]
             sent = send_suspended(
-                self, msgs, patatt_sign=self._patatt_sign, dryrun=self._email_dryrun
+                self,
+                chosen_msgs,
+                patatt_sign=self._patatt_sign,
+                dryrun=self._email_dryrun,
             )
             if sent is None:
                 return
@@ -1914,7 +1929,9 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
                 # Nothing went out, so there is nothing to record. Stamping
                 # sent-revision here would make the next real session treat
                 # these reviews as already sent and offer none of them.
-                self.notify(f'Dry-run: {len(msgs)} review email(s) logged, not sent')
+                self.notify(
+                    f'Dry-run: {len(chosen_msgs)} review email(s) logged, not sent'
+                )
                 return
             self.notify(f'Sent {sent} review email(s).')
 
@@ -1924,12 +1941,13 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
             try:
                 self._reply_sent = True
                 self._tracking['series']['status'] = 'replied'
-                for _idx, target in drafts:
-                    b4.review._set_patch_state(target, self._usercfg, 'done')
+                for _idx, target, msgid in drafts:
+                    if msgid not in screen.held_back:
+                        b4.review._set_patch_state(target, self._usercfg, 'done')
                 # Record what every sent review carried, so that the next
                 # send only carries what is added since.
                 current_rev = int(self._series.get('revision', 1))
-                for review, _msg in to_send:
+                for review, _msg in chosen:
                     b4.review._mark_review_sent(review, current_rev)
                 if not self._save_tracking():
                     # Silence here means the next session offers these reviews
@@ -1938,10 +1956,10 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
                         f'Sent, but could not record it on {self._branch}',
                         severity='warning',
                     )
-                for display_idx, _target in drafts:
+                for display_idx, _target, _msgid in drafts:
                     self._refresh_patch_item(display_idx)
-                self._mark_patches_answered(msgs)
-                mark_outgoing_seen(msgs)
+                self._mark_patches_answered(chosen_msgs)
+                mark_outgoing_seen(chosen_msgs)
                 if self._hide_skipped:
                     # Skipped patches were only listed for the mail they
                     # had left to send
@@ -1950,15 +1968,13 @@ class ReviewApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[None]):
                 logger.debug('Post-send bookkeeping failed: %s', ex, exc_info=True)
                 self.notify(f'Sent, but recording it failed: {ex}', severity='warning')
 
-        self.push_screen(
-            SendScreen(
-                msgs,
-                skipped_msgids=skipped_msgids,
-                mark_done=mark_done,
-                offer_preview=not self._preview_mode,
-            ),
-            _on_send_confirmed,
+        screen = SendScreen(
+            msgs,
+            skipped_msgids=skipped_msgids,
+            mark_done=mark_done,
+            offer_preview=not self._preview_mode,
         )
+        self.push_screen(screen, _on_send_confirmed)
 
     def on_click(self, event: Click) -> None:
         """Detect clicks on follow-up headers or hint gutter markers."""
diff --git a/src/tests/test_tui_modals.py b/src/tests/test_tui_modals.py
index 2a96d8b..217704a 100644
--- a/src/tests/test_tui_modals.py
+++ b/src/tests/test_tui_modals.py
@@ -40,6 +40,7 @@ from b4.review_tui._modals import (
     NoteScreen,
     PriorReviewScreen,
     RevisionChoiceScreen,
+    SendOption,
     SendScreen,
     SetStateScreen,
     SnoozeScreen,
@@ -71,6 +72,15 @@ class ModalTestApp(App[None]):
 
 
 class TestSendScreen:
+    @staticmethod
+    def _text(app: ModalTestApp) -> str:
+        """Return the title and the emails, as the dialog shows them."""
+        return ''.join(
+            static_text(w) + '\n'
+            for w in app.screen.query(Static)
+            if w.id == 'send-title' or isinstance(w.parent, SendOption)
+        )
+
     @pytest.mark.asyncio
     async def test_bcc_count_is_per_message(
         self, monkeypatch: pytest.MonkeyPatch
@@ -92,7 +102,7 @@ class TestSendScreen:
             app.push_screen(SendScreen([with_bcc, without_bcc]))
             await pilot.pause()
 
-            text = static_text(app.screen.query(Static).first())
+            text = self._text(app)
             assert text.count('1 To, 1 Bcc') == 1
             assert text.count('1 To\n') == 1
 
@@ -112,10 +122,26 @@ class TestSendScreen:
             app.push_screen(SendScreen(msgs, skipped_msgids={'<reply2@example.org>'}))
             await pilot.pause()
 
-            text = static_text(app.screen.query(Static).first())
+            text = self._text(app)
             assert 'patch 1 (skipped)' not in text
             assert 'patch 2 (skipped)' in text
 
+    @pytest.mark.asyncio
+    async def test_long_subject_wraps(self) -> None:
+        """A cut off subject would also hide the (skipped) after it."""
+        msg = email.message.EmailMessage()
+        msg['Subject'] = 'Re: [PATCH] ' + 'long subject ' * 10
+        app = ModalTestApp()
+
+        async with app.run_test() as pilot:
+            app.push_screen(SendScreen([msg]))
+            await pilot.pause()
+
+            send_list = app.screen.query_one('#send-list')
+            label = send_list.query_one(Label)
+            assert label.region.width <= send_list.region.width
+            assert label.region.height > 1
+
     @pytest.mark.asyncio
     async def test_drafts_to_mark_done_are_listed(self) -> None:
         """Sending marks every draft as done, so the confirmation names them
@@ -129,18 +155,68 @@ class TestSendScreen:
             app.push_screen(
                 SendScreen(
                     [msg],
-                    mark_done=[('1/3', ''), ('2/3', 'un-marked'), ('3/3', 'NACK')],
+                    mark_done=[
+                        ('1/3', '', ''),
+                        ('2/3', 'un-marked', ''),
+                        ('3/3', 'NACK', ''),
+                    ],
                 )
             )
             await pilot.pause()
 
-            text = static_text(app.screen.query(Static).first())
+            text = self._text(app)
             assert 'Mark these as done and send your reply?' in text
             assert '1/3\n' in text
             assert '2/3 (un-marked)' in text
             assert '3/3 (NACK)' in text
             assert 'Send 1 review email' not in text
 
+    @pytest.mark.asyncio
+    async def test_hold_back_an_email(self) -> None:
+        """Space holds an email back and picks it again.  The title follows,
+        and does not claim a held back draft will be marked done."""
+        msgs = []
+        for n in (1, 2):
+            msg = email.message.EmailMessage()
+            msg['Subject'] = f'Re: [PATCH {n}/2] patch {n}'
+            msg['Message-Id'] = f'<reply{n}@example.org>'
+            msgs.append(msg)
+        app = ModalTestApp()
+        answers: List[Optional[str]] = []
+
+        async with app.run_test() as pilot:
+            screen = SendScreen(
+                msgs,
+                mark_done=[
+                    ('1/2', '', '<reply1@example.org>'),
+                    ('2/2', '', '<reply2@example.org>'),
+                ],
+            )
+            app.push_screen(screen, answers.append)
+            await pilot.pause()
+            assert 'Mark these as done and send your reply?' in self._text(app)
+
+            await pilot.press('space')
+            await pilot.pause()
+            text = self._text(app)
+            assert 'Mark these as done and send 1 of 2 review email(s)?' in text
+            assert '  1/2' not in text
+            assert '  2/2' in text
+            assert '[ ] Subject: Re: [PATCH 1/2] patch 1' in text
+            assert '[x] Subject: Re: [PATCH 2/2] patch 2' in text
+
+            # With nothing selected, y must neither send nor close the dialog
+            await pilot.press('j', 'space', 'y')
+            await pilot.pause()
+            assert app.screen is screen
+            assert answers == []
+
+            await pilot.press('space', 'y')
+            await pilot.pause()
+
+        assert answers == ['send']
+        assert screen.held_back == {'<reply1@example.org>'}
+
     @pytest.mark.asyncio
     @pytest.mark.parametrize(
         'offer_preview,key,result',
diff --git a/src/tests/test_tui_review.py b/src/tests/test_tui_review.py
index c4dae1e..50111be 100644
--- a/src/tests/test_tui_review.py
+++ b/src/tests/test_tui_review.py
@@ -18,7 +18,7 @@ import json
 import os
 import pathlib
 import shlex
-from typing import Any, Callable, Dict, List, Optional, Tuple
+from typing import Any, Callable, Dict, List, Optional, Sequence, Tuple
 from unittest import mock
 
 import pytest
@@ -1156,13 +1156,15 @@ class TestSendBookkeeping:
         reviews: Optional[List[Dict[str, Any]]] = None,
         check: Optional[Callable[[ReviewApp], None]] = None,
         answer: str = 'send',
+        hold_back: Sequence[int] = (),
         **patches: Any,
     ) -> Tuple[List[str], bool, List[Dict[str, Any]]]:
         """Drive action_send with staged reviews and a send that succeeds.
 
         *reviews* are my reviews, one per patch; by default a single patch
         with a reply and a trailer.  *check* looks at the app once the send
-        is over.  *answer* is what the maintainer picks in SendScreen.
+        is over.  *answer* is what the maintainer picks in SendScreen, after
+        deselecting the emails at the *hold_back* positions.
         *patches* are extra mock.patch.object() keyword targets on
         the app.
         Returns (notification texts, app still running, patches after send).
@@ -1197,11 +1199,13 @@ class TestSendBookkeeping:
                 # SendScreen is a confirmation dialog; answer it for the test.
                 def _confirm(screen: Any, callback: Any = None) -> None:
                     assert callback is not None
+                    for pos in hold_back:
+                        screen.held_back.add(str(screen._msgs[pos]['Message-Id']))
                     callback(answer)
 
                 stack.enter_context(mock.patch.object(app, 'push_screen', _confirm))
                 stack.enter_context(mock.patch('b4.get_smtp', return_value=(None, 'm')))
-                stack.enter_context(
+                self.send_mail = stack.enter_context(
                     mock.patch('b4.send_mail', return_value=0 if dryrun else 1)
                 )
                 stack.enter_context(
@@ -1346,10 +1350,31 @@ class TestSendBookkeeping:
                 dryrun=dryrun,
             )
         assert not any('Still in draft' in t for t in texts)
-        assert screen.call_args.kwargs['mark_done'] == [('1/2', '')]
+        assert [d[:2] for d in screen.call_args.kwargs['mark_done']] == [('1/2', '')]
         assert any(t.startswith('Sent ') for t in texts) == sent
         assert self._states(patches) == states
 
+    @pytest.mark.asyncio
+    async def test_held_back_email_stays_unsent(self, gitdir: str) -> None:
+        """Only the selected email goes out.  The other one is still a draft,
+        is not recorded as sent, and is what the next send offers."""
+        texts, _running, patches = await self._send(
+            gitdir,
+            'send-held-back',
+            reviews=[{'reply': 'Not yet'}, {'reply': 'Send this'}],
+            hold_back=[0],
+        )
+        assert texts == ['Sent 1 review email(s).']
+        (call,) = self.send_mail.call_args_list
+        (msg,) = call.args[1]
+        assert 'patch 2' in msg['Subject']
+        assert self._states(patches) == ['draft', 'done']
+        my_email = str(b4.get_user_config()['email'])
+        held, sent = (p['reviews'][my_email] for p in patches)
+        assert held == {'reply': 'Not yet'}
+        assert b4.review._has_unsent(held)
+        assert not b4.review._has_unsent(sent)
+
     @pytest.mark.asyncio
     async def test_deliberate_drafts_are_flagged(self, gitdir: str) -> None:
         """A draft the maintainer un-marked, or one holding a NACK, is more
@@ -1369,7 +1394,7 @@ class TestSendBookkeeping:
                     {'reply': 'Half a thought'},
                 ],
             )
-        assert screen.call_args.kwargs['mark_done'] == [
+        assert [d[:2] for d in screen.call_args.kwargs['mark_done']] == [
             ('1/3', 'un-marked'),
             ('2/3', 'NACK'),
             ('3/3', ''),

-- 
2.56.1

