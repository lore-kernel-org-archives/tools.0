Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238149;
	b=AD6gqsz7LfPvfBr0ap6Oi9tgD4hTwavtAIM3hu/j3mTm9PVU4gZ0vVP3X7UfsBdSJSrg
	 ssEdBrUA5YXAi+0qXSGYYL1TFNh1ylllEKho7svSS/Hen869KTzAnkJ0X5qyS6wkhsIQY
	 IH7njodjipTsA7lBP+v+d2/liVvdK6yQbzo1xU553RktVa93+hIFFk3daujWqkWmKNIw4
	 VG7AtowcR3Jo+U2mpJHR7pbak3cXaFU9d6/jwe2wW//Wi5jr4yPcTqolgdJTScyrL6foy
	 XSGKuV0QcCyhQ4mpY0dJ1jNzPdsqM/GP1nHZeWKvvwyPEdeJzQ58d5A0sqTXSLCoDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238149;
	h=Received:Delivered-To:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=MOem8VzU0bSKQy6mvNSuzVr4PSiBFECFOjfLfgCq250=;
	b=WhusZPW2xn6V4k0dJsgD/3rjwnGZn6suXEelQpKP5E43Cl9F+aoLSvTB8dDuRjJ7Fv7n
	 6TbCAQPgr867Nokg6V2zanmAmUV+hecqwZM+y9QHyZ5W6Mj2EO3LLb30HF4yCWbTl+VHQ
	 aMRlgz+UvPZU4c+r9Th+9IwDlSmsso6e8E8QPmHR8Q+1t4SHs9TqR9VbJuvv4pyglXdMt
	 sh2tsiTVrhLFuSSnkQJFvIrOHIxxdDCeIS9K44eLOM3kid9uXEssA0TOolDMV8xZD6ERq
	 PONW7uE0awmmwUdEZdtns+YgC5Rl8ayU8nuvDrN2E3zttAp/V6XWFSo9zRSYq2c4Hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2gDH20Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366E3606A31D
	for <tools@linux.kernel.org>; Mon, 14 Dec 2026 08:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2gDH20Y
Received: by smtp.kernel.org (Postfix)
	id F177F1F0156B; Mon, 14 Dec 2026 08:49:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365011F01569;
	Mon, 14 Dec 2026 08:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238148;
	bh=MOem8VzU0bSKQy6mvNSuzVr4PSiBFECFOjfLfgCq250=;
	h=From:Date:Subject:To:Cc;
	b=a2gDH20YKW+fyf8EZBAzchJ3AKG3fEUjUC8g9b1MQ9Mg7Jwi/Tc3c36J6GY2pFLau
	 BmJ6Xtc6mjetlLoHDYbxpn/ZNmOodq6PHWDx3YSbfkQa0i8utogrscwL8IEv/Td6RY
	 SrYGNFltfaeas0fSCWBlTSoOstX7bpaikJ6oVfDYL0OvLg2qKzj+f6LLJc/s9HlxNY
	 Oz2WXOUYwQwpypBxjz2sfungPgufwX3U7DIL6kZ8UFnzILM8xhkhcK04cpVQvXgaHC
	 gQ+emOwMqbkn7XzVgaOPnNOho6xS5+Tr4Obug2JswtTII0psAK7+KubSEQdXeBXsil
	 XqYi5pvc1Wmmw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 14 Dec 2026 09:48:21 +0100
Subject: [PATCH b4 v3] ez: add subject prefix flag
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
Message-Id: <20261214-prefix-v3-1-47ea362a219d@kernel.org>
X-B4-Tracking: v=1; b=H4sIAFStH2sC/12MywrCMBBFf6XM2kgyzaO68j/ERWKnbVAaSSQop
 f9uiCjo8j7OWSBR9JRg3ywQKfvkw1xCu2ngPNl5JOb7kgE5SoHI2S3S4B+sM71QRhiSVkI5v+s
 qOoKTcCrd5NM9xGd1Z1GXf00WTDCO2hpH3LXKHi4UZ7puQxyrI+OHUxy5/HJYOKm7QWhNbterH
 25d1xeg6gA22QAAAA==
