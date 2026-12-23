Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039065;
	b=qdboqFdPOnDQge8g8CsKBDDlG7Dh+uA163ZDorVT2uHWuCB4n5KTAogsGkzrE0ojE9Ob
	 hz3/X5m0Bv+74i6q/a+GCqF5mlZne7kEbgyLaGBhIspKAiB/WrbmRfKHLWxEbZG5HK3VT
	 D4Yo0Fdq2OP5kejAMrieENkDZHuypqkB8WN4eRskaohrc3tjDFuw+LvBGVC3SWLENQtuf
	 3bFxhnfXuf6ti1aBI/xKnmBOLhxSfYCMMKOXoBGbhmlTuY3oEPs4EIfT4bPIF27CvZbdX
	 fTz+873HJpRAvtxL8YN3Io+bBQo81leGS7MzVkAsOiQUBrq9VDBU/zHfrwu/rGyIlLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039065;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Wh9QR82tmzX+ScZ2oSiXVjFtTBZ6VVqNYLC0VQu/vuY=;
	b=SHZp4RQoTtKeGhP+OoQJzo0EGXoss6PRK9I3rlURuW6QixlznvCmOwHf+64kTOkmd6vL
	 BTzQ8/EaLU8PCRVqMB6Dte4tszFKcxMCFQFqLVM1ABNYOE7ny3U38fA6IaqBXAs0eQwQi
	 sZiN1H0Hd+9mb59awIkb9ca7gU3Ssx0tBeM8AR5voicczFxdtI/QEDyv8iz95IsRin/AG
	 xXimWCrK7Tv52qpLvSJPJI/4vK/dR58yL1wM8c0jwwtPvHZoNxdFIMIvqga7aQGuLOnCk
	 scCdpYu4OrP0qqgU9hZo0BfArgPrNI28XNloPCk8QodsHBb7irmoLNuK8tRAuMYBZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOuiFtMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A57E606A31A
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOuiFtMd
Received: by smtp.kernel.org (Postfix)
	id 44AF41F000DB; Wed, 23 Dec 2026 15:17:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1C571F000D9;
	Wed, 23 Dec 2026 15:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039065;
	bh=Wh9QR82tmzX+ScZ2oSiXVjFtTBZ6VVqNYLC0VQu/vuY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bOuiFtMd+2b0koQlMo1cqGRn5qkY6VnbeupbfxGnFwJShE2fiNFBF7vF+QhQQQ7Eo
	 W3JGfqgWDHFPIPLWYMY6hC1QbyWwhpmSLPRSAsi1H1v/2K2YTBmI0pEw6/Kyl7mZhA
	 mauZnhjJFfPTgL/NyTQXiUY8+exXY1Gl2pMkshgfWkDUsxRVnTxXPYJGifXLdW8lcm
	 GiU45v0xOw5+BleUKm8P5U+ojKyfA4151U0Pq6x/7wjHE0dbkVdZoOMTTQqmptvmzo
	 vw41H1imj2pyEGIMbIuSzMNanvUjFvQKNkgwgRYDSrkzL/8I5OUOBZ/8AO419ZbWq/
	 w4TvBepDOB2Mg==
Date: Wed, 23 Dec 2026 10:17:43 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: helpdesk@kernel.org, tools@kernel.org, users@kernel.org
Subject: Re: Blocked access to git.kernel.org
Message-ID: <20261223-hidden-elated-malamute-8dcce4@toolbx>
References: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>

On Wed, Dec 23, 2026 at 10:02:48AM -0500, Chuck Lever wrote:
> Good morning!
> 
> The below behavior is not helpful to me as someone who works from my
> home. It looks like the entirety of Xfinity's consumer IP address
> range is being blocked. I'd really like to send my 7.5 pull request
> to Linus, but first check that my repo is in order.

Yes, I'm really sorry about this, but we're currently seeing upwards of 1,500
requests per second from residential proxy crawlers -- so we have to block by
whole residential subnets if we see more than 50 IPs from that ASN range hit
us within 10 minutes.

The load on all nodes was 200% -- if we turn this off, you'll be getting 503's
instead of 403's (and no actual git response).

You can currently check your repo via kernel.googlesource.com -- they are
usually only a couple of minutes behind us. I'm trying to figure something out
that would let us avoid blocking residential subnets, but this is currently
our only line of defence.

-K
