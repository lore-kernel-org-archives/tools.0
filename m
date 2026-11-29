Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795964138;
	b=0vVWbj8wQsus1r9TlxuznIBhkzCSgn67B5OkFUINPr28/IgwVrZzyIhVpB5Ljgur40kR
	 Y92dGoeW6zJkLqkhl2m4kiQnfrmxs9OiSt7UZpJfcW4HC/H0edjWMuh8I3/9zYYT1BM1i
	 N4kmsJMRS/UnCMn5WvKepNIotl5QuxK77HFuD4OGIWE0K+j6kH9DhoalOXazekLnIDklv
	 21ToFNWtmirRmfF81SgmX3XHdICB8fafve7w12kVHY0WiNDfqm0sYvAO+OnwYEUyJWLr1
	 iejqcdxdE9nrHxIgYtbvdlLE8Y3PtDoeE0BfKnWG0NCdUltES44PUNmoZg5d1ekSuiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964138;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM2-Signature:
	 Message-Instance:DKIM-Signature:X-UI-Sender-Class:Received:Message-ID:
	 Date:MIME-Version:User-Agent:To:Content-Language:From:Subject:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=RgnS3OD56Y3C6iTEwLXy2KwtUe8oHaOvSp3Bw/OTv1E=;
	b=eFVdunV7E6zC6gJ9hUYGasWXkOwcS+QdbqBBOgl79xpLOzsJu4i15A8e5CNOJrpNuJlP
	 rmytt4wOwlMAakwMd8rsJ9yvemrUViQtzWhjBHIVspHtTOizKMWRo54vjTD7LcrR4uxzO
	 0vbZn2kiB6v27KxtjDcRmNAJNAU+mCa8yEbpALUu0P26V1U6ZcuO/lcPUaLOqlK7bL7Lr
	 9jdHZTuXgBWx2ImlrFydjZnrO0Kz0ES7yh6VJ9oaWWpxuhBjO24CoyN/buyFJLmjzOFLq
	 nG3O0ahNLNQUfUEzyb+avv2o/L3OZOvA8Q4xLkIDYn68kQrRltOtrS74AKcCCPSsZpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VRANWkKo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C66606A31C
	for <tools@linux.kernel.org>; Sun, 29 Nov 2026 14:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VRANWkKo
Received: by smtp.kernel.org (Postfix)
	id BA3A01F00899; Sun, 29 Nov 2026 14:55:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795964137;
	b=ynOu4oOr3nFJo7vn+Ox9bYSohMHgpFgQgL5PfJ4tCcwT4dCLPqi2HMAvUce/0Hn1NGo3
	 YJeSAdUMZxt+DeUDAhIDACu+R227cbcwswrfTnxBosjsGpG6Grm23ON3gV/+CFEp2ArQA
	 oTs57aycdD+zR1xcgjgTsegNociyK1ZAhDOfV/oXMsNbuICzWWyjJVXPlac5iQ1uLumfs
	 nHR83HHBEZWBy6j2xoJ4SE5Z8EIRx927JSE3WXltHP3O09eoBfrk5SO8UViIdHVy3e41n
	 UA4tzY25QWbIFKc+HgSjLmRmlUt8rg2XpXxtNMxnimG3oUWjeyFA4BkNdg+HJEL267Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795964137;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Content-Language:From:Subject:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=RgnS3OD56Y3C6iTEwLXy2KwtUe8oHaOvSp3Bw/OTv1E=;
	b=d4eVNXaTLobHGcBi8tdeNmxV+Nde5Z9baBzKRXau6oyg9aJ6rwFdpxy1E3dcY5aJbJ5w
	 SyU11lAKpOlgGB+Vr73vnAT9TyM+DIAEKzYRPr6PLbsSLbG44X+eDDlPwNiGt3eE+iJlf
	 0drH8fSbBT7TzMGJok6NFY5j+EegqmBEUjqpaYysbq9YnWFu50nENj6pwzI9ai+0vkYKP
	 qd1raj9eg7z98o8OjZbYgM0oFpHnVMlmNa/QPLMIt0TKlJlKaP1Tlarr3hvQwDZiIamjL
	 GHWUK0EaFnKWNTE4OlkMN8xX/FIEZPSJf1j4TwAUFlOkrZpxU3egGdKPL3rgkjNYkow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VRANWkKo;
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D8821F000C1
	for <tools@kernel.org>; Sun, 29 Nov 2026 14:55:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VRANWkKo
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0D8821F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=web.de
DKIM2-Signature:  i=1; m=1; t=1795964124;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PHRvb2xzQGtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:GT5Kunhd7r/yPBzLyHfRAwxpRfb+
   rpTtHHoqPXNuXhfirZ4U8McrXFImy73Ui1w3bZm+BBX1KDgwq9bRaA9r5XMDjtBDVVwrY+LBf1+
   838MdYMyxsgik7OOwMSsHsdhmIdr9111srlYfkp9GF6kvx6gTf21uBpCrDVCqwXJmNuIv2SA9wj
   z5xH9O3BnytuCGSfdbKKFes00ksBVemN88mgFqpppYBZyVifNQ4IZf2OcM7gd9iceNWeMFXt/nX
   e1PVWJPRRdQgwTgDgQ+iCi4ndkh5DR6LB/3qIwrr4WiXu8R9M5Vg1EgX7X+yXiCXWrBZEhDUSZ8
   rYEHo8Uxas6Kyw==;
