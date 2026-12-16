Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457776;
	b=BBzRHfu6VuUEB5RsQ+DsCZHuYOfYGGhfXmhMiOosxYZzkGYMGPes6S1Mk8bjzhy0QmO6
	 s2LNNqnUnd8Xz4UT9Z8hABQs9HBgWxNlYNrph2rayYn9+2nsldDrBASEIlTkHCXYuz/Vp
	 hC5ykBUpH/jxZUe3OFOUJPxH6ML+PyM6LZXQvRQ5wifbJAH2eVgBeHy1UYLXCxxNBAHDX
	 Xw/vTEu+zkjgtQD0kdAxy9QLJNVt/D8HKljz072Ve9gDNmKuixYrthMsPycDSd/k5Mz01
	 49P0Kt1XXzmm0zjnGv8Iq0QMQPEmQNh4pKMnF1xXx5O/3V42FjUL76rUiNDpz2t0SnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457776;
	h=Received:Delivered-To:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=MrWAaN6WzUkRy4UoKWyu//ei6s0h4XqZ3FTDBDIm98M=;
	b=5BbeurqdZP3hqN12Cc2T0jWuvBNYGHjmnHpgy9w6IGZAu7fJULiE8PDyyZGKNWCwnLc1
	 oSe4rHDeVJrGZewPg5kJ1sqT2t/YZqSknRQYT1OjhDhKOnDpdgnM4ztX8L7EL2EUS97+A
	 jNdR2I0efwjV8TUcMIVkw3iq7zx8ux5Nau8PvLYnX2w7Fbl17xp4yI2ID8oz89rYE6R1O
	 9/539XlneSvCciuPlKWtskFz+c8vdgJS7MxPl9GJjDvvqhTadazPTWqJyFSaErh5imdM+
	 JLLJw0N1b1jJW38ydVMVnV+t9Uet/kIZlmfPUcGGHNvN1QRzqOXLOWTfYcZFnXmWu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t6Qcg+2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDA0606A337
	for <tools@linux.kernel.org>; Wed, 16 Dec 2026 21:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t6Qcg+2K
Received: by smtp.kernel.org (Postfix)
	id 97D941F01562; Wed, 16 Dec 2026 21:49:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FC0C1F00936;
	Wed, 16 Dec 2026 21:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797457775;
	bh=MrWAaN6WzUkRy4UoKWyu//ei6s0h4XqZ3FTDBDIm98M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=t6Qcg+2K2Omj+Xw8R0JMvTakilAxU5b+Sit7QP0cyoPbsBKsO7MivKTj+Xb/f9Ltc
	 4AyQoZv9bk45VlrtPqp76NwJv2L6jT0Xufg3KL1tzqzKsU96z1LF9b25mNDQT7C1QI
	 zS/tAlAaL8+UueCrVGlgbvaFehB4Xq3LxhY/BLnA=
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
Subject: Re: [PATCH b4] ez: drop recipients below the changelog from the
 sent cover
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: tools@kernel.org, Konstantin Ryabitsev <konstantin@linuxfoundation.org>
In-Reply-To: <1796982240.8631fc262581453bbf619ec5b2062170.1a2647cf639000607d@vates.tech>
References: <1796982240.8631fc262581453bbf619ec5b2062170.1a2647cf639000607d@vates.tech>
Date: Wed, 16 Dec 2026 21:49:33 +0000
Message-Id: <179745777320.2946995.9888659605728954658.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=736;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=zZb2Wlb9O9IOrbFNGD1EDb3zB1EwkuZMLyF4prvmo6M=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLKV2XODL3hM+xxV8pYtL0U1auMCP5beVSx6y664Jlkst
 +oI37+ho5SFQYyLQVZMkaVsX+ymoMKHHnLpPaYwc1iZQIYwcHEKwES2FTEyLIjf1S/8aeLH7/Nj
 7zxNOJoTu9sgKElwbXu9Vf1FS6MwZUaGfx9+daspxyzgLhewT8lZpZf+37PH7/fV5qtKivrPzx5
 gBwA=
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> Older b4 versions appended the To/Cc trailers of --auto-to-cc at the end
> of the cover, below the changelog. Since commit 3d1b88fd2103 ("prep:
> preserve recipients above cover changelogs"), get_cover_dests() finds
> those addresses and sends the series to them, but removes To/Cc only
> from the trailer block above the "---" line. The ones below it stay in
> the cover letter and are sent as text, after the changelog.
> 
> Remove those To/Cc lines from the notes as well, together with the
> paragraph that held them when nothing else is left in it. Every other
> line of the notes is kept as it is.

Merged with small tweaks for a corner-case.

Thanks!

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
