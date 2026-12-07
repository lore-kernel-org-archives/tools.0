Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615786;
	b=3koz92+5Kd/qM2UuqxyvFbK0zBzY8wshX8XWPp8vGVzM1jiA3nXKrDdHbXnOKcU1ELar
	 3MgI9ctgh9e7aai/XF4KL8GfcjCOKQgfIlHiGSBOQiTOsZlQWka+Mq3G2CEdq1VvfTR0p
	 5ac5M65lRfa8myiW22ZVr7z+/0vI/BxVMyMnyweMjQehxL7xTGnGqk2aI4evvATAvjr4e
	 MngvFylVLBsP+aYLO26hQyuAezYuxp2yuBkOK7MZl7+5D3D0oVcuMhzcb4RyHRnvQBI7+
	 zD2Dy8YFV4e6gocOyuu8Ru+hxGVI87rQmuQFWqFHbGLJsJzLAuyuEzrA0lfPNhxTWKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615786;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hLWl74PuqziIakkLwKsr/fYN2ej1i+gLJsnelzhe1R8=;
	b=MWWSRO8La3VzGs0Fd+GNWxOQ+xFXeFhXapkS1KckXCew3IKcgIMTL0/LJjinCXcxIrfT
	 62/+dx8PUcIOWa2dj4e1cg8j+WuAOgxtKuYIE9RUrg28N6pPIhYRhXgLYccg0sCZCd3Wn
	 KralNT0i76yc4u6JCQxbAjqSaiL6isgedOzjgatRU55mhFAkZC4/37/vFk/FjIr4N7V12
	 BnzHdiJf8f3ugnFPD6HvywSjlBwi+TwLU1VnYsKmwXmXb69mXTj7MdZswZX6Qqlvmyfl2
	 7MumrIqZYHkSAunxUHwAYgUNu1S8c8dw8vTcyRmFEJlpEvieD1AW1EKTRLzImMXAvug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BS7NiiO1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E674606A31D
	for <tools@linux.kernel.org>; Mon,  7 Dec 2026 03:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BS7NiiO1
Received: by smtp.kernel.org (Postfix)
	id 1EDD31F00A07; Mon,  7 Dec 2026 03:56:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615786;
	b=WcAY3DsGYsbpkJdEElIGoohXC61e2KUBDdjuJRLk09OBrgyleMeCWo3SHdOuRitBDLA9
	 2Rzf70GPb65+4kq9fcFYgzip0aT7/jF+Djew7YjvM2pb8t0IIRJ1QHfORze9cskDU06dn
	 SVNc/ih2ZU5eUpoPugmhOqfNz2p4wX/r/QOsjM3O3hRut33gQVBC7pAKot9QJQjuN6nZH
	 2eHnNN672YASPfncFTDaiYO8tuuFVNhPmwMCFMhCuaw+erqIxJNdr/DAd3Qi1hD9L4u2P
	 4jRS3kSXqJvP8EbrTqVLKOMprVozd3dXkAlblUusZDWCCKAp4s+fwv4PTutvPPqRb4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hLWl74PuqziIakkLwKsr/fYN2ej1i+gLJsnelzhe1R8=;
	b=bQ2dBHPMiHtAAhNyZMlCsi2PHjXoOVT4aKMZr4O8M77u1OYl9rdV3fziwh8bs9Rrq6sr
	 DyKirNdzNY0gcvP6yGpKwVQodnDc4+9QXCSnWYTvpIVBk1mbIreBQBZZWhKMPDtLsV5jp
	 ybhVIXkg2f3RLTOfM9BudmywlTineSsXN0rmZevIkFItmK7dmhdq8b0hsOPD5PU0F4yGj
	 p0MzhgRZ3FuV78S2bkaoCnX3LzsgwpJjInvhZQQBwUeMySQZSZQefLbq8h4VbPFeY+uIp
	 CCbVWWS/fwtrr3c2CcGIEAL6pPrx89AfeUAxVoXwTBkVsyveA3hcXewfpt3aK4ozLDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BS7NiiO1;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 876381F00936
	for <tools@kernel.org>; Mon,  7 Dec 2026 03:56:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BS7NiiO1
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 876381F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so7154457c88.0
        for <tools@kernel.org>; Sun, 06 Dec 2026 19:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615785; x=1797220585; darn=kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hLWl74PuqziIakkLwKsr/fYN2ej1i+gLJsnelzhe1R8=;
        b=BS7NiiO1kywPlx3NMLHngzHzk3XGJywU8leQVNB3sf2J8LoD/xPERTXQ43DQ8aXMpN
         G8dFHCz8aXuIZn6tQz1UVfoMnYav4NHvCiMuZcCBmQMYpY+HwfZql7A/n9j0sCpHSlQ7
         smdDF7DeyAfsjP++QYOqprgAUFrRg4qwCgzQCUGSZQGvUeuIlZlLbM945ms6GwZI7wm2
         9wt3xBrXzL0daNNc1+LAm83I616Oi+gNlZwzFZ57oj7jAXXFxxFkjRTYAynKYYj2l/QG
         AUHwKEAX+wae+wCeXf0xhsUi35r9O1T0RLF7XsabQzakr9/+/QqeD+ZO+u5yCgDMB2+C
         oPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615785; x=1797220585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hLWl74PuqziIakkLwKsr/fYN2ej1i+gLJsnelzhe1R8=;
        b=BQHMDdSpMNmUWGtRxOKzWXMHJ5fDmf9ns+JN6t0PfPb2uEp56FZwwLygBpXLLPBBKi
         LtlCIge2enz+wIQXwlUnYymrK2YzGvVnL7otdbfh388N+WTCr6Fr+EL6p8a8SyY6rUcj
         itpMWzIlcmTPuFm5XIMescQ61TmjW+FURRuUWxGZmoBfXenLBdXEF+a3MvlJp48RLGfo
         Ehjshqq4noqkpcvprr65xDTGhozsNZOMPDWP1GZSp1Go43IZWNPAc5dxTVXwHcgpyUTk
         PUsqMeXbTjiDxr/9tz1MZYLJw6QgGGRv7r9zwlkQ2Zae9wKrLXtPW3bK8sOfj0VelJ3E
         nuYQ==
