Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796330519;
	b=zmnifLTFJ1pqfo64HT3VwQRmJWiJLdFN1cBrk2Ko4QZLl+ZOKVHmA5m2evdQQYBEGYn1
	 dW7fbFTVv4BDSQFVC+nVkEuE14do5K38/EnCP6knPMP8CZk4RU5PE8SXFFU5KbF6UQIcN
	 f1rqOgZHatcYl0voa7zsf1WzBBJ158CznmmIo4lI54cVTaurw/NB+X95fd/Iww05VYFDX
	 +CuC7k4HND5Vl9SUt99ufHXnTrkpqGB7kTjHeM1sjwseNYztKoM5mjQ7WjKFYSK/rkTuJ
	 4aRMvOWZpAmM11+2hNq9LYs69M5Q/Zh7ssmZl+dSISySKam3SwTWiv0Qz7SIMUVLIDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330519;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Sl2r8gwLL0B/HoCmkzvDl4gE1pO6KBdqmODtvAIhSzI=;
	b=0BydUbCZX8CPPiBp3opjq18ril8Ghxjw+kc0NdMnvi+VlOA5ZY7+6eJN4HgehnoX/k6U
	 VsKT5DR4EXFZ0zMW3PoI+gZW3LWITAxpTFoE6i4W0U1JM0ar8HE6vn7ZrU9CXqgtc0Lbf
	 Fdhu4L4IuGtjkztU2/D6QO5XugSgl0K0FXYDGIIaxRh/vslFhQrOaJItgUTS2VHOUzh2D
	 sl41URZ+e4aZIKksJVD31tJRkXgiQxokAkpV3RiSa9QyyjWIkAbbOMHLqRK7Tou3WHcrq
	 DlX/z/w8hC6kPkYZkES0INX9Umjd8UACWNcjdE0mzY8RVyc5jln3As12EM1oEPXG0Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Je41m4UO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE8D606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 20:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Je41m4UO
Received: by smtp.kernel.org (Postfix)
	id 2D70F1F000CE; Thu,  3 Dec 2026 20:41:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796330519;
	b=PhJA4p8y0AnX1o4jFoLBDw2zEdNpwTyzdycFIsznOO3bvjgC+Iuq7U+VWlBdYWBizV6P
	 zW6bFWZxBcn/yY9oHlwheCnqljrYA43eZFHZkXtcIVg4oxBF2i7zbySjmLKD5ckjUAjS+
	 JFUFXj0I+JXxehEig1PCTC1AUWwp3Fm5w6LUo/2Cbe52zaF3p7uPyQXELt6uqacQn42q2
	 FFXhXSbtbGbMwtNJChmcDUXjrMK7qOvU4wEKhLxfHa6CrBnyWP8vDYzQqWLhpXlN3xwIc
	 Ch9oZ64ev5XUoSwEB7TuZKo83QzPN7aiDtuQqmEJU+UUu9eyF1rz3Iozev/OGx/w8XA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796330519;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=Sl2r8gwLL0B/HoCmkzvDl4gE1pO6KBdqmODtvAIhSzI=;
	b=eMqLoKCljc6V4H+6iyUpbp+jo6y2IRTZmMgbAEQ01dnEHzQyMNNQGWVPINJoiyoDcvQH
	 z4FKJ5BLK3pdM/on63rTLtdo2Du850Kg2P274ZgmLcP0huLFvqDr9k0I/oO0oY6u4rNau
	 tuPjtDJg1vGlI0DK/maYQrNo+3FMsAWs638X+yii6eEv8Ru5cSFQlMdp99FqHNUsgFtrm
	 QcnLd1JVT25svMbsbAZUibyPDqbQ+zR5X3ENvixqmqpcKZCE9xJ3UbnXWei6C8lC3swIG
	 gfjL11zL0s3GSmQywFl+LI0TlSd2TiCaecWHkqLF+Jwz2yHUZyynxu36l+XWBz5rQhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Je41m4UO;
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47F501F000C2
	for <tools@kernel.org>; Thu,  3 Dec 2026 20:41:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Je41m4UO
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 47F501F000C2
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=collabora.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796330516;
	bh=fJuXTAEldaGWIy+9jh6u7SXPmgCEK4z2etge+Yqfsgo=;
	h=From:Date:Subject:To:Cc:From;
	b=Je41m4UOlFl1f+HCP4qB5ICZM146qj5WBVbj5NSPNZB5kiANL9a/CfWqfablfJ8Gu
	 uZGjWhX0R1Ykv46gkIBaORArGbgr+7qBxTIaXy/AFQ4vuVSb53dhE7u7ynSPlxzxUV
	 tLLg5qJfGr5qupBhPOp+1MxazZEYpnAFPAK3JZNcLlthm1PCoAEvyhzgTkXE2xgx86
	 CmY9/OLy3subEUYK879gCDcAmPQrAIZictFOUCfzIENu+gDc7y1LDgCbUFMS2IO+fM
	 BG5B87Fsl66Lb2IRSvqOYzFUr6a2J4TL2U1rsL4pa3DUaVExr5UrhlVMPKWVnileZq
	 ZV38puWMCzddQ==
