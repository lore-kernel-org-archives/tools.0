Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316283;
	b=q9RacV7nHdaSHb5uLcGaoZbU91BqwxMskvAaeGUZGJB9SADHnePnf7kJSO2Hn8ZWsnb6
	 2/yOffupRdZF8m5Yxwf/oF0xxCBYSQve0IohDSapkorM3b1QmYYEiyl9dgG7tcVlyidaQ
	 MLyu/C5cydg6ZmuACtYcR6UD31cC/2YMrQRaWGaorKpDFMth1H1Z6IFrDIcKPAdfBhm7n
	 xjmZfRqTAQmvu3NaOc7BJowJvtHz5oZTxZzPXZIDWnpd2JsbH/JAPU1/87wyzyoCe3WbK
	 N9tOTUYDFN/z1JYWqBZfaKsvER66b1g5L65INdgdH2JfMyGC19nstaXvEOx9MTz+O1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316283;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=jULKu4X+evcdrwYXMHWAwy93eehoLTLpwFd4BkuLcbc=;
	b=UhDa5dPnDH7BUaeyh/aeDDiI8tfoaAVAlDyWAN6Ibnobq4tWrajpd87C4zPXO+pnUzgj
	 nbmPUN2eXIuy+T1ohhjDZPrFz5ROHR5CYaA5Iwpsdsf0kP+IRbXa0bLRLmeP11jgVilJ3
	 brO2MDJSMUc9YhD3vfFxHrABlYT8ZsIB5wTOhDif4xVTf7Zh1h5wQUlIunts88QW7J/L2
	 F5CkcxruxG4ILql8Ik1B6fckRgJ0IYXIm6lZ1KQ+WxLnOTmmde6SzlrkD60lQeAGMorIi
	 vgRYn9InDEUefMziNF7ptoeGLeeMk8f6+KtOba7+BBHwgVaaD/TBTDovV2sjetlSndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0Vm9wNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC298606A32C
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0Vm9wNU
Received: by smtp.kernel.org (Postfix)
	id 6A8081F00899; Thu,  3 Dec 2026 16:44:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB371F00929;
	Thu,  3 Dec 2026 16:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316281;
	bh=jULKu4X+evcdrwYXMHWAwy93eehoLTLpwFd4BkuLcbc=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=C0Vm9wNU2X3VUDBs3zHb5Fd37p/Bkdrl3+reG0eD+2k8mhcwFhDCI0pGWQzZZQp8x
	 00iJZKnEZagUeybRqbeAEG/LiJFLVs5O3V/e9jiI5viMImhMNOJDMLI2iGpDt4n+W8
	 aA4qzmg4iM/GlMdAbGF6XyZaglA/YU9SUiZhnPTM/iU2fq2rFoHRo3yWWFf8yEForS
	 TIwG1S+1mGtMQhbvh+MTv8YTlvAKRv/NRU/+zd4ijlKdvGb7hAPDc2w0L43QwaNwin
	 MSSXy3FCszSPcVuer9uEe8/86m21gFSJnKi51hu7V5I8KwR9FQkLKYWm15hrU41ZW8
	 QUGRWGr/GoQ6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C893805D97;
	Thu,  3 Dec 2026 16:44:41 +0000 (UTC)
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
Message-ID: <20261203-b222367-3cb3ae31648c@bugzilla.kernel.org>
In-Reply-To: <069aac52-a9a2-44e1-bdbb-eabc82e23641@sirena.org.uk>
References: <069aac52-a9a2-44e1-bdbb-eabc82e23641@sirena.org.uk>
Subject: Re: b4 review handing of rebasing issues for new versions
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:44:41 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222367

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