X-Gm-Message-State: AB4q+uGBoa34C+yYnpSNKouuA+RL0KRVQyM3UTju0lqW/df0WVFlCD4q
	YOoIgHGROoIA56RL+SimYJ1l9JHLMSWzzZyM4dgstVZA/VVJBqhpBZqJuJlN4A==
X-Gm-Gg: AZFdTZedp9txL29Sb31DjQFT6obtHEFPRpG0egOi9dNm2TgyQEGl+xVQhO5RWu1O7NC
	FQnuXlwvWMxVhuTFUX95yV5q60M8vgZnUYIzL7Ae3zIRbbr6TG1lD22YxmJIPGuQ0wKWHkzsa3v
	dy5FEKE6zbLwWjzipZY1VFqbh4GjK/Rf42kK95VmLI2+9J31QmkTTZVIVpoRJ0yrk+6x4/yD7mL
	4mqZmd19VZZTAtIfJOET30Rv9qisZwJnNoXzzRml+P0Z4voUTBQe8Wn+80ddT1QtmosqwUu6iGq
	hP9sPyyJcD0Zh8jAseTnT5p+wXexGOijQ8kvlhMu6ma/c/pn6ax4j+ameeSGpB6ZBaaAXEDYi34
	/+n0gdcoJTfwdoNuKV7titELOuzNyNlvXwY72Wmniry3Jt44v+jszLOWMqWCzVpcBFnDScoMU0L
	wiXytZJNTQCK5FwXXgG04FTEJpfKRZj4Ou2Z+48SD6T+PACcMyhkudwjpKJvMYC/G4WDIXRGowE
	uDcIbNxE5FgjAM/zZ3XzDlOnZkigaDWe6Y3HKbavV6czSjyaulqM20+Lzn3it0xueNFQsAnlu2f
	LVhA1Sh3b8Ek5vvAnq9cxtBT3be43c93rpErD3hIdspSnwyFJeBXuqTccFEqAEAv1W+D4BAaOSR
	ulocZrB4k8+mW7i4lkuYR7pUsHCFj7EM3bJd5cpQ=
