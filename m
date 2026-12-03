Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316265;
	b=owqkZCoAKmUehfoTrk6ZFOOhRyEhq/GG1g7X5eYnBmaFPmw2HkLbJg3zbN1R4NNz0snG
	 ynWUUgiSTuCakpohzbvj2VLmDMOoI0H1GBqMbsvr0D+QluifpntMZ0TDcpMUyjlhcGYbb
	 eUS/udJdNub4xUOOUfWX2WD1u/cmkHnDCjdtVzTqPhhuLUO22O8EA1O3KGzER9WUzWJqe
	 dlsEQut/FVfvWHqAwSbI4H48qFB7x+tWQfR4Phae+t+VztSDmdr/kfmY1dvzI3Ax/hFEB
	 M/6YYiOtdXfr5wOE5FmLdMCzXafKnv/IgPHPvL2koHnNyqfGLTSSf5TXGZX0CnL2RzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316265;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=VlyR8VMTWW5H5l83pDhCboSrpdgY70f8NK8Ix9fVFwo=;
	b=noE0SFIIHEKoF7TocV+rn+l21TbqOpTuU1+iULrFLn45IHozDhM79lKKUFZwhdm1hiO3
	 iz81VP+GXXpX3qzbTww+MREn+OppT257xtONDO5+i2I1xEr6e5eZe5au2+i2MqbJ6br25
	 Kzxja/HEbuVNmb9eg8EiRFVxk1t0qi03MIdUb5r11maA2LnQFzbU8FXkFbcXnD3ZnsSbG
	 B7s8+cPfcgu+bUp+NawLLnMDJ/F7bss2J56IBTMwtGojsO+vc5vm+xXP67yUjMkBrE7En
	 4QKDpRcuS4uO9oIwFOUDj0lup7DOjepBNmDXA8LnOfz9eOEseAHqDZS983xY2AdO7Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CysHP3Rl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ED6606A32C
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CysHP3Rl
Received: by smtp.kernel.org (Postfix)
	id 12F681F0092A; Thu,  3 Dec 2026 16:44:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23041F00899;
	Thu,  3 Dec 2026 16:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316264;
	bh=VlyR8VMTWW5H5l83pDhCboSrpdgY70f8NK8Ix9fVFwo=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=CysHP3RladhCVBLzBHAd0EGOfoLIQXRT+QZnBkhuHHISmLlnp8y5EGGZyTjJKmm3W
	 eRUoi6Bx4JKcJUQLbEG9NsHQRU8inEyHZc/bJJi36cOZBmOhRBo7goQjzkNnqx22Oi
	 d+jpssrn5ULCdwkf42NpJ5ALBiUb12Z4F+L/ebk91JL3hAelq1NaWeYaB0NlfahQ/E
	 6DUFFL2ev0uW7wAOYGP2BZp2nDFXsKoebn/o2bTbRVNP/tAlx7IMsqDsDi/QsGz6sT
	 Z6JqjwMf2la7vWOPFCVBbl9NWtCbVqZXX2d7Sw+sWYPI1za4U30q6uBK1Ou+yGqN6w
	 B2QrNP1nndQ2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B343805D97;
	Thu,  3 Dec 2026 16:44:24 +0000 (UTC)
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
Message-ID: <20261203-b222365-389f4884eeb4@bugzilla.kernel.org>
In-Reply-To: <88549a4a-cc82-4200-b73b-e335cbb2b024@sirena.org.uk>
References: <88549a4a-cc82-4200-b73b-e335cbb2b024@sirena.org.uk>
Subject: Re: Series revision identification issue
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:44:24 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222365

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

