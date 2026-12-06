Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796567860;
	b=EusUuw3WaDbdDg0mjc3iZqC+D5yakTbTEhm/MTF0powNh2/CpL+mTsjjBcA6hYXFKKtt
	 QR7Rqz4Ny4Xr+olJ54VRVa7ad2UAsJv3uFQ7c6ViUAexNIbavpaqRAKkl/N0bzlaON9uq
	 k+VW/2Y8DlvygwpKsSS5E8NnxQc9/LmhUjEl/MhLNe/lADloWwfodOQ6DE7kO9bsMY3am
	 TyeEF49Nn/tccKobcqt937LdJbJo1m0+qghdN9ySAaEjYmg/vlnA2V161xXPcMl0AUWwV
	 FrvP9swzadzZUsUvNIxExayczjHm9IydwfqGNMPHzfL0jMnx5j1n2bcMV0zQr04VeEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567860;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=CCy2e//nR0f8Mv/9PP+LqSEOmuep5GZf7OxxvaEglLM=;
	b=sK7wGz0zvN5ie41OogPOXnNCDYpLAkuajr/l5RxtiYmQBKRX6gURz8/VLMA2X7FTJ10h
	 Jd+bI+qTpiPK+hrD8w2C5wBhpSMlS58Qk09ud6OrRr9HZa8HV7i0EW5szcCl7BCKuz6CH
	 2Rw202qfOEs0wj3KEEP1GrUflhPwTXp+CZTdE7KFbWlzj1p85FR2PeO0ImAQrRTgVZOl1
	 akklaRzmevq7gRBOxdpz/TCySdNml4rp34RvF3LfUxOngzH5GJ//tr5TJFea5oZVSDsQp
	 rwJMcqAHwy4X0jRnLUuidCgIzXRZtYFSxA/jX+wMZGM6YyLY20zsGdP6tnFK0ATyG7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cKnlUF9b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC98606A334
	for <tools@linux.kernel.org>; Sun,  6 Dec 2026 14:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cKnlUF9b
Received: by smtp.kernel.org (Postfix)
	id 0D4F81F00A12; Sun,  6 Dec 2026 14:37:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796567860;
	b=CMiAL9nVTR+sp2bXvnATMEGF+HrYFcWiIaS6t8DcOnKagaVYkXl2AUjeziPyE7q/axw4
	 Y6oXbRmUzI0Avlhua9tC6nBCh+HS6mQ39lYZUlZJ1FFtycYIqSdoaf8bn4L4IwLvT1TsS
	 DaxHcYTD2UsARY2/dEMx3tekh8ZqmfjRO0y9mbBrSsWQcbihnXQrewqOP8Ae7m6s5sa7j
	 YWWrLUnzav3ReI0XIqNOCHt4f7WV2XfuKbSPiIoFCAFjb2vXKZjf0q0w2HDffMW0hlWsK
	 Wqg2GP09iNo8HIGlLiR3Cnm6dUC7X0KS5Zi1mrgwkrPLzsH0I4AQOr+kzKOAiV9LQzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796567860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Content-Type:Content-Transfer-Encoding:From:
	 Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:To:
	 X-Mailer;
	bh=CCy2e//nR0f8Mv/9PP+LqSEOmuep5GZf7OxxvaEglLM=;
	b=aW30tKKwJaxzX7TDvvNtHd34w1t5bHqGRpT9WyC2abNMgDKj2XBFfRVYd30OUukrIW2Q
	 UoOgk0dNF+tpg9vMRg4WF1OzHbdeyUojRSbkLJX3xMP6kzFBd9yMpu9rVgwcRRnkJrkYw
	 0CTTqwOA5PxvZX6GWhrKaWoz3sTo26iO9JRgQhNsDjpXMkB9lilvcpkMaXb3WiaU32COl
	 aKSr5o+KScIcbnVOAQNLSMnEJ8W5FJlJ132wNs1T8gtfaUYhlRQOVkXMTC/b75i7YvVX/
	 sDsgSAH77vrUS3QSix+8mzCj/4LWmxiyMtSwIm9ZldP/KTNJ/gODgPrPV1Y815OFxgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cKnlUF9b;
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2372F1F0092B
	for <tools@kernel.org>; Sun,  6 Dec 2026 14:37:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cKnlUF9b
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 2372F1F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=content-transfer-encoding:from:mime-version:subject:date:
   message-id:references:cc:in-reply-to:to;
  bh=CCy2e//nR0f8Mv/9PP+LqSEOmuep5GZf7OxxvaEglLM=;
  b=cKnlUF9bWz5dhHFbwz3DD5HJxNPMYzxJ9ja0XPbzXV1b/mbUbEMFBwwE
   bQ9KjX2+Ka2UF1/NNrgfxmPPnopeIekA2C6h92M/sKZ46BWngT0FzZsZd
   oz5o3qGAdmkdo+lWD0LpSoJMlkU3VOERmdO3ZqjT8i8iD5FFgPhfCAK+g
   k=;
X-CSE-ConnectionGUID: SWzIPF4NQcKPRJcR/SjTTA==
X-CSE-MsgGUID: WBxlgJ5OTQatUOgxK67MWQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=Julia.Lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,82,1794870000"; 
   d="scan'208";a="309131632"
Received: from 37.120.43.178.dyn.pyur.net (HELO smtpclient.apple) ([37.120.43.178])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:37:30 +0100
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Julia Lawall <Julia.Lawall@inria.fr>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [RFC] Detecting unchecked return values (with SmPL)?
Date: Sun, 6 Dec 2026 15:37:19 +0100
Message-Id: <D12141C6-106F-4935-9B7C-39A1ADFB99E6@inria.fr>
References: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
Cc: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
To: Markus Elfring <Markus.Elfring@web.de>
X-Mailer: iPhone Mail (23E261)



> On 6 Dec 2026, at 13:52, Markus Elfring <Markus.Elfring@web.de> wrote:
>=20
> =EF=BB=BF
>>=20
>> CWE-252: Unchecked Return Value
>=20
> How will development interests evolve further if it could be determined al=
so
> with the help of another script variant (like the following) for the seman=
tic
> patch language that the software =E2=80=9CLinux next-20261204=E2=80=9D con=
tains at least
> 75 function calls (in 35 source files) where the return value was not imme=
diately
> stored in a variable according to a single selected identifier?
>=20
> @display5@
> expression var;
> statement is, es;
> @@
> (if (request_resource(...)) is else es
> |if (request_resource(...) < 0) is else es
> |var =3D request_resource(...)
> |
> *if (request_resource(...) =3D=3D 0) is
> |
> *request_resource(...)
> )
>=20
>=20
> Can any coccicheck script variations become more helpful for similar use c=
ases?
>=20

I don=E2=80=99t see why you need both of the last two cases. Why isn=E2=80=99=
t the last one enough?

> Regards,
> Markus
>=20

