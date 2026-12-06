Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796561568;
	b=AqzrTwAXGV6WfPMwe1t+01xeA+RsO98jRRc42r2uwp+M/UQnxZQMqlTWuu+xMpXh+ej+
	 8YbYSc/Pyjpik4CwnvosfX5vDOcto8o622uRkEhl5AUyjImuNBXfsVRIda653nMDXuU8o
	 fK4LYDfo9/WxWUEY34+kTNcKsagwS2gCIuNrundnxb+hMAnVHXAdetI/s6Nk8i5KZJSuT
	 HyqnM68p6Mihcy8PmnoOVt8ppWa2cy1aHexLIA61VUFZjlfCWYOCyMNm9W7SlZCVBpfzg
	 AM8ohbkeOvObRpdrtFRPKCiTgeSQoh31WWWUY1K3VsFcwkr7HscRe8wRc2JscCXZXlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561568;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM2-Signature:
	 Message-Instance:DKIM-Signature:X-UI-Sender-Class:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=mt/LpTyDes2nRT/WH9mPaWVAuX0FvGnt1pwEscLrZE0=;
	b=aGG9Xnl7pOUX3xeQQVE5KRfUJPgSfSVehxPFclYhq2O3dbH6A8IL8txT82sNhpfEtZFs
	 1z/W7crY/pIHt9c18I57eyg2FFVf0D2E8z40WjEYzmsLGjOPrJFS4/wjAMx7HNs7uW1v6
	 +Zc7uR7Tidxh/ZTeUi6IORa2ziRIfvNCFuC2UOdqkHd6Pds4sQ6DUTZruK14dRqjFASJT
	 xpYl49ru9yhkVjZC4482jN61TeIdT7tNQXpU+urqNy36TrnirO/slHTjKoT1wYl2pJLjW
	 5mXCBs6tzjf+uw+T9rKQkZKAQvYze9IH5TJCGl8JPVEvrH4ZIZdv0EDGwSBC9TyR3sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=vtQ2urL7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D854606A321
	for <tools@linux.kernel.org>; Sun,  6 Dec 2026 12:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=vtQ2urL7
Received: by smtp.kernel.org (Postfix)
	id ABF1A1F0092B; Sun,  6 Dec 2026 12:52:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796561567;
	b=XIp87SgThGVB+F/QDToEHaGajVXggSnPu3l0AR6AiQvO+dyTiLaddTdEvVFg6P44MGoS
	 1HOC+eacILnCNpyXDF/44kMvaAJdC+i1VQWXl0v1YBakyBC7tTaGi8P+GkLSZsjo6vL5U
	 tyYbg/SljsG7XLCJD0k4opaQE3K1WucgnZdM5JfKHBXVz7QgH7L0VQvLXCaSYDK//R7z2
	 PrgFmlk6y6xwqTDdava2fj0FfF3dU84qAuADAmM/7PDloSUBNRqNBUa4a5KhFq8gRwBnJ
	 dzQ/Du2AsVOgsUq0aJmAT4vTnlsKFO5t/LzZT6vtKzawF+/LMzsn4vr1juYJSk9m2Aw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561567;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=mt/LpTyDes2nRT/WH9mPaWVAuX0FvGnt1pwEscLrZE0=;
	b=fO59wTcYoMqU75zHoRxwXwJh9SogbqxJiOcNtbhO+hPezT/Tqu0Z9WIx90OBoY9kT9Ng
	 pS+z0XslFRXJ3N9PoVmifi4ZytOXvzE/VLzCU3xPIKJgboxbaX5Jc9d4OPQzpvHU60XUh
	 MPYQr4EMHxDN1aOFkaT6vgRDZzj7rMuYbWGGQjJKgP1XAvZX+iHRXLKV4j5vKdQwuhrt7
	 8ROddxyyh4vRZPUN5UnarEj4rdDij7hg0u88sNOv6yuTPTNl6RUormav3On6ewKMskGeq
	 tx0WCav1UJbm+q6bG4C/Y3UK/9M1yqkElOwfaOn+vxHw9bkHl5pkDaAWpolHmlevcSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=vtQ2urL7;
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EE7F1F0093B
	for <tools@kernel.org>; Sun,  6 Dec 2026 12:52:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=vtQ2urL7
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4EE7F1F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=web.de
DKIM2-Signature:  i=1; m=1; t=1796561564;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PHRvb2xzQGtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:N1AWR48pCiyXyGvDhNomH5qPsSR2
   Uok+zxBXgV9VjAnAThfArDca7LFtubTStf1yy5k3Nf/eBdo5bRARwU9ch8F6hjgqvAY4O6mk1zN
   d4u5BuAgPK4732LjwVSOS07FrQF/j+H1MzrnyNWwT8Xut+Xse1q8s89KvBgsiYLskq6r24oXbYn
   rFXmSdFe7DWX2bDb3m5tLHnpqDaJ6Dz4eTIuSxOt1StJMgHxSMC5tWWpTW0wVobeXcs0vaQ+gbL
   YFdcyrvuwKECgj4Z25FGtwGPGVLMii9t/RGFw0zTfkUy6QDxc3rIhznbCcOrkxKfxvXW1Yj3lw8
   4pyDuAAfr2Zzdw==;
