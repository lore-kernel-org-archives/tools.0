Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074169;
	b=susmTgxxvKumbYqBpZ40ExlTCOIWX9yEKIVeZXHkbCESvMzx9Efzo8LLoKYkTnQiYtQi
	 wJEt4+xuxTfF+V54EIIrpRxdpE/TcXnzYyAt+Wccq5e3Bb7yu1YkvIxQG5TFKBa3NGgwe
	 uj6cmP6gbfNHi9Qcoz4CqzPNC7JVn3MpXIocOJMeP0dmBXs2ChTpHjLbaFzP0A2hVYaSf
	 mP1BcAQZGJioySUpeCpaozBVqP+kktHi5DJa0O06BJU0AAbVrIGvHUWLbhK+nzMv4Pu6Z
	 K4OidrRvZWDSteBZu45TVMEGjuVZe6i5YOVCJRLLB4rDI9e7UJHsmjGkNwxi9VmrWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074169;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6zkeNFPlfO8SzeIu5GTYpuRCJbm2RUd13YvuQde7qa4=;
	b=doO2EqWTTc8jf8Zw7tAgAXvHonFqjy7ID1UwPYgV8Ck01nAirehBr+2O1pqFkKgKmpdl
	 8QfU/Ei5ZhyXCXu97+mT9MRe2XwDZYQMr1zSK0o1Ok3sB/taZzCvHPMu12aNzoC85aL17
	 Kppsa5WG8vacpwFdW0nc52A8AtDkTqeXd/v2f3rejhEIHxsInWnQbzzNc0V10QC8bQ+CP
	 +0Q3DFgZQTstacgGEbntWqIRsGlZ6FODRvEihoAutyzeMnyAaZFy+mxAtiqqIsAm2AKGg
	 X5uSwnzCNTsVbeilTHPvQVpOMkP5YQvJm8mTBNiUUBQ0+40JkTm1mSrpADBDql0b4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VG9Gn4Fm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197C3606A31A
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 21:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VG9Gn4Fm
Received: by smtp.kernel.org (Postfix)
	id 2EDC01F00899; Mon, 30 Nov 2026 21:29:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85DBC1F00897;
	Mon, 30 Nov 2026 21:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796074167;
	bh=6zkeNFPlfO8SzeIu5GTYpuRCJbm2RUd13YvuQde7qa4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VG9Gn4FmqS4X9TNKoNlY3EQlf/T6vwZKtomCTWE4O0N/8UpD9Ufzz5KVazx2NBxry
	 IA2+tVrutKpSMq2+Vp5xdl5jIy1vayZIZIkIfDi+VOeRCHm6uwh3A1a1f43BmrO4qu
	 83LpKziY24iMVOAlvuL93gY166fuZWwm51X/JAu8=
Date: Mon, 30 Nov 2026 16:29:26 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Mark Brown <broonie@kernel.org>
Cc: tools@kernel.org
Subject: Re: b4 review crashes
Message-ID: <20261130-intrepid-uppish-cormorant-fb3ea1@toolbx>
References: <4aa17bbe-5bbd-4f48-affb-2645e4c01cf5@sirena.org.uk>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4aa17bbe-5bbd-4f48-affb-2645e4c01cf5@sirena.org.uk>

On Mon, Nov 30, 2026 at 07:34:51PM +0000, Mark Brown wrote:
> Hi Konstantin,
> 
> Attempting to open a series while b4 review cron is running in the
> background I can repeatably get a backtrace on current git:

There is an attempted fix for this in the latest master.

Thanks,
-K
