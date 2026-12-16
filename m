Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413117;
	b=XjwE68VtS5X5zJzITehEOACXFMtyQ9ftSF1jWJ4jyHHrrwy5o12E/Sl4ACGUYSKcKMlb
	 Sn8CxdyIoGwIGGRy8xviXZ2zeK0u/p/nXj6Np1ok3ycCKABhjivOpN56VBx1FTR3CdRy6
	 hIewx/LvR3rdZEnTiEoDCuAMK6GGhuQtYX87nE0q3yB83lnkBip3xVaEUbhrULiB8R+OE
	 fHjIVBLJk/teHeIKqk1+GUkSDbHekIOJnYhgtgLQmko6R1ucoWa/p1BNy0lAXlZJd19tG
	 ebxKwpS7Cfm5ZlI6ahHWHKTZ82RY8s5WBO/tETv0hB5Jyb7r9dPfmLwb1JqeXLEO7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413117;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=J4hJzcI3SGefYMQJtQTrFCntCw0zjLxU7O+gyPTJOjA=;
	b=crSaJxhNY8zdDHAimEojJmeTzJZbrdxTGqHZSne8B8UW9PNSAwDRLmuCgZZMblBl+J5K
	 TMbJhmdCZWSljSAIma/bpSjbmRoQYvdKWNufgzdVPFNihM3rGHDEyhEJ559PlUQvlMeJI
	 hVAKBW+8/FAo7jqhdLn0/OJo9jn2dTNCvRWSWnZSdyon63yfzNhzMMlXhlgkSXMldH0lO
	 Z1R68wOtdSWouQCg54b5lkSNGTyucFimk2uptV07JyicwqexDh/rSyingBVp5GdVTNZC2
	 9hZWaJfKedw4eFjJuKwDsQTys1syqwuru7ZIecfLEgaGlHzkld8YpJFJlJmKFztefYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0d+LjBkF;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C826F606A327
	for <tools@linux.kernel.org>; Wed, 16 Dec 2026 09:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C826F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0d+LjBkF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CD4C71A1AD3;
	Wed, 16 Dec 2026 09:25:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9A0AF60887;
	Wed, 16 Dec 2026 09:25:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9B87C103C1EC7;
	Wed, 16 Dec 2026 10:25:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797413114; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=J4hJzcI3SGefYMQJtQTrFCntCw0zjLxU7O+gyPTJOjA=;
	b=0d+LjBkFCRQX7E4bkAeI/rNvk7NIsfN2RBlnvqE2RG/p+NWfgsvCmFspU0DtNlLoJ+hV3Z
	76hHEABQisQ/GvooBwIB1HRZpvZ/LJFEhLJGOZexSm3AEJSquKQi8+RkVx4fgLG28TkGbF
	hlmd1kcsktmdv2bJaS+BjPvkFfjh8m2e3XJdnPLbs5Z3m3oMIbI8EUc5h9Ei5GvTmb80dM
	D1BsJYthOXmFgyB3AtBH242cCI74Z9QXFMgBScGPZBt/m292EjYPwNxnfj6f+gEHolNns3
	/BRqF78HeLSlnKNhnz7T94VoOXeS0WYl3MV6vhh4R/pmWiah2aMs5SsXDNSsMA==
From: =?UTF-8?q?Alexis=20Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: tools@linux.kernel.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Alexis=20Lothor=C3=A9?= <alexis.lothore@bootlin.com>,
	Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Subject: [RESEND] git-patchwork-bot: prevent wrong encoded split in To: field
Date: Wed, 16 Dec 2026 10:25:01 +0100
Message-ID: <20261216092501.31258-1-alexis.lothore@bootlin.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

notify_submitters() build the submitter To: header by RFC 2047-encoding
the entire 'Name <addr>' string through email.header.Header(). For long
non-ASCII display names the encoded-word exceeds the 75-character
folding limit and is split mid-token, shredding the adjacent address;
MTAs may then interpret the leftover fragments as bare local-parts and
append a hostname, producing a mangled and undeliverable To: header
(e.g.  '...@aws-us-west-2-korg-oddjob- rhel9-1.codeaurora.org').

Add the _format_recipient() helper which uses email.utils.formataddr()
to encode only the display name while keeping the bare <addr> literal
and intact.  While at it, make sure to use the same logic for both
branches generating the 'To' field. Add a small test validating that the
address part remains untouched.