Received: from [192.168.50.159] (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6349717E09D8;
	Thu, 03 Dec 2026 21:41:56 +0100 (CET)
From: Robert Beckett <bob.beckett@collabora.com>
Date: Thu, 03 Dec 2026 20:41:50 +0000
Subject: [PATCH b4] ez: escape the branch name in branch config lookups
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
Message-Id: <20261203-fix-branch-regex-v1-1-d4d91be169b2@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23IKPCOpXokPqqnuxWCGC8N+Tj
 gMz80IlYaqwDi8I3Vz5LB30OIDPR0mEHDqDUWbWRlmM/KCTo/iMQoketN6qJegYPSno2SXUnX+
 5gZtgb+0DMQgJ4WYAAAA=
X-Change-ID: 20261203-fix-branch-regex-3c309d1ffce0
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 Robert Beckett <bob.beckett@collabora.com>
X-Mailer: b4 0.14.3

The branch-description cover strategy reads a branch's config with
"git config --get-regexp", building the pattern from the unescaped
branch name. Names with regex metacharacters, such as '+', then fail
to match their own config. "b4 prep -e" does not see the existing
description and overwrites it with the default cover template, and
the branch is not recognised as prep-managed afterwards.

Escape the name, as ty.py already does for its branch lookups.

Signed-off-by: Robert Beckett <bob.beckett@collabora.com>
---
 src/b4/ez.py | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/src/b4/ez.py b/src/b4/ez.py
index 11540e6248e9..8f789df2cefe 100644
--- a/src/b4/ez.py
+++ b/src/b4/ez.py
@@ -766,7 +766,7 @@ def load_cover(
 
     elif strategy == 'branch-description':
         mybranch = b4.git_get_current_branch()
-        bcfg = b4.get_config_from_git(rf'branch\.{mybranch}\..*')
+        bcfg = b4.get_config_from_git(rf'branch\.{re.escape(mybranch)}\..*')
         cover = bcfg.get('description', '')
         tracking = json.loads(bcfg.get('b4-tracking', '{}'))
 
@@ -840,7 +840,7 @@ def get_cover_strategy(usebranch: Optional[str] = None) -> str:
             sys.exit(1)
         branch = _cb
     # Check local branch config for the strategy
-    bconfig = b4.get_config_from_git(rf'branch\.{branch}\..*')
+    bconfig = b4.get_config_from_git(rf'branch\.{re.escape(branch)}\..*')
     if 'b4-prep-cover-strategy' in bconfig:
         strategy = str(bconfig.get('b4-prep-cover-strategy'))
         logger.debug('Got strategy=%s from branch-config', strategy)
@@ -881,7 +881,7 @@ def is_prep_branch(mustbe: bool = False, usebranch: Optional[str] = None) -> boo
         return True
     if strategy == 'branch-description':
         # See if we have b4-tracking set for this branch
-        bcfg = b4.get_config_from_git(rf'branch\.{mybranch}\..*')
+        bcfg = b4.get_config_from_git(rf'branch\.{re.escape(mybranch)}\..*')
         if bcfg.get('b4-tracking'):
             return True
         if mustbe:
@@ -1874,7 +1874,7 @@ def get_series_start(usebranch: Optional[str] = None) -> Optional[str]:
         # Start at the cover letter commit
         return find_cover_commit(usebranch=mybranch)
     if strategy == 'branch-description':
-        bcfg = b4.get_config_from_git(rf'branch\.{mybranch}\..*')
+        bcfg = b4.get_config_from_git(rf'branch\.{re.escape(mybranch)}\..*')
         tracking = bcfg.get('b4-tracking')
         if not tracking:
             logger.critical('CRITICAL: Could not find tracking info for %s', mybranch)

---
base-commit: 4acc68a09fe3d0aeb6e1ea234986383290f32f7f
change-id: 20261203-fix-branch-regex-3c309d1ffce0

Best regards,
-- 
Robert Beckett <bob.beckett@collabora.com>