Message-Instance:  m=1;
 h=sha256:
   Cu9y3fuiRGh2DKdf2iOJ8s2x6V0ZU3Gq0FIzISpiZCE=:
   mt/LpTyDes2nRT/WH9mPaWVAuX0FvGnt1pwEscLrZE0=,
  sha512:
   Q71B1dPtLc+BFfvDF8BBFOSEiysJgHxgMvOr13F3SSvqDiu1o0316zxclRqz3gWYsBPv9wCdLqXdrKTX6gp/eA==:
   zAkpcEJ4de5nZlJOPYrUzd/UqMjrNN1kLgpXMxNhZ6ynJAzCmH3F9NxRZdzXNFzBqbpXDOo24fPLJlpGgWeacA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796561564; x=1797166364; i=markus.elfring@web.de;
	bh=mt/LpTyDes2nRT/WH9mPaWVAuX0FvGnt1pwEscLrZE0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=vtQ2urL7T95Go7qJutx6uDr/RTYzmk1qQ2+bM85JyAKFF9zGFYQrutvtphCdi92b
	 oUteQ05gSLBwJ+3ZkqWVBKBfBXBkkFGlSnolFJYZ001eFSV4+MOH7VcLgqS/ON9Od
	 6ekhed3oTyjBvUunFtsJrzLo+zjQ/W8GT5WY+eI4PjBHOej+SgLwiWnlOzNjA4bcB
	 TF2mOpMM7gDeXoKlOfjade+OW7A7c7E4KGt07dXwRQqKgO/aNaWnb0LXHmicvzXn8
	 TjkQ9XxBG2EFOcp0hxE1PSjYxkDT1cbMqw6matGF8mTmbIxZ+NDesEXQw3WSHpRuv
	 5Tl5IXRgqrfl/AbRug==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MG996-1xfhVg01wi-003crA; Sun, 06
 Dec 2026 13:52:44 +0100
Message-ID: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
Date: Sun, 6 Dec 2026 13:52:33 +0100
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
Subject: Re: [RFC] Detecting unchecked return values (with SmPL)?
From: Markus Elfring <Markus.Elfring@web.de>
To: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Language: en-GB, de-DE
In-Reply-To: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:++twgOA1BmHnfHt/QfHHB39Gf1RlUwJBKHmSwQMUvnLKVUgs0s5
 y4n7hPP4KEAJbNkeH8utCVqvKwnxwjIU4na1ogHfowxadeSxaZ8u22NvWACCZRXgzj9hxsW
 f56KbkViuVnxQ9eGV8tE4tNwspaHOS54G1eeClUCkl1OBJ23NG31Y9LDhoRvmcoqgYmkIYa
 nxWEJhSVVYiVN4dlA6eUg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:3YJUU6bJs5U=;ldayo6g8wgHtnJRlM9KMVH13nZb
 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

> CWE-252: Unchecked Return Value

How will development interests evolve further if it could be determined al=
so
with the help of another script variant (like the following) for the seman=
tic
patch language that the software =E2=80=9CLinux next-20261204=E2=80=9D con=
tains at least
75 function calls (in 35 source files) where the return value was not imme=
diately
stored in a variable according to a single selected identifier?

@display5@
expression var;
statement is, es;
@@
(if (request_resource(...)) is else es
|if (request_resource(...) < 0) is else es
|var =3D request_resource(...)
|
*if (request_resource(...) =3D=3D 0) is
|
*request_resource(...)
)


Can any coccicheck script variations become more helpful for similar use c=
ases?

Regards,
Markus