Signed-off-by: Alexis Lothoré <alexis.lothore@bootlin.com>
---
An example of the issue in the wild can be found in [1], resulting in
the submitter never receiving the merge confirmation mail.  I've sent
this patch in August (see [2]) and got no feedback on it since then,
hence this resend (rebased on current master). I would love to see this
fix integrated in the bot scripts, as I keep missing merge
notifications.

[1] https://lore.kernel.org/bpf/178734001048.1447337.676425481174448454.git-patchwork-notify@kernel.org/
[2] https://lore.kernel.org/tools/20260824133456.23805-1-alexis.lothore@bootlin.com/
---
 git-patchwork-bot.py        | 12 +++++++++---
 tests/test_patchwork_bot.py | 25 +++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/git-patchwork-bot.py b/git-patchwork-bot.py
index 38cb76d479ee..964fc37ab733 100755
--- a/git-patchwork-bot.py
+++ b/git-patchwork-bot.py
@@ -32,7 +32,7 @@ import time
 from email import charset
 from email.header import Header
 from email.mime.text import MIMEText
-from email.utils import formatdate, getaddresses, make_msgid
+from email.utils import formataddr, formatdate, getaddresses, make_msgid
 from fcntl import LOCK_EX, LOCK_NB, lockf
 from string import Template
 from typing import Any, Dict, List, Optional, Set, Tuple, Union
@@ -997,6 +997,12 @@ def send_summary(serieslist: List[Dict[str, Any]],
     return str(msg['Message-Id'])
 
 
+def _format_recipient(name: Optional[str], addr: str) -> str:
+    """Build a 'Name <addr>' header value, encoding only the display name."""
+
+    return formataddr((name or '', addr))
+
+
 def get_tweaks(pconfig: Dict[str, str], hconfig: Dict[str, Any]) -> Dict[str, str]:
     fields = ['from', 'summaryto', 'onlyto', 'neverto', 'onlyifcc', 'neverifcc',
               'alwayscc', 'alwaysbcc', 'cclist', 'ccall']
@@ -1154,10 +1160,10 @@ def notify_submitters(serieslist: List[Dict[str, Any]],
 
         if 'onlyto' in tweaks:
             targets = listify(tweaks['onlyto'])
-            msg['To'] = '%s <%s>' % (submitter.get('name'), targets[0])
+            msg['To'] = _format_recipient(submitter.get('name'), targets[0])
         else:
             targets = [submitter.get('email')]
-            msg['To'] = Header('%s <%s>' % (submitter.get('name'), submitter.get('email'))).encode()
+            msg['To'] = _format_recipient(submitter.get('name'), submitter.get('email'))
 
             ccaddrs: List[str] = list()
             if tweaks.get('alwayscc'):
diff --git a/tests/test_patchwork_bot.py b/tests/test_patchwork_bot.py
index 220f42ed87c4..3debcfbb6d6f 100644
--- a/tests/test_patchwork_bot.py
+++ b/tests/test_patchwork_bot.py
@@ -488,6 +488,31 @@ class TestGetTweaks:
             assert result[f] == f'p-{f}'
 
 
+class TestFormatRecipient:
+    """Tests for _format_recipient() header construction."""
+
+    def test_ascii_name_and_addr(self):
+        value = pwbot._format_recipient('Alexis Lothe', 'alexis.lothore@bootlin.com')
+        assert value == 'Alexis Lothe <alexis.lothore@bootlin.com>'
+
+    def test_name_without_addr_falls_back(self):
+        value = pwbot._format_recipient(None, 'alexis.lothore@bootlin.com')
+        assert value == 'alexis.lothore@bootlin.com'
+
+        value = pwbot._format_recipient('', 'alexis.lothore@bootlin.com')
+        assert value == 'alexis.lothore@bootlin.com'
+
+    def test_nonascii_name_keeps_addr_intact(self):
+        name = 'Alexis Lothoré (eBPF Foundation)'
+        addr = 'alexis.lothore@bootlin.com'
+        value = pwbot._format_recipient(name, addr)
+        from email.utils import getaddresses
+        (parsed_name, parsed_addr), = getaddresses([value])
+        assert parsed_addr == addr
+        assert addr in value
+        assert '<%s>' % addr in value
+
+
 class TestGitGetNewRevs:
     """Tests for git_get_new_revs() with mocked git output."""
 
-- 
2.56.1

