Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316227;
	b=iecKjG8Lhhd6z/OODUygVli7LJKFWJHWuRHotzpjuhoO7sKpmE5hESNfUVXwb6s8Qz2n
	 h3oMzCkdjoSmaL0M2EfUdI+fIOXB4hs45x3HxMoAXbgDt1QiuGN5GVwEGvf6ok6kCSH1z
	 hvIC5QS37Fo44shHgawJBjFlWfVgCQRckZBJVC/4ojb5ApyliVO8Ov4vBKcLYelwxlbBr
	 atlASGZxNlZowFUNRKPiVZgrb6MX4xUs+WZGPxa2pEfB/ma64bMy3BIOfaKvbr4EqJoRL
	 fyNYO2Weh45n4nn4xVlKg/X54oZy8NwqFU4d+lTd995/f4YiyCFV3lBdTHDvGfq9k+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316227;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=WAiu8OhNZU7qNkUq8CgCQCCl1bghoVeXwhT8VwvbTDA=;
	b=DPpResbd5VpYzW2uG2f8enx1DhjBwLltsMLR+vy/fWrMRGz9ZU6adI8HskGe8DXnGl48
	 ucNO3ILywXldieIZxp4nTDHeyTDgDchsUSAmEiA5/Tl+yAHZ0EW1lx0v+A7aXT2HRI7kf
	 z4UrskoqW8nu6aKss46IcyOcKgXXgDKpy1Clkm7ZZxckUrX2992TfJNjPozU5yyj4alQa
	 uul8p20s2arzR3m0QWqPOymjuQ5JLDVh1ZASqmHDbg+8gZ2RNiBgtIAAjmDTjdO79GqO8
	 BJMrHNp68X0W8px7/VGcwaV+18m7Xe/PfoFEGZYuOPJ1MPUXvNQTej/0am9OdoBsi+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUJh39Hm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F585606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUJh39Hm
Received: by smtp.kernel.org (Postfix)
	id 3EC521F0089B; Thu,  3 Dec 2026 16:43:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C6A1F0089A;
	Thu,  3 Dec 2026 16:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316227;
	bh=WAiu8OhNZU7qNkUq8CgCQCCl1bghoVeXwhT8VwvbTDA=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=cUJh39HmRtNlubcEE5mz4okPwzJ5k5FmsbgRBwT1mogDSod2+V+wY9Z656rNsWmuO
	 v2403K56ff6rZDzcSWbt8rNNx1nmJFuS4zx5KzgWPpw8VGCaugG58M+VDnrbnKBN7D
	 qqZsyRLGymxWuqPOOrDFqA94ezTfPvdhgWn+HV+BRHKYB7ZeFxncU1ggjRRZUYwEa0
	 /yF1jP4L1vWfRmlMOwmzkbB+mPsdip/GS1lHJunOeq99EFfILc/eAqAdakcH5tQAbj
	 dP8y5taE8PfHFvImkZhQgaECkDcpJ6YHjhdDok/c6DrGP3MTiIKFiDIyJHQI4A2F7Q
	 +Kse+U4/o1TQg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB033805D97;
	Thu,  3 Dec 2026 16:43:47 +0000 (UTC)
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
To: konstantin@linuxfoundation.org, users@kernel.org, tools@kernel.org
Message-ID: <20261203-b222363-5742fce4951b@bugzilla.kernel.org>
In-Reply-To: <20260320-portable-jaybird-of-focus-41fd66@lemur>
References: <20260320-portable-jaybird-of-focus-41fd66@lemur>
Subject: Re: b4 v0.15.0 released
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:43:47 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222363

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

