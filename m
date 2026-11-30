Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053772;
	b=Jg0ztrmby5wZHMXEBdywEIdvbRPG1jK8nuoObNE0nAuRQnOgBodSReZLUGE6UsCdEvpH
	 DPVIbxrXAR7jFHA+yiO10Qmu1E3l+QGFPSsw9eVcNwRckafXf3uMvabTpqXcj1aPROjpI
	 +32AkSwSjdvRiFLHeUWsJmaT/tWQv38fzWDj8cAaXXnh0vPDa9XHM3kiZplGOgyFhX1We
	 DxpyxY01LniCz2o9Mu77vE73rcSWs2gbRoZxqn3+QQre3kGG9yP1idHI+tDnTZ5Wika7O
	 YNXDf47CPLclpdFgA5Jyor9+iKdlK8LSxKf/oV6EVs2uetj/YD96c26vJjkRwyhwxjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053772;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:Date:From:
	 To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=3lb1YB4yfL/gQ6FrocA0kRZzNqTdwipzBAosweXtTjk=;
	b=lQZ4PAgqRIEnOl0K3H0CyTjy0fdQ94fD5vCtY9MMOdWo7Z6j0QEP2e7H4yNx5OJpDpqt
	 3UCDfq/OMgrOpg16jTrB+AHW7kUrS9wt8kNdX5KqCuBtEeclrxA2ag7ty1guinxz4g0KC
	 CGg9vDmqFlw0SUyK2FRUfKRToScO46HBbad8WvwpgslRctPleFQ5+NbcFMaE9E6aN3QrH
	 lEipIdDTTTT5y0HVghL9fN21KH8MUHt2bZFQquRKl/1LeGe8sumd+XkL+Yr0wgtMykhcz
	 idSRUiMbYbcGoRndmp80OsHfLwd1WLAP82HzO1llYcT96HSVBIvyJR2YpRMMdrWRYJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RdCZv5Uo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08208606A31C
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 15:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RdCZv5Uo
Received: by smtp.kernel.org (Postfix)
	id 83F951F00898; Mon, 30 Nov 2026 15:49:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796053771;
	b=UsIV3K1lsY8s6Kq2hPebfRoWC9l+Zt6pfv7sfgLNR0fBSx/t8ZHw8pmLv7DLpDaIe7fg
	 qP8uA85AZujDzuP7X5Hea0HSGz5Jri9UXb5mRP7ZBwRvddBMKPCkEAcCnF9bnemNAW+mE
	 LwkI9sec873VpbqOS4jDh77dLeKW8o/LxJzbcKF4Cd6V/GfE7KQCalTkM5p21USqHvp6o
	 BrltCVBGTivU8U4q6r1sUYQU5Usc9khKoiNz12KQv+qj7/WA5mnWECk0sHPqwreLPPK5Y
	 UY5ZrBXWKxyuFWIp8oGFRuW+7YfuivHAV1O5IXdnfg8XO1uoR6NBAJAubjrf4MDj4og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796053771;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=3lb1YB4yfL/gQ6FrocA0kRZzNqTdwipzBAosweXtTjk=;
	b=MaWxK5k89EpW/4f0VKNKiHkst0Lcm4qpBeLS/2CBDJUCTXAe1/1AJj7f/pNb7AzWU7kT
	 /s/Hxai4DHX03z1NKF9hywwAGVQcXHo+AUpDQnnbfg4kY+DHDKSqDTwK/dk+JojQ9JWrs
	 xq07fxhpnCBWoUnlxnK5//k//zumPSz3J4hr9EK7NLvCdkcd78TlYqHUHTb782VSEuzqR
	 4nu7q2Iw/3sIBP+zZVo5TfWOILHN7Noty0BhEYWXvvMk4W0qTghUsTkPyKyNcUtcJbdvR
	 L+qJ3hNmH+iMCdwigUEpRstz36SUFNXrDvshBZzNoA52nVvTlHHK8CbI13j9R6N9xTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RdCZv5Uo;
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B255A1F00899
	for <tools@kernel.org>; Mon, 30 Nov 2026 15:49:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RdCZv5Uo
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B255A1F00899
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=3lb1YB4yfL/gQ6FrocA0kRZzNqTdwipzBAosweXtTjk=;
  b=RdCZv5Uo3Pxa57ir2JNIwKNnFT2DRaq3b3bHnUpy8ZOkp5gc1qVbrWFw
   4GX9DW713I7sdboDdHd5IHJCto8J8Ec5AiaTNck7j06ZuJMA1xVxxSAB0
   pQ1K0g6EvMkcM/kDKzKxDY87aulozNYKwfWYIOTKieVIvx033aDGKh4oF
   o=;
X-CSE-ConnectionGUID: n3TFoYppTWe2g5RWzbDicg==
X-CSE-MsgGUID: 59CdAU36TYOAQKFXPEyjCg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.27,243,1787004000"; 
   d="scan'208";a="308095447"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:49:14 +0100
Date: Mon, 30 Nov 2026 16:49:14 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Markus Elfring <Markus.Elfring@web.de>
cc: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
In-Reply-To: <992efd40-4f9f-48e3-83e8-ebff61c4f295@web.de>
Message-ID: <2143c92c-6cd4-223-dea4-b8f4e6fa97b9@inria.fr>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de> <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr> <992efd40-4f9f-48e3-83e8-ebff61c4f295@web.de>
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

> >> Macro and function calls for which a return value is not assigned to a variable
> >> can be found also by a script (like the following) for the semantic patch language.
> >>
> >> @display@
> >> identifier i;
> >> statement s;
> >> @@
> >> (
> >> *i(...);
> >> &s
> > &s seems totally unnecessary.
>
> Would you find the following SmPL script variant more appropriate for
> efficient source code searches?
>
>
> @display2@
> expression e;
> identifier i;
> @@
> (e = i(...)
> |
> *i(...)
> );
>
>
> Would you be looking for more advanced data constraints here?

*i(...);

seemed completely fine.  There is no need to consider the other contexts
in which a funcion call can occur.

julia

>
> Regards,
> Markus
>
