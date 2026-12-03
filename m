Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316345;
	b=jv9+EommQ1IAhbz1D3dSgBWN19XrDBD/vUMrbtRxq7oQ0iBFJFp0PyWlk2wE/OSe/9/D
	 kLJhH0FVF2NrfiL1lTFwbdHsPd+QzieJPKLeePy2/tIX3HE7349JS2D8LQJAdVTJe3keo
	 xdAppNE0GVLnAZIDhsnvMKSpo6cVNu/uDWlTDcxYEZzsE01Ixg4PU+qnTj4Jm++szc0pD
	 3QS7zDp1gwyJff2JNfN/APGNsOt3wDL2sUNo1vSqFZXRglORQreYonKlwCQf/7LWNsJ7u
	 0p56vSTLkZ715ByIi9pQvsjsEKgsKCV+Az/n9by5KNFx/mS99lJ5G9y5XChkGtztPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316345;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=3UpH/c/3jxqfjsqbFMUSLQnDz49MU8fxNpW6yAlpJ8o=;
	b=UuxOFmAlxEJNErtrPKNT/Ow/pJSSZa6FDi6W3AfKKwyiwJLt3/h3EA+JdtEJQRFg7YzD
	 OOpaDMNZLx+oFXKj6BSnSm5zqBN6FvHnrjPHlnumymVsQn1Rt5hUB5X87sSiRcxtSLLGf
	 0Savfh+/BZmt7NFFQBgUIntjZqLtco9/NRfkg8KDAQLI5BgdE230SA1AR1rkV+ttmLKKy
	 c6txl1zRpN7T/2OdD2N6DYlWdpwelEuMjkd4ipINcU0fqSxLrAnK/qqztXuKG/+QoUs9L
	 zjrbSjH86818hI/u3RU4uT2CrVYFCJWs+dc+0Si4hG1lRtMdHXjLiqPd8manGYUSu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6aMhTaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDD0606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6aMhTaK
Received: by smtp.kernel.org (Postfix)
	id 1163D1F00898; Thu,  3 Dec 2026 16:45:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF97E1F00896;
	Thu,  3 Dec 2026 16:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316344;
	bh=3UpH/c/3jxqfjsqbFMUSLQnDz49MU8fxNpW6yAlpJ8o=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=F6aMhTaKuxjx1/dvYLhlHgoFcKZqYjXyuivM52mdmmyR8dPf93MNc/VBjXfteySI7
	 c8DBXKhe+C/noujclOPMWL4My5FwdutY4WjX9DYGPPGHSgeUWQS6c5mv29Xjg7AWSY
	 TdMfstrJzkoPcT4tmU1ybju65jKsOZQkBn67ttgl6cbT58mvS453QKvtqrv9zjQJiZ
	 9s+ZkS64YqWi5eRazp/Lcc9/xDkVdX7VAIg7oghn0hyVToEXGjmhaqpIGQ1jMpWq+Q
	 WWcoq/cgi3VLu+QNI8x12kLM4G8tsjkhUdib1Ry5K4KEd1xt5Mc/TuXD8FgsHJ37Gj
	 l96GM2cVoWCUg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BFD3805D97;
	Thu,  3 Dec 2026 16:45:44 +0000 (UTC)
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
To: konstantin@linuxfoundation.org, miguel.ojeda.sandonis@gmail.com, 
 tools@kernel.org
Message-ID: <20261203-b222371-ed3252b32499@bugzilla.kernel.org>
In-Reply-To: <CANiq72nLuYfoVnWGjmEmUJDKSpFJq9wUXfTND1e3cjwhe0KFFQ@mail.gmail.com>
References: <CANiq72nLuYfoVnWGjmEmUJDKSpFJq9wUXfTND1e3cjwhe0KFFQ@mail.gmail.com>
Subject: Re: `b4` drops added trailers with peculiar patch
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:45:44 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222371

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

