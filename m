Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047239;
	b=22VtDw0F0pybLxxOc+kmb5hRObNKWAUCvH3qzL7XVJY/WTGkt971K5aWbvJQqEQ6X9gw
	 IN9au/E1g9RMsH19GRcE6KlGxGylcz+S046vsPQ991p8CivL++sAkNqhtvo0MTGXTaB2x
	 knHpEBQ/WD8jIDpE/ZDxwx1vTT8kK1eFUtCOQJnKZ3vsjwi4cf2RkjX/br2C/GziMoEc3
	 KyYGGESIcL1+ZtNBmzVe3fo3OJeKaPpf/pkngBqejldWNTGP+BuV4ZO9Jv56lkBMhI5zq
	 HXgVaroWZXHKwGPsjVAb0ZdYlSkiTw8SaXYGIJ2eUhHhGilwTVcCAtvvF3oS/YGh2rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047239;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM2-Signature:
	 Message-Instance:DKIM-Signature:X-UI-Sender-Class:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=uQ9ABXbSsn4fxW6oCC3TpDDJ+XiUS5QBIyhtxf3YMnQ=;
	b=Dlh6EshIwMgh295+RGmzHKtjy4GR7Tu45VmxMk7RBQZXIEJL2pCayIBBLLEoxHmFoW4V
	 K3iS6dSR2Oge2DI6EpzU+d5YcCi0X6el9Zv0NtOOv9fv7WFtZZPEloHeYucp4/eLVEyxh
	 bm5q4RBOlgl+5QZqyWfoj+NXNVGgUSdVFzPUSiZxekhYWTwx5Lg1VcTeZbJP04eT1asn8
	 LzJbeQaH6cOQZYhBFDQ1+Xzr/jgzDIr80/ILsPS99Qnaj+VwVGKl05i3S6xwTosCbjTQq
	 6jVR5v3JgOkT1FuAw/rEci3oZdbIviMJXzSlB4aQzol5TMStUQC+LdN0KR/kF8rpaOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="ATg9ZJL/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1C5606A337
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 14:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ATg9ZJL/
Received: by smtp.kernel.org (Postfix)
	id CCD961F0089C; Mon, 30 Nov 2026 14:00:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796047238;
	b=iIHrzPzvluooCAsao98QTwAt9EXzrmrEwv+b4d972KNvh7+0A0YBBQ2ohHjSl0Y58dd7
	 LLZ2yKMonEL6wZGaywNnCqTcvTxp3zAoRY+0kUQvY4vsdMFix82AnsYtbWa2knendZMWK
	 ugjAqUchwxCuPDT3HzJ3gDtd0xXaIzlVkTHxGaDmhZH+J9+HFOjYUVmn2/LZjt8L2fY9y
	 ifs2hrf0yhjab4uW3Chq7nEjhRIn/PM2m+SppMkU/Qot4D/36suOOvyz2SN+/Xkx9FAhU
	 ItkU2q3GpynQzMHN9ei2B8i2aQLMdBLLpIE5XMtl7wGyOdFtnaTTPlDyAf90zIc3zdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796047238;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=uQ9ABXbSsn4fxW6oCC3TpDDJ+XiUS5QBIyhtxf3YMnQ=;
	b=d1i183osL/6UIFuyWHfBPWkRfzkLNsjVnUVEjA450RgbhB32guqcvGWJj92pysfhXOih
	 0q5tx00bSICEb6nbmKpyD4yzgUjvXTyDA3Qk2IEWeF58nC5/45YM8aMpxciiTR1zuhr7m
	 BGCdOMyuYKhiYpJmGQhiZApBRkhsbHAaeHunJOHpvZonPKAahG4Zua7mQLIFyI05EEEXq
	 ocusCTEbEx/tTAp/CC0r0enQpTcJeqZNSf7vggKUcglpRpY6bJZdbF4m9pVHfq3oDVFjL
	 Tb6JQs4gs+wcJnJz1aKhQKNM2j4+p3g9TsKdas6lgNoa7Rvxt+kpPugGselcqzLd5ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="ATg9ZJL/";
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 439831F00898
	for <tools@kernel.org>; Mon, 30 Nov 2026 14:00:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ATg9ZJL/
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 439831F00898
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=web.de
DKIM2-Signature:  i=1; m=1; t=1796047227;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PHRvb2xzQGtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:c5kju7Kt1ivy3N/mEJLMUDXf0XI+
   qigyq1T0fijGPJYE2JSiUdSRTMZQ7XpMUnBpkyfRyasfTZUVM03hpKC2OKLxbay9SvMVMNSMqUw
   AAlwwQfopEy8vU52cRcGrvTBqAXHQ1ZoWyPSHQvM+S6zbzIxRo1BRt5XnOw6slt/GFcXNkKc0yN
   5+RNc14ELHgZ7md62Lgem42raGxiV8cRpRlYigwEYTtVgyZTUKNjfldFN07gsD7hSiXKZZWDEDp
   iUqXmQoL4O2qEHD2YyocU20XB4hGSi+T/cJM3KyPkmKW6mUkMLgvltN+zrXj+x1e4qFFRqurXEs
   yPE7bfni41RQnQ==;