X-Change-ID: 20241220-prefix-87d15717e4a4
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6045; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=5fUUJ5kFDX2FuM1Ce7NkrK2a7ZqNZbaJgtzKjpboUqU=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrH61baU+ncVsU0r7MwwSCs8HsC2bki/MCcA/mR
 t4J3dshWJyJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCax+tWwAKCRD6UCkIqsW9
 0FXAD/9H1J2P+4LFchLJ7FkfdBnKPQzunqynPMNp2PSFS2uSG2we6oLkbmGASrbE1lWyDmGIevZ
 NWS1qiAYu+rfcDBzTIvB+xPer8Tl8YZsVttUmIDahRwbvMXJK/YKDN7wJn4z85jPBFYz6t3Emnp
 OmaPrsOQG5bgrqedeyLjyVx1SaAb2Hcbypj9ApBj7ypDnjxbfc+Em7jk9ErEPAZS7BMwXKwiSNb
 YoBKLtV6Z+nW1BAkStGxAvmedESk1qbqji6qUijZnxxka7xNHsF7WFi5WEy0WunpxPULLYsJpYr
 YtcYR0eWS0UwHQXS/ypJ6fqm6+vHsJXz9M9gXcoPZikXqHwgr72WGW6eueKDpVlC1nySI9ypY6M
 arVPiys+cRiZuCMEG9Dsgbj23EbxkwmqtN5qw7QXsCJBQ743TFmSJyih62y4qxWfmRjSul8KWvd
 2E5yS4T45zTwQOZTHecgTrqh/qhvWVjrGzLPaitlO76ilZbk9O4HUqBQXcwIuFtYQROR4ISPF0q
 j4Gz0j3RrS89IDXk+kNdAAfg1+XVhgsnNSmASHkJ8kts7qJwWRvpJhekzY0TBBZY0Sl8YOEMIsP
 DH7hl6zm20d/k16AWhqc2wwdLR+iGr0+QvBBYv8cRpJYGBcDI+t5bk1be7TbiU1yUTmGZF0hlQg
 mp/MSJhdCh2h/Aw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add a flag `-p PREFIX`/`--add-subject-prefix=PREFIX` to `am` and `shazam`
commands. This flag will add PREFIX to the subject line of each patch before
applying the patch.

One use case for this is when composing trees that consist of patches from many
different sources. Adding a prefix to the subject of each series makes it easy
to see the origin when scanning the commit log.

Another side effect is that git will not remove the `PREFIX: [PATCH vX x/y]`
prefix from the patch when applying it. This might similarly be desirable in
some situations.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Sending this again, because I think it is very useful. I have been using
this feature extensively for two now. It is helpful when building series
that has dependencies applied before the cover letter. In the git history
blow, the two dependencies has been applied with `b4 shazam -lsp LIST
<id>`, resulting in the clearly legible log:

ed8f512dcf1e * block: rnull: add module parameters
a50ae7b9a21d * block: rust: rename `SECTOR_MASK` to `PAGE_SECTOR_MASK`
815ae1d70c30 * block: rnull: complete the rust null block driver
f2956cca3cbf * LIST: [PATCH 11/11] rust: page: remove `Page::copy_from_user_slice_raw`
9d0a21b5ecc5 * LIST: [PATCH 10/11] rust_binder: access page data through `SysMemLocal`

Changes in v3:
- Rebase on master (2026-12-14).
- Link to v2: https://patch.msgid.link/20250204-prefix-v2-1-468f166eb9d5@kernel.org

Changes in v2:
- Add prefix to dependencies when using `b4 shazam`
- Link to v1: https://patch.msgid.link/20241220-prefix-v1-1-026a7be0b35a@kernel.org
---
 src/b4/__init__.py | 18 +++++++++++++++---
 src/b4/command.py  |  7 +++++++
 src/b4/mbox.py     |  5 ++++-
 3 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/src/b4/__init__.py b/src/b4/__init__.py
index 03efe0f..45e8981 100644
--- a/src/b4/__init__.py
+++ b/src/b4/__init__.py
@@ -1260,6 +1260,7 @@ class LoreSeries:
         copyccs: bool = False,
         allowbadchars: bool = False,
         showchecks: bool = False,
