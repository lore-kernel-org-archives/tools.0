Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913106;
	b=c7BdEwLHHEmLP63d7NKdhb01lQ0NYV5B3XR/Qm942QLUnkvPouEU5+mD+Ygd4oKz9BnT
	 oiJNfoV70Q8gQJo0TsJsW4ULO4roZbfDq9p0BdLfrDO5YvUmHlJ0FQopqfc7XK03tqr06
	 QZwSt2U0XYCq1/AQMnWTb9H7xVWlXxpY+qI2EbzFBNA1c+yxcjgz2A5H1LEKRqLIvDAxQ
	 fuFK8o5dlYregI32fK1B3XopK70GzQAgLeXkb/ZIhaO2bc/zLKUb4uEDkYbbuWkA2DuAQ
	 xSgF7UEbH/jj+AXbOGfcydboJufmatFGhRLHAm1zV46tyZM3xn3pZi5lklvAh9kXRAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913106;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=I8m7zEfpv4gzV5bFYubP9EvZ9Lz/vnkdc1cUHbq4Rfc=;
	b=TT1/G4OEV/2L5or3flfoSTqIOsnQVEunBxquJPI1EqowBc6UG0eb5FoxtAv+bT+qxi7v
	 Q6w9hOhxuUEkDg7JXoTNuNeqxa2aSkhZuFhdCQufj7AncITNbCY+Y4G4+LQQAMmFPJjvO
	 F0URooF7nAajWlo1oJ2/e8naQxTVyieXUGP6Ql5nqkADsUCgw2g7EL+tHYOMIXFb9mNyH
	 cupssx4iysHdx0ZnfFAh1bY30aRbgEKjNrINHtQRJ70j6uSJoC3YO2QByVf/ExvyVpL3O
	 5MGqNy8gfVqxzqVmqjUiXTk1BFCDDcNgitV4gmNrz0xM6fRnIbwArbUdIBBS02rgNdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uC8bbcTt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A619606A31A
	for <tools@linux.kernel.org>; Thu, 10 Dec 2026 14:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uC8bbcTt
Received: by smtp.kernel.org (Postfix)
	id 07F001F0092B; Thu, 10 Dec 2026 14:31:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796913105;
	b=uMtloMBj4N5/rtEuFliohWR3uHh3OBKQYyr3F/GDIf6aXKX+q9/kliqEBKjUn7ZtAPVc
	 l2AzdFytCZyEYc4FsZpLcpFH15ixMmM9ET7w0QaVkaQC8zvlwg7ELWxRmHT+Gmj1IrpO+
	 ManV4XsZUFinXeF1naO3YuTlZe+yEnFdIsg02NGFkdzMzuFXH3iXz7+97MYSmGnkXeLhP
	 AhUs+dCeKCF4MpNgkk813xmfKMU6HvlWPdJosgsGgxDQu8L2FaVoK15CpKN3pdeleD1mI
	 g6fICcDF3P/+don06YYMm8ytn4CfemHJXJWQAhXZfQgTvKnJ27vmr5Cbtqv49z6LVww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=I8m7zEfpv4gzV5bFYubP9EvZ9Lz/vnkdc1cUHbq4Rfc=;
	b=MxMuxju9Ta/2rro4roUSOF1an7GCfr2DP+ASE1xIH75KO2RBEH6rD83fmKJ6yVAeMG+t
	 uW2qLhi1IIillUSCYgTTsOH3eBw/CE8nNMCDaq49WFEdVK3JWYH63tkJlJYNfQnP7kQg0
	 To3fc90Z/gMAdRwsEjMh+H1nI1VrtZP01BWyu1v8TL1adwnzrwXs/SyrClzrNPkyg4+T+
	 LRGbWHJ0CSJN+VRUKmMBBwbACSnUU9v3lKykAyqjnykxIjtisBObTUcdy0WMxWDkBXjfM
	 9E6U1ZurlFLW8St+xIdzOUDAjivMtWhofeZLPiGWaQRjfhzaK7fF7nM1hZEQ2FkkECQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uC8bbcTt;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6AF361F00936
	for <tools@kernel.org>; Thu, 10 Dec 2026 14:31:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uC8bbcTt
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 6AF361F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4285155e9.1
        for <tools@kernel.org>; Thu, 10 Dec 2026 06:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913104; x=1797517904; darn=kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I8m7zEfpv4gzV5bFYubP9EvZ9Lz/vnkdc1cUHbq4Rfc=;
        b=uC8bbcTtusXSDY0m82CWEsju0Vg4zP0uWKDPtX5gvOKkQwDWcwnyfmD3GyuLRPhR7g
         W3VjJ1jBXB2W/qBcbkkdg01pbo33mWfYSPpb1iPH7PWXn5wbksOAfJ8Pjt9ajt1X0tBb
         XJegoRJKk4bRRv27KWUrXGs9Gz4IBSaCpPLCJ5x+CytUVIVPCCBIJDAFbvIf9MhTpyvj
         8EhiomFBTPmizbGNSAcrVSCmACs8I7LiQJ33mKV9U9umN4LMMTDeCr/3x8liI5W1+xuV
         iQrPWv7/IkTD+x8uZqj78KnZiSby3yNvq4w0CiSjGQsEfsXdL0GKDRAzRB3wHyqRkt+C
         CzsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913104; x=1797517904;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=I8m7zEfpv4gzV5bFYubP9EvZ9Lz/vnkdc1cUHbq4Rfc=;
        b=GPf1iZ/U/d8+z3qzuZWn5Q5DKOqA62cfwQL7mxPzr0KOfYMdWa7+r+7DdMtutQhqI1
         tid5S907WFr4JVOpjNSWqnVh+K5GKFMHSvsNEJc+0jUhGquS8g0uBASyz5jitzeaEVvH
         6CmI21nUAZfDPydjdmsBi67rMPWMBwoWoPvJUPJnFmaglEnAVS1YunYOXhut+/CdXE65
         4GS6KLOapjAV1KHGhvOpSVZrnLw/MQnhSFyJssp5vk+g+TsEWOmnjExpWInROl9huW0/
         aNH+meJMJ/GhG8TewHAeK7jCFPfdwbdLx5ugyp356e3v595j4lnkzOtEKIZotVw5bgy1
         tneg==
