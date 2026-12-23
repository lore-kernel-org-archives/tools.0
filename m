Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039549;
	b=3IXJMx+QnreU6tNLmaT1zCrmxJ+Ik2I5aj7OUsZIep0cnx7P7VENvykb26nEAbziNmE/
	 1iBqISUlSyQ4DiR4Cn/rdAhVT5+wHUZmwh8QTHOiHav2kMxvvBcl6QxZ5XYPokUty4AgM
	 u/tQCo2SE91mIAnQv3UhY07N5fReIJoF89RrTESw4+Zh/+EiDDCRXNxIQMQGRHwvSZuyj
	 DgBxvaDu0vTyF9ud0iiw6qrJlEqAQ/lZbWCO281HYJdytmoTlP1qm66UnX9OTXNlFZ9sL
	 R3X9wVSxjf6oBpCASLda6KCHJ296vKu/AiviyRz//a8vXBoc+mybxwEHWjV11GC15ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039549;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Received:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qvHph8X5TMdZ2W8UR8FIgxPgPP0niE+H0d1U1Lku2+0=;
	b=gRJ8Em5sDt90OntBFaqYNrYacckQYl5kGu4FDZhkyTd2XNbFFT96TVhkFAjq2vDywypu
	 cSSucpXT1Gn9vnDDEyRniVG3lgRlSolQOrO9MEMzVRSP9c8+aOAae8KOoNChCLv85bSLK
	 QYf0UrAQ0qNgDnr+eLHZvWxvk8NcS5TASYu7FoJhncfOMPAEipNjBCqw3ilJHv6A6pU7a
	 +JqHvNXpzrsOoT2HsvhSyQURnKPiRhXPZsp8pKl+wQTBZqNMMTxVcrDYvBfxhzPJ5uL/j
	 MazHd+5Ue/eHAIlswzer+VmNjzm7ODI2O4K/d9s4HeZx1tlK/5aWEUSrk7zs+mHC4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LNZ/TIcN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA64606A68F
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNZ/TIcN
Received: by smtp.kernel.org (Postfix)
	id DCA091F00AE7; Wed, 23 Dec 2026 15:25:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB9F1F000E4;
	Wed, 23 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039548;
	bh=qvHph8X5TMdZ2W8UR8FIgxPgPP0niE+H0d1U1Lku2+0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=LNZ/TIcNEPYa2p+l72eqzGxoMDFWx24snjtUpWUyGgtBmVWxd4j73S0RxtmisdUQg
	 qB3LRIQcbLOgLP1feAb+FWmp11XF1F7SXtqA6zGviv13+fCd8a4YY9WZL/utgv3Km5
	 Og3KPkDqlgPxKMuVUsuwujx4iHzAFmrTFEtCsTTHrbb9CqW6kXCKN0ILdkzjOoiHlI
	 Q5CCN/aGTg1eU8Tf6zaL76u95vtXi2t6QsyqqnLCzHI3SEw9yjlxiyMpLUimoWotdQ
	 NZlhoNixkGfogvOl4OGaSrJM+93eVKFMw2IYS/pB/5Y7aYajRRDz+7KL7bmlhvNQU0
	 BlVU8ULgYvyvQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id B60DFF40066;
	Wed, 23 Dec 2026 10:25:47 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 10:25:47 -0500
X-ME-Sender: <xms:--cra4y8pR9WDCjLjFWAe3B4Ply1zoNeGxfDIBHuh3h93YX9xbujiQ>
    <xme:--cra3HjlXXu2Wj3zt-6ekB8JAyc7g4PfLaPHtAQ_26ZTeOMVfiKvx_ENRMQAhDci
    8Mc2DLWVd1efgW4xWZ_pHKy106LYsuvL7wbUixsb6TvwTpSg8b_ESw>