+        addprefix: Optional[str] = None,
     ) -> List[EmailMessage]:
 
         usercfg = get_user_config()
@@ -1435,6 +1436,7 @@ class LoreSeries:
                     copyccs=copyccs,
                     addmysob=addmysob,
                     allowbadchars=allowbadchars,
+                    addprefix=addprefix,
                 )
                 if local_check_cmds:
                     lmsg.load_local_ci_status(local_check_cmds)
@@ -3845,7 +3847,10 @@ class LoreMessage:
         )
 
     def get_am_subject(
-        self, indicate_reroll: bool = True, use_subject: Optional[str] = None
+        self,
+        indicate_reroll: bool = True,
+        use_subject: Optional[str] = None,
+        prefix: Optional[str] = None,
     ) -> str:
         # Return a clean patch subject
         parts = ['PATCH']
@@ -3872,7 +3877,9 @@ class LoreMessage:
         if not use_subject:
             use_subject = self.lsubject.subject
 
-        return '[%s] %s' % (' '.join(parts), use_subject)
+        prefix = "" if prefix is None else prefix
+
+        return '%s: [%s] %s' % (prefix, ' '.join(parts), use_subject)
 
     def get_am_message(
         self,
@@ -3881,6 +3888,7 @@ class LoreMessage:
         extras: Optional[List['LoreTrailer']] = None,
         copyccs: bool = False,
         allowbadchars: bool = False,
+        addprefix: Optional[str] = None,
     ) -> EmailMessage:
         # Look through the body to make sure there aren't any suspicious unicode control flow chars
         # First, encode into ascii and compare for a quick utf8 presence test
@@ -3927,7 +3935,11 @@ class LoreMessage:
         hfrom = format_addrs([(str(i.get('Author', '')), str(i.get('Email')))])
         am_msg.add_header(
             'Subject',
-            self.get_am_subject(indicate_reroll=False, use_subject=i.get('Subject')),
+            self.get_am_subject(
+                indicate_reroll=False,
+                use_subject=i.get('Subject'),
+                prefix=addprefix,
+            ),
         )
         am_msg.add_header('From', hfrom)
         am_msg.add_header('Date', str(i.get('Date')))
diff --git a/src/b4/command.py b/src/b4/command.py
index ad7dea7..2d97fe2 100644
--- a/src/b4/command.py
+++ b/src/b4/command.py
@@ -173,6 +173,13 @@ def cmd_am_common_opts(sp: argparse.ArgumentParser) -> None:
         default=None,
         help='Record (or do not record) this series for future "thanks" generation',
     )
+    sp.add_argument(
+        '-p',
+        '--add-subject-prefix',
+        dest='addprefix',
+        default=None,
+        help='Add a PREFIX: to every patch subject line',
+    )
     sa_g = sp.add_mutually_exclusive_group()
     sa_g.add_argument(
         '-l',
diff --git a/src/b4/mbox.py b/src/b4/mbox.py
index 05ca145..77f6d75 100644
--- a/src/b4/mbox.py
+++ b/src/b4/mbox.py
@@ -357,6 +357,7 @@ def make_am(msgs: List[EmailMessage], cmdargs: argparse.Namespace, msgid: str) -
         copyccs=cmdargs.copyccs,
         allowbadchars=cmdargs.allowbadchars,
         showchecks=cmdargs.check,
+        addprefix=cmdargs.addprefix,
     )
     logger.info('---')
 
@@ -506,7 +507,9 @@ def make_am(msgs: List[EmailMessage], cmdargs: argparse.Namespace, msgid: str) -
                         ' Deps: Applying prerequisite patch: %s',
                         pmap[ppid].full_subject,
                     )
-                    pam_msg = pmap[ppid].get_am_message(add_trailers=False)
+                    pam_msg = pmap[ppid].get_am_message(
+                        add_trailers=False, addprefix=cmdargs.addprefix
+                    )
                     b4.save_mboxrd_mbox([pam_msg], ifh)
 
         b4.save_git_am_mbox(am_msgs, ifh)

---
base-commit: a197217121f7bc3e4ea614d524eb741ab806dbd6
change-id: 20241220-prefix-87d15717e4a4

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


