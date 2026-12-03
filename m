Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316358;
	b=gs1NjslgnK4in2Gh2Cy6CyRo+28g0rSGbV1wOO8jeB4khh8PfpR/Tk7qmAewBde9dGVZ
	 OBKJRbS1M4MRQMWejnRxzqTWJYfUSLoVJaHWjFs1LBEM1imPEo8rPTHsAUoYolM/ybQP6
	 +M7Gqk/2ZgEkSQWvSKc5jGaYPaWM4L6TepRTDgrZAHbgcj4ciun3YSGqBE/iCESI8z0X4
	 po7LSOygl+rbQq5Qj23+OEH3Ufmk2bQgAdWF6McXpkVtQi4KQy+d1qkSu9Z5bnAmtNuMA
	 jl22wC+5VbMamDdrCHzdGLlKp/G2U4imWidNE8vyaBWEJQ5LNFypTbOvvGzwna+0QFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316358;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=GU7zuYByKARr594azM91Jhk7txuJArbUaHhAPjQCEfw=;
	b=DtlioRCMQwph2KJLtPjhzVk1UZB0TM5UkYGqKM1Azd585G/LSb+okjoLwLDvIWpWuVeB
	 iA0KD35Uy5uQQKk1NHmvNBbeDOzM1BAHkTe9SSGf0W5qe7hRePIrhFB5bmpb8B9S7gZ/u
	 igiXHvrEwD0n9LRYC6Gv0n1gxKFBh2XotGzSkwOcKW0c3XeB5IxqzUt+DT9jJ+bcO5MOH
	 shLNLfo+3WMR8V9lHMVAl9XnZEP0e70X7luyriVXf8xDGl70YhaEVgncJBoECw0V4DXuw
	 xTtUxkCeUxP/jsabntq5NSK/HPQPgxJx6ClLMvfCe+PUZFWRgRsgbZo7R8EE3giPG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dwca3NkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3C0606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dwca3NkX
Received: by smtp.kernel.org (Postfix)
	id 45A851F00899; Thu,  3 Dec 2026 16:45:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5D41F00896;
	Thu,  3 Dec 2026 16:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316357;
	bh=GU7zuYByKARr594azM91Jhk7txuJArbUaHhAPjQCEfw=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=Dwca3NkXtaoNWUscR5NtEdGOjSgEqTTaNU+n8Jha2Jhpdpz43HS1CN06Sv4NEopN/
	 EVBFK2pm+r7S8nffDriN/U0bgt5jz7eK3pp3U3gm2TdJudBbbp8mL+QUVb9xDBm5gC
	 v33NzhhGCTCDBeGjgfJWI80j2dPNlZ7q+nTIa/qVTE1GWZgYvvZuUoKU9jJrBrC+rU
	 4nE+TL016Qg/6wLqxUWDsy3zuqSNzRUx7Ma6DzyCYxNDlEa3BXffm3A+X+8xP1vb+J
	 UtRvSVbXNcwdrijSsg7AN5Z3XGKzizj/v+D2dl0UXMFDQQLAyB8KNp75TA0oPQM0Ac
	 kON6TgNED5jyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C473805D97;
	Thu,  3 Dec 2026 16:45:57 +0000 (UTC)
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
To: thomas.petazzoni@bootlin.org, luca.ceresoli@bootlin.com, 
 louis.chauvet@bootlin.org, tools@kernel.org
Message-ID: <20261203-b222372-e88657d9f3ce@bugzilla.kernel.org>
In-Reply-To: <DFUF52RW81LD.28YE20HG4P0L1@bootlin.com>
References: <DFUF52RW81LD.28YE20HG4P0L1@bootlin.com>
Subject: Re: b4 shazam applies unrelated patches due to dfblob collision
 (b4 0.14.3)
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:45:57 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222372

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

