Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221803;
	b=voZ/GHy+UBzi4T1eW2vSubKmblyObvA1u95tjP0loiPZb9+S7KiHCn6p9geckLLEnxHW
	 knwlCmFIqRIdhgQEwQ8P7ksBKdaC9FfCPdWB7Ekg9ct9wJgTIVtnD00xZC/PUa6M0Ew+I
	 W1LT1aCGwcD/SdPU/pt18DVOYA5rB4+pYxKui5/qpDvoicQUum/Y7UFD9+0NFPJj0oZNf
	 YTNmAq9kifoNk3f/X9l7qHPhKQNG7vaYbu222BxKBVyyV151CcjovWSWRC7BfQ5TUnUPu
	 0+3p0Upb7D26HWY0VRERCpymKEvkerm40TtWnk3ZKCALj0BUBr+jf01eSuVwYHeStvA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221803;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gi0tfGTfQ3xM4sh+10qo6Fk/VfU5UpaiZ9XywX92IiA=;
	b=TqOxbbbfLCmFoMQDdwhGfmEC7y1dfWwjgkoBbYhFOTaH6RUdKVIohCBwG6uOwLqYAOhi
	 Xk3JsA8Bcc03oNYGEwnOjNqhg/P+MyaXtoL9QRq1QHG9L1Jq9o642Qv88v26oyI5CuqBH
	 zFCETjGOqNhMlTdGfDZbQ+e1KTXwWwRoAeyiN2l6rgXpJ6LwuROMkA+GFGnmb/2NLZZk+
	 77qavtDlf8vdsitP+Cg2kHKrWe4NFadilLZLUjm64aRxgtJByHsz4yfRcftX9V3jrqnOR
	 g8+OrrmgXPKW/7v7Zw0LrCYBjkjUJ60R7gmXS2+B4J/hM+SbUt8uvwLEDbfgDGBFyFA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgs6y5pH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01618606A325
	for <tools@linux.kernel.org>; Wed,  2 Dec 2026 14:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgs6y5pH
Received: by smtp.kernel.org (Postfix)
	id E674E1F00896; Wed,  2 Dec 2026 14:30:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796221802;
	b=DjCCAmihKCo/mWNADtAVss9nhy1uoKKDcmpv6KQ1GS/AfRMNmCsQIgRiBZ8/oLBKa/wN
	 zDOsDRBFMtSfiDeNAonAF5XM9jDyTNFxXQ+vNVFXxcXVvTunSuYAz6yYp5RDySkGsn2Al
	 sT0itTU9a5Lw78X55ScN9DrM/jlD8/2pBT6xZ32seEyeQdWXYKyYKUhHcveV6qQyfH8ML
	 gM4/MVGyx0A6PXyyANsM4iAuHP7+xUxn3/P2bUOVTGty7E/mg3bF3y6yZc0xg/udiuJh0
	 pXy+QrLfV6+/3KM1VUStI60HkJatjD7A7vNOevCol3scTmmlI0nRdKfeljOu1141ArA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796221802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=gi0tfGTfQ3xM4sh+10qo6Fk/VfU5UpaiZ9XywX92IiA=;
	b=etwDZ/Gy6vC7UvImcCOWMCoKW3hdRh2oDceCyr+I8LAEGjhcWMeSkTKvrOCgJl7wQoBI
	 Gzq2da0G97FJOhwT+eR6sA5NBqRlTSjfPNPVyoDhpIqBC9Uas+MqkYYo4WNIg244RAZM+
	 z198GYRberLr+uROSQam+OVGFvcLHB/DK68sc0TgHXuCFgLIErV4jP1lIMfcGbkv+uN+h
	 L6tM38lwK/iyTMZjfO25RWeG6DiSD4/vaohw2yyATwcHseUn3Srfyjs2UeoEbxbCMrHb/
	 KOWLmyIRVcvvclwbKndga8bhnu1o9NTUa/rEwS7IzBHmfVHDLJKoISH3njPgh7YRS5Q==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgs6y5pH;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E5641F0089C
	for <tools@kernel.org>; Wed,  2 Dec 2026 14:29:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgs6y5pH
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8E5641F0089C
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1111403e87.2
        for <tools@kernel.org>; Wed, 02 Dec 2026 06:29:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221797; cv=none;
        d=google.com; s=arc-20260327;
        b=bq7IrSWMpgo3tn5qw47ykggkUH7WlIVCmsuZlUVItgCMrIe+w0uVpzi5EOC//KJVgA
         QcIbQCkDfTLNC8a4aLhzNpdGWr1QGmj4VXIM+MhSLQ7ppQUZf130O+9zLqDBTqyZxJdu
         vV7MiXoLiL++v23vUxjqMl5HVgXIaWxP1pXIAK8l5mVX9g2Iw+FrRCAMI3UzjlGH4keI
         y2s9AgmQOfIXkJCexPEcAXVdiFyzvIQVA5EdXBOosdm8bMl0435rbVMICQnF4puXfh2u
         rfN/cR+ulDfNJfTHB2I1oiJopGV0zhaMVUq/mJj+9u9J9B2fzvg8IuaT8VY3jK1hUwz6
         3gFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gi0tfGTfQ3xM4sh+10qo6Fk/VfU5UpaiZ9XywX92IiA=;
        fh=KBvG7QZU3AzuBdxsMZ0F1N2ybtstpi4no1JgXBMIYog=;
        b=QzHZl/1merrLfUVckrIMG8CsVl3+AKFHpS6Zj7JknbJ85CwTT8jkq9BLw4S0GRv8am
         BCAjn06wa9DoYE5Xd/0NxtuBXcYebV6CQ+ibfV8BXIbL9LqxfvlAQO5onhdqA009RGyM
         csyC/g/ldqIW79v+sukjgTva8LfJIVzaOw9I966fiewfnzwTJTt2VAqyExb2ebcxX/Oh
         esXE5EJW96+gV2pNC17ob/RQXzBSjlrE6O1s7FgrJZ+lOeOkkdcKqpuR+TA041IbH1aj
         7HneFzjXjP7jD72+NVxy7GOATWoqj+tbijYG7J6p/iJ+iAZagzrPBbwEt1aFnk/6YXB7
         Camw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221797; x=1796826597; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gi0tfGTfQ3xM4sh+10qo6Fk/VfU5UpaiZ9XywX92IiA=;
        b=hgs6y5pHEQ+3M2iRYh5MRAokhExsdKedvqaY7B4cvMdjT86+i+QgIV8+mtWxf1+czg
         GeOzCqnmf3EA7vgnH6O70JsTCAGb71tLG6P1ZuwRifKFumfFC4Cej/Qr8UOEYY2tr1qs
         R/7E2l3dDXBapf1diBLYu8rvXDuhlMU21e7QfgoXDLmMdy9d3qYVxcQLY81/c0JDNbDd
         zgjznEoXih4pk42AT2S6A3JdR8AQhP/UgdPXJwUsdaF0TM6dczxD9rGE8QPM1C/OpD0W
         QpPKVHO3dRtcbK1Tl5sFBI+plrfN/5G3ElITEch4A75n1lex1v82Jtlz8Ot/0KOVBaz9
         nZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221797; x=1796826597;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gi0tfGTfQ3xM4sh+10qo6Fk/VfU5UpaiZ9XywX92IiA=;
        b=ShZVpPGlAXmmBwGKJsO3eOPn618LKSdfNt+5SKT82Cy6668xD/Ew6nnDI6XokzPKsT
         VB4gGgScEK88jJD70sNZfrNhZDXMnD0HxMB4FNxEeM9C/a2rKyT9WwIgMv1hw5om7XLj
         Q9Oy6xRT/tWrfMEmqtTpddofWTk1/q2zLnpe/fixGnrm37eSSy1YdAHPoqISSqo1hhMO
         rdR5LqvRxJ6GL2Hq/2rQdmgVHI1YwJXgS7EYFejgr31lvBPUt9Ab1E5/E5QBXNoMtkKR
         ktWCKU0SgRMVHqK6GsodNJPn7zkPi/NoFRQnmTX+vHat+8ZhK+zc2q+ELjYhKvrObgcG
         Yu5g==
