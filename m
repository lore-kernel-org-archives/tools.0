Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046764;
	b=nrqydO25gJugsZToCeOflfMhYGZfmpdOzor6EW6x3T7M8ScP7iPVO0E1PSHGsRB4+VSu
	 wVWv88Scg7OJhvu6HtWpQG2K6XKpd6wkp1y0eZZ94F0VumIstMNAaMegfd2TkV7orm5qQ
	 ibUpR3IJEJXGJTNDshQ8QLawGNEraWCrgfgbA6LAyoIux7C0fC0V1B5yhr1vb26SeyA1B
	 ni8CULhxDUTz1GhfOPTPOkhM2QmZ840a1DJuQwO8nU2XL1I7HGIuSB5Iq0k5EhxyDIdUa
	 J4VeuF+cDX1rK8mTaGaHM1caSe6+cUqHTY1o0q2YLPa8q9V7XK0KUt2970aupDTgawA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046764;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:Date:From:
	 To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=uuhzhzqCPwIjPf+EmN4g6FA7OeXPh5yQ7bMm4KJcQ6E=;
	b=Ph7KQCPVd8iUeBa+/cpmlPmDYY0u66jq4UD/9RMP5JEv8G3HkSLcXnUy+GcCn1eRwaYs
	 GI9efdaaKsIpvbB3E8mmb7ChJ+tQj1to4fDoi1O7zrlXEQG7lFBWlOlsV9cdnpa8LkH4X
	 GK2NbnZY3cMsv4V48QsXaX20OoA5aDHV7nzyMcvpaKaycaRq5qnwnW5sLkTZozotb6iQd
	 BTtIZJ2MP+z+zoQN92iyAeE7ge6+2y8N+Fl9v/wMxRLS+kG8LoN4Hn+mb1izLdLTn3lKs
	 1x25vn3ucOW8AqQPa5QjO5KsCxs0kzgavrp0bfOpwlzNuiWVIwg6AHxZ1jTyCqKY0FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=lERNZTA5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD553606A320
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 13:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=lERNZTA5
Received: by smtp.kernel.org (Postfix)
	id 3237D1F00923; Mon, 30 Nov 2026 13:52:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796046763;
	b=JrrsavdSWzlaZlEGHMfSOqrE4dgVRxecnCjmsk1p7jzqVhGwgBH9kYwULG+7iWiK++H7
	 ISCAget/bCdysIPSCi9+pjpXyKrkPhSjatrFQpI4t2ibPsRV2Q7hSweZnObKYWOM/9pyB
	 aKnWGUDTMZVqtCo2TP8eaT64lWYu1zy2piiG7xmDN7abwGgYVeE6SjVJftGs9zOGivoqm
	 SGNm1AxLIADckTSpk8Byy299bYsOGEklN4swrHg72BSxswGSyzp8y3k4+uQPW1/qJ1TYs
	 1/0E8X7DNNi+KVCkRKRMNUW7LdDONXCwJuEK9r8kEYStJogsYEA98uKqVPB+uX77jfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796046763;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=uuhzhzqCPwIjPf+EmN4g6FA7OeXPh5yQ7bMm4KJcQ6E=;
	b=VBOWJIr1abv9qhBCKTjME0bJNWWdiUTmBtPAPpfD50U+6EoJ/eE/4uzzeEWqFb5zjVka
	 AqkHa9PobjdZ9KaNTB387irStKoVR/qwNRrzZGscjPXwhCCLqTFxmhDnDlYWRm5Lqox9f
	 v2xSmqER7QPN+Z3u0gLZFZi6bCab21ADguZBbJxDNOE2Rq/mhV0Fzw4Oucn+TWU/JWnkr
	 A2OtWUqlREdcXGRw2Wq6rVl9L/tfI9rzxHS/mrtNBIw/Hyss8UTHoIyxUt3ZK1ZCczZ7r
	 xSmfixR0jJxBK0RSuTzNugUEK/UOArq3Q9+1WWGVZUdDLoXVKdlftDogg9LBJEGh5Sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=lERNZTA5;
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB95F1F00897
	for <tools@kernel.org>; Mon, 30 Nov 2026 13:52:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=lERNZTA5
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org CB95F1F00897
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=uuhzhzqCPwIjPf+EmN4g6FA7OeXPh5yQ7bMm4KJcQ6E=;
  b=lERNZTA57vbDN+PsDHcheeOF6mgHEDV90bSto/hEEWAm73hJOOFkqRMc
   e+IctReziksBinYIH/Z0t5SSoBMpNvBlWnRANDrgo0+r7m7AuFPwu+S5M
   dhpEnrwFD6SqSmvQmrq4HlYu7tVnDEeSlzlYEN1IvvYtVxkAO2UqR7zkD
   o=;
X-CSE-ConnectionGUID: dTxN7INeQZGjJkOcq5imAw==
X-CSE-MsgGUID: YMYzEaO5QG2dIiBW5BkNSw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; 
   d="scan'208";a="164277297"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:52:36 +0100
Date: Mon, 30 Nov 2026 14:52:34 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Markus Elfring <Markus.Elfring@web.de>
cc: cocci@inria.fr, kernel-janitors@vger.kernel.org, 
    linux-kernel@vger.kernel.org, tools@kernel.org
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
In-Reply-To: <f5c0947d-7649-4255-a6d9-77a111feb2de@web.de>
Message-ID: <83f2a22e-a4a9-1a62-df84-29246cc35e72@inria.fr>
References: <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr> <f5c0947d-7649-4255-a6d9-77a111feb2de@web.de>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII



On Mon, 30 Nov 2026, Markus Elfring wrote:

> > > Macro and function calls for which a return value is not assigned to a variable
> > > can be found also by a script (like the following) for the semantic patch language.
> > >
> > > @display@
> > > identifier i;
> > > statement s;
> > > @@
> > > (
> > > *i(...);
> > > &s
> >
> > &s seems totally unnecessary.
>
> Can the code for the SmPL asterisk alone represent also a source code search
> for a call where a variable assignment would be attempted?

No.  Not with the ;.  Coccinelle parses the code.  It doesn't search for
substrings.

julia

>
> Or:
> Do you expect to specify the variable assignment exclusion in any other ways?
>
> Regards,
> Markus
>
