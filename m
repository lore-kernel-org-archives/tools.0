Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798038805;
	b=KEcsTy1pcArvJ/z1uRwEG3KwRMV+epGMqeh2bjV/Trw4bO0v568nGU0YMVqhqjxPSeKh
	 67LGcYxpmlhhzQvFxSC9sM1fks9UgTSz0Y9zs6Qdvfh8o7XPm/EoriE+CitFuBG06gO1/
	 wAOQ8loOUE+MjrY08m5zNTvL5LQZNKc6JUHh8Xuqd7s5n27JK/zlvIUcspiPR/bwuj4dF
	 m3c7uB6Xev+0R4hxs7l85PTMqEyKXuxcHDe7eGV8kQXTGKnAGCP1heK/Iv3724VdbMLP7
	 uyoIkvQXCMTs/B9IDdbX+cni1skKQ8r0P8XnZOsz6iacYSUiybCbapupf7r9hC2SRGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038805;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=KGuPx5kdPnKnCddhD19B2lLqR0MP6fVlpuMGk/3CXmE=;
	b=svyC/0MYk2tBju+ROP1CJ51S0gMv+lxHs/irrC8I628HOTEksuQD5KtRiZ+ayYvMYpCb
	 PPLV++akkqp10ggdR5f2YDLEXrlVIivPYIW7h6MItIbwwyUVtZhLqIrkuB7+QP9Fv+F3o
	 rIj8NRFVpp4LbL0HgPcSv8TNetdlRZSr3tdddUNEPsidbLHSrYmKeqKzjwPjo/madx7tX
	 nODC4lO23vz6mDO/szASNGvpm3sJzvPO1q39vvVhiRocRgCepQS6QVspkWoGJI96UsFWT
	 nYs8oFodM9+h3sAF5Jh9z+gZkB+1ilPzML/wOGQNANU8wmJ2QPFIGzHv1enYM3zS6Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=aIBy9qbq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892C0606A338
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=aIBy9qbq
Received: by smtp.kernel.org (Postfix)
	id 3E26C1F000DC; Wed, 23 Dec 2026 15:13:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798038800;
	b=o73ez3GGm/Xx0il6068pdezoiM+xyFEQeB0QhHS4WgEcl+2xdCdy+K+Meu7P6TMblCmm
	 aIXIKTAo1ZpabBjP2FxZ2Vtf1KaLyIV++x2PM9rS8/3MiJWpCItiUjWmAMF/zythOcCG7
	 eh8FhM1cDW2f2LfUNl4a57ZJ/aJs40ARWzRr09dPXP1XtrtbvU7yiCI/mbZgLH7wVyGkv
	 3WA/akVW+koVTHqFOC62pMpoz6pJ4SBh/0PriAUkoweLjd0npJWe9wPKO3PrjZHw+jK4Q
	 s//FVr8SmyrgCVrR5S8RD+Y+ExO/hrKbPi7/OAvydoqgD8tdzIkwLqEm8QSbDQ90YmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798038800;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=KGuPx5kdPnKnCddhD19B2lLqR0MP6fVlpuMGk/3CXmE=;
	b=D8RSjp4VxcTMTViubjzQEDY5Hpinhome7x2n/TgASSlNal5O8HBQTgvDoJHEFFPEAUU9
	 FxRSpqzzZ2Hdx6p+rMfApwcWJXaTmytG2bvrq7HZR2E1e9HcO7pICiQDwKy8TkimLvmdG
	 yIczf/zNwM2HuueP0C36YOyGCs3VgflB2t53iu2nnRziDmJcFJQUTmwd6WK2sPdFuitww
	 ffCh4htZI5o2pppkWXagj0WIaHVDIQpPzVUBYJ1lc0rR/bqdQ0hwbY/OieRwJnEUEk/JL
	 2w/Ff5kgFzb2I1rtV6rDgO+hSa16fjBzxPl6E09KyVhFbxL9lAhIKfDAszIXZxSjmog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=aIBy9qbq;
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10AA31F000D9;
	Wed, 23 Dec 2026 15:13:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=aIBy9qbq
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 10AA31F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798038797;
	bh=JULN3+Hn/7DNSZhwl9Z53DC0wGTKaclWNj1eQkwAPlc=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=aIBy9qbqjvXyobxnt6XwnZJ6bVBDefbUngAvd7K7YJbnI7sJ1Ob5SkzlEg6MOGUpx
	 /9yhxSmJgMkz7lfF+rmb0SdfQqxWJ9nuEN3mkydbJUbMu+HYgNu5ABisDa2QlV80+y
	 eefDgLPAppdJWougjzaETikRijhtqC2IqQ3vywPw=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 82E121C01AB;
	Wed, 23 Dec 2026 10:13:17 -0500 (EST)
Message-ID: <f3136b302887b958b45f539834e832b65801166d.camel@HansenPartnership.com>
Subject: Re: Blocked access to git.kernel.org
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Chuck Lever <cel@kernel.org>, helpdesk@kernel.org
Cc: tools@kernel.org, users@kernel.org
Date: Wed, 23 Dec 2026 10:13:16 -0500
In-Reply-To: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
References: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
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

On Wed, 2026-12-23 at 10:02 -0500, Chuck Lever wrote:
> Good morning!
>=20
> The below behavior is not helpful to me as someone who works from my
> home. It looks like the entirety of Xfinity's consumer IP address
> range is being blocked. I'd really like to send my 7.5 pull request
> to Linus, but first check that my repo is in order.

I'm on xfinity and I don't see this, so I think it's a simple net class
block, not the whole of one operator.  I use IPv6 (which was one of the
reasons for sticking with xfinity/comcast: they give out huge IPv6
blocks), so I normally come in from

2601:5c4:4300:8522::/60

But even if I use ssh -4 to gitolite, coming in from 67.166.173.78 it's
perfectly happy.

Regards,

James
