Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316208;
	b=eHtifeovbzeqka5hfjJXm+Pof5tlJniO6ayz5Gje5khEGBpaQu9aLFoD+ahfVdyjDnER
	 vQfoa/Oio0Ffn9nsAwTpzo6ATqJTMME8T0APzlMUnu9vCvWNxRybKgoaQDDKW9Lh93Ugv
	 NLbddCZYqUTyoNg3T515cKfqTmP4BkmMFYpVouRJPrmzEtxe375yru5RvnVD8y0SGGCjS
	 wmrmp3QbPKK2t3GE9xJVE4RmxGKpqtSioPFTSv4dupD0Q0AlKWef+UyW5I9PwEM+tRGzc
	 i9uGgN3tRgX72Yi+gUM6p9MIqe+Zcz72xzMqa32EP5P7YDlEUsbUsniTa257DhFPPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316208;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=wpCJfhP/4sQJIWYxUhWnSd+hpFr9vWymReDoZCG8xBA=;
	b=HDU1PJj3uRzWi87pKOfKAQS1QCqoWqFc+LDAJsdC6gxFtxmGJQeD/KCu6L8rRKatqh2g
	 r4jFa0glqfO/MJY/gquDHpbodPCoFur2Giqg7X3mELnDl18t0d+iwuS3BdR8sBts+/g2H
	 7ABCuG6qFcADKbsX4YZHicj879E1JiXZGnwppeuYiQPItcN2t5/PryhgsCxF6sWsuz0vx
	 B9E8nt7Lj/P5Gzye4NCbj6aKLX1ZrdPYsHd7mGqdMewEvpxWbFk020zAlNTayehY9DHhw
	 3uf+1CJu2aOhafLObGjErQIlxAVeenOzDdEn1hpfOj6IMp0VwNP5GiBF1WcjFkZC/Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFNF6cSQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6F1606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFNF6cSQ
Received: by smtp.kernel.org (Postfix)
	id BEF631F00896; Thu,  3 Dec 2026 16:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72351F00893;
	Thu,  3 Dec 2026 16:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316208;
	bh=wpCJfhP/4sQJIWYxUhWnSd+hpFr9vWymReDoZCG8xBA=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=EFNF6cSQALnSXYaigTINZP1fN3/wiceqsXFpTaCxnDg9Si3jdEZQPu9BKkt/cXLFR
	 bZuorAXIXNjDSdU7zFdbCHZZOBkFNAQJn3RbYgeHY6St2J7SDJZzvXl8wpSuVk58QU
	 gl+mSfkCTRrAvXlW8Nz0JsE+iwZ2deuuoGTi6wN9DEuXHp9ncLYN83jh4CjJM7P8Ic
	 HmWFggeTKN85EhUhUcxX8HO2Wy1miNfdxTzW7lawFx+prf9qq59Tg6O/4Iv6DUbEwQ
	 BKFePlUHosG3tY4vEqxtZJgDF3Et7LdwF5t7FrKIcIRWXVZGO6HNPZNRCsoEWihm3Y
	 DqAOVAkDLR6+w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BA73805D97;
	Thu,  3 Dec 2026 16:43:28 +0000 (UTC)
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
Message-ID: <20261203-b222361-7c429f3ffc3a@bugzilla.kernel.org>
In-Reply-To: <c5b1ef7c-047f-469e-bf5b-bd385b21bc32@sirena.org.uk>
References: <c5b1ef7c-047f-469e-bf5b-bd385b21bc32@sirena.org.uk>
Subject: Re: More non-interactive operations
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:43:28 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222361

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

