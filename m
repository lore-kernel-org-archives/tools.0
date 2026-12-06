Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796576199;
	b=wVcbt1rSA72wjYpV+Rzheqq7AMYrAzUKm1aaAP5gfoFMWx6wClwxogAQYK7UXJi/h/8k
	 J50iEYMG0hvvvwc8DeESty0HyLt4FwzncfRT6QNv+sgWhS3C/kqwAxHPWOjl1s0nNa/+G
	 lknIf8+DR/Pb8WIUnM5YcJ6wFST0h061jI/D5yuzSAZFCpcCgIKjoLGxO1XLzS8DIOwUG
	 QlhFXdT68Is/sjveZ6/pn9zVFZ503YZ2tqhM6lzD1aUywMV431H3cB6zafYJLRIJ3SDls
	 vutlIuerGg/9bGbuNftN6yRbxbhEAFdPfbQPCrXxT4biUsr/5arH8anbY8NkMSLUPNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576199;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM2-Signature:
	 Message-Instance:DKIM-Signature:X-UI-Sender-Class:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=q+ofGP1zJeSRcRImJ8NGwAHfjkJM3m6MGVP/l/WOLXM=;
	b=fkNR4w+4iMIV8EJnAUUA9M1OKhKjufkQdrE5Cvm6OOjHXsL3sIWM3jh/jMLuyNTBfkES
	 jgBPZ7UN5tVtV8HO3/tVEMa3REYh2bUBwcU3x9nBvfPHSWx78dkEyr3U7t7bV/YZEuliR
	 6nshn4s+sj46Ol31Xsu3FPJyVzD38Boypz47+aJMSN+mx64wUgA9SCo4ZqdBl9n5eFyWo
	 58gGlMJeQb77I8Ta4HxpJWGjJV4DOqnWEqB5RZdzouXiYNEPODri20ulThK3591cBYSEK
	 iKrR+C01trdhzIiMccTqq2/oLR0KL6wqrVIoXjoyQiKWmM4UxLuZNSufA11pz8QlfxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=DQEuqMdd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304F7606A31F
	for <tools@linux.kernel.org>; Sun,  6 Dec 2026 16:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=DQEuqMdd
Received: by smtp.kernel.org (Postfix)
	id C30781F00A11; Sun,  6 Dec 2026 16:56:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796576198;
	b=rPNgZuPD8y+VV3C20zxcG9d/EJ1FYzzU8FQ7He0JKq5Z/JO1ZIJ902034YSQZIBKMixg
	 v8z4u3LrUds0zfi8n9p3fM1aoCIylMmV5iFstM7HbQlS3dEtD7Qqk0st7pRgcDXqcgIKl
	 Qr+Lippe2Za1Y8EsJcSG1mnq/gUFrepF7/Hv+0cho6TCx9MRITrLG662LQLCX+3WpMYAP
	 Gq7Ks3XMdkuwOyson8TUHmFzPdzAUVwN6XDvfHAXtsoEiNde6IUW++PMKG+YXr25pxvxg
	 cwqRRjF+bSXegLVeARQrkCh0v5DpH/snskGtxT7FYyaZI6Pra6OL1Jlql0vQLleb5Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796576198;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=q+ofGP1zJeSRcRImJ8NGwAHfjkJM3m6MGVP/l/WOLXM=;
	b=poB9Swsn01S+JXKqG0QZ5oHBp4XT6Pvc1SwYAipm9OmfDFRpfJDyy0C7IwFVg/Taw74m
	 6dnP7CsQmh2lQWuU99Rx0CGXW6Ac9Py7yLpxILBBWNQsUhd9KSKNubFPYllYMZTpDrhTQ
	 x4T509X47zi6VEZ2tNzEGyeAj/8mHRQ5ga5vNzo/0nCVRUL7tYYNMPjXRkB34Rx3V7/kJ
	 cjs1XpP6ipPVTD8xz2FD4gx5U8ZiRhTG7/DpFLB0cDCgokgGQwfstW/e31AH59PyqrR+q
	 Spiaa6Sv2jfDPr1t3+82hZh8XxDB/1yS6VWkTp0WbiEs1hM/XVtefT2vwdm1Zo/IczQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=DQEuqMdd;
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 66B841F0092B
	for <tools@kernel.org>; Sun,  6 Dec 2026 16:56:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=DQEuqMdd
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 66B841F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=web.de
DKIM2-Signature:  i=1; m=1; t=1796576195;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PHRvb2xzQGtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:XghyTy8RW7LRUWlSp1dRdkM97p3i
   FErycfDvAzwtOHZzG99tjKf60Ri7Ovn1KMSgXw/BOfSPSVpkrZxjKBg9jbM6qdMKp40I6lRkcF/
   J6A4g/8QG01wTDIAizRYPVMYkH7/jbz02+o5IKyQsWAHevfnzqkPkKZbuCtRCtzNv0FaGZt5njc
   8TLyrwHH7rBAtQ/KuhsMRR/orftFJXoNkfuqPu9njRhxdSHjGqvaHk5oIebhvDJsEam+lu1UDkO
   WhNRm7njki+R93oczOCLoxUS2SxOKsE2aIva9hXxOttnFzBPyFaM5VcVb6e4xPnxXjIr+z6nqFR
   j1GeW0824ALgug==;
