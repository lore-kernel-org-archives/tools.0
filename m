Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316309;
	b=3jQjpLtAStQ9U9yas5LP+FoaDmorG2qno+Px3d6+hc4PpQ6PW2Um15oCioY1qEqDULgN
	 t0KETPMR+EW2pR0DEpwLXOryW4pYdWeIiyrkWNzrsjfdyMLGUvbkDDr69PWTPtdGwYXyQ
	 /D2MclhvR7jSXca568f/t2Vna8QelkgNSDOSnjaHcPE1x1l0d41Pw3l+ky4JJUWAQynfA
	 0hmrX3KLLcqL8XPaYP/A6cmNNsDSIX788XTznv8G6pP/NUcM/z/zv1sely/cUBluqtBCJ
	 mxG2XCyQPd4f1NzzNqjac03NgiUhNGQi/BkBC4yujhzg/ZbZLSZiHrhj0Ti9p3F3K6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316309;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=G/PP2ey610lB5WStWw1WORTXRuWoCa3aBq0GFlUl260=;
	b=Wvo95L7msQujsJhuonbe1grarcUE5YrnPbs/o5MAbAPrGyM+UnHHiHoT7mSLwK2K7r83
	 CVWmWx1dfoZxucRU5AQXfSG0Rza2pBPRX3XDAsIZcNDYIDzPGMI07ey5Gz94wn2YGepPF
	 UyWzJprc8nrJmyORD+1DTKXe7/FCntJXuyAT9em+B9b+o85K8/hPW2vrUWAFXzmz2+zQD
	 wYQmey0N6K+9RyBqw1ss23UXGTiNARdsmiRipIHn53WWf1iJG28Spl6E28v3QkKIacU92
	 DXVyrWDIDrxAXxRdzHlYKA5d1mbjXYOtTSaGDDepNfd2hXINlhw5s8AaFkChrV0uqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5Ml6fqQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEF8606A33E
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5Ml6fqQ
Received: by smtp.kernel.org (Postfix)
	id 890DD1F0089F; Thu,  3 Dec 2026 16:45:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E4B1F0092B;
	Thu,  3 Dec 2026 16:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316308;
	bh=G/PP2ey610lB5WStWw1WORTXRuWoCa3aBq0GFlUl260=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=V5Ml6fqQHjGjtTFCfKnvx8mm5MabPkN2cAXODGn16UIPx66yZL5xTJRroxnDfq3IG
	 nYyrUd7vTxMSUxraaGbAZi4Vs2k/i0gpGrnYuPHIExVjvF2cxRTYhq5PDKs3AHwXMb
	 jvGkHcky+ogTvgAV7iIGrDxis4UiYxqxYsI8tcFFZ/X2Wa76jUWWaRgn4JJ+GXps/I
	 C2DAk1ZMNnrRHaYjTsuZiJjoUa2et2vE9mXQPV0mLNue9aPdZT7X2T2i8XI/LNmrxi
	 tU8MLriSyp3KjCOdfinUrZ8S3DZq3gvJopp2+o3ZMmhTqXmC6bj7E2GBhoaHMJH04x
	 HqA9HAaC3lSkw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59FE73805D97;
	Thu,  3 Dec 2026 16:45:08 +0000 (UTC)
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
Message-ID: <20261203-b222369-381c31a53310@bugzilla.kernel.org>
In-Reply-To: <092a612b-4fa1-4fa7-a872-b3564fcb3749@sirena.org.uk>
References: <092a612b-4fa1-4fa7-a872-b3564fcb3749@sirena.org.uk>
Subject: Re: b4 review handling when base can't be guessed
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:45:08 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222369

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