Message-Instance:  m=1;
 h=sha256:
   0p7dbszfOX6KE70q5nTbFttjuJqDD1C5v6fOcBPKYvw=:
   RgnS3OD56Y3C6iTEwLXy2KwtUe8oHaOvSp3Bw/OTv1E=,
  sha512:
   qbjzPoGZAl8mIMnYwXZNPbGm7+6J3gj3k8XyTNrRdSgm7c1J2xMaB08zSYP+YZpX7sT6p/yhU2hfDNWQRFoFog==:
   SqM4mrj4xpxvEapXKTbyTWuej2tc2pF3kw/pfJO/RP1lbQir3vLDxgYV03GUhfFelwuEP0ffHAtLslp3toaGbA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1795964123; x=1796568923; i=markus.elfring@web.de;
	bh=RgnS3OD56Y3C6iTEwLXy2KwtUe8oHaOvSp3Bw/OTv1E=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Subject:
	 Cc:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=VRANWkKovK0oezpuuDvqilIGqaaBdSW36dvuAp2qMf3t2oEMsSJ5dKJmVTBmJ7/X
	 QMb7K7HfoWa2lwcvyYrvOsPkCfaqzdrlfkXPqquMzk2Jl9EwW8t6bTnWnC1N+Qkun
	 UpkjPqteofiGNC/bQG1EqurHqOajCdtUxm0B+Zt69Hi/56o0BEHrr9jY5QAKcCpdL
	 VnAjS9N6/zyibHvaalJmVCHrCasIW5RGftguUhHIXYWyGE5zSv99+45H5e5zAInXe
	 f+zH7DCe+mQI+t6lHYrCrm0Ip4OoMsA6PiKc8Z6CvL6rYVBXJ8uRneYEpLvnVdZwi
	 1S6rVIVakMm/BeV3Pg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MsaRt-1yNIrA0rzn-00yJMK; Sun, 29
 Nov 2026 15:55:23 +0100
Message-ID: <4b8267a1-a434-48cf-a517-ad3ebbf18a6c@web.de>
Date: Sun, 29 Nov 2026 15:55:21 +0100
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
To: cocci@inria.fr, tools@kernel.org
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
Subject: [RFC] Adjusting position information for SmPL?
Cc: LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:o0SAPnR+snutHS2apcyG4UKWkopali4kYOn2BizSTG7MJIoLYfP
 DcJPIhlWsTvY7+WAADuAisspmRqZHtEbMdg5aP2XYkDhrTVx3ddgZmJrTQ31XiEcarethZ9
 o8w+3OUQuK5RRNbtiHyGRncEmfDICAiYnK9irg8Pw2znDCwHkiMDbSAqjv4OMz5fV2b/zX4
 D3++7fovjFB/seo4c7lvQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:EcKMJ3Jk6R0=;0rSx/qmKLVcrsC3Eg527knEvUIn
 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
 8+JOps/aehiBHPL

Hello,

The data structure =E2=80=9Cposition=E2=80=9D of the Coccinelle software c=
ontains always
the member =E2=80=9Cfile=E2=80=9D so far.
https://gitlab.inria.fr/coccinelle/coccinelle/-/blob/48e5b573a3cf6496c85bd=
b5c0c26820ff2f9cd06/docs/Coccilib.3cocci#L36-102
https://gitlab.inria.fr/coccinelle/coccinelle/-/blob/48e5b573a3cf6496c85bd=
b5c0c26820ff2f9cd06/python/python_documentation.md#user-content-coccimake_=
positionfl-fn-startl-startc-endl-endc

I got the impression that such position metavariables tend to refer to pla=
ces
in the same source file for several use cases.
Thus I imagine that it can be helpful to avoid the copying of repeated fil=
e data.
How do you think about to refine the corresponding data model accordingly?

Regards,
Markus
