Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452732;
	b=TfxwB/n3ALWqy7Rfjkra6xR4+Wi/3t7paPRFri0WGjRTP/xeUrCJtUaD3mAh7T+y/b8g
	 3h6gKlMW2oVMkSIEcdnWf1a7KWERXntO0AcDrEGvWu9e6XszaQ7sz3vZfyGgpCxep88yn
	 QPEbIfIF9QyK8wSYjSKUMbPiCMWyM0ijYSfRyaqdA2+mGGvrFShsuqUpRSWXpHcFcOOni
	 x2WWRInxF9mf8GsC7TjXc47M+eQUDetyqPW/vzgN2CZbIZ4BhEcd+VgrlZAsrs2vuw/wb
	 lGQpK1yZG1EWImzNny8fHuSn8mQ1m4V89yfyk33TRD8E0uXmjpGYQMCpG2y6TpYfhEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452732;
	h=Received:Delivered-To:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=X6jKTB1r8/ph3op4/o4Q3u/B59TsqnuI+xWSldcQUZg=;
	b=4JS4uvBlEDHmNHsO7+7upe/P8WhSIDX6FMBQ2nPBZcSjYuedgg6t0aWYGuKBH1V+Aoqk
	 rARHHVuI0pa/DEBjuY/jaewYAUmJezcTbm2nDGo58Xr77XW4+AoI8Lw/HyNgpBj5xyn/i
	 sFdkJxcDXi0/SXqeJQXFzZMHd1B5NANqTTSCEGBCVWFpd7kl3JC83Ww3RWen6kddpzwH5
	 0sW5U1GzjS5TI/GOzTIPz7tnkgaogIzdDCDpnd790eEzAuIGHqqlSHljH/P0aXvPBcbWo
	 frOqpCe9+jiQyjXV7i0Ugrg8kjGfCPxVlhAnrKJfY7zAEgqbV9LzqleT1YgFupOghEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aerN8tUy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE503606A333
	for <tools@linux.kernel.org>; Wed, 16 Dec 2026 20:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aerN8tUy
Received: by smtp.kernel.org (Postfix)
	id 8E42C1F01562; Wed, 16 Dec 2026 20:25:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 368751F00936;
	Wed, 16 Dec 2026 20:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797452732;
	bh=X6jKTB1r8/ph3op4/o4Q3u/B59TsqnuI+xWSldcQUZg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=aerN8tUyVMfuDGTrf9XYtgBImCvSFPlhuaQTjTiMc++s6AjWKmT/Lmy71BMww3J60
	 nCLnoWEmU/cXnqGHUwslCE8PDHznbD+psjKDpKuMuj9yiaTEEAkcM4/UV04igmFe2a
	 +kTQbBH2podI2VR8XMpCCP6p5Soz0vPpXJXxUvcc=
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
Subject: Re: [PATCH b4] review: Add --force-new to track a posting as a
 separate series
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Mark Brown <broonie@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, tools@kernel.org
In-Reply-To: <20261214-force-new-v1-1-5de403af2def@kernel.org>
References: <20261214-force-new-v1-1-5de403af2def@kernel.org>
Date: Wed, 16 Dec 2026 20:25:28 +0000
Message-Id: <179745272892.1384495.9219777992391508697.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=559;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=4KOdGGHqVX9UhpDI0UT3vQeWCEs3gFo7jsxj3omlOGY=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLKVPu9i1/233r19w+R/J7XW7K2W0Dn/crqBv/v0nxE+3
 F2cvCd7OkpZGMS4GGTFFFnK9sVuCip86CGX3mMKM4eVCWQIAxenAExk7U6G/2k6Ez4dnRrjntDI
 vrNuc4PGp8M5e78sOX5V/MQiB4OHm8QZ/gf+iFn69NSxp5OMfrO6rpRUO9e2LO2o8HP53fqLE91
 2yXEBAA==
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> Revision matching can mistake an unrelated posting for an update to a
> tracked series.  While we should improve the duplicate detection to
> avoid this situation where possible this isn't immediately helpful to
> users so provide a --force-new option which lets them force tracking of
> a series separately.

It needed a bit more care to make sure we properly handle upgrades to
forced series, but I think what landed in master covers all cases.

Merged with some changes.

Thanks!

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
