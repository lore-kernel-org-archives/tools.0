Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796327161;
	b=eZwnX/NKC7RIUA1PpHKSpYR0ONkF0B6t5ur1bCfuzdTwCY5rFWlJNQxvihgptsPRbury
	 dgYovKzffxWf0kZmtUasIu41qKDNAL7w8A59RyfpfUoQCjc26jKRu7uN95nNKrio5ngbX
	 0j/LuDMRWtSsCmD51hJoDxevrcdoyRGpkIKWBROJ9ozxcMHqlfRr3x47B/xrbGLxhKKOs
	 pl9W9egJtSVZ9IUvnsLCr67Fk5QvR6dTsTpGfUnf32y3ZTgiDodHawFBO3pj24CJjAu2I
	 wCTHZzTvQZLb1wFpL4UpEz49ULh4fGhx3KkCY6SupFjFoyhskR54TSHtouf9AhYWZpw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327161;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q0RC5Tz320nwlKB+iBmeydub1S4R0cjY1/8rWWU375U=;
	b=C6VcnrQzndIgwLydxEN6iF0/JHYpjAOtALY610AF8rjM7PsFUkG6EljHkUTsBbtlIHau
	 UJZ6P4UjZnJagV4i8v9cq8AlkYyz8y63850z5U0hxC/J7gRwTcWIGggA+2KTb84cDktgv
	 p2WD3PDznCz7vfnDh0+4UjTdYTGnOGw7ZNwI1iSqMkUOQD+ocWoETbEs46wUtjAqP1iWe
	 PBsYQ/gsqrGgfk5XehM5UvyAHvsFCHDoHM9IFzTPKBKsa1M72qf75s5egMCqJErKGL/8q
	 bW0cDnyD7zW1F5s4x6E8/uaoWueI09JjUS+BrkgJjs45Gs8AZ8OeYe1rLywb2Mx2TVw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=QBeQmWgE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3D4606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 19:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=QBeQmWgE
Received: by smtp.kernel.org (Postfix)
	id 2378B1F000CE; Thu,  3 Dec 2026 19:46:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796327161;
	b=XKwlaDgKvpeaG48IAWNL6BMBWuPmKjaqzc/VPwrWadjFNjubPh/qjz15E++dvPFEYXyp
	 GJ2iK//tlfSFKVrqihtZ2cAlmcaYIAmH/ZCl4ybydLP9irzMYZ4bHX1RkzPxbLJjPyeNh
	 g+5IMluWmHuGbh0T3jXBSdG0amyoUYM8J5izvW3VxsHTYX0mPqac9Ji7oyVYWpPg7dnt/
	 E2SVmNC9ieSbMnFgZFQkGeu2yQO8Nr1d0Msvf+Ds8pYLi7eQg6lzmQEHAWWcs7s7tYBTE
	 XTouc6QR6ysS5ACXIeqzEr9UqECejVEyIHkCA8G9+gQUBZgjit5pRzeACulQm/SiyEA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796327161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q0RC5Tz320nwlKB+iBmeydub1S4R0cjY1/8rWWU375U=;
	b=vsiKJuu9fRdK1EH6gXE4qvrua+TTG6c/ne+SWyY0tDTattIKtQJDcBCCr3VNAKyLn/g2
	 xnNmB8marsgfj4rhu2w1r5sx6eEVAorPmOcm1qd3ypxuYnk+6emjmRf9WX5sLVJpP/x9J
	 LUoVDqhTouOGf3Za6nFmsSeN6W6scj7ykudUL0knw+sQoaKc+M6XE/JURPI0tLZT7RB6T
	 zpGwA8uNhtD4ro5Hrd/VK2pdC1xH873gG93ixGkpYa+NoIkByNgPvetypMrgLFZ2Yykvn
	 HVhSfS/UVLV3Pack7SuvnIvY82TW5Q+Jg0MXbJ9QKQ20W1MGC+93mhN8mA4/V+I1gEw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=QBeQmWgE;
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 596681F0092B
	for <tools@kernel.org>; Thu,  3 Dec 2026 19:45:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=QBeQmWgE
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 596681F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-51f2e9e6987so984487b6e.1
        for <tools@kernel.org>; Thu, 03 Dec 2026 11:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796327158; cv=none;
        d=google.com; s=arc-20260327;
        b=LDmoTuEtqEoN0GScnAIABHbkC8dGD2eb61lDY1J/1JU241kYX5FnHz2Wp1Q9bf1oxg
         ieyaNecz6GpozAzNmnxlrzjXX0KeMb0nUpFEFiN4e+ZhqmZLY8Z7XDZOfcwl0JHEuUWQ
         kvlp98RXAXDuE/3iDM2HhaUoolbbW6BjtqBAs9Wm0M/a0p5SX/uGJ3qRz8N5mdPYahN4
         koGbh5ulgnAseJ/ZE5w9/a67op1m+O7zy5D8tl5kPJvMtDDa2qqIKrkDmkJpNQTGVWjX
         Mu4Ucymiwl4SFJoKW/mCkrqqxWZLv0wXgD2v1EqYIQjJ1a8dnO+gUG+0LoeBYIrkuWVm
         sgDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q0RC5Tz320nwlKB+iBmeydub1S4R0cjY1/8rWWU375U=;
        fh=OzCM0ir4pZXX4Pf6if8j1SJpwBWyB5SWUrPj8+Mivas=;
        b=lym9a2uVPy236KqLPChyEjGlRfslyDdnuSUgcpvz1iSm97Q5Zo59X6geeSaWBQz6ql
         N/1sJi+Au5nycaIbmr+ASRU3YYDpNRXB1E8aVHdPNiARm68uJR28Ib+WwJlu9+zJgEl1
         GoRXdRl5nqQwEjcIfGYTc489+ii5g8bdLJMDNDF6ieVLMWHllAFL7IYkpi9pjAM4IxMU
         VY5mFQlaGRPMWaHhgmLDnxQPUGevprxRgjtJaDNCT4d//lFRRlE747Nz5RDf1lUqhatV
         MrB2wNzc/yXA3xd80BoooGIGFsmkdB7IptZPcwWqtLthuFdunUfO1QsCUYxp371HJFjU
         a8sw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796327158; x=1796931958; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q0RC5Tz320nwlKB+iBmeydub1S4R0cjY1/8rWWU375U=;
        b=QBeQmWgEVp36Dj601eBjYbZD0H9H3HPPLsUu7vvRl0g8NadlHrqUcUXV8Ncg+KsudT
         PuWDFBpBWLjC69xos1TIFESqvsEFwHW6csC9l8/Oece6q3j12f+nin+6LaBnWeh1qf2N
         JQDyHEVpF2yOzdZGmoGHQORqQNGxt9Xncq/o8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327158; x=1796931958;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0RC5Tz320nwlKB+iBmeydub1S4R0cjY1/8rWWU375U=;
        b=DWM7vgoFXvtKRjCaEN6uFhbJzAMII8g93+7Xitwl0TQdfKmWupgfUFoZsnQwDZVsXM
         e891s6d0rFN1be1yJQ+h7avcE6mTq7PRv/v2sJcRrV1RhJJpQ6WF/VejYtUG4ku2LgMP
         DqbLZz5YJgF/k5DJLpyC7thh0YWkMzyImNh93LACBvtSkRdU1nVRFTvU+oRmoIKdmbRl
         xqbdBZyqcXT6q7+K3Z/FcMpEOBlfdWBGg8GL2ZGgwTIwjTbSAP0xs00PKveqtcegIyn8
         E2OiJ9+Gp9mkRDBQGsf3Mzhj95XWKZxfmk7K4yUhuHLeglQAtgB5ce4xlW7sI2V/sMRF
         mt4Q==
