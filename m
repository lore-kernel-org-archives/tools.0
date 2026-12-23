Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798039449;
	b=bRst/CRzKBZ5PNPXujazkUCYmp2erLuMGof9DfzqTyJSjMz6B3gwdd4rW4a+R0qCpONE
	 vJaJHwstkmpcniJaUcAk3Ka/ShkThbk7UJVmQIs0hlPtES+Pw4TGXQVMGiyxDNkBko2W9
	 gpPKqoVI89nfFN0fadvrQQOfexs7b5+VRq2H/s97FxGTwkgrIwxy2H13goSeQVbCQ/nny
	 yeCkyrieP5xoqIU9fE/tmCIULM9Ktu0eVaIK6SHbYNPhcUJtmO5E0u/4AP4xS4nwrlg2c
	 dedgOcyvfY5hHKFRMHWZqby2v3k8Ja9r8SnWUA10eFNZGQhJjq/ShbaYhMsr3u8ZlDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039449;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=wNHLFUgmOax8E+70HMGgI52w7G0B84xjQ60rCiYbCHQ=;
	b=btNHMYwPRm2YwKbXCwhze9tnC4zNsz3Nroz74uI59JDFOly02mXBUrcvcm6EYAVo6N7M
	 jbcgzjMGLGWrIW5IKLtjJTcBwUl5N4dJwZcGZftDw9TWFGz7BJrk+RYqY94nmodMMA3Zb
	 Jh/RrMcOF/XsnHZokV1rIwYC+v80DVFLwllBBpR6ljRYOlWu2wWqAN3j2aQxCs7b6A+PZ
	 UhMCM6pBzc1YMz8h/AxELhaeGD9XSkcKaxoPu0gpn5oUz9nFcfV3SD7kx7ucu+eQxIGMG
	 5pcFR2WsS47ziWNs7YSJgtLkjRHTIs5kK9q1ntmWpxi/6addFIFoHL8QaQsYVKf5ttA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=QQYcUAa+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4D3606A338
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=QQYcUAa+
Received: by smtp.kernel.org (Postfix)
	id 7EB031F000DE; Wed, 23 Dec 2026 15:24:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798039449;
	b=g4vAHtq7/mpPhch7Oq71+75306NyDJGET5CntojAxRBt33+SqiIFne+V/Hu23j33QeS0
	 Ka0mBltB1BHA5Vqc6MsVV86kzQfXT1g+4UbYtyKyMHz0CgIkHwjybcu6rPB04UKrkm7s1
	 ERWZLzOu5P1J7Azfi6N0pTWo2JoAPDQTyhpPD4IJaF2fZyW5jEJlkDU9XawkD6kzPh9h3
	 /w777ZTxJ8uEBHUQiKz0XIeIH3uJjAF8FX0o5/iT//iKsHfmjAYaksbpLcUhjlLr9QuwH
	 hbFt61rPFGhFFJ2kgJsnY/xZuUtAQCyBG27bCtCCjzenklDXDCxkbYXIDAjH6LzqJKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039449;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=wNHLFUgmOax8E+70HMGgI52w7G0B84xjQ60rCiYbCHQ=;
	b=Vt5R6A/RId8BIDPtIs4ht6uHxJHiT/sWbnh1ZM07KfLHI3F5qelQ4XywAavuoyb/pIrw
	 BRfi7q5Mpf1Yukz+oosBe+HGGaQ6KbEfonaOwxkVM1OM9XxsJ9vY1o+kzI/YHOmb3Y/w3
	 Xtm9JQ/iafFEAn/d9Y/lQPX3RICl7zKa/gRyKuEzffXvR5+WNl+0b9RxwmWUn59xhb478
	 rsUSjpyFNnJ6+bVjqF4RYsGcIY/mDyrzqQH0EPm3NceDeJz8Fh3+8ioUwuxgG2BRuznaV
	 MVVwC+MLzq6GbxZwk0PfcJSitRAiJnkB0DnhUB6dZF0QR3+MfRcT68YLAz58F8mjQ8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=QQYcUAa+;
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF9F61F000DD;
	Wed, 23 Dec 2026 15:24:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=QQYcUAa+
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org CF9F61F000DD
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798039447;
	bh=SeDIpB1oMdmE7A6iSGcvFQ2YzNgxzGb6H9AUPg2So0A=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=QQYcUAa+4eiyHdDrN7phls/1t5/tyNKNd0kzhvRD/5Lmj0jsuhIuWsBjzko4rOXOG
	 +8SyJ6TRJY4leTqAf+OSDr/AXYhQOU+QDZRpj2qCnWgDx9OvIu+ePWt5NzJTHRsKCT
	 ICVbP4Q6GcDFX3rYsz3YWM0tZpt4/FWuhKRoKwLE=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id CA9481C02AB;
	Wed, 23 Dec 2026 10:24:07 -0500 (EST)
Message-ID: <c2e0c2523ff60bf0468a18aec9f51114876b4929.camel@HansenPartnership.com>
Subject: Re: Blocked access to git.kernel.org
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Konstantin Ryabitsev <mricon@kernel.org>
Cc: Chuck Lever <cel@kernel.org>, helpdesk@kernel.org, tools@kernel.org, 
	users@kernel.org
Date: Wed, 23 Dec 2026 10:24:07 -0500
In-Reply-To: <20261223-loyal-gibbon-of-patience-be74b6@toolbx>
References: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
	 <20261223-hidden-elated-malamute-8dcce4@toolbx>
	 <8adb113db9156b43647e438dfc0e00951c22f6f5.camel@HansenPartnership.com>
	 <20261223-loyal-gibbon-of-patience-be74b6@toolbx>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 10:21 -0500, Konstantin Ryabitsev wrote:
> On Wed, Dec 23, 2026 at 10:20:33AM -0500, James Bottomley wrote:
> > > You can currently check your repo via kernel.googlesource.com --
> > > they are usually only a couple of minutes behind us. I'm trying
> > > to figure something out that would let us avoid blocking
> > > residential subnets, but this is currently our only line of
> > > defence.
> >=20
> > Do they actually try to hammer the ssh port?=C2=A0 Because if it's only
> > web crawlers, can't you leave that port open even if you block the
> > rest of the ASN?
>=20
> No, this is *just* git.kernel.org cgit that is selectively blocked.
> All other access is unaffected.

So then Chuck should be able to pull and push via ssh at
git@gitolite.kernel.org, right?  I'm sure Linus will be fine with a
gitolite URL from git request-pull (or you can edit it if you feel
brave).

Regards,

James
