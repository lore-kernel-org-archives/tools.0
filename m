Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627248;
	b=OYHjHckejBKWQmbxipUNryLBDtMS1dT1kf0PUhrqz0w21WdDBWhkMNx7iV7ijBBkgOj5
	 tknT0GOsftexGTZfukysANNiK8a6qyQTO6DF9qIG2js/rEW66+27PW88FB6R1S4EIo0Dv
	 tfn7ndYtzd3rdeAkIhhiltdXG2QxM0LDXnsJoEiGYPXkH4LDtL9SKmAwTV/mrl0hVbJJU
	 flZYrhDlcbA5mFUgEoo5gB2F4A10+zeSGp72i01S1tWE+WGWh7qjIhIjWDHrtHTGAKq6R
	 RbJC8aV2ARux5fuuInoFAZxG2yAUBSugN74/ctSyM8hbzTCRowvBjpHx8Uzwd8Bfq/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627248;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Zone-Loop:x-campaign-type:x-transaction-id:x-swg-uid:X-Mailer:
	 Message-ID:x-swg-bid:Feedback-ID:x-campaign-id:x-client-id:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 X-Bm-Milter-Handled:X-Bm-Transport-Timestamp;
	bh=TgIXHNj3c8X1vaQ4/ASWjYzbGZd0WKNUw/5HRbxKi7Y=;
	b=JN62HVYzx+JMrXaty5oWXOfRw0ZdYxu2avQ6BizEG0w2SBqelxbhu6AYNlkNz+JGULPq
	 In7ygq+IOokZsJwadHZOgFby2Zo/vcG6qUgBPbQD7TxL9AdWPQK/XDBnR30nAfqf5GXLc
	 Gd6pqfB94JriQ4cK7FJQa0RNAwjzh63jtphcM6bQBqmx17HuGMS4ig24yhkW4dS48LnSd
	 7eJ2eWmzbYBWtYZjxFPzKp0LC6iewtVmuxkKc95nMbXYhn1cQDyx/jJTjvD4yaXqByw4z
	 NbaT/xg0Q9VR+GlvetXarFQ7VsZe7dmY0LvDhHVJaCVLu+gvn+7MufKAppa4kQb0AnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b="k2LQcj/n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD5E606A31F
	for <tools@linux.kernel.org>; Wed, 30 Dec 2026 10:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=k2LQcj/n
Received: by smtp.kernel.org (Postfix)
	id B70C71F008B4; Wed, 30 Dec 2026 10:40:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.255.28.34
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798627247;
	b=ZHIKU2P0fyegQvVR9Sp+Cv6YFcuofixn6wSs53NqEhcSUIwQeDpHr4MHNPQW2kQOoB96
	 5pEVTKfzvjFB9ShXC46xW6Di2kcxrTKYDEvxVEsQqpCu/hVlPoiisUrXZo13/JSMxgynt
	 8CpiYs4tqEtBiWnae1O1pGL3luBLDI1Lkl29uiVt0rwyy2X/TZ/gz424LoOwdoo71+9c9
	 bhqMgnBtTFiGSmFapAJ4tGdVnse4PtV22mN1hngVdYK3dfRSJwm5T0sjZ0T7sup+aEnLu
	 6ue7bNqmaC1VOwvUMVS+ZPEclS80yyjjhXImK7FBBDnpaRnBRLlZzbrd9T/BL64UDJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798627247;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:x-campaign-type:
	 x-transaction-id:x-swg-uid:X-Mailer:Message-ID:x-swg-bid:Feedback-ID:
	 x-campaign-id:x-client-id:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=TgIXHNj3c8X1vaQ4/ASWjYzbGZd0WKNUw/5HRbxKi7Y=;
	b=zYwyrwmmW4qcGkFYy5/rtM/ZYyblMt1LIvUZJVZ6HLAbzBMSq3hltAaH4nA5qxxhGfGa
	 hDXPWfc5zkc9k/nnNBX7+hhXIMPkNum9hMeRJ1g2ya+z06WFuulbq0Nl6H5qkrbcfI7uk
	 VBmAxG2UdOU9WSnFmqB6qh9Ecf1MRH8UQZYux8Yk26eDc9Eu6AISZzxsFPh9rA+Y8VIbP
	 WCpU13pcdZHshhlRGfzY1Wa2DwaZJjCEUZ4RuCA4r0sK8wiOPBOew9lxek+mnf+BRmsTX
	 mlQGsL8H3XYX5fpCbfbEfSXPrsAVWd3vTwB0E7t9DTh1OQLlyk9PhY4mgi0c8ywMjug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b="k2LQcj/n";
	dmarc=pass header.from=vates.tech;
	spf=pass smtp.mailfrom=swg.vates.tech;
	arc=none smtp.remote-ip=185.255.28.34
