Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316249;
	b=03voHkL04HafjacDZKAM++rQYrkJEZ+GiS1fwLxdgKJRxPqy3pfW2W4iWwZXRJA+P+6p
	 a5f/Hz9zLs6P14ZelU71NWdKBtb5ZxJRCPtykVIu32Z24NzKnOKpbOwNSJ6QEQdjqOY1F
	 dFoknd0qplnw1z5GBwg1ant7MqHnDfPeW6MehSjAs7P2edXBXLCitz7arc1IGkkabyu3m
	 wH5/c+reof/heuqtOdCeDKQ8nAZpo9LSVbfUv9PgxfSTDJ6UetDcSXs/uQI4/RunlwqAq
	 OXYC8rIkTg27cP7xNPY700O11oqXVUaODP+5x7+2zryHqppjfIFJhA8f/Olfmv2uv2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316249;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=CaYQDB+GmlnC48vKqEW2h9KRxpPEIEUkBpLTfIO3MA4=;
	b=jKNTQdk1IdLe9deyS64Iv5bOJkrhPIHslxfAa/A0QhlEc4SgeNFizygllsmQvFcKgTl6
	 jmAm1uKoQyq9F+iq+ZXGuVQHUUP8ngUnDZiEYmTzYeyrgxGX6fyOGt3ZTYLlIYqhPs+lJ
	 ZLTFEEwOuO54pDyd6z+Q1fFgiZkRmhnt61llMR8WhQZW1R0daAy9MsrzmMeqUMbnE6S7v
	 0vnOGBd/v3ybWQ8qkruKUpgoy++IXGyoikjtubwgoYyNDsg9Q579FBm5qQvaj98a/xHu4
	 lzz8blTE57c5GH6Vhx9RVPtTvjZggZhTHHGg4VeXjU43tMEEGXKF8pS/YEKPjAy/m7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0c9K3Ed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAA7606A32C
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0c9K3Ed
Received: by smtp.kernel.org (Postfix)
	id 6040E1F0089F; Thu,  3 Dec 2026 16:44:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA251F0089B;
	Thu,  3 Dec 2026 16:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316248;
	bh=CaYQDB+GmlnC48vKqEW2h9KRxpPEIEUkBpLTfIO3MA4=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=X0c9K3EdXfe41fs3Z7RNfaA9mc4MznhQ85j0r1+ZLZtuUf5VOG3vFRzcQIvrcmdcG
	 y4Wx9/ruh3/T7MV/FNIW1AytmYtCXqYj7xqgya0TXPkKrXR9OzvauMmoWy8+3xOya1
	 dIWEAzPcqC+eTvoq4+x+4y2WFoD+A0cT1LpEZuYjuM3JHH/Po/Udi0ooXfTtVMJp2R
	 q30ydt8RxanvBmKltSdkE+e/cr7ewHZgsfXt8CReVx0uUuFtI1s3UkglGsnmRM338o
	 ovPinCjnbyUVWLB8SbBdroJOeaJnbaus07SOQ09yOUyRDFAzqZkaouk33Za4FMtM2F
	 C+RLGU10IHhiw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BE63805D97;
	Thu,  3 Dec 2026 16:44:08 +0000 (UTC)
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
To: konstantin@linuxfoundation.org, broonie@kernel.org, tools@kernel.org
Message-ID: <20261203-b222364-680bb249f80e@bugzilla.kernel.org>
In-Reply-To: <8637ff61-4eca-42ac-96fb-d530498b3f82@sirena.org.uk>
References: <8637ff61-4eca-42ac-96fb-d530498b3f82@sirena.org.uk>
Subject: Re: Stitching together serieses
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:44:08 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222364

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

