Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316380;
	b=mKkd+cA+b+8WPsLDnmO0noIIcvZP9DXtogr4QDUeq3VcWE47JGwWKT4N+dVz/hhqa6Eu
	 sseaaH8b9ddA5rh+U3GnANl8kHEpq6Ro5gtr7d1D+NecpQBv2ajtUqosFl0CYS9McBIgV
	 jhIan/MV4ZygFi4D8+uJGVoMZsJU15djwyQ2UvDZaWaPqw+QB5VOhJKKaUOsE3PyxIBVH
	 zQjRAul0mxJFH+iAkXAejYgpyE8adahD8K5lJMJAMZEWtSpLNaekuvprnParVkaGLyRZZ
	 M3v5sdWyTC9RC0X2mX6JKUXXCTaSB95At8csX3DNR+0zuQKZHRwLqOtgoiZMiyJhtJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316380;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=iHEZpnP6dA2nBhmWPz24mbvW/JA04+AtQkI8DOZ41T0=;
	b=jKkezzWD8zeivg2nIOgJ4FCMXC5YxfnVQt5juSrRI6tFAwqQMxnlUNfFygNTZVeoESWs
	 6vq/uxYTXu0p5urKGfeFT8iClYjUGDiM1T35MGY4/ThSw4LFsFG5KU+95g5DoRb06+Q1l
	 Hqf5b0jCalbiVEeivIiMsqteVWp6pOPKCY94CwCEb2Y0JrUHWHbY5B2Y91q+wtMW+aEdD
	 MRPAMcSmsJKkpZP9bjE/UdVNykUHlBd3KTNMTl45/Yyd2FvW0VN4WYnGxr8Ds67QTXyi6
	 cK7JfSsZ9g7pM3+zIJVxBEfYG5qSCWVFM/QXxywVWk3erto3TyaUC+vxlodnYBR/J4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guxbzprW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89961606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guxbzprW
Received: by smtp.kernel.org (Postfix)
	id 7B35F1F00896; Thu,  3 Dec 2026 16:46:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655AD1F000C1;
	Thu,  3 Dec 2026 16:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316380;
	bh=iHEZpnP6dA2nBhmWPz24mbvW/JA04+AtQkI8DOZ41T0=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=guxbzprWB5eZ8tiA94hWeArG6z85E58BCgl8bfPkWuXujLOsFg4hewoAmiGKLKWdN
	 Le93uM5G/UEXibdq+0EhEGG7K8WIZHq4tmzBjdowb8+60bYkzHY1xoCkdWFdgyYY8o
	 BdOygab9vE9Aoh9TRCjZj51VY5SOH5+Qb8DmUUNvoacu8EBOAQtd+pFwyAd21BuqUm
	 7Nr/B+0ejez+DrS2X58EiUKVgtR8huXwnJal8VC+h33IsLXJGhy1Iti0WWFwxr8s09
	 zJygyaSRpsa3l8ksGgEIIF1c5wa6cFVixuHomLyH5UXEh2g6cqbnwK8Zj5HqMvF2jT
	 OG7NINWwt2RLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AD93805D97;
	Thu,  3 Dec 2026 16:46:20 +0000 (UTC)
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
To: tools@kernel.org, git@n0toose.net
Message-ID: <20261203-b222374-309850463208@bugzilla.kernel.org>
In-Reply-To: <997706185.418493.1772314169554@app.mailbox.org>
References: <997706185.418493.1772314169554@app.mailbox.org>
Subject: Re: b4 sanitizes quotation marks out of my name
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:46:20 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222374

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

