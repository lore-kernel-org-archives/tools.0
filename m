Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039298;
	b=Ihi5jBanlyas1FYlY99OaVIi6BqMW1VHBmztTK5a1dv7zMHbyItOZ+0/STAi/8nhqwJp
	 ZYYGEMXdKnk6bLjefnL5TsFDptdLw91vScWnPPP89PI2p3XGu2o1GD5OUTa+Xbxpp0rJ2
	 3o4/MTzz9X5bMzSpfG3r5nNM/v3RQB/trasYew7vuTZ41xBjs9dbgZJtqqNQAe3z/nja7
	 s5DXOtptPh8xIfb7cYqMZtCxiIO/XIyEiCsodZuBsS7MB5jv2QuFW1lsBy73rju6C6oA9
	 8XCXtJ9TUbz9RpRFGu/DXQ7pbhDHbhv///jOCLIDe7C1O1w3Dc8et/phmSRp73RtSTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039298;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XbRwJzW52fWSqlOL+aH2Q6vF0DnizqBM3blQG/9i/2M=;
	b=gLYZ/thNnyUoMsxJG9Z5oYOXHzgrgH0g4hEz/p/qv1MP4NT9D43TZ5hF9beh0ETv6hT7
	 TzWjH45Qr7nDCf67mFBFv4jeKcUDS87T1kz8gwaGA/cGR5WlYz38R1rBw8aomeh1S2BZo
	 dUpO/tkaKzymMC7Ne2sohyaEtnspIQ3+jtl/vlLtGJF8LLIHyh5437+7swws/hd3iyzvj
	 evvNtFkPav7w51IeAsCWOFcwPxTTaedYO5HDdJ6piKJ/vQaTlCSAIM/zHsnnGDkVHhWjV
	 zZYYM6/QApF5JqIHY9bNmyt+Pkh2Y1tVLNmMv6Ujczk1GMlJOYI8bZHuXsAZIE8lkpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsNpBe0s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F281606A31A
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsNpBe0s
Received: by smtp.kernel.org (Postfix)
	id 286471F000DA; Wed, 23 Dec 2026 15:21:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B501F000D9;
	Wed, 23 Dec 2026 15:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039298;
	bh=XbRwJzW52fWSqlOL+aH2Q6vF0DnizqBM3blQG/9i/2M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IsNpBe0sHRWjTV+TbZ8KhIaooTh70JQYXQQD8FYkCKbw6hYxUYa3Hz+I00QrUwYw0
	 qACBT9JBTBYjBiil8WZBWS28GRR/KJ9wzw97HdZVrdG/M52WYDO/kHfv83ntPPCVuF
	 cgCeDo8f2Epx50xoa2szPwgwbSuzKLuwjDlKR9KJqlXeBBJ4kyRHhN265JKADwOBwo
	 Q8Q/6qEc529wCwG+F36yxRwtcaYm5hxUI8V9RTzu9qMX0Ermqf5oQVSE5Ojw6oAQCq
	 9KaUiRqK6yWyVbaG3aQvSVFwt/Va0XfPX69Ac7S0byEembOxhGfzjDS2l/44gcToNJ
	 wn866k9w3jmTw==
Date: Wed, 23 Dec 2026 10:21:36 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Chuck Lever <cel@kernel.org>, helpdesk@kernel.org, tools@kernel.org, 
	users@kernel.org
Subject: Re: Blocked access to git.kernel.org
Message-ID: <20261223-loyal-gibbon-of-patience-be74b6@toolbx>
References: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
 <20261223-hidden-elated-malamute-8dcce4@toolbx>
 <8adb113db9156b43647e438dfc0e00951c22f6f5.camel@HansenPartnership.com>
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
In-Reply-To: <8adb113db9156b43647e438dfc0e00951c22f6f5.camel@HansenPartnership.com>

On Wed, Dec 23, 2026 at 10:20:33AM -0500, James Bottomley wrote:
> > You can currently check your repo via kernel.googlesource.com -- they
> > are usually only a couple of minutes behind us. I'm trying to figure
> > something out that would let us avoid blocking residential subnets,
> > but this is currently our only line of defence.
> 
> Do they actually try to hammer the ssh port?  Because if it's only web
> crawlers, can't you leave that port open even if you block the rest of
> the ASN?

No, this is *just* git.kernel.org cgit that is selectively blocked. All other
access is unaffected.

-K
