Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316368;
	b=zwtgcu7wj/XB3lHOh/WYaK0fFD2T6qpEBv16/ckgM3JF4isheoe0V2AxTm7K7S150Ike
	 TGj+/Qh6qAAVSPFpVkb4RogYhWDnS72qzImDNLTmGqp+sut9TI2f4IdcMNBY1/ih8Etwu
	 AtxlaLJ98ZAvo+8kgiiGY0BDlGNuT+IgE0QIbnCC8XvdB7mXjQ7zPfU/exuwn0j9Efvt1
	 n4hi7L7j+szstc6mov852brWL5qi+/vMa0QTQbDrDpnS6OqP1VWrotHhUoc492R3GTsku
	 vJSWZ1ip1zDMMk4QQIoH2U24ZpxNre944XANVtED3T5j93sDslsrImuRZBnHjHRRTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316368;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=WA4lN42rG4rNpMjuT2WuFY44ktlwS2NBOcP9LOIGBMY=;
	b=j/DGtTFV0j/PVOTrRBbAj+YoSeJOy+kvMoHNJ2HXhBI5fF2aiOXvm3YKma25942lT5aP
	 dNNVxet8rafVEOIrcf1rR3g6Cx26/Q6Gx3860H6i4ZLLnLYrYvYPK2cx2FgYFCWFbPRA9
	 x7QmHeGc8lvHMsa8WEQetYjzBrHb24V4KQpga9C1+HIrTxw+0J2D/2iFNOFwM8jbtj4Px
	 MXog8OQCcv7mlDOx7g/eMwHIWpq24R9zMVe3pPXpWb6Iby/mIw2Zlhqf2C5ODVjGsNS5l
	 ++cxbE7OSqQ8ox2ZGwgMOUn+y+GR1el95Fvk7NiBF93OxevexhY+O7UTMPdkfUVzlGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EhOiuoe/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EBE606A33E
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhOiuoe/
Received: by smtp.kernel.org (Postfix)
	id 5D7EE1F0092A; Thu,  3 Dec 2026 16:46:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2708F1F00924;
	Thu,  3 Dec 2026 16:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316368;
	bh=WA4lN42rG4rNpMjuT2WuFY44ktlwS2NBOcP9LOIGBMY=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=EhOiuoe/5VeVVB6sJ3XqzbztQfIep7kKFxqTEEhLY9j2hXwHB+iQQ29uF7PGxZ0nY
	 +NGiwjd3XV2LFkbDNvqWW3SxG2dRVDoZw3hBiqbgikMVPGN8SEgqgtZE4tChuHcQZ8
	 TNSy4gxvXD+/RH1wtzvqCUR1/49Eybiu2Ls+bR67z2Q2bFbJf6HnkKVWKvGkLuCrQr
	 No/aSEHl6TkZQyh9LuuKWZsfjqRwZuazZtK1poUaU0Dr1idqcOI6fEln2y3XKJtgQx
	 8R2XSDq6JENAwfZDkayBI0X8NwCxBzEZRVJtxQEk782xuPn55jRIEQqZKn9vw5rnjt
	 mkYGOxUNnqiuQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CACA3805D97;
	Thu,  3 Dec 2026 16:46:08 +0000 (UTC)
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
To: tools@kernel.org, gregkh@linuxfoundation.org
Message-ID: <20261203-b222373-73dfca395e5e@bugzilla.kernel.org>
In-Reply-To: <2026020637-cleft-viscosity-c984@gregkh>
References: <2026020637-cleft-viscosity-c984@gregkh>
Subject: Re: odd b4 "Mail:" trailer added for USB patch
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:46:08 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222373

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

