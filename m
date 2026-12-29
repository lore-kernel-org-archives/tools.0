Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798559674;
	b=euyKWwpFLU035XuttvQpuCzlJIbW8iIx0ao8O63PBnHnQYDPaIkTN3fZ7MyTJPbIkKnI
	 dXx/H7wRAE0wUcaA5+K5NAYIxnliSzcjT/HG7+JD/5R9NdTyetI4gctQa1mU8CMjkvY5S
	 +mJUWYQDLz/S3llBT5+GMgygpNqZSTutJt+AFuw/8Fv4lgUfRHvRmElDfAmKucsG1HAm1
	 CMd+uYJYQqzw0zR97kAK9UsTCBYiRud7q8yn9/YYEalZDOMd66UJxQsfvEJIb9VmtDZnW
	 sMkRZkBYBZqESu/7apOMvnbHX8NtscCiwCbMvQbur83o+pPHXWSALr+y+bzv6M69qRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559674;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Zone-Loop:x-campaign-type:x-transaction-id:x-swg-uid:X-Mailer:
	 Message-ID:x-swg-bid:Feedback-ID:x-campaign-id:x-client-id:Received:
	 From:To:Cc:Subject:Date:MIME-Version:Content-Transfer-Encoding:
	 X-Bm-Milter-Handled:X-Bm-Transport-Timestamp;
	bh=YkZa0GlLT5Xvr8Jfg+TlzXZll67n2HSnzudFcmyCQx0=;
	b=VQjlZkb7p4bW0aiXtg6+99P3joTaL/ahfegzR+mi8Z/ZjAwLZStO822E8HV8CSM8eq3V
	 JbmvUqBd3Bh5n2AyTTYi8t4tNFIiAmgozUnMPxOVaEg9q+kxSMl3iOuA55VMq9mjV36lz
	 EjT1KD8ZqUXN3sJJgroBwJMabRHKS0cECMfnkZBXLjYvRgZQY8LT4KaT99mKhzraqb/cQ
	 CdEb5dg9+t56ssV9VWFaarOkbBDkkvkGNVtAySXHejS4pHMcunrM035fNrJpoAeTrDdvU
	 vetOPXT5Vmpz4y8ioxt3kNv+g+F975gy0ZTNTTwPNBE1LT008PO3wTVOavoC6OXBNzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=oXv5w4cY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E688606A31F
	for <tools@linux.kernel.org>; Tue, 29 Dec 2026 15:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=oXv5w4cY
Received: by smtp.kernel.org (Postfix)
	id D3EFD1F000DA; Tue, 29 Dec 2026 15:54:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.255.28.35
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798559673;
	b=kNNMpoz2OYkiEA+506bjhmNc5QYiVb/OGQKKhZEPZkeriDHi8GzaJYysfslLRPAQfiWj
	 Eo7QCBYA9LwN9fp2aydCBJ18FtGQGwuQQVL8KrnBAH9emTwTiyxAEJfukBPB6sNXYwaQI
	 2wecVzHsmn6+b1uPSvqf1D5KdR5LHbiCwEfoowGdBJQRTKYG/V25/Lss0TLO/eSK6W/hH
	 eQiiShh9z0Umi15pw/5GKES9/XHhZOOyMnQ2AdwlpSoSx60BtYfAhKR5zOKtN6jE7OpiT
	 OmkxiVjQ9nXyk7SJaUEodkaDYqnrpe/5a8iVYqs/EHT+Emq4tfKu7LHlvtOPP7jerIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798559673;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:x-campaign-type:
	 x-transaction-id:x-swg-uid:X-Mailer:Message-ID:x-swg-bid:Feedback-ID:
	 x-campaign-id:x-client-id:Received:From:To:Cc:Subject:Date:
	 MIME-Version:Content-Transfer-Encoding:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=YkZa0GlLT5Xvr8Jfg+TlzXZll67n2HSnzudFcmyCQx0=;
	b=nu7Kfs+fHzQ0GBFbknFWRUTHiMZ7ei1zVhVBsF/8TAta40DuDXCzmOfYp7A+QKlZ0Pat
	 Wvz/3vrKw0gmPSgbXXL6Ybca/VtRc2lYLRCh6WGO3bMNYj4fW37x6Zd99Ryd5zoMrZAh2
	 4my432wLF/x0VgPKVEHYpoZNmhymVc79Wc/jHAkky4oauD0hgp78knTQgGWUN8xOhPkTl
	 IHcGDBgVbjW47Uory/IGBPdvmSt8+Msx9UYvUU6X5kBTpC1rIMEUQSbGhH79Jh6mhsXfS
	 GMVncYDkhHuT4TxoWy08s6KoAj3Gq2hiamtjOjAImqK8K+H9qTt8+1xWk1Co8AlaSWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=oXv5w4cY;
	dmarc=pass header.from=vates.tech;
	spf=pass smtp.mailfrom=swg.vates.tech;
	arc=none smtp.remote-ip=185.255.28.35