X-Received: by 2002:a05:7300:c019:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-38751fc9377mr10573008eec.4.1796615784520;
        Sun, 06 Dec 2026 19:56:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:8fc2:4cfc:baab:4039])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40762404eec.11.2026.12.06.19.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:56:23 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH kgl 0/6] Optimize pull, Gmail import, and Lore feed update
 throughput
Date: Sun, 06 Dec 2026 19:56:09 -0800
Message-Id: <20261206-perf-v1-0-f35288175d42@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFouFmsC/yWM0QpAMBhGX0XftZVNrfEqcjH8+BHakJJ3N1ye0
 +lc8OSYPPLogqODPS9zABlHqHs7dyS4CQyVKC1lYsRKrhUmU2Ss0TbVEiFdHbV8fpsCYzeh/KX
 fq4Hq7R3gvh+TKdnobQAAAA==
X-Change-ID: 20261108-perf-892e8a86a361
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

This series eliminates the primary CPU, disk, subprocess, and HTTP
round-trip bottlenecks during kgl pull without altering delivery order,
failure isolation, or idempotency guarantees.

Catch-up pulls and routine steady-state updates previously spent most
of their wall time spawning four git subprocesses per commit, parsing
full MIME bodies merely to inspect headers, rewriting delivery state
JSON files atomically on every message, delivering Gmail messages
sequentially without automatic retries, and re-downloading every Lore
manifest unconditionally in serial order.

The series addresses these bottlenecks in six patches:
- Collapse per-commit git invocations from four calls to one by reading
  blob contents directly first and extracting commit dates from a
  cached revision-walk format.
- Parse only RFC 5322 headers on delivery, date-selection, and metadata
  hot paths instead of decoding entire MIME trees and patch bodies.
- Batch delivery state checkpoints in memory during bulk pulls while
  preserving immediate write-through defaults and guaranteed flushes on
  failures, rollovers, or exit.
- Make Gmail target thread-safe and enable built-in retries using
  per-thread service instances, synchronized connection setup, token
  refresh, and label translation, plus intra-pull duplicate message
  serialization.
- Add a Gmail target concurrency option (1 to 4, default 2) to pipeline
  Gmail pull deliveries concurrently, draining in-flight duplicates
  before dispatch and settling delivery state, tracking, progress,
  interruption, and failure isolation in strict FIFO order.
- Cache HTTP ETag and Last-Modified validators bound to the responding
  mirror for Lore manifest checks to short-circuit 304 responses, defer
  epoch and validator commits until git fetches succeed, and parallelize
  multiple Lore feed updates.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (6):
      Collapse per-commit git invocations from four to one
      Parse only RFC 5322 headers on delivery and metadata paths
      Batch delivery state checkpoints during bulk pulls
      Make Gmail target thread-safe and enable built-in retries
      Pipeline Gmail pull deliveries with ordered FIFO settlement
      Cache manifest validators and parallelize Lore feed updates

 docs/configuration.rst        |   3 +
 korgalore-example.toml        |   2 +
 man/korgalore.toml.5          |   5 +
 src/korgalore/cli.py          | 793 +++++++++++++++++++++++++++++++++--------
 src/korgalore/gmail_target.py | 368 ++++++++++++++-----
 src/korgalore/gui.py          |   3 +
 src/korgalore/lore_feed.py    | 299 ++++++++++++++--
 src/korgalore/message.py      |  95 +++--
 src/korgalore/pi_feed.py      | 292 +++++++++++----
 tests/test_cli_misc.py        |   3 +-
 tests/test_digest_history.py  |   6 +-
 tests/test_gmail_target.py    | 257 +++++++++++++-
 tests/test_gui.py             |  27 +-
 tests/test_lore_manifest.py   | 476 ++++++++++++++++++++++++-
 tests/test_message.py         |  97 ++++-
 tests/test_pi_feed.py         | 120 ++++++-
 tests/test_pi_feed_git.py     | 190 +++++++++-
 tests/test_pull.py            | 801 +++++++++++++++++++++++++++++++++++++++++-
 tests/test_target_config.py   |  15 +
 19 files changed, 3487 insertions(+), 365 deletions(-)
---
base-commit: 276716b1c356622b335c90e39ea53486684306df
change-id: 20261108-perf-892e8a86a361

Thanks.

-- 
Dmitry

