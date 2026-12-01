Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148021;
	b=X74XBgj2SdrB5/pD7flDX4VHqR0sQSOMr4hWF6PguuMe6ksslEpje0MzjIrkYYVy0+VI
	 8QmIeN1ZA/pG+QeF6g7J5uqdlJOU9w5y8aMeeaEfDhNf7IOJWfF01ww92KZGPZTaJvDiI
	 tyB07FttoNVxwdwkDL4Fzcls0b4GP2nAmD9Ts9UurJnK9AV57691pKJLubWeGSku7RVgl
	 1YyiySIFaQvzgHUx+5v8qhTePuX02CYryps90jPEB+kY2w3jGWyjc0yLZkKJS3HWWVamu
	 FfxeiSbyHuSwjCrpMVseRlTRw0ZtBvRbzACHgSU9L9l/0VB5nsaZgdsb+hKQGVY2v1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148021;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM2-Signature:
	 Message-Instance:DKIM-Signature:X-UI-Sender-Class:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=e9BJ/0j0uKnl7DGqcWRbDdSfESDd7dCiyUmFLKkfQKs=;
	b=yDxfmD+7v4gvr+K9ivSd/BhvmXWTNEzqkMQCah39LIqutXRYN6OqIkWuU0sCeTaoIVsR
	 kJjpBw39P3kSEZOifbPFkuBN12IEn/1VI4GKCjCfplU1TCC6LUoNKJCs4b3Mj5bB7frjk
	 N4GdvRRCBSX6mb+BjTOHpzGmcCVWxz3wmeG8AdbyCquwwwpyrN4+1cA7aHpd5nqvYTS61
	 QQoq5dpUlps/jxq2QwLnVGBgfccJzLACYi3Rg9d6D3hFKEc2re6vPXuEngoTOfUR/LCa+
	 aEzPCZaUFiKsE0sMZ0IheQFk3ay9d4HqxMnCvO9BNLHCw2eb9UpvvIbrR2WWUdk16lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=U44M7f2M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF0E606A325
	for <tools@linux.kernel.org>; Tue,  1 Dec 2026 18:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=U44M7f2M
Received: by smtp.kernel.org (Postfix)
	id D69251F0089B; Tue,  1 Dec 2026 18:00:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796148020;
	b=sC1FP76mdZuYiBqBSSOYjrl/YrI97mQercaDiZBT2Gn8ggNhFxsw3AT4P4HdwjqIyDb+
	 DQD3VGtCkZz0lknnhGUuLFq79PQZJDPIeA5xrYDF96WKvkmyeb9Z+8Wzsxb9fpMcWZfB4
	 Z9jjWDBpYEObZ9EGVmBHmcg1p9j+hp3KOrw85wrunL8z7rFytfpY49L5xi6iBtFLaSkFi
	 2/uOE+755Po8KBhCb0hw4wa+6mkqLiI2NUVg9hAQ8RXy/e061Cz+pYQCsRksTsvvVE6gV
	 wQ0hXYvNR1IPDU7/Qp2uir9O2DSlwj+zihJgcu6BDsDju/FfflYsN1KIahZlI+9CbgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796148020;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=e9BJ/0j0uKnl7DGqcWRbDdSfESDd7dCiyUmFLKkfQKs=;
	b=zebYqSDDSfkBVlLb/05EJpMaStDBMXWdtZsVBHvpkcqWrFIi1ZPMOwO5WdcLKga/0vaJ
	 TRousNmWCuGLam7Uqg5Y9IItC2zK0MREUp5RlwhiTni8KBpQ8/c4cwxHE9RXSuELVBkTY
	 2mBSGhPzAVIwjl04SdYKZVqJJPsyIZE9/HdFk4tk+yErlG3pH4tw0cQHjQWG6JI2gc0Gl
	 91lZ79W8zl6ZOPoc3wjZhrzxlqcIaFx5W9qEjgtStjh8FXlPZUSQPJZcxeDW+nmJCqrv/
	 pHUUULnTnxtLToVdRo9SCHcotzArewAyE7XnljPlLK1TknNcWsxa72EAoWU157oV0wA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=U44M7f2M;
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EE451F00897
	for <tools@kernel.org>; Tue,  1 Dec 2026 18:00:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=U44M7f2M
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 2EE451F00897
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=web.de
DKIM2-Signature:  i=1; m=1; t=1796148010;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PHRvb2xzQGtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:fVYzJH7beOUphT74fbU31Q88mLyf
   LMaNOeSYYg86qW1tFqgAaJ1VOLVt4zFuE0Nqbx5JyVDWmuqnMC4N90ECiT1BgHm4/XSFSMwgtN9
   stFaFXJ2GMe3qxXoSTmX3KC8CKKI3fRCn+tbEf/c+VU1a3et8EUsAoXkDbe17jvWCHa7e+5CJ6m
   /dC5HHEaN9HpGd8plhofghYiH8v5nxnDlsIO3EEmccxd0nSqbQMSbj2lyKl4Stz6NJtccle3x50
   xjhfiHyS+mvYEk16Gvtp88DaaI0T+ZGrA9VDgIRPnJ+rJa/Vj+QhgyyKrqmAYiFP7ilg3q0VKD2
   N98qL+W8sH5L4Q==;