X-Gm-Message-State: APuU4Z9858Vdm/PUFDXEG4QBo1fp1yR6ZASPm+7nJr/1Su//mOLFRVYx
	nD1HnmRoyJEE6G+GlnL42nh1dHmf4lN+292SgsNMnxR3abVGbTCojOhCkDbaK0X62Jo8e/GdMhL
	9lyI1m/mL+sP/iPR5Qq62zarRolyIAJ0UUklS
X-Gm-Gg: AZFdTZdiaC7ktsSa026SHobA1dldp1ZlIZZvBrgz8JSj11c3IQsUgiaJZ6EIfVOV8Mp
	NVzVESs5wNkCejxTceU4t/f+7ympCYIwpXmE+XrEToie0THA1khGan8h+t0yA/xdUhuQpLjQnBj
	e7bJVqrQG2leRRLRmsLZ7ly4/riQtP4KKOC6uDdVJrjpgz9TAsZ4YhSKKPTMbM+lqQkgKLccB46
	0xWIN9ZQ6XLMhLSpt/j7Z9QKVVXAgXpr1csFDtDJQZg4Lzz3IZ3uJ6ngyPA1W88joBcD+t6Ipuj
	vilqq5Staf13Qf2ZMEMkH30ZEy5MKaIUw3PnYYLC5QG+SnbXHD5fHH8a60wcDQ5SyQkqr6M/YHj
	H4WI8BS1/I60y/0GYBwMAPUoBz3dv4LaWEyFl1/cbCKjW+oDJ2e7KN9sz1RCi2fGfBdIi8VBweS
	v1079HHDJG0XsRLG5/kSYpOtkp+8c+bdBVPdQlvhqhGTksoQT6K4l6Dk61ZSHTStKEU9udaA9pQ
	RXV4jLDTr5BZY9EvP/ZsOrmz+TPBU3FrG5I6csLIN409iJMZztIbGlG8+AekGSOKE91XVI2BA==
X-Received: by 2002:a05:6512:b9a:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c1bc7deba9mr16331516e87.6.1796221796482; Wed, 02 Dec 2026
 06:29:56 -0800 (PST)
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 15:29:44 +0100
X-Gm-Features: Aa3M54rhnZ1xSu3Wygvjhbh503e1cY8C9sXKhSiaLEj7PzlrKQY16QWw5Pd_wG0
Message-ID: <CANiq72=x1ePiA_rHQ7zmcXf2qtQ4aARWD6DufMzh39j0LDnd0Q@mail.gmail.com>
Subject: b4: `b4 --offline-mode shazam` still goes online
To: Konstantin Ryabitsev <mricon@kernel.org>
Cc: tools@kernel.org, users@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Konstantin,

`b4 --offline-mode shazam -m x.mbox` tries to query lore when the
series has a `prerequisite-patch-id`. Is that lookup intended in
offline mode?

Thanks!

Cheers,
Miguel
