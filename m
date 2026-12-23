Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798039235;
	b=nvyC2lN3Tutk8G3y+T/e4dvAtzW4+8fJlhgzX4kor9rNQ7Zl+W54RfPiFkBOq/HEwcJw
	 QRE7LoJBAhJVxKxH0QwQufX+Q76q13rLUngXn1B03Hd8EsukJ7iDADMqGhy/TnF/zVyq9
	 PeZIN4s5wpVZNJ/eBpM0BishE4C/uaDXarOD2k6EOKczv/1LKypYu2Js+DVyhRCgNmedI
	 9Zj+W56AQ+Y6qphwVQ3X8cAgidt4UI9/BmwQE/BXnDzd371SmNXAD0QVhN6tU2/tIU/E/
	 AyYGiq8gMitT1dnEiH/Y5WAPdFxO+Y43sXS/8PcD9IL+la4661DoZqgJQHAUK/o6hYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039235;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6XDkKEBXlRvpZWwL9QliTtOLrpFlXYOp1vL+tkzEi1M=;
	b=1aEN2JZPbs30ds/MDHscX7baTZp2jl8T6Nl03URztRyvWXUlcnE+WTefqWlKC/olnJs4
	 yYn28ExHqt6fIMztHPkSrqJetXXG0Kk4x4eZ0X/bWq8FUoB7sGVVl5YWFbBDRsVoNWuj1
	 xxCxaJLtrLPzzPMrLoPRFaqstq3MGuCMqg8xdfB6zDTX4xUu3HyLUBUh6lEfc/I2typcS
	 KseppaSr99Xg/pWHdaCCl5hPwmahy4wEid0QWv7AVZZQqM/svn3Y/nU19qwYkPQkIZLM0
	 BXz685OSQazE3pE5UKsUPjsmY9KUYIcCAo65oV6MkR2M1iAiYbxidk/f/xoVlCnDV9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=Bt+hQSZ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB5C606A31F
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=Bt+hQSZ9
Received: by smtp.kernel.org (Postfix)
	id 827E61F000DC; Wed, 23 Dec 2026 15:20:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798039235;
	b=Eg6QWuAfDePon8KyMpxG3pVKfCBrE6RUuvzO+p6TJelsvkKmkpe9ZfdYZVGVxDymBH0C
	 YPvZoN1nCvC815kmiFX6uWvIaHYJac+boh9g44D4+QbdNFgHadQtzJ96CzxlX8pKVZhoo
	 amHMBg5f+LKQu4pKqjhIxWt2Vk2UMxM3GsOG0Kk7bXog6bLskA+tKfpS6nESLuIBA/oUC
	 9zE+XeqkAWATNgUt5YAXFkrbttNyhVDUqIIXfXV145HJLr6C61rQCYAZ0fSr21TYQO68E
	 EYOhzgPAklslfxU7PdJzPb9MaOL162zVhODpNOvA8futsKjPNvd5zgg3zX0SBanSnKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039235;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6XDkKEBXlRvpZWwL9QliTtOLrpFlXYOp1vL+tkzEi1M=;
	b=lO+zIS+uHYpIHHO82bsMJaByV8CwKiVYaCr+RWcsNQ8sxIxnQOqUgKAwmlYYE0s3IGzw
	 pFZZe8a1DOPjf1Y5j+XLkelTxOqBK+iQK1r2pe2nlPFLjHu0wmj0GPFuqOIS3ZZh9Df1f
	 VtvuvGaYZPJ0+JX7kSSEyhO646l8lrhTa0qerijRTkgw0b4q2Y8AIvZ2y4lMbYwkl3iu6
	 7NJIREZ6kIFnxUs0x1Kk0R6A2m1xrG1V6tOWCJ003LUQG2rsdNcTH1bWsh70Lvqbas/G0
	 bKtk1nX2XlfLuDukUpo+7QeZD2ubQ7FlK97pYzwxvTaQb71N6SOY/5WEHOQLnwQCAMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=Bt+hQSZ9;
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C83111F000DA;
	Wed, 23 Dec 2026 15:20:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=Bt+hQSZ9
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org C83111F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798039233;
	bh=w6zFNQYLf6kapijlldsT0NT05DNqS7ZB6yPp01lXU2o=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=Bt+hQSZ9Xj0GzD6FuD4edrhwDRORugwjLu9xtPKm/7aiCxouGdf9fcnmG8U0SWL6j
	 nYWXGbxtIAHWdwsc9Fu+yyrO3Xr6eUURquK2LBJiSuf3id6SWz/fKFNL6S5t49oE80
	 EGwvT8J67B36S15pFD8EOC98ET2U70WcOhlEGFC0=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 8C8511C01F0;
	Wed, 23 Dec 2026 10:20:33 -0500 (EST)
Message-ID: <8adb113db9156b43647e438dfc0e00951c22f6f5.camel@HansenPartnership.com>
Subject: Re: Blocked access to git.kernel.org
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Konstantin Ryabitsev <mricon@kernel.org>, Chuck Lever <cel@kernel.org>
Cc: helpdesk@kernel.org, tools@kernel.org, users@kernel.org
Date: Wed, 23 Dec 2026 10:20:33 -0500
In-Reply-To: <20261223-hidden-elated-malamute-8dcce4@toolbx>
References: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
	 <20261223-hidden-elated-malamute-8dcce4@toolbx>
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

On Wed, 2026-12-23 at 10:17 -0500, Konstantin Ryabitsev wrote:
> On Wed, Dec 23, 2026 at 10:02:48AM -0500, Chuck Lever wrote:
> > Good morning!
> >=20
> > The below behavior is not helpful to me as someone who works from
> > my home. It looks like the entirety of Xfinity's consumer IP
> > address range is being blocked. I'd really like to send my 7.5 pull
> > request to Linus, but first check that my repo is in order.
>=20
> Yes, I'm really sorry about this, but we're currently seeing upwards
> of 1,500 requests per second from residential proxy crawlers -- so we
> have to block by whole residential subnets if we see more than 50 IPs
> from that ASN range hit us within 10 minutes.
>=20
> The load on all nodes was 200% -- if we turn this off, you'll be
> getting 503's instead of 403's (and no actual git response).
>=20
> You can currently check your repo via kernel.googlesource.com -- they
> are usually only a couple of minutes behind us. I'm trying to figure
> something out that would let us avoid blocking residential subnets,
> but this is currently our only line of defence.

Do they actually try to hammer the ssh port?  Because if it's only web
crawlers, can't you leave that port open even if you block the rest of
the ASN?

Regards,

James