Message-Instance:  m=1;
 h=sha256:
   yGGwcd7I52q0v21rAG+d4jgBVJod3zG2UB3XK204qUM=:
   e9BJ/0j0uKnl7DGqcWRbDdSfESDd7dCiyUmFLKkfQKs=,
  sha512:
   ERBaCUvkr3RCbMoDVvY3ze432RjsXVQP1aATORMfeIeY+ROVi8ERmaglXolDUNINvxwmNuHm2FlA3Dkc6FBCbA==:
   +lE9JE/AvNiHzEggvSAOJuEXVAm78z/Eh65a5buYpBUKOyI/YLhBEqCokR+7AgLkrJeaJMv+dNmg2su1NwVuaA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796148010; x=1796752810; i=markus.elfring@web.de;
	bh=e9BJ/0j0uKnl7DGqcWRbDdSfESDd7dCiyUmFLKkfQKs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=U44M7f2Maoc8EwViBW+vx9OkezD3nIsM3aemxCgnKxMyILwqn+XBAq7FtchpPJKo
	 3T8AV9UrRQwfXNPFQUxABRyPT2ALfdVpShyx6c/ObHKmd4Bey7eorBbRDFOBwMwh8
	 Zlo93tMvObb9FoHT0L+dkCdWORCqPiQny4avAyLSxR6cR0Xso3J6Tk0nrDfmfXplq
	 q3GdxkTMEl+2jqNQuGh5vN5QkyHy1M/oBuxUB3/ZQVUasyyuU3uFggDlCZtg4znqz
	 x2WQGGyzH3PoE7dH2utuj2LIW6V5cwd4UKQeRWN5WR35306IB3sdXnKg5TX9k7CTp
	 RbU7bMFznnFN1hSzVw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MAtsZ-1xennH0tDd-00FoxE; Tue, 01
 Dec 2026 19:00:10 +0100
Message-ID: <0a6b804a-94ef-4c65-b2f1-efaa4daeab2e@web.de>
Date: Tue, 1 Dec 2026 19:00:08 +0100
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] Detecting unchecked return values (with SmPL)?
From: Markus Elfring <Markus.Elfring@web.de>
To: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Language: en-GB, de-DE
In-Reply-To: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ptFhEDkipk6o4xvKGY6iRi/KY3b7UPjv5v06eDXVZBSrVvcohRb
 FUoT/mHzfFO9jA4lrXmFFAP7Qi7qehzWWxmhAqbrCMVB5ElYMUhszHUi2o36bteYMyvpLGD
 EFenQ5Hr3vmsS63+IsWCv+HSZ7c1boiClfJ0D4ZemoWHwNhxPhjUWzr0MHksjnd2XH87pcx
 HuSifLpSHvCA7yaEVe/Ew==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:BuqEexTU8g4=;C+e6fRbF4a8EIM0WYEUJw2QevvU
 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

> CWE-252: Unchecked Return Value

How will development interests evolve further if it could be determined al=
so
with the help of another script variant (like the following) for the seman=
tic
patch language that the software =E2=80=9CLinux next-20261130=E2=80=9D con=
tains eventually
771 unchecked function calls in 402 source files according to a single
selected identifier?

@display@
@@
*pm_runtime_get_sync(...);


Will any related software tools become more interesting accordingly?

Regards,
Markus
