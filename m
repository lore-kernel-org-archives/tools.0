Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339540;
	b=Cdsl4FEVfpupIY2WPKG37+bEdIMbMfU9BTaMNvNekUgrN5DPgt+mSNgKXZnI0GMg0oja
	 UMhf6+2m0emcGe3hmtH7/PGILLoizMhUuLpUxAGZ8QeBLiVi65XPO0AHWXDqyZhDkyj7x
	 zB5FfJqoAthceN9quyFC7ukLlQa7WfsEnUIhbPahrRiQM3s6mVGl10idJ7fC86rMs3TWE
	 pX+RvUh+HUL3hT5Nk/p0+HFfYW9AMbp9j9hpQF0nqMK/w1X4ZtGt2FdclnLqRT3iIDC+m
	 OK+ghY9p5v3M1eOfWLvA72FHP9dWZu/vsDpkEm4ubKaXaBD18yfa0xx3PjEqzswPxdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339540;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNCu5t0kYJvJM8YiCkxH9+rD4UL4exzGY54pK+/+NmY=;
	b=LDSfx2pAudd3OJORnphk9LALOwiUEP+EWnETA6sHeoZ+Fim8E+gAz4RIX1WfJygQ3dGB
	 7OWR0U9/oQeOdlfWymSwv98pSft9Wro2VHrlFxQ+tFfuBcZSDS+TcHfgHlEXhum3lXQ1F
	 c/1F1BHwI8XMp5Z2bLN4pmTlbZriVne9WreKfB7roevb9B5soQQrKsNAE9FP4kTCBoVbM
	 IhA69pv98t/LtgVQWVUrFkswIOBqSMtsv0JONPmhhEdnQFtpCelfrIeWf3oSWdreXAwWi
	 xgf4cdO6zb115eWzHv8qcLDW63yly8+f1tK6NvF6hYjjL3e3x7QMMTTwuXDS7XKUQ9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=pHXLYnaN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353F0606A332
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 23:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=pHXLYnaN
Received: by smtp.kernel.org (Postfix)
	id E9EC41F000CE; Thu,  3 Dec 2026 23:12:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796339539;
	b=d6CorXqNKw9pCLD1QUvGW7vHFbiO1GoBDWMoXgzsl0MArQ1EHSzOT0BOMeZQTwHymTZ6
	 jylLGDtuPgGIfDAxWxTLJRVuKKBz/MpDFeuA6DW+oqQfl4+M6kBBAfHnyAe99TPuy7WgE
	 GsFhjeoHh2hXGNhPlNt4fxFpvvA7gQOpAWo5dpXORRyL7zHCV8SD9wiG6PMaLFHuCEdtl
	 idi265ixc+hHS4qjwQDYZYet/e1tfJ4/jJ2N0lCWtszZae/dJUOKux2zHebgPwame7fbF
	 sL+H89NNekEfiTeQ6xFPsdt2+sCtg26ur2vLMfjjaVIZwy9WV7qgPOFJOTGFXpJYNBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796339539;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TNCu5t0kYJvJM8YiCkxH9+rD4UL4exzGY54pK+/+NmY=;
	b=0AlF0jSefuXEK6uROn4zr99yOsrjUpUQxOK+yE+NERLCe+7EfIuu9X1l8C/B2kH0Klwr
	 f0D3hT2d6S6bH38xEC14d/D1qdjk7Rx5lpk3Z3uPIWxUCaq+k4TARLMUwq9e3BhQY9q19
	 LPYaCjL5wvnsb7Wxf5H8GHBf/S8FHu8cet0bIkXrCHPIwCPAWZU6DPvTuDza/vi+fLPrz
	 QGW3s7382JmY5xOeCca29DHwABLevFh6ZoSLP7S2ZOTvRiUiK/q5JPiR+hUcK5Hrt4L2i
	 0SVnOgmF/3n0DTUH1EJSHNp+PvZPJyKmb4ozUAY8zzSf2XiB6oFZZwaq1UfMNdY+NxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=pHXLYnaN;
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFCDC1F0092B;
	Thu,  3 Dec 2026 23:12:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=pHXLYnaN
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AFCDC1F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id D773B53400D5;
	Fri, 04 Dec 2026 00:12:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1796339536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=TNCu5t0kYJvJM8YiCkxH9+rD4UL4exzGY54pK+/+NmY=;
	b=pHXLYnaNnERMC1BOW++wioB/ka8b6gwqvc1XNLZpq7viu3Ir69Pclgw7k23GpkbPnTD4dF
	cteAbiev1Sg/rtORIK3h3MZy4Ak1VgL53hu5+bWT5kCXFbsIDxpcHrNwoB6To5X7FMEG/7
	p93SnPC0Zxj3Epy1ARfjXoG6EStOMGc=
Message-ID: <bdbc21ef-7425-4db7-83eb-c5dafde109c2@ixit.cz>
Date: Fri, 4 Dec 2026 00:12:15 +0100
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: b4 endpoint registration doesn't send conf email
To: Konstantin Ryabitsev <mricon@kernel.org>
Cc: tools@kernel.org
References: <680017fc-7ca0-4088-b4ce-9315c30154fc@ixit.cz>
 <20261203-heretic-congenial-mantis-2976af@toolbx>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261203-heretic-congenial-mantis-2976af@toolbx>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 23:56, Konstantin Ryabitsev wrote:
> On Thu, Dec 03, 2026 at 09:54:41PM +0100, David Heidelberg wrote:
>> Hello,
>>
>> my friend tried to register his email address
>>
>> Marco Mattiolo<marco.mattiolo@hotmail.it>
>>
>> but sadly b4 endpoint never send the verification email.
>> Can you please verify what happened?
> We're sending it, hotmail.it is just not accepting it:
> 
>      Dec  1 21:38:17 ... postfix/smtp[1973718]: 9BF02623E1: to=<marco.mattiolo@hotmail.it>, relay=eur.olc.protection.outlook.com[52.101.185.25]:25, delay=1.2, delays=0.06/0/1/0.1, dsn=5.7.1, status=bounced (host eur.olc.protection.outlook.com[52.101.185.25] said: 550 5.7.1 Unfortunately, messages from [172.105.4.254] weren't sent. Please contact your Internet service provider since part of their network is on our block list (S3140). You can also refer your provider tohttp://mail.live.com/mail/troubleshooting.aspx#errors. [Name=Protocol Filter Agent][AGT=PFA][MxId=11BE96D873F864ED] [ZR1PEPF0000E6B7.eurprd07.prod.outlook.com 2026-12-01T21:38:17.783Z 08DF4B6C41AA2EFD] (in reply to MAIL FROM command))
> 
> They blocked our entire internet provider just because. Unfortunately, my only
> recommendation is: don't use hotmail.it or any other outlook/Microsoft/Google
> services, because they tend to be unreliable for mail delivery from anyone but
> themselves.
> 
> -K

Thanks, that's unfortunate. Passed the message.

David