Message-Instance:  m=1;
 h=sha256:
   7IIGMpMpWANmbYNh7hSFZ2bhrrBc8ZnR94eYMpGsYic=:
   uQ9ABXbSsn4fxW6oCC3TpDDJ+XiUS5QBIyhtxf3YMnQ=,
  sha512:
   130sJc7Ju1ZYYzINthzUQxQ2BJ+XGpKVKFOugfVSYnzGqKzxfp4dDX0VdqVS88owd85GYDvEcUt0aaiA5106Sw==:
   4azWJUwlYS2IqTb3N4p/iP4gDvPMphze0iXR5lMzGpanVq5jZFhZ2X6jYKIgTh8QOi3vxD+qGp5BbJJeJDkCYQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796047218; x=1796652018; i=markus.elfring@web.de;
	bh=uQ9ABXbSsn4fxW6oCC3TpDDJ+XiUS5QBIyhtxf3YMnQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ATg9ZJL/Yf3u4hrZgaYhMYDI72kM56UIGDeQ752OE+gcmngYk03/pjRFeR/nvhPQ
	 ZoD23orOz+95aKssrL4aWN0G2axP2qFOW7UgfpzVPvCeW9EXG2af+ZqHDm16GPt7A
	 Q84oB+dzTcfwrot/FLK6AZNZ0paLyhPNd5zHi+ed0AqUA9rSYSIYPp9Pr1GhOK7Ci
	 M71h3+wUB3b+c/nxqZ7yu6vE+6PermM+BhfdPYPgJ1yvwoh9d8FJxkAO0x32XYUkf
	 kVEimnjxaTyC01wsfndXTV41+ssj7n0eusElfal8wwqUnFCBvv4tWypbXSsSoK8FF
	 Q6LeBGfyPSyrDtIpRw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MG9DC-1xhzfq2aRo-00CGxd; Mon, 30
 Nov 2026 15:00:18 +0100
Message-ID: <992efd40-4f9f-48e3-83e8-ebff61c4f295@web.de>
Date: Mon, 30 Nov 2026 15:00:16 +0100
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
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
To: Julia Lawall <julia.lawall@inria.fr>, cocci@inria.fr
Cc: tools@kernel.org, kernel-janitors@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
 <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:dErbOk0vt13WE2LtuAULkNg4gynqr4l5UCiI3ABKpHafvbPxYvh
 YKFPVglqNknm+SkCq7i9p4YDRkdlN3HCpsFrYYJkd+uQKMfdOtDo+jQ9MyGqbyWOBoWQQmi
 KMQganibPezM+w357JPlH3MTYXfdIu7xp2XpvdAbubavUq86YxP/LENyBsGVkNJOyQoOdke
 4QfztxJwrmafGs3YpxRIg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ma2PNLlN4uk=;VT+HhS4USywQyeK8ENW3CYXoIqY
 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

>> Macro and function calls for which a return value is not assigned to a variable
>> can be found also by a script (like the following) for the semantic patch language.
>>
>> @display@
>> identifier i;
>> statement s;
>> @@
>> (
>> *i(...);
>> &s
> &s seems totally unnecessary.

Would you find the following SmPL script variant more appropriate for
efficient source code searches?


@display2@
expression e;
identifier i;
@@
(e = i(...)
|
*i(...)
);


Would you be looking for more advanced data constraints here?

Regards,
Markus