X-Gm-Message-State: APuU4Z83bOpZxg/WnnfHTtG1BDEo3gu1IlVgjYSjvOQxipVagzBkSaKD
	GYZF3DP78tq4fEIYZ6cYGsuG/j3COCRHS24C2sj2o20OlhqQl2e+LuBQaO8Sw9QAjArWxJsny1w
	cWDby+5fiFTb7XFWAOcScPu+YGz3vxF5aecnT6ubZNc2mSrPgOS59SPOCVA==
X-Gm-Gg: AZFdTZd4FRIZ/JsQ9t4IKmD1eD7eC1VUPmDEhKW4TFTcRTfK0PDMr6KJbCO+QGvnvEE
	EprUwdrSSyZfe4DNKGx5vpyUGpA64IT0sTIfn0W78fZIni1OTWPVZvtfaAj++JAkAs3Zr1b1n9F
	Xg9lwjHqd/3AgKhbENd4zgqNSmCZpPjAZ0a//kcB19OFiYYamiOm3QKSVKdNbSQeOc1NljjFMPW
	cqzVOZBkzF/Oo5A7XWQ6k5ZNqG503IHoge0Fv9OCWS36s11mjpwaPaPqwILiC2BvR9Xw9q9cRh7
	0gxu48O1ZfuDB6pKUffFs4Gls/ykrKCCKBstMbraOxbByocExE8MiDs5kfuNw1q2Ekm4MgCb1sM
	1SfIyCLk/OYF5Z2CD8QrEJic5I0DPdcsGojFCnLJih6Ayle2kDTbZdKwbxe7VkJUii/loJg38Zh
	Qp5RBoZM23SA/MAfe6Q7d/4vSEC6RGS1pvurkL5hNYz9pEPgqm
X-Received: by 2002:a05:6808:3089:b0:55b:f88d:6e84 with SMTP id
 5614622812f47-57f07d69ff9mr2674668b6e.37.1796327158231; Thu, 03 Dec 2026
 11:45:58 -0800 (PST)
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <aa4a44c9-7fee-4dd3-aafe-dca46c7038d0@sirena.org.uk> <20261203-b222375-7cd737e90c61@bugzilla.kernel.org>
In-Reply-To: <20261203-b222375-7cd737e90c61@bugzilla.kernel.org>
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Date: Thu, 3 Dec 2026 14:45:47 -0500
X-Gm-Features: Aa3M54ozL3LKB3hehPNavY0dTCvITkwJXm03z_CLPQlqiIZjQpq26fPyJmY3yjg
Message-ID: <CAMwyc-Q7yLbGBGTMb+SjfgmqoBrJ7qScPihvwA=qcjTTs8M=yA@mail.gmail.com>
Subject: Re: b4 dig not finding commits due to alternate sender emails
To: tools@kernel.org
Cc: broonie@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

My... uh... advanced bot model has escaped confinement.
Buy my stonks.

(Actually, a dormant cron job got reactivated accidentally -- sorry
for the noise.)

-K

On Thu, 3 Dec 2026 at 11:46, Bugspray Bot <bugbot@kernel.org> wrote:
>
> Hello:
>
> This conversation is now tracked by Kernel.org Bugzilla:
> https://bugzilla.kernel.org/show_bug.cgi?id=3D222375
>
> There is no need to do anything else, just keep talking.
> --
> Deet-doot-dot, I am a bot.
> Kernel.org Bugzilla (bugspray 0.1-dev)
>


--=20
Konstantin Ryabitsev
Director, IT Core Projects
The Linux Foundation
Montr=C3=A9al, Qu=C3=A9bec
