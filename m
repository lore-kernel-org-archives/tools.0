Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316272;
	b=S0wcPvvxNezjv8JdqqOCTfrpWmmquwT7NF0BwLCS1bo7dOoIylA54o+fCp+zMd2c6tIT
	 GiXyRAD6PGSgvzshfNUfPh3MlUeMb/lOx4K86JCFOs6eb2T+wM5liaDlegjUzYHd4daAB
	 WWdhkNdcVOJPY85CZeiv9wGzvdnB8+GAWzeY/0p3nqM17BPimxwKFgfF1ddpLXHxiEGJL
	 9K/iq+g5rGI8a8U5FhlSQ2Nh4eoUzmw9q8PTT7zOSbjQ8r4YNx+S2q2r4WNunPmIfRyLu
	 2x/V2MMWMrl2o+ME2pG2pBKeSWJxB7vPhKWjONgCF4zM/Slk2fDDkSumF3zU7xx422g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316272;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=JDY0vN95w7ghEK2EzRLc4GlVsfhSiTM+UUX8PvmfZsw=;
	b=Ka85xPGm1XugZRu58Uankgs68JWOvC9GP2JYJoXfIwdxsgl0qAmmFjsiUhW/Vw8nsJfm
	 DcMY59oBlz11BKwNqxzFwayyb7cX+EhVyTHmqFfmYLGy30t3BJC4KM0MMkBvx5oh4me60
	 iJuQMRZq+QQRIHs1bD7+LH6NRFRqyiKWkfZjQHjtUYMYvIqqkItXsKReqil6gQFNs4Ihc
	 41xy0bse+x1veV0XSPsZTWNCJycbcKH25SfeR1pcYJeHLgLNolxZPux+ZFuY/PQg9tJS5
	 RyopeKc3kB+/4To869oiNLZ7YCUhooBRBNraT0KMQQ6AOYTMRtNTAGuQXLuApwsJHQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovNk6ZBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29E5606A32D
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovNk6ZBS
Received: by smtp.kernel.org (Postfix)
	id 2714F1F0089F; Thu,  3 Dec 2026 16:44:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E10C81F00893;
	Thu,  3 Dec 2026 16:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316271;
	bh=JDY0vN95w7ghEK2EzRLc4GlVsfhSiTM+UUX8PvmfZsw=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=ovNk6ZBSwTGUX6rIzroxuftCuhrnm9fg1ItyhBKse1jHrsoZS4nZP+SqCD8bp3UKV
	 DdaIy7ll6mApJBbcv488jj9ljIDUFLsf9bZ5pf/fIIeptn/tUbmcxyOPySwIGYQ2Lw
	 FRJB2NdosCbqoxW57x4+QM7oAOJIO9HcJSLR61B+7pPsmYdm9XRjgPaJ1DrPfugmQg
	 XvqmwKeQt6SL2Q8GkNFFXBV4TD/DMjx/OvyVGPeo5TZ7Vi6DDAEF5F0qqQX67M9bet
	 MZ3IwfowUnByw9+0IH0T5HZtPnwjePZNDmCHo11TsLzhwihD3byGx9b1CunwfQgqNl
	 i3eeaqp8IyJRg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD03805D97;
	Thu,  3 Dec 2026 16:44:31 +0000 (UTC)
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
From: Bugspray Bot <bugbot@kernel.org>
To: broonie@kernel.org, tools@kernel.org, mricon@kernel.org
Message-ID: <20261203-b222366-fb345179377d@bugzilla.kernel.org>
In-Reply-To: <64a3ea45-bb7f-4a29-bce9-2dcf44ed7e25@sirena.org.uk>
References: <64a3ea45-bb7f-4a29-bce9-2dcf44ed7e25@sirena.org.uk>
Subject: Re: Problems with b4 review update workflow
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:44:31 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222366

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

