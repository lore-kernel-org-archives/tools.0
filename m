Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982248;
	b=fWFPoBtbVynm5F4u3+tY3G6r4oCAhGyjGvnk8oj4M1Fj7nEgRVAsADJ932rJYo8kXsof
	 NnT0xYqbAjcswvaXUv9LQ6GwTUEmf3tfDd8BcxTw9fR+B5htQrmC62Uz9VpNRxlaygYLO
	 6cU2uDhrvNJmIV/SDoQTFdqPQ37iRomcmE03uBG5FPEsVFv022qFSC9IINgRtr1MoTTuI
	 x+qy4yAUTFP/PTwvY6puC7dhRJnmhSD3+hZBORCOzWYO0iTBOsBTGqnWG2TuFqVoxuK13
	 t6uSHVtMVa00k8oNLj2vDf7W5/qcUGzdfRHL1XQL6Ylxdt2wEm+ajzn/cmKDaNhZhHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982248;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Zone-Loop:x-campaign-type:x-transaction-id:x-swg-uid:X-Mailer:
	 Message-ID:x-swg-bid:Feedback-ID:x-campaign-id:x-client-id:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:
	 X-Bm-Milter-Handled:X-Bm-Transport-Timestamp;
	bh=EGu9Nx1A8tQp68OCRHeMXOpQsVIs1oSBvmGciqOiRQ4=;
	b=kpAaI+BrYnNz3Mg0/CaxuAa/8qj9i5AbjpD7pO+PzXtwsX09mbeRJkegZhl2asVDIgBi
	 Px3ex+5EUrPWKAgip2w+pg1eLKzWWwYodmU0RJ9DtzZKCYQsx3YevI+7xR1y4e3aG1a0Z
	 ytg09GWCsDFdLLuujMrkprMf5TD5kRTHkhs8hLFDH1H7ZGvDtCMBRxuvtqyR0lXjYM0ro
	 xHYKCksilpyS+TY66f9Je8u6UTj1UadEZyISiGklvp8TL2y2b6/8zKOHHqLMZTtzzD8zW
	 1XiXDINR2HSegoaOIDad1dugIckFszdg4cjqZM6OFSLRR2/xuQtwky74UyY4JJ8Qr1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=kpsNidev;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E66360A2607
	for <tools@linux.kernel.org>; Fri, 11 Dec 2026 09:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=kpsNidev
Received: by smtp.kernel.org (Postfix)
	id 3DEA41F0093B; Fri, 11 Dec 2026 09:44:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.255.28.18
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796982248;
	b=pTLixg2AoI8pPD+5GI7Srg0ZFJXdyaQatNOACGC9cVILS/3fBYbG6bpq38REh2pnkyb6
	 aYW3kE53qNEMPUf1iR1mWzbSZvlJKccKzh2x7odjm2ObW4g3/HyYzdHo4atYXRMz3iEJ+
	 Dt8XHmf8WLsAf5q6lWghMsjozFqgk2B5ZAAakX8+PA0pt6HeIBNzdeUznV0fLZiIHrB2o
	 XAxQwbPSI+4sZ8FEMeLT5HXjTTPkPUol0bl1XbQ9Mcpl8alG5uG/6cLxaDbI38cbqyrSb
	 4XPibMqD4cihrP+zha72EUMDBgjv+/g3M9aH3A8m16was4H5SVOHRJjuFheJCBUMFgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796982248;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:x-campaign-type:
	 x-transaction-id:x-swg-uid:X-Mailer:Message-ID:x-swg-bid:Feedback-ID:
	 x-campaign-id:x-client-id:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Developer-Signature:X-Developer-Key:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=EGu9Nx1A8tQp68OCRHeMXOpQsVIs1oSBvmGciqOiRQ4=;
	b=BvqJ4fpiOk+FY9cBnCeI4mp6giIV7bdqNcRy29FpBfSHhZNgqXqaDCG9w8Xwsb1oPzE/
	 ptI8qTe2sPpxA3bT8YrfxYnts+pkw80ziTBrtlUA8gHX3mYxjVcLBYUFM6sQ/WZqJnYef
	 yZuRGPMfsklEUDWH/t/DFiQp9DQTBaO2L2cwGfy9oyZfg7k2z2/bcmWLTC6bvsMkZbGKA
	 TA3H0UH4c0aF8Lk0RViM2wy/5rQ196+Mmf4C1WuelIAGztA6r+Z3BbXMc2+3e9BIzAexI
	 Ra/ng1WUOd4X0uwZ68KN3oVKKai3bigTS+X2vS2pGOfvw8L4qJf0AwcGC33mCDgGBFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=kpsNidev;
	dmarc=pass header.from=vates.tech;
	spf=pass smtp.mailfrom=swg.vates.tech;
	arc=none smtp.remote-ip=185.255.28.18
