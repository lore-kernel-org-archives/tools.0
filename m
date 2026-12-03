Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316219;
	b=gxpwULVc1bOdcohTHnfamManJKYvT/+HbX7mEbcFkeOAv4wj2R9Ea98YedSfr4K3LWuG
	 RIgQTq2VqbTRBXfzPrfmOoj7hUXg7bNPyrZVj44YzQjLfPxBd+sc3wXzEWIpXf1nbMpxc
	 169OZb85pS4kKeoya+XKd7B0rmLPlJ1NA7qRksEz1LeQwh4v2ZzfzNRZlLwRI8ME0udeO
	 E6Eko+jAL8ybxrbmt74H5pyvTXUIC5zgVsSIYSl7TSVB6pSpBu+zVslBvS173lkbpyoXS
	 T1Ozu4sfjuewDhXMLysSOjjOr8UOdHosIat2YvZfJYQwzJTHkXOaabgKHtjcGYLCtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316219;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=RD4ipfyZ41ktppNROej6FvhFgsEvxKz/VDrKhInbWFw=;
	b=ASVyj5yrZKrQBu2fnqC8E0MmIeLbhiuHw7Y30stQ66kGqFuzbJh6uiPxhbxY04m+LK1F
	 ugqV9NDpiM8Fn8g2pBJ3gune8jXtI1Gp3RrdDNSOwRcmXMqAcCOKmfIAXqDZswX5JBTV3
	 NBc7BDKH0z6eb5itAAZsxoEqVyVgsm/tHTPjZDKvW6Z2WOtajKMHMRQBBy59Z9b44vr4I
	 AYFDVRZv4Fi8bxgm9LM2rGvtg/Ri1L8cRXAr+cT420ftQuHsvYs0SE6T8/6C4oCF7tvSX
	 u0tnyacV1m0QrlNvkwv8L4lb8xiyMDSyRS08X8zf+1Bx3yyk4r6Mz3ZgJPjYTYlNWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X3kYE4J/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC479606A32D
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3kYE4J/
Received: by smtp.kernel.org (Postfix)
	id 7EF9A1F00899; Thu,  3 Dec 2026 16:43:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A001F00896;
	Thu,  3 Dec 2026 16:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316219;
	bh=RD4ipfyZ41ktppNROej6FvhFgsEvxKz/VDrKhInbWFw=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=X3kYE4J/4gaWvxojk2hHLepm/ACgclrDaZBVUqH7Yr7qKvioYpXNv8G5+MjRQHws8
	 I0Vb+l7gGVjXMve4AHZG7rRL29QTJihx2a7Xm/1xqrzivMhT3SvYsZ/RbdIjI8r5or
	 9JOpHXcRDO5AZBBv+NdRJJEoXM6LtQ0j7+YqURE4OmkGDB17n1ZKRqg63yWnAyJE5V
	 UeFwRf+KmH/GbRoumbK5ZZ5Lbam4jIPGrLjxSpWFifV0npM0164lMmY1/GfcZD1oaW
	 KWSXeEIOag09z7oJcqNz/+SRIl1soBG9hDjqkHGBBylrJb8R0KpvFeOGjBcSH94SRv
	 yQpp56jO9qRyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B003805D97;
	Thu,  3 Dec 2026 16:43:39 +0000 (UTC)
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
Message-ID: <20261203-b222362-34ee883ba4e4@bugzilla.kernel.org>
In-Reply-To: <f4c4741d-0795-4e8f-abd3-420ab849dbdf@sirena.org.uk>
References: <f4c4741d-0795-4e8f-abd3-420ab849dbdf@sirena.org.uk>
Subject: Re: Clarity of pending sashiko reviews
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:43:39 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222362

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

