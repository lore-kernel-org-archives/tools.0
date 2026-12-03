Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316292;
	b=vuRw/cLH6jF0aUc7vbclTQEJaWrW00pro6UOrd+J9f+yE9yl5O7ocLjVQ8vCh5/tf/qq
	 fT5ZpMS8lRtwX7lwfooZAbh7T4ijZHku5GBFPcUio93cYh3Qled6jml4o60nKBcnKlWrz
	 IpZo4+UbEwoqpF0REWB5Lun2f4RzMugKhbDWfeDVlBD+ZdUp9aXzOCKorvhTSITdAfMgZ
	 iDjoe9NqgzTCsz4TBeD2Xi3E9clpHFSc3LJ14pisJL9qlRgLo6o4Q7LucMLnJNXOvrIt6
	 L3eVDpfloIlA9s/gKvgW+hiQYcgy9AxIXSj5MrBxi9pUyh14p7bh57m2pfV/uU9ljkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316292;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=Jt9U3JygDTTvG9T5/JSrRIPpC3uaOVSX7CZlvMwrfM0=;
	b=xvc67mq1UlG0prDw7prDkghHHLhNH9ofh0bOt/Ob1v2czQxYzxzQjGlFDQ/CSS9DDTO2
	 USmqJWx2pqaIySpgPPCDIRvc5UdWr6wqXTAcNVOEYGlde1ruO4uUHmM768QAfE6mWfnOx
	 K9toXB3KYr6xKokzB/IYHg0+a5Hne8pMF7W2CLFu9Skforls2DBqAZ+9gp/UflXewu9Qz
	 zCU9breE20D8muJMEhhL2Crc0I8P8z/tWyRJJmLYvaaNZb1tKOXXZNlJ7N/84M5cxkFeu
	 ssbGBkRiVWzvIcd2tEf62HewOorAPOrTUlItS9N1Z0J0+YQhtB2C3Tntx/+DgXgN+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ltV9Ue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E057606A339
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ltV9Ue
Received: by smtp.kernel.org (Postfix)
	id 1CC671F00A02; Thu,  3 Dec 2026 16:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E254F1F00930;
	Thu,  3 Dec 2026 16:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316291;
	bh=Jt9U3JygDTTvG9T5/JSrRIPpC3uaOVSX7CZlvMwrfM0=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=e6ltV9Uefxvc1tCrL9WafHc5DCjNG3YcLo9wge/7nByLboo5cjlPw3/Uc+/IOkguH
	 n/Xn37d7pVzpcYsAxPUAldWi0gKq7fyHMkfnQJV1eC/ld31X4tbwipaMXq/wR19uHy
	 u6IQTEoDJxqmulwyuu676h65Vx0TV2IyA45LUHJUUhmhv4BOXMdwTxU/m6hOP7fLr5
	 9j2YuT6qpqnEldNRPFTKKwN7GrrYAt8bq/U9/UDTHiiJLr7JFhDmsYNNvxXAjADKWR
	 8BvJzkgwv3baA8Gf3kCPDZ0yclaxfwOV74D/iG2hJR5DfTy2OuHgei21BxFqKVpln8
	 /SZwt6Fw6SgDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D863805D97;
	Thu,  3 Dec 2026 16:44:51 +0000 (UTC)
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
To: konstantin@linuxfoundation.org, broonie@kernel.org, 
 kernelci@lists.linux.dev, tools@kernel.org
Message-ID: <20261203-b222368-a305a92f2cbb@bugzilla.kernel.org>
In-Reply-To: <aTj6C69JzDUJUVP4@sirena.co.uk>
References: <aTj6C69JzDUJUVP4@sirena.co.uk>
Subject: Re: b4 pr checks for KernelCI results
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:44:51 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222368

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