Received: from prod-mta-13-01.swg-srv.net (prod-mta-13-01.swg-srv.net [185.255.28.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C88D81F000DA
	for <tools@kernel.org>; Wed, 30 Dec 2026 10:40:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=k2LQcj/n
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org C88D81F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=vates.tech
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=swg.vates.tech
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=TgIXHNj3c8X1vaQ4/ASWjYzbGZd0WKNUw/5HRbxKi7Y=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=k2LQcj/nYt15hxQgwHENW/bcBNIpd8i7tSCLues/A3pN4pXCHhIbwH71H1PP2ecgbbKNN3Azm
 nlfo0Ng6PpOwntpMMEC794Zx4reKyl5hTVbjNcEEWh+NsBO9JJ/kzM2ex2J3dUWWMR/UA7e9j2F
 4jJH47jfBhW8c6e9UQdzsGKYjchDJFhaxy5fVwc1rZeSbEgdgnWtXG4PTrNsgihrttuuLBKR8RX
 xwkHAxV4Aml2M36tA+ZUpTn8rpN13g5UPqkiPkcb50OBtNHkhszTnK6vf+3T+yhGqizFsjq5EwA
 rlEbgasXgt4jGPb8vAZnoihl2SWBP3l7vo7X9qWbiZGA==
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id 1a2c689b6810004b69.001
 for <tools@kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 10:40:43 +0000
X-Zone-Loop: 99a0b62079bf35b2b871f2f5eab065a6a79a4f502cd5
x-campaign-type: default
x-transaction-id: 4918e47f-eba5-484b-92b7-3f021f705861
x-swg-uid: 01-5d78e3b0-8006-4949-b864-32054d002fef
X-Mailer: Sweego
Message-ID:
 <1798627243.8631fc262581453bbf619ec5b2062170.1a2c689b6810004b69@vates.tech>
x-swg-bid: 1798627243.8631fc262581453bbf619ec5b2062170.1a2c689b6810004b69
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr [2.7.177.32])
	(Authenticated sender: baptiste.le-duc)
	by mail2.vates.fr (Postfix) with ESMTPSA id 098EB920043;
	Wed, 30 Dec 2026 10:40:43 +0000 (UTC)
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Date: Wed, 30 Dec 2026 11:40:37 +0100
Subject: [PATCH b4 1/2] review: tui: split the email summary out of
 SendScreen.compose()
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798627237; l=3644;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=s4NXLl9OuIVQE9opDtQDZEaIO3PEZZgsP4o/GDRo5lE=;
 b=ICN3ZIEMproQ6xG+yRJEqpma35R7qbgq+3nJp4CodJoelc19e4jY6upMVnz3B8G5vdRsDlzZD
 9Kbun6pr8qWDQ38UIawO+K6M/pm1CunN7svc9FVB8deiQl6ds3l3egx
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798627243102

Move the code that summarises one email in the send confirmation to a
helper of its own, so that the emails can become separate rows of a
list.

No functional change.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 src/b4/review_tui/_modals.py | 56 ++++++++++++++++++++++++--------------------
 1 file changed, 31 insertions(+), 25 deletions(-)

diff --git a/src/b4/review_tui/_modals.py b/src/b4/review_tui/_modals.py
index 4a7458e..3018292 100644
--- a/src/b4/review_tui/_modals.py
+++ b/src/b4/review_tui/_modals.py
@@ -721,6 +721,36 @@ class SendScreen(ModalScreen[str]):
             return self._offer_preview
         return True
 
+    def _summarise(self, msg: email.message.EmailMessage) -> Text:
+        """Return the subject and the recipient counts of *msg*."""
+        subj = str(msg['Subject']) if msg['Subject'] else '(no subject)'
+        text = Text()
+        text.append('Subject:', style='bold')
+        text.append(f' {subj}')
+        if str(msg['Message-Id']) in self._skipped_msgids:
+            text.append(' (skipped)', style='dim')
+        to_count = len(email.utils.getaddresses([msg['To']])) if msg['To'] else 0
+        cc_count = len(email.utils.getaddresses([msg['Cc']])) if msg['Cc'] else 0
+        msg_bcc = {
+            x[1]
+            for x in b4.cleanup_email_addrs(
+                email.utils.getaddresses([str(x) for x in msg.get_all('bcc', [])]),
+                set(),
+                None,
+            )
+        }
+        bcc_count = len(msg_bcc)
+        recip_parts: List[str] = []
+        if to_count:
+            recip_parts.append(f'{to_count} To')
+        if cc_count:
+            recip_parts.append(f'{cc_count} Cc')
+        if bcc_count:
+            recip_parts.append(f'{bcc_count} Bcc')
+        if recip_parts:
+            text.append(f'\n          {", ".join(recip_parts)}')
+        return text
+
     def compose(self) -> ComposeResult:
         text = Text()
         if self._mark_done:
@@ -735,32 +765,8 @@ class SendScreen(ModalScreen[str]):
             text.append(f'Send {len(self._msgs)} review email(s)?', style='bold')
         text.append('\n')
         for msg in self._msgs:
-            subj = str(msg['Subject']) if msg['Subject'] else '(no subject)'
             text.append('\n  ')
-            text.append('Subject:', style='bold')
-            text.append(f' {subj}')
-            if str(msg['Message-Id']) in self._skipped_msgids:
-                text.append(' (skipped)', style='dim')
-            to_count = len(email.utils.getaddresses([msg['To']])) if msg['To'] else 0
-            cc_count = len(email.utils.getaddresses([msg['Cc']])) if msg['Cc'] else 0
-            msg_bcc = {
-                x[1]
-                for x in b4.cleanup_email_addrs(
-                    email.utils.getaddresses([str(x) for x in msg.get_all('bcc', [])]),
-                    set(),
-                    None,
-                )
-            }
-            bcc_count = len(msg_bcc)
-            recip_parts: List[str] = []
-            if to_count:
-                recip_parts.append(f'{to_count} To')
-            if cc_count:
-                recip_parts.append(f'{cc_count} Cc')
-            if bcc_count:
-                recip_parts.append(f'{bcc_count} Bcc')
-            if recip_parts:
-                text.append(f'\n          {", ".join(recip_parts)}')
+            text.append(self._summarise(msg))
             text.append('\n')
         with Vertical(id='send-dialog'):
             yield Static(text, markup=False)

-- 
2.56.1

