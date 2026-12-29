Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541576;
	b=JRRKoi2iFqKvN5NMy29gqfp75wrtxxNqFKL19cIfkLIG/AiBEvmyXUWXo+si3mrwDxkl
	 Ba226fC1dPJdoU0YlboV+shxzk7/ljxNXARzkF56df8/hSVbR+7sgg4RFTPvcUaAH5Ws/
	 3Q+BE40aWe2JsAgW321bvt9lO3xSFACryquemTzvlsZO25ZVA+8oN4NoIhHrGE3uyi38n
	 l4Nf3tSv0edPHIKwzu6iBLOTgbXCavR6pGiY1ggNFSrrj+bzBO9MbEbf4BCcPj81SZL9N
	 fOznLuLW+sGqJ0MAKw+9BZzmL92TQUMQ5I5zEvEnI+0Yrtj8iPgHlgFrLl0eqHyjB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541576;
	h=Received:Delivered-To:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=sXtfmXwre4ZgusG0ERCzQgEZoVq3H3GiOpjASRwQVOo=;
	b=d8OyoA3wQLeeulyAFOFENjptKobwvG+jTwDxb+OqmmCcmnjDBWj4nGGYmcaPnFz3CkF/
	 Pw4ThfprgSgSyfEEW7hV92dozneh/AjWn0lPMRJUqt6Mp9KvbUue0lk3Fbpr3VzW05au4
	 riRft6DBkcY18FRRZdYPGMXT1ZzKkY0Ali+oDz/jOoOXN0db+xF5u88I0DAYx8RwDyLUi
	 rhnNtnABbvQpSamnPJsau2jX2MyyDL2FaN6C1lZ2KTp2BzAZHbMEc2wo86brvNenQ3vmb
	 qoBrEQqX+0XKpXd+2xPe3A7E5uGoLzqY9aNcPSa9eIlR4+5d3v1GgIc3rlWzG+8sQ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InPuqplg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD97F606A31F
	for <tools@linux.kernel.org>; Tue, 29 Dec 2026 10:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InPuqplg
Received: by smtp.kernel.org (Postfix)
	id 9A2121F000DA; Tue, 29 Dec 2026 10:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1A91F000D9;
	Tue, 29 Dec 2026 10:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798541576;
	bh=sXtfmXwre4ZgusG0ERCzQgEZoVq3H3GiOpjASRwQVOo=;
	h=From:Date:Subject:To:Cc;
	b=InPuqplgLPsm66Q9Uu68JB9zd9Il3iRilPBm6nti+Oo4Oha4eTrcYdfy40kj8WjAq
	 8mZsWdHYJISs0/mhc8/bxcuqVIuRg/Sso2hghjO3wk5trmfWxg6uF/BQACd0+sjmgn
	 p4CQs0ufY26S/D7xCGokmzYjZLMsGLsa3MC0kR3EOsl2DUoVOmobByjVytH6AP9FqM
	 KibJZX7ovs0+uQlsZnBU/k9fIoPQLc/i5vDlkdQl9m3T1WS4JpfoBlhBVo2Qex1q1b
	 MWKkodWdmx05zrcWmO40lqjtP94rC/e6URmUKYMGwtcfinidPa5PUCAchXq3k9Ah99
	 nIJujFtyu2DuA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 11:52:26 +0100
Subject: [PATCH b4] ez: skip the base tree lookup for --show-info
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
Message-Id: <20261229-show-info-skip-base-tree-v1-1-5ebc666600be@kernel.org>
X-B4-Tracking: v=1; b=H4sIAOmQM2sC/yWMwQ6CMBAFf4Xs2U2kwSL+iuHQ4qusJi3popAQ/
 t2qx5lkZiNFFihdqo0y3qKSYoH6UNEwungHy60wmaOxtTEd65gWlhgS61Mm9k7BcwbYNtZ3Z4T
 WtScq+ZQRZP2tr+Qb6v9OX/6BYf4+ad8/nqfVOIAAAAA=
