Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881371;
	b=OJd/SW8h1kEuBC7D/Wf16W3DGy13BltXjLUdo0S8q/ZfkpgD4v2HyKjUFguBGV4mIV4r
	 IJaPtYoDsQVoRb76smCqJUbAThXmhGF7xIiMiXIVNbXK20HROQT1LfA40wgbRWiS3qCqR
	 lAsYayTO1liy3TUkZ8xUaaaHsHuBoW2K/qz2kuXjBnNEt8IVd2C3C0U/1K1iYrAaWlENo
	 +hgmJWePbWvIT/65rXWaSF2gACkSjE1qua1FvhX+XOnqdxUExFHdWM97KGxk6HRfI8Dyu
	 LFxpVLAFMwExSew8auA961m96khMH7h8NLBqTErvZ8Z4m+wo/BZWZx7GE7tsOpasZgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881371;
	h=Received:Delivered-To:Received:DMARC-Filter:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 MIME-Version:Date:Content-Type:Content-Transfer-Encoding:From:
	 Message-ID:TLS-Required:Subject:To:Cc:In-Reply-To:References;
	bh=0xx5fgg+E0fTEf2yiO44JeeuUJfSSQY/wOy7dUX5N00=;
	b=zC0gxiLmkS/C8C/oNfBm3HT5oxdYbZ1WklNK4b7Y8rff8f7ymQsYWOaZsGy1nuoispp6
	 O/SojHE4AKKjSghkhlGcNKj9JG9NVsOYtsa1f7gzylQQV6MNTWp02i9w3+gN2NwSfXnhZ
	 TlWa+J3hbJm67lwTRCO/fN9xdHc/jKdtusXHnh7nvZrdgWj/KxQXYqSn1V0dU67lUBayj
	 xkhY2KS058h6kqSmoVPQSw0fEraPb5yzcq+XtuU8bKpVfGt0K+s62cFzGx+cxl7ukW9kH
	 3n/UsL+Z4SqJD22mQ+/EunSq+s7AoAHwZcmk9tunG+Z+Qe4y3qcFu1QLjChW4Ge9JQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BConGp0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8842B606A31A
	for <tools@linux.kernel.org>; Thu, 10 Dec 2026 05:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BConGp0L
Received: by smtp.kernel.org (Postfix)
	id 0EF761F00A06; Thu, 10 Dec 2026 05:42:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796881371;
	b=YG1Gwd9djpDXftKHOJjKyaGkRCnDCfJSA1Hw5AaxUHTC+8rk8vQI592zpTuc+f2vClks
	 as6GjRoCDO0jbIscSpRBcJq40vvJ3lLL/EHfFw2FHxw0F9Ri7L4tW+T3+i4q0xmFiIWqW
	 PkEPvwSXq6b/VR+2JOZ1DQA+RYnMtWOREzfNQcj1SadwPx6iBQ96isqo3FIJuQTZ+YuD+
	 naq+W7N/QbgVt/6hx2tKwkv/oyRyPTfyjoCxnzbOrTd8LaylYtWOST+Eaur8Y65mLfk02
	 cHlXACnosyybK4D70C45aOrG+m+YbschyK7qg/8foF0rgDycbCDQ/QgShw9rYZ6mymg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796881371;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=0xx5fgg+E0fTEf2yiO44JeeuUJfSSQY/wOy7dUX5N00=;
	b=LeoW8KeEZ/RmAvo6nCsbxDgQ9ArQOOQ6a3ne/QsVnLQN5dTIHHOjdgDCpPUzPSBYiGwk
	 plIVAh/5JPiNU5d6jKyPuIfBGIof9eyRkpWEo2QR7m/NfXgymzewSW7ct6Etq6Zl1exK+
	 gwb/KSYWCLz74Af0UcPJc1T11JQVWxLqjYIGQwjYr8O+0sLqIHqsn7vkCKcq5uT9jW5OM
	 LaouujuFGAh4AEJXPqs0IRAaZA8Hd0gmpaGq9x1bTRxMoTmGfD1dH2Do2vTEJcmGemEOD
	 O/0InS+igrM6Ogd8jS4L42/+sNW3cdOB+m1ZUoP6fzkVpVtUidbp+h/uALpewJvVpkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BConGp0L;
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A67831F00936
	for <tools@kernel.org>; Thu, 10 Dec 2026 05:42:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BConGp0L
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A67831F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: tools@kernel.org
DKIM-Signature: a=rsa-sha256; bh=E22wTy6VQSUoqC67FpOyEqcfTo8ihB01B7NdEweoBo8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796881367; v=1; x=1797486167;
 b=BConGp0LRBtAP5FZeLp0JWN+0dKYmccr3AxgPTNUVmow5anWnNFUqmNxidHl7qRhMNnaeQNe
 y7hN0cI38M0/Yuvv0Sib2e1KFNL1VlOrg4BbPeVECtXhxKS4HcxdpjFOrP5V16Y6rlZMKNwlnBe
 zXTAjS8Al0be3qJhe5W7uLLo=
X-Envelope-To: tools@kernel.org
Received: by smtp.migadu.com with ESMTPS id 63d2e842de8be0b1;
	Thu, 10 Dec 2026 05:42:47 +0000
X-Mizu-Trace-ID: 63d2e842de8be0b1
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 05:42:44 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <b477bcc262397fbfab08456703dd7be5309ce5d5@linux.dev>
TLS-Required: No
Subject: Re: [PATCH] prep: put reviewers in Cc
To: "Konstantin Ryabitsev" <mricon@kernel.org>
Cc: tools@kernel.org
In-Reply-To: <20261209-tidy-strategic-ammonite-7fd77d@toolbx>
References: <20261209145557.32899-1-siratul.islam@linux.dev>
 <20261209-tidy-strategic-ammonite-7fd77d@toolbx>

December 10, 2026 at 1:01 AM, "Konstantin Ryabitsev" <mricon@kernel.org> =
wrote:


>=20
>=20On Wed, Dec 09, 2026 at 08:55:43PM +0600, Siratul Islam wrote:
>=20
>=20>=20
>=20> Per https://docs.kernel.org/process/maintainers.html docs,
> >  reviewers should be CCed on patches, but b4 puts them in To:.
> >  So move them to the Cc list instead
> >=20
>=20Hi:
>=20
>=20Thank you for the patch.
>=20
>=20What is the best thing to put in To: and Cc: on patches is debatable =
and the
> claim in the maintainers.html it's not necessarily correct.=20
Thanks=20for the explanation. It was kind of an OCD thing for me. My thou=
ght process was like M: is the person=20
who=20is actually taking the PATCH and R: are the people looking and prov=
iding feedback, but can't take the patch.
But yeah feel free to ignore it, as the end result is the same anyway.=20
>=20
> Besides, To: and Cc: headers are pretty much cosmetic, so with all this=
 in
> mind, I'm going to leave it as-is.
>=20
> Best regards,
> -K
>

--
Best regards,
Sirat