Received: from prod-mta-13-02.swg-srv.net (prod-mta-13-02.swg-srv.net [185.255.28.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE6D31F000D9
	for <tools@kernel.org>; Tue, 29 Dec 2026 15:54:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=oXv5w4cY
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AE6D31F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=vates.tech
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=swg.vates.tech
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=YkZa0GlLT5Xvr8Jfg+TlzXZll67n2HSnzudFcmyCQx0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-transfer-encoding:feedback-id;
 b=oXv5w4cY6FUI/DuUpm0hZuTSM8+s5zEvZzfL03WBG/mTvkmnts+o1FBK9IPYxECxlaziK7W8Z
 rncCQl1HVZ5LBkRJWorH3wWYjjWdiKPV2v/VDMVIix6HGawT9W6kO1dpXm4yz/J1XFf5KcnsLI6
 taidtaMpiDSmDhpr9Jv/GOJiCJxJ+4dJ+BfLnR8E9GtYBiVs6Rv3jF21fry6xtF0O2SyZsZRdJV
 K7EOh0ZkzeiM1Xle1Juxwi10PpLILgUECI2yQ7H8abSSpJ2C8suM5sLzDHigRd9ViRVu2193O4F
 DxzAwXfKUJqbuc3b/yU30lSrRd6prpp9whCApLgJf18Q==
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id 1a2c28280b4000ce5a.001
 for <tools@kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 15:54:22 +0000
X-Zone-Loop: 11267a873f9baf7de06795d5167a245ceefe1c0ae38f
x-campaign-type: default
x-transaction-id: 5799afcc-687d-4688-9700-d393dba21b20
x-swg-uid: 01-25dffa7a-672e-4e19-abef-a53cd301a9c5
X-Mailer: Sweego
Message-ID:
 <1798559662.8631fc262581453bbf619ec5b2062170.1a2c28280b4000ce5a@vates.tech>
x-swg-bid: 1798559662.8631fc262581453bbf619ec5b2062170.1a2c28280b4000ce5a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Received: from leducb.tail4c4a28.ts.net (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
	(Authenticated sender: baptiste.le-duc)
	by mail2.vates.fr (Postfix) with ESMTPSA id 55F3B92003E;
	Tue, 29 Dec 2026 15:54:21 +0000 (UTC)
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Subject: [PATCH b4] review: do not carry follow-up comments over a revision upgrade
Date: Tue, 29 Dec 2026 16:54:20 +0100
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
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798559661446

On a revision upgrade, the reviews of patches whose patch-id did not
change are carried over to the new revision. Since commit 340504277b53
("review: do not carry sent reviews over a revision upgrade"), the
maintainer's own review is left out once it was sent, as it is stale
against the new revision, but the reviews of everyone else are kept.

These include the inline comments b4 took from follow-ups to the old
posting, typically the author's answers to the maintainer's review. They
come back in the reply buffer of the new revision without the remarks
they answer, and look like comments on the new posting. As they quote
text which isn't in the patch, they may also be shown next to unrelated
lines.

Drop the reviews that come from a follow-up, which have followup-msgid
set. The messages stay available in the thread context saved from the
prior revision. Notes from agents and unsent drafts are still carried
over.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 src/b4/review_tui/_tracking_app.py |  3 +++
 src/tests/test_tui_tracking.py     | 17 +++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/src/b4/review_tui/_tracking_app.py b/src/b4/review_tui/_tracking_app.py
index 18b70fc..c3d79a4 100644
--- a/src/b4/review_tui/_tracking_app.py
+++ b/src/b4/review_tui/_tracking_app.py
@@ -5316,6 +5316,9 @@ class TrackingApp(LoreNodeShutdownMixin, CheckRunnerMixin, App[Optional[str]]):
                     # and is not review work: a patch holding nothing else
                     # must not count as restored.
                     reviews.pop('b4-upgrade@internal', None)
+                    # Comments taken from follow-ups answer the old posting.
+                    for addr in [a for a in reviews if 'followup-msgid' in reviews[a]]:
+                        del reviews[addr]
                     mine = reviews.get(my_email, {})
                     has_content = bool(set(mine) - {'name', 'patch-state'})
                     if mine.get('sent-revision') is not None or not has_content:
diff --git a/src/tests/test_tui_tracking.py b/src/tests/test_tui_tracking.py
index 7c65cf6..4fffc1f 100644
--- a/src/tests/test_tui_tracking.py
+++ b/src/tests/test_tui_tracking.py
@@ -4466,6 +4466,23 @@ class TestUpdateRevisionWorkflow:
         assert restored == 0
         assert reviews[my_email]['patch-state'] == 'unchanged'
 
+    @pytest.mark.asyncio
+    async def test_upgrade_drops_comments_from_followups(self, gitdir: str) -> None:
+        """Comments taken from mails sent to the old thread are not carried."""
+        my_email = str(b4.get_user_config().get('email'))
+        followup = {
+            'name': 'Author',
+            'comments': [{'path': ':message', 'line': 1, 'text': 'Agreed.'}],
+            'followup-msgid': 'reply-v1@example.com',
+        }
+
+        reviews, restored = await self._upgrade_unchanged_patch(
+            gitdir, 'replied', {'author@example.com': followup}
+        )
+
+        assert restored == 0
+        assert set(reviews) == {my_email, 'b4-upgrade@internal'}
+
     @pytest.mark.asyncio
     async def test_apply_failure_restores_original_branch(self, gitdir: str) -> None:
         """A create that moves HEAD and then fails leaves nothing behind.
-- 
2.56.1