X-Change-ID: 20261229-show-info-skip-base-tree-646b98ef7a75
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3805; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=aHQq8lw4vZWsP9OllvFUUkCqd93RxDPhlwo8d3emmR0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNJ7I2PZxuW75F/8ud3R8/zY25EDazvDhL93b27SOz2
 QKigkL1O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbSvpfhn+29ELmoSeosbpOn
 1fmv/qH6L9bdX3+eXHg5v/mZnta3/Az/M+/ujrwt25s1oadhwp7/7B/UgqzeL/e7K1l9QHTHjEO
 6HAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

'b4 prep --show-info' is slow in a repository with many remote branches,
e.g. on a busy server, it takes around 7 seconds in a Linux kernel tree
with 2400 of them, instead of just over one second before.

To find the tree for the 'base-tree:' footer, git has to check which
remote branches contain the base commit. This was done twice: for the
info, then for the preflight hash. Neither of them needs this footer in
fact: it is already part of the cover letter, which is not used there.
With a single patch, it is added below the diff, where 'git patch-id'
ignores it: the hash is then the same, and the checks already stored
remain valid.

Note that these slow lookups are still done, e.g.

- 'b4 send' does it twice: for the footer, then for the base-not-in-tree

- 'b4 prep' does it with --check-deps, --check, --auto-to-cc and
  --format-patch

A workaround is to set b4.prep-base-tree to avoid these lookups, but it
is not convenient when working with multiple upstream trees: there is
one value for all the series. Removing old remote-tracking branches also
helps, but they might still be needed.

Another workaround could be to only look at branches of the remotes
listed in MAINTAINERS, but only after having been checked by git. It
might help a bit, but will still be longer than before.

Fixes: a345d5d9b30c ("Work out the base tree of a prep branch")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 src/b4/ez.py | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/src/b4/ez.py b/src/b4/ez.py
index 20278bc..a5f6684 100644
--- a/src/b4/ez.py
+++ b/src/b4/ez.py
@@ -2870,6 +2870,7 @@ def get_prep_branch_as_patches(
     usebranch: Optional[str] = None,
     expandprereqs: bool = True,
     force_cover: bool = False,
+    findbasetree: bool = True,
 ) -> Tuple[
     List[Tuple[str, str]], List[Tuple[str, str]], str, List[Tuple[str, EmailMessage]]
 ]:
@@ -3020,10 +3021,13 @@ def get_prep_branch_as_patches(
     base_commit = get_stated_base_commit(usebranch=usebranch)
 
     # Like ${prerequisites}, ${base_tree} is a whole line or nothing, so a
-    # series without a known tree doesn't get an empty footer
+    # series without a known tree doesn't get an empty footer. Finding the
+    # tree can take seconds: callers not using the cover letter can skip it
     base_tree = ''
-    if (found_tree := get_base_tree(base_commit, usebranch=usebranch)) is not None:
-        base_tree = ' '.join(['base-tree:', *filter(None, found_tree)]) + '\n'
+    if findbasetree:
+        found_tree = get_base_tree(base_commit, usebranch=usebranch)
+        if found_tree is not None:
+            base_tree = ' '.join(['base-tree:', *filter(None, found_tree)]) + '\n'
 
     # Put together the cover letter
     tptvals = {
@@ -4638,7 +4642,7 @@ def get_info(usebranch: str) -> Dict[str, Union[str, bool, None]]:
         get_series_details(usebranch=usebranch)
     )
     todests, ccdests, _, patches = get_prep_branch_as_patches(
-        usebranch=usebranch, expandprereqs=False
+        usebranch=usebranch, expandprereqs=False, findbasetree=False
     )
     prereqs = get_dependencies(tracking['series'].get('prerequisites', list()))
     tocmd, cccmd = get_auto_to_cc_cmds()
@@ -4905,6 +4909,7 @@ def get_preflight_hash(usebranch: Optional[str] = None) -> str:
             addtracking=False,
             usebranch=usebranch,
             expandprereqs=False,
+            findbasetree=False,
         )
         hashed = hashlib.sha1()
         for _commit, msg in patches:

---
base-commit: 106ec9d7f7a8d9da96812dbd76b66e936cb35ece
change-id: 20261229-show-info-skip-base-tree-646b98ef7a75

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