Message-Instance:  m=1;
 h=sha256:
   gwU9vXQr3auJAf8/NfPAM7yG4oKuzZkDbWyXbQAFig8=:
   q+ofGP1zJeSRcRImJ8NGwAHfjkJM3m6MGVP/l/WOLXM=,
  sha512:
   pJlHPkEMKGDnG9RMsDBRjbxKFD888VJjvBSmSXnAj1abRK44btH/qRCDSva0DWOqzKdYDXpNWrOpO/4RR/YcGA==:
   bKXqNoHFWNm92Y7OIUasTnGHXI9qJkUH3EZS2lYkGF1lGQWxgGCY9QOmisMqaJClqhpNUnfCO8Lfy7qHC/BZnA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796576186; x=1797180986; i=markus.elfring@web.de;
	bh=q+ofGP1zJeSRcRImJ8NGwAHfjkJM3m6MGVP/l/WOLXM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=DQEuqMdd5qMniirTx7J5hdRbsJj5JhDayEjtobGqNXmJpmMdtKtJ0uoL6vc/3gXS
	 7rbuddqJeTpa4UgWqzVBNGap6ZQM99OQcyeFRSdilWvV8JMcYh6K4ap+Ex0Rxrx17
	 gZ8D4gSSTeBopWsxuEf4vAS5/zwHGjpE+YUjdCC2xBIY8B3SRJFn8/8mfcfw6rLMP
	 AU+8c9po3At6YK7X2QZ+GE0o9ESL76UbL8AhGLUqjKquSPeQl0RDc25IPtq6kXIDF
	 uRFQ0Z378zP/z/CWVoPUsIla6fE6nxj0T+Rxqsnv4oayPVpEmEMoDDhSWPvvGbfx5
	 u7ZDxJ/MobjugKUgnQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N3Gkg-1yaMIa293K-00yTaJ; Sun, 06
 Dec 2026 17:56:26 +0100
Message-ID: <7b8541dc-5689-49f8-9ad0-0193cc23ecf1@web.de>
Date: Sun, 6 Dec 2026 17:56:22 +0100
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
To: Julia Lawall <Julia.Lawall@inria.fr>, cocci@inria.fr
Cc: tools@kernel.org, kernel-janitors@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
 <D12141C6-106F-4935-9B7C-39A1ADFB99E6@inria.fr>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <D12141C6-106F-4935-9B7C-39A1ADFB99E6@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:AS6fLZ/AeZC8oWhZnpkG/xLf6+Kq4/g3ZPggWgO4bss7dWFE/tY
 UL44rimNALCEnAgczXmIwlEVuXcDESJvQf1DJgz0LbWDeyZFtw7yGzWjrUdJD4AGNuL+hn2
 JAzjlZLSi6/15DOfnwZoBJBIcHGs3Wal+MlB9bAFHF8+bOuoEFeWPfZHe57mlqtOItzcDrf
 TXV4EU4GKoSyoOfLiZjIw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ZKE/4y69sSA=;3pm8HWgMOt/XETASLzfro4OnmK0
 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
 ==

>>> CWE-252: Unchecked Return Value
>>
>> How will development interests evolve further if it could be determined=
 also
>> with the help of another script variant (like the following) for the se=
mantic
>> patch language that the software =E2=80=9CLinux next-20261204=E2=80=9D =
contains at least
>> 75 function calls (in 35 source files) where the return value was not i=
mmediately
>> stored in a variable according to a single selected identifier?
>>
>> @display5@
>> expression var;
>> statement is, es;
>> @@
>> (if (request_resource(...)) is else es
>> |if (request_resource(...) < 0) is else es
>> |var =3D request_resource(...)
>> |
>> *if (request_resource(...) =3D=3D 0) is
>> |
>> *request_resource(...)
>> )
>>
>>
>> Can any coccicheck script variations become more helpful for similar us=
e cases?
>=20
> I don=E2=80=99t see why you need both of the last two cases.

Please take another look at involved case distinctions.

Return values are checked at some source code places already.


> Why isn=E2=80=99t the last one enough?
Did you try out to reproduce corresponding difference displays?

Regards,
Markus