X-Gm-Message-State: APuU4Z/MXhov/ZT8fThu7r4CalAntwNiJuLdFb444aIF8s6g+5q2+GrQ
	4U6JHWuXfNISk2VSlvRh74K5OuI56A7R6bPKeyuSpjIFUvedtti+Fspo/BZYIxhG
X-Gm-Gg: AZFdTZekrLoLzSRq0Rhv6uL0V4o3hUhJOfetno9QCeCG/CJYW8eCW/NSpq2jrwlUdUY
	Pq31FjTQ5Or6Fv3PMwrXdszjdTNIB6uYTN5oMr7FLWb1sJMwTET1NY2kucLZAKm1iYRGV4Pa6SB
	bGf7iBz+oY44QW05B2Mzh7YwQDm7XAbqR0U0YB4aJmnq0rLC3cnlUR71mr/8xxWfZsVM2FZGIy7
	p97eKDZLYjDGfQuDSoJAmYIxzroaT63xqNAjoU3ma5UZE2EvUzn/0/Tq1UISI7mjEBfJkC39H/F
	197snpvUAa4ZN+IwHD52uxTyg8V6jGOopNOMdaByrQ43ho/Y3Z9HR2R9Z7f551m/tOtcbz+znYX
	0jdQoj0LQ0mA8f0n3y5X9+8SqtkQmPWIkpBCUTimAM4Lj7vd/1804j61aFIdscM3x0Adfz9bs4Z
	JGMpNbaQFIvilAzl7xxei8a5uQrdLJj6W8/QwiUCg1zudk1/hB32gN3crEZ7OoLO0axAEMFlphX
	1sf8Aj4Bx+LZPsXqWDgduJKKFYYEfQxM19p70Z/Tnvhs3Xljdt2eHgVKWJPRgLD0dgYg8x7YKgr
	EQUyjPLiYPrIzH7zcF8zpz7uyPIW70VzyGSw9jLdICi5vD6+Nf6Kw/L33wGdepRwESI3KlM3Ng5
	DxdKHKCScqTbj/Xaa3LMf1rtWNY5efL2tcQ==
X-Received: by 2002:a05:600c:670b:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bc0ece5b5emr110509895e9.2.1796913103832;
        Thu, 10 Dec 2026 06:31:43 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d4c7fsm66314725e9.12.2026.12.10.06.31.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:31:43 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:31:27 +0100
Subject: [PATCH b4] Include revision in exported patch filenames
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
Message-Id: <20261210-master-v1-1-ca0e61e90f71@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFryJvbcAEK9ariIsYX/UL1ZJviyDev
 WldzjDMAWUUKprsQORHVNYlgc0zhMkvI40MieEKV1lnC/P0ujGaOtD5+42WQ40UvyIfsv9HLfo
 S3eX03c8M2++A8/wC4oOI0G4AAAA=