Received: from prod-mta-13.swg-srv.net (prod-mta-13.swg-srv.net [185.255.28.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED9181F00A1A
	for <tools@kernel.org>; Fri, 11 Dec 2026 09:44:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=kpsNidev
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org ED9181F00A1A
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=vates.tech
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=swg.vates.tech
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=EGu9Nx1A8tQp68OCRHeMXOpQsVIs1oSBvmGciqOiRQ4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=kpsNidev/u/NoAIpbcW3NeL60NT141IGkXd6QkBrsMcud+WOOP9gwSYJtuDdR6/ZFBSb1ZW0J
 rg9MPhiyUDLRnrpg+XWPJ6o5gQ5gZrcJwzPEMhqrHiqvgSc3kfvmnMhOgVxa3uFjTf8dfB5g/SI
 ZEGVUPUNOlf2/78GM2wxQlBWal3xEmXx3GQa1OgY6CAH4xHW9LQ8OIFRjWj+iZul1zjuZhJCDxX
 FkinRIVPEhBMERytwYnF9DZg1iJFNPS8EJRQahBWoJ3cRo8rc3QwYtZZALymvrvo32vfq+gY+NZ
 JKm0MBik1A+UU8T6CQkRtgZIozyHosLFvZFNPF1E52cA==
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id 1a2647cf639000607d.001
 for <tools@kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:44:00 +0000
X-Zone-Loop: 3e2e16ded6e776a78828baf7742116fada4b2874b130
x-campaign-type: default
x-transaction-id: a358d8a5-510d-4de2-b1e8-4176d3e48222
x-swg-uid: 01-3437851d-4cd9-45fd-ad2d-6edfdb947411
X-Mailer: Sweego
Message-ID:
 <1796982240.8631fc262581453bbf619ec5b2062170.1a2647cf639000607d@vates.tech>
x-swg-bid: 1796982240.8631fc262581453bbf619ec5b2062170.1a2647cf639000607d
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr [2.7.177.32])
	(Authenticated sender: baptiste.le-duc)
	by mail2.vates.fr (Postfix) with ESMTPSA id 08FBE81EAA;
	Fri, 11 Dec 2026 10:44:00 +0100 (CET)
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Date: Fri, 11 Dec 2026 10:43:55 +0100
Subject: [PATCH b4] ez: drop recipients below the changelog from the sent
 cover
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNywrCMBBFf6XM2kETS0F/RVzkMWlHbFpmYhFL/
 91Gl+dwOXcFJWFSuDYrCC2sPOUdzKGBMLjcE3LcGezJdsYag/RBLcIzjqzz0wWKGKaFBCNpUYw
 X64xNbTp3CfbILJT4/Tu4gW/h/nf68g8KpZbryjsl9OJyGKqahHvOx9FpIYFt+wLhG+WMpgAAA
 A==
X-Change-ID: 20261211-ez-strip-misplaced-cover-dests-d92a12f4f36f
To: tools@kernel.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982234; l=4624;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=MlNs8t5TY+nU166C1QseN2lK7seOdEKKTi1hNbh3Rik=;
 b=iY4XFaJgB6oTNnL7FqPsCnwuovD4Qlq7ORgGPyErf0L800r/A8YEoOUDceSTCENhuyPKgCrQX
 saK9O730mmqDx9Nq+XjRb2OzEe9+5pBAy3IK6uDKnfOR8IPr2do/XC/
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982240100

Older b4 versions appended the To/Cc trailers of --auto-to-cc at the end
of the cover, below the changelog. Since commit 3d1b88fd2103 ("prep:
preserve recipients above cover changelogs"), get_cover_dests() finds
those addresses and sends the series to them, but removes To/Cc only
from the trailer block above the "---" line. The ones below it stay in
the cover letter and are sent as text, after the changelog.

Remove those To/Cc lines from the notes as well, together with the
paragraph that held them when nothing else is left in it. Every other
line of the notes is kept as it is.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 src/b4/ez.py         | 22 ++++++++++++++++++++--
 src/tests/test_ez.py | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 2 deletions(-)

diff --git a/src/b4/ez.py b/src/b4/ez.py
index a7093d4..ed56886 100644
--- a/src/b4/ez.py
+++ b/src/b4/ez.py
@@ -2637,8 +2637,7 @@ def get_cover_dests(
         cbody, force_patch_separator=True
     )
     # Earlier b4 versions could put recipients below the changelog. Find
-    # those addresses too, but remove To/Cc only from the main trailer
-    # block so the changelog stays intact.
+    # those addresses too.
     all_trailers, _others = b4.LoreMessage.find_trailers(cbody)
     tos = list()
     ccs = list()
@@ -2661,6 +2660,25 @@ def get_cover_dests(
         for trailer in main_trailers
         if trailer.lname not in ('to', 'cc') or trailer.addr is None
     ]
+    # Drop the To/Cc lines below the changelog as well, or they are sent
+    # as text in the cover letter. Leave the rest of the notes intact.
+    paras = list()
+    for para in basement.split('\n\n'):
+        lines = list()
+        for line in para.split('\n'):
+            ltrs, _others = b4.LoreMessage.find_trailers(line)
+            if (
+                len(ltrs) == 1
+                and ltrs[0].lname in ('to', 'cc')
+                and ltrs[0].addr is not None
+            ):
+                continue
+            lines.append(line)
+        # Drop a paragraph that held only recipients
+        if para.strip() and not any(line.strip() for line in lines):
+            continue
+        paras.append('\n'.join(lines))
+    basement = '\n\n'.join(paras)
     cbody = b4.LoreMessage.rebuild_message(htrs, cmsg, main_trailers, basement, sig)
     return tos, ccs, cbody
 
diff --git a/src/tests/test_ez.py b/src/tests/test_ez.py
index 4b265eb..58ac8ee 100644
--- a/src/tests/test_ez.py
+++ b/src/tests/test_ez.py
@@ -483,6 +483,39 @@ def test_get_cover_dests_without_diffstat() -> None:
     )
 
 
+@pytest.mark.parametrize('separator', ['\n\n---\n', '\n---\n'])
+def test_get_cover_dests_strips_recipients_below_changelog(separator: str) -> None:
+    # Covers written by older b4 versions keep their recipients below the
+    # changelog, followed by what the cover template appends
+    cbody = (
+        'Describe the series.\n\n'
+        'Signed-off-by: Test Override <test-override@example.com>\n'
+        '---\nChanges in v2:\n- Update the implementation.\n'
+        '- Cc: no longer needed, kept as notes.\n\n'
+        'To: Project List <list@example.com>\n'
+        f'Cc: Maintainer <maintainer@example.com>{separator}'
+        'Test Override (1):\n      Add a file\n\n'
+        ' feature.txt | 1 +\n 1 file changed, 1 insertion(+)\n'
+        '---\nbase-commit: 1234abcd5678\n'
+    )
+
+    tos, ccs, body = b4.ez.get_cover_dests(cbody)
+
+    assert tos == [('Project List', 'list@example.com')]
+    assert ccs == [('Maintainer', 'maintainer@example.com')]
+    assert 'list@example.com' not in body
+    assert 'maintainer@example.com' not in body
+    assert body == (
+        'Describe the series.\n\n'
+        'Signed-off-by: Test Override <test-override@example.com>\n'
+        '---\nChanges in v2:\n- Update the implementation.\n'
+        '- Cc: no longer needed, kept as notes.\n\n---\n'
+        'Test Override (1):\n      Add a file\n\n'
+        ' feature.txt | 1 +\n 1 file changed, 1 insertion(+)\n'
+        '---\nbase-commit: 1234abcd5678\n'
+    )
+
+
 @pytest.mark.parametrize('with_diffstat', [False, True])
 def test_mixin_cover_relocates_basement_without_change_id(with_diffstat: bool) -> None:
     """A cover whose basement omits `change-id:` must still relocate the

---
base-commit: a197217121f7bc3e4ea614d524eb741ab806dbd6
change-id: 20261211-ez-strip-misplaced-cover-dests-d92a12f4f36f

Best regards,
--  
Baptiste Le Duc <baptiste.le-duc@vates.tech>

