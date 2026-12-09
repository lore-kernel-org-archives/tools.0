Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828172;
	b=MjL97w0e8PXBdUks/7GqYCNem2kUON8fSGCxFHx1q89VXf1spkzM951JpW9t6Bi0updo
	 e815UzFOqmZUCnxPSWGEFkMr7YwuGL8E3aWXGCU7fmnTrN8uLYqb8lTcI0dJ+Ry/svBF8
	 kkKyvkI8HpTfbdvxisDOnwziNLVpZOS3Ewq4H2ThKRvouLnNM/WEhwuelzp0FtbBjeqbX
	 QqbeiZWu53PEgX5lK7amQSq1JetoH/vb4RECFyY0da9v+KptGZwnTrzlGyQLiqm2aTt+Y
	 TfpMiFb4RpnomaeB3TfAz98jUD7hhy1L5To5Q5RC+5VLMt7SiqA1X/RjrwWJoz/EqKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828172;
	h=Received:Delivered-To:Received:DMARC-Filter:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pv0lNUV9Hdt+sofQHnerVM3jCqNEHwOtM/o2rTs5b8o=;
	b=RxLZUhTtoB7tmg8n8uqTtyvGxG+wqHT+dHHV+y6ddVtwneZXmIMovLIRFSAvzW8hoYrl
	 HH+RV0TZsS0Qj6jKJY3UjLe0EMxKe/EuYdJSH4NVx46pD2dcn3JTc4RQPQetglJhgdI20
	 /Lxvi2Wp6RN7K32cR1DA2Js07a/PGLngu1puml0hw68Qf15W61XBWl6lJ24BfKrTWJdaK
	 AmdAbIs519ZQ1cQW5S23yf769EI/91ObWhZQ1812brgmZ5MsLYINq+1WL1b/bGkarOCH2
	 5xSwmCwIu8OlHdrNlJZgVgO+jqiVgIujWXwvkfQlWZxNfjfBxQfCwnk0bp93BCrQCtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XO+Ul3iN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323BB606A6AD
	for <tools@linux.kernel.org>; Wed,  9 Dec 2026 14:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XO+Ul3iN
Received: by smtp.kernel.org (Postfix)
	id 12DFA1F00A12; Wed,  9 Dec 2026 14:56:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=95.215.58.74
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796828172;
	b=IoQQ0g4KORwQAufSnjkEJYdNRUDqec3nnRt315+t8mMSpZJJzox1GlgkfT4mlaroRvDr
	 3pSfYq3aDyCan+dOJBFM0AG5re6ydS/6otA2Bb3daCYQzqmHZCE5kitUPtnGK+w3ATXA/
	 KT60YSnBSfFgOqv7DtO4ALJiptF7Tlbv1eLbh9XkPNOx1qA2r6VMYd6jIZCwOoF2d9Uig
	 yZ0dv4EBPp7UfF3/3jYjxPacNqJqWZu5FPnseBMa1AnmbbamUVNhdreS+EyQukOBACypK
	 SJXUAiJrKoHLQnGjQZAMRmjPreCdVZlFkXA5+0Mr6T62a6ndVqAuhcen031Ww46GOew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796828172;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pv0lNUV9Hdt+sofQHnerVM3jCqNEHwOtM/o2rTs5b8o=;
	b=O33T0XDyi06GQyStxy1mkrZ+OhwRDZGznLnSy9URrskgkdOprZiHUvJXR/k8Wn0aUe0B
	 CgP08T4rLbEKQaQ7uu/yra2Itp2zYUmbNSZOJ6LNyafUwg32Kh253Zvnszj/q4YjFnCfK
	 +ZsefKG739XSj8qVWwykePo43qGlOEVj05GVbHQqFOUoD8vUhvRhrtu6XsPE6zFRMMnQa
	 fD31AzSCLB26XPtPeyZTs6n4JpDnaVnXlLFy/+Oe3Ev+0L/cgwqf6mdA+UDKAnv6DEwAw
	 dBwmHkPqY1aLdwScPOjMb0RPMzkozy9/KPjOh2NgP2T+6ejSdYOu/eMjcih+endrA/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XO+Ul3iN;
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.74
Received: from mta1.migadu.com (out-74.mta1.migadu.com [95.215.58.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 243211F00A11
	for <tools@kernel.org>; Wed,  9 Dec 2026 14:56:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XO+Ul3iN
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 243211F00A11
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: tools@kernel.org
DKIM-Signature: a=rsa-sha256; bh=QxYy02EZXU6+8dOSqASz2EDwy261D8EaWHQY570SU1g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796828169; v=1; x=1797432969;
 b=XO+Ul3iNDQiMJcHbsJPdocIvJL4Q+Pk76XXofDk6TzQwRhj5Gca5LW3DREvclPaanwOHsQ1R
 pC5X0OejTln4kV4ShKJxFe9wrx1pb7zT1vwljGQEZVg65S40ZHxUIoiszBIXPf0jr3BBeX11zZa
 gP5ZOl977T16LIIRQrGbrHqQ=
X-Envelope-To: tools@kernel.org
Received: by smtp.migadu.com with ESMTPS id dbcf480df7481432;
	Wed, 09 Dec 2026 14:56:08 +0000
X-Mizu-Trace-ID: dbcf480df7481432
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
To: tools@kernel.org
Cc: Siratul Islam <siratul.islam@linux.dev>
Subject: [PATCH] prep: put reviewers in Cc
Date: Wed,  9 Dec 2026 20:55:43 +0600
Message-ID: <20261209145557.32899-1-siratul.islam@linux.dev>
X-Mailer: git-send-email 2.54.0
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

Per https://docs.kernel.org/process/maintainers.html docs,
reviewers should be CCed on patches, but b4 puts them in To:.
So move them to the Cc list instead

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 docs/config.rst | 2 +-
 src/b4/ez.py    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/docs/config.rst b/docs/config.rst
index ab990f3..fb72d37 100644
--- a/docs/config.rst
+++ b/docs/config.rst
@@ -1307,7 +1307,7 @@ Contributor-oriented settings
      stdin. If b4 finds ``scripts/get_maintainer.pl`` at the top of your git tree,
      it uses the command shown below by default.
 
-     Default: ``scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nol``
+     Default: ``scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nol --nor``
 
    :term:`b4.send-endpoint-web`
      The web submission endpoint to use. See :ref:`web_endpoint`.
diff --git a/src/b4/ez.py b/src/b4/ez.py
index a7093d4..2f59197 100644
--- a/src/b4/ez.py
+++ b/src/b4/ez.py
@@ -4754,7 +4754,7 @@ def get_auto_to_cc_cmds() -> Tuple[List[str], List[str]]:
     if config.get('send-auto-to-cmd'):
         tocmdstr = str(config.get('send-auto-to-cmd'))
     elif os.access(getm, os.X_OK):
-        tocmdstr = f'{getm} --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nol'
+        tocmdstr = f'{getm} --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nol --nor'
     if config.get('send-auto-cc-cmd'):
         cccmdstr = str(config.get('send-auto-cc-cmd'))
     elif os.access(getm, os.X_OK):
-- 
2.54.0 (Apple Git-157)