X-Change-ID: 20261210-master-8ce2a95e1ed8
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2989; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=ohU/+vTjDEcsQWXC7nYXksT/VAPc98oN/yAFx1ADqeQ=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrfOMjywbkpfCsNy9ZYxvdFx+CJ5j2dBo6YKU
 tEdZcsA5viJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxq3zgAKCRCsAB0Jrb/q
 18i7B/9m68c0OxOmPZCXhie0zmRMEEU/rRk543T9oTxEvxDTXiJ1Ud24q1UvQY0OInP7Iwxusoj
 aLb7tgFrF488l3bESi3wJ2eVsguYGtRWTPxJ18Z8BV3Q8I/bdMxsf+1VpaB44m0aZ+qBCngyzAx
 rEYnXdpZKO05A6Y71h99DWkLcxogqqZlce8V93By3RpEDkY+C5t2b27NI+IeaneI2Jn1bCNvHSm
 X2XeJxzRDp2vQHopYZ1Vb02qHWLlmGCNJI8dGmSTQC2+IpsUrZYFET+35V2x6sdmBrrEtsm5yOA
 mNhaLLiPwMSNRFdU4OE1ac+WpReYUaYPxc/NujkVcsr1c9Cg
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Exporting different revisions of a series to the same directory can
overwrite patches with identical subjects.

Include the revision in exported patch and email filenames when it is
greater than one, matching the behaviour of git format-patch.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 src/b4/__init__.py | 7 +++++--
 src/b4/ez.py       | 5 +++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/src/b4/__init__.py b/src/b4/__init__.py
index 03efe0f402a5..8696d05fc775 100644
--- a/src/b4/__init__.py
+++ b/src/b4/__init__.py
@@ -4065,10 +4065,13 @@ class LoreSubject:
 
         return subject
 
-    def get_slug(self, sep: str = '_', with_counter: bool = True) -> str:
+    def get_slug(self, sep: str = '_', with_counter: bool = True,
+                 with_revision: bool = False) -> str:
         unsafe = self.subject
         if with_counter:
             unsafe = '%04d%s%s' % (self.counter, sep, unsafe)
+        if with_revision and self.revision != 1:
+            unsafe = f'v{self.revision}{sep}{unsafe}'
         return re.sub(r'\W+', sep, unsafe).strip(sep).lower()
 
     def __repr__(self) -> str:
@@ -7040,7 +7043,7 @@ def prepare_mail(
                 ) from ex
         if dryrun:
             if output_dir:
-                filen = '%s.eml' % ls.get_slug(sep='-')
+                filen = '%s.eml' % ls.get_slug(sep='-', with_revision=True)
                 logger.info('  %s', filen)
                 write_to = os.path.join(output_dir, filen)
                 with open(write_to, 'wb') as fh:
diff --git a/src/b4/ez.py b/src/b4/ez.py
index a7093d4f4e0f..095f20207c26 100644
--- a/src/b4/ez.py
+++ b/src/b4/ez.py
@@ -3121,7 +3121,7 @@ def format_patch(output_dir: str) -> None:
         msg.policy = email.policy.EmailPolicy(utf8=True, cte_type='8bit')
         subject = msg.get('Subject', '')
         ls = b4.LoreSubject(subject)
-        filen = '%s.patch' % ls.get_slug(sep='-')
+        filen = '%s.patch' % ls.get_slug(sep='-', with_revision=True)
         with open(os.path.join(output_dir, filen), 'wb') as fh:
             fh.write(msg.as_bytes(unixfrom=True, policy=b4.emlpolicy))
             logger.info('  %s', filen)
@@ -3500,7 +3500,8 @@ def _resume_send(cmdargs: argparse.Namespace, session: SendSession) -> None:
             if cmdargs.output_dir:
                 dest = pathlib.Path(cmdargs.output_dir)
                 dest.mkdir(parents=True, exist_ok=True)
-                slug = b4.LoreSubject(state.messages[index].subject).get_slug(sep='-')
+                slug = b4.LoreSubject(state.messages[index].subject).get_slug(sep='-',
+                                                                              with_revision=True)
                 (dest / f'{slug}.eml').write_bytes(data)
             else:
                 logger.info(

---
base-commit: a197217121f7bc3e4ea614d524eb741ab806dbd6
change-id: 20261210-master-8ce2a95e1ed8