X-ME-Proxy-Cause: dmFkZTGunndkddJntjbRjBKSicEUk+B89DB5MpDB7mO3XQVqCfOdld5+Hw5HYkC0UPcFU5
    3xOWk3958tBaulaJvbLQQQhbVxqaaxGQwOWs8xqx1ZjNDg5hoKeAYWN5GSRaM9ZJFXvLW0
    DManbsKRqx8RKELP0f0VmbH8vqPsVcpCvgYXii5kEv7MRQyPWDrH/bLn6XrrrEYOre61HP
    E70DHc1uR6tPxE2lKVbt6Yqu/R7a/8NPqxJcgygtM1/3dYkEPYcPVQTfzazdj4fU/AwAER
    QcyMdxiVvCWb8JxOtV8E34n0zhDGDCLBvPNliwzjsjIUMEFdOnyZfW/vF71IoHootdOrkm
    rUAFRrYCalaoPM48XpJnV989FuHVyG6mzrcvdZmcrTVe9oCZuvChpWxx0oMX5JoPLaGEhU
    ReD1tEafciw15uRpJmsiZi/luzmqE95ZV/S6wPkh7YunBUQCm12Dl62+9VNkE/kj12aGC8
    f1EAWesJt9B4FOi3UBu//OChiXEDk4oBUq/7v8Nl5IsZMbYNUjpIIUATcunsKSc7Aa1TUY
    fDAxV3Z+455LA7rcTQ9YSMpmlSGsZ3yCPJKUyj/paOPaa8gwqrKH/2qdTYyMonAoVvPQAk
    DMrbw7FOUkkFPc9FD/PDcAmflLU413SGuuAUMLJ/ET85Uha8Q6E1gG5GAdKA
X-ME-Proxy: <xmx:--cra-WhInD9QDksq-t0_jEMf5LLCmz2GXThF7UzsAwnG4vFHnMKDA>
    <xmx:--craxltfRQiHroXkj8FFlFp35fbunfP3q57M9xLFJ18gBV3lhLk7w>
    <xmx:--cra3b3YRjYt3JzohYarFRRjwFfx1UexaCCn1kKg4MJV5YXP0tCEA>
    <xmx:--cra0Nv8rMBZB8KF_Zr_l606rLFZF-2Y-MgI-zzCQR3QrW8LJQZaA>
    <xmx:--cra0bHNMf5GsuNdoauuf-hmTEWUdc_TV9SnjaCSuBc1JSTIcAIL5Sv>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 96635780076; Wed, 23 Dec 2026 10:25:47 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AFDu1idpDLvJ
Date: Wed, 23 Dec 2026 10:25:27 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Konstantin Ryabitsev" <mricon@kernel.org>
Cc: helpdesk@kernel.org, tools@kernel.org, users@kernel.org
Message-Id: <f8e1c9fd-7003-4b9a-abe8-0887b990d9d6@app.fastmail.com>
In-Reply-To: <20261223-hidden-elated-malamute-8dcce4@toolbx>
References: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
 <20261223-hidden-elated-malamute-8dcce4@toolbx>
Subject: Re: Blocked access to git.kernel.org
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 23, 2026, at 10:17 AM, Konstantin Ryabitsev wrote:
> On Wed, Dec 23, 2026 at 10:02:48AM -0500, Chuck Lever wrote:
>> Good morning!
>> 
>> The below behavior is not helpful to me as someone who works from my
>> home. It looks like the entirety of Xfinity's consumer IP address
>> range is being blocked. I'd really like to send my 7.5 pull request
>> to Linus, but first check that my repo is in order.
>
> Yes, I'm really sorry about this, but we're currently seeing upwards of 1,500
> requests per second from residential proxy crawlers -- so we have to block by
> whole residential subnets if we see more than 50 IPs from that ASN range hit
> us within 10 minutes.
>
> The load on all nodes was 200% -- if we turn this off, you'll be getting 503's
> instead of 403's (and no actual git response).

Yep, I expected it was something like this. Sorry for the noise.


-- 
Chuck Lever
