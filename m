Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039575;
	b=jLM8tteUPP69iuqDGw7rsBpPJfQ5RUpNyz0RGpt45KySzhbgcE2DPo+t9VR/RPYEL+Ld
	 1jqLmZHNL+VYEIQW6qnovFjFCELRR8wgAqY+VnCdWUa7nca2hNwvVc3ThRRhlVp6kUSWr
	 6CPEofX+tJg4DcAx9z/yWgtNiJvnNFYDv0zibq1QRQiZby9FuSdZOkNyyoi1O9dKYBWhE
	 rKeGio0SK3w0PAE0RM8tVl0szt/+x5SRYGMHzRNKmjvzSKm9LKYcrZ0KjR5AbWOY7p/c8
	 SvuZjWW7ZpwO/1f4y1fuHDrTv5Nbpt8raQG3zBzOJruyMvkr0o9IUKdsp6cmXUfqOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039575;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=KkBcbxeLDmGKyMVVXX655CEpRzQEGg7AdHB5muMXr3Y=;
	b=Y83dqvZhdxe37BEOiYovX2hF6VpNmQlWHY9B5hDTetX2pmvojWpFs3bWLnxczmbL+L16
	 VesFqL8tRsNL0BlGv6+Ek9L1xJbClrfSLGL1C1zWeXf0jG3iianAgBVNJ0DzzCfBkONpI
	 AFzwiGfpC26itQAD2ZpD0UtuxAkVf89I5lJ0nJbb6tymmspSXflSLDmoVrFSn/LExnkX0
	 2hB0M+XDqR0347HtX0MKfS12LiKunBsGXWh+unUPuSxsiVZ8Ajo6JSdJ43VTTFQgZMEBW
	 dZw0IgGQlhefTEvDwj6J5HyHPcqrERX1txnnZwLb6gvCyNBhuR+gp9TLLU5ubLsTgBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E389Oydb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837FD606A333
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E389Oydb
Received: by smtp.kernel.org (Postfix)
	id 30C691F000DC; Wed, 23 Dec 2026 15:26:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC761F000D9;
	Wed, 23 Dec 2026 15:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039575;
	bh=KkBcbxeLDmGKyMVVXX655CEpRzQEGg7AdHB5muMXr3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E389OydbjObpRq5bw1PxEiLfMdbI0PqP8geIlfnr9mI+dS+nHL7JXpUBnD63/O13I
	 rhiKSlPRnYEQGJDKLQRr1e2vaKR6IXMmSpgdGk9NKunQrs991i/v4Hby1WD0DCivRr
	 JgLuswLvg/YGiuENMkmqFG1JGTk4WbieIhOdQ6ciGqbEHictDHP/9Dxdf0eBxjwwyL
	 pd9Cr72lN5GIJyWaFPGf26esag4iYIhDkMPeBUfRok6dfIhjTn1DmTkYJyg8/1ZlQZ
	 wbG2MsAPdMSlvkBvmA6ezjYE3IHk+OFmeD9wbQXJNyzd2qWP5NDXUdBle/shgA9onV
	 Z0ZUyw73cRWFQ==
Date: Wed, 23 Dec 2026 10:26:14 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Chuck Lever <cel@kernel.org>, helpdesk@kernel.org, tools@kernel.org, 
	users@kernel.org
Subject: Re: Blocked access to git.kernel.org
Message-ID: <20261223-horned-evasive-nyala-eecbb1@toolbx>
References: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
 <20261223-hidden-elated-malamute-8dcce4@toolbx>
 <8adb113db9156b43647e438dfc0e00951c22f6f5.camel@HansenPartnership.com>
 <20261223-loyal-gibbon-of-patience-be74b6@toolbx>
 <c2e0c2523ff60bf0468a18aec9f51114876b4929.camel@HansenPartnership.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <c2e0c2523ff60bf0468a18aec9f51114876b4929.camel@HansenPartnership.com>

On Wed, Dec 23, 2026 at 10:24:07AM -0500, James Bottomley wrote:
> > > Do they actually try to hammer the ssh port?  Because if it's only
> > > web crawlers, can't you leave that port open even if you block the
> > > rest of the ASN?
> > 
> > No, this is *just* git.kernel.org cgit that is selectively blocked.
> > All other access is unaffected.
> 
> So then Chuck should be able to pull and push via ssh at
> git@gitolite.kernel.org, right?  I'm sure Linus will be fine with a
> gitolite URL from git request-pull (or you can edit it if you feel
> brave).

Yes, git@gitolite.kernel.org is unaffected, but so are git.kernel.org actual
git operations. It's really *just* cgit views that are restricted,
git-over-http or git-over-gitd is perfectly fine.

-K
