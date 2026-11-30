Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043969;
	b=y9fJTOT1a+UsrYRM78W0TFKG6nhB8hTp326lokN6IquGN8rw2qzKaoBjw6UTfUZZwl7o
	 yF/cIxi1/a2kTU7omTyAdhH1duVzb5loc+4Krh0RPGZZWIgfZLJ7e9772+RFktgotOaru
	 GITcm4KWfCJ2TAVrIs6eznORB0tzGZzZft53oqKCnSbsE7sh1PSUZeTG1y4h659bqQKKv
	 T9vReUs7lsJBN46+3dzUEPk+z9bU1L7S6r4Zy/0ZfOUD7ll7dL3OEZ2Ta9mQWgmLOPoWN
	 2MI7lZJHiIW4PjPKso+k/Sr+AS/xbqhHxei/lQetHpyXrB/JoTryTJX6TJTE6iF4bMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043969;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:Date:From:
	 To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=u5l+ohan8sNqOleu1s26rt2oKJFSonzngE8LKNUppAk=;
	b=UySrBUMLot2NsPpFvTENWEJYR9wYwA2mWIfMTt6gJyjQokEZGTA7/MiFiiXTTghNkCx0
	 wvhVjSl9Gu6hz/+vx6r+Tt+vXZkJ+au6oIt1xdzInZ07mA77FgpfdjQ6lGB7Yl1gD5qq7
	 w6aDhgdYkuTjCBBCS955nRBWmnMG83pbvEUdRWZF80cN5TUf19EtYIN2PdJPd29lCg3Mq
	 MVfAlZR/Ha0RUs8qGJGN7V0W3J5K9tw77BYVS6yW/oKXkTTwn75cXiQ3NdQlT6tdOlP1H
	 0/w7p4HSpDQP3C0YGdYYFlPyFi2xjqgYyqGS+HcPWKn2CKp87QeFRE/XIwdlziW2Hdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IypIopU3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15061606A688
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 13:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IypIopU3
Received: by smtp.kernel.org (Postfix)
	id 99FAA1F00A21; Mon, 30 Nov 2026 13:06:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043968;
	b=AhygqlWpdHndhyaBJHI1DZSnT3DWpzZq2rEkaMvrjPxpVfFytVhKEqRN9S3yueYp5NRP
	 iPuyGyEHCZ/LHdCziE/vFYiA6lIn2T+O9uk6Il5vA9Zq1CZm1ZGhL/LMt9XzHXRX99fj4
	 kZodw3i15dNTZtbY0bsaxMzw1r6cK1nAXfmDF/B/s+3TZ2BCRh1YcxQkQLmQF6KI2Keru
	 Tq3gI3SmkfGnUaMgLdhiJHLva3wQOXWB6KL/DTD4upWoZ+haCvsMj49N742/V3cw8dcVK
	 EPTmV1bzPqxG3NWDhgdAAiencf5rMWt32j4UeccxadONla7oV8eWZ6/Hi/Nrdz6ViLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043968;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=u5l+ohan8sNqOleu1s26rt2oKJFSonzngE8LKNUppAk=;
	b=GhhGTHfny5K6djcsNMpCsE4U1O/JzPFY03XIN+QLnLkQlXaxYLZKk9k8iqOd2xaPU9QX
	 7p7Sxs9jx+NArFVpfSgeysBVt9JbwjK1k3ZbkDgWcurvvFuE0Q4hvSOcIKls22SoCjO64
	 ee+n48cEX879TU3QIv9c/vgOIF9zw31VxWVOFy4GldqsDvS0EmPAVQop4NAeBNkNI/D3Q
	 3TnB4r6BihRT5pfGJVXxepsKRfcYiYHjXGiGOiLcqG7S6hVn6vWmddswYmFflbs1s7u7z
	 bccf5T6VJuvVnfo4mB4bP3nSkHCuDpgZYUosUBGc5Maz2/FUo/Xldu9WXhYu5HLx1Ug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IypIopU3;
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B113A1F00919
	for <tools@kernel.org>; Mon, 30 Nov 2026 13:05:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IypIopU3
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B113A1F00919
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=u5l+ohan8sNqOleu1s26rt2oKJFSonzngE8LKNUppAk=;
  b=IypIopU3CArfOeVvQoiXptEnQeIi3+MsgMfkI7l9XvZ7Prgs+3LZPQI3
   mL3O3sG6q3nFuj6qDjP0oY6U1sycFiO7SAVvrK5Xhuv53vrcJInJLykz6
   R/1CK9dDAHqTvlgwgR3OUW3aSwh+ruJX6J0AXOgvF1+Yp76Q/ir2UQGg8
   4=;
X-CSE-ConnectionGUID: 9dYBOSiXSKOXnz4jONQeKw==
X-CSE-MsgGUID: WgDtFsGxR8mS7Nj08R5jmg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.27,242,1787004000"; 
   d="scan'208";a="164270555"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:05:46 +0100
Date: Mon, 30 Nov 2026 14:05:45 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Markus Elfring <Markus.Elfring@web.de>
cc: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [RFC] Detecting unchecked return values (with SmPL)?
In-Reply-To: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Message-ID: <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-2006008604-1796043946=:3554"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-2006008604-1796043946=:3554
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT



On Mon, 30 Nov 2026, Markus Elfring wrote:

> Hello,
>
> Macro and function calls for which a return value is not assigned to a variable
> can be found also by a script (like the following) for the semantic patch language.
>
> @display@
> identifier i;
> statement s;
> @@
> (
> *i(...);
> &s

&s seems totally unnecessary.

julia

> )
>
>
> Some developers and software reviewers care for a corresponding topic.
>
> CWE-252: Unchecked Return Value
> https://cwe.mitre.org/data/definitions/252.html
>
>
> Thus I suggest to refine case distinctions accordingly.
>
> 1. Identifiers can eventually be excluded if they would denote items
>    with the return type “void”.
>
> 2. Identifiers can eventually be restricted to names that would denote items
>    according to non-void return types.
>
>
> Which structures would you choose for such data processing purposes?
>
> Regards,
> Markus
>
>
--8323329-2006008604-1796043946=:3554--
