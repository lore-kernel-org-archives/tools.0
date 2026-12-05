Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513198;
	b=yHgBhpzxwbMAM/3OvwAxKNx0RBWRSg23Q+p3ccbnqzilELM0wpmeWveE3/JM06E3YCNR
	 m3mBbGyMk1BL7A4bzm69QEHA4eBq84+xaduc0vUp5OVFly/SBaYadk6NAiGQszVtSv23N
	 aWBwVCQuWBefNqMxnV1Jk12lmCvIe5FFlzIbOuKYvi4p+VNtHknrak3tvp1OBP2Cf7p8f
	 EBiYyUA/vjCEybJpILz6xnn6VX1LL5YJRGMMh2KaC9PLkrMZqQBn6llc8pSbcc2RN4mzN
	 KWxu0Ir7OkBkKimxR1KNqLYnZVPHXwAKxBjYijuEwb6k1n6hQJjPehDjJu35Tm9S8iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513198;
	h=Received:Delivered-To:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=10qvrXNITzDOkLuuuWHA62dt7T1FTpygXQklL4vCUjg=;
	b=LeqQCgb/MZc5Kx20df1iqHPQBybCbw8GoS80O9YLJYVtubqJNVU5bucsFnTY2FzoIG/n
	 MqLJvKWl3xfZfq4vSQbRIH+nWCh0AdlKtapd42saBRYMReAX5dpjFpAZlRIiO+rY1+S1w
	 bkmPpJv2WMK56WSKHvN8CK4OHTDPUdgGEDv5duqzpZcxdowb7Z3KDukwJByZLSek5w03b
	 X+akcqUAyOCl+rYBu90N0N44kIFF6kX5nj1gZoUCaYOv4CTWTUeqnlnAyRdYBWEpBLjuv
	 sNd0X/O9SkIxOUqRd09W9ssWkAVjZFM2nlUwRdFV1oVUEkt/1Fo4DMxmVgEGOkXo9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ilgf5caL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822C9606A31F
	for <tools@linux.kernel.org>; Sat,  5 Dec 2026 23:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ilgf5caL
Received: by smtp.kernel.org (Postfix)
	id 2194B1F0092B; Sat,  5 Dec 2026 23:26:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB341F00A07;
	Sat,  5 Dec 2026 23:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796513198;
	bh=10qvrXNITzDOkLuuuWHA62dt7T1FTpygXQklL4vCUjg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ilgf5caLZpUcOy2BHxPma6yWaTX/eX0w1wmMjnbsT9AlhQ6IkFg0V/5h2ygJJZRgs
	 nVCFLF58z8oDsrP1WX8gsC+WwSGudQ0lzGtLZK5QO7EFXmi9HFPPGdPQdGpov2eSCB
	 FgJKJvvuHq8Lxb/ySB/me4Llv87aySVh0ckepWRg=
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH kgl 0/4] Add conditional initial-arrival delivery rules
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: "Kernel.org Tools" <tools@kernel.org>, 
 Konstantin Ryabitsev <konstantin@linuxfoundation.org>
In-Reply-To: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
References: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
Date: Sat, 05 Dec 2026 23:26:31 +0000
Message-Id: <179651319199.3562545.14672251581170820571.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=721;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=ND1xWqBJI05R732P/5+7K9YCddpKAeopCC2kHImgjTk=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLJF5q58XtBWYH9yXp/vxt6DHDebROa+eXlIxbPwtsRiM
 +7p1yZ97ihlYRDjYpAVU2Qp2xe7KajwoYdceo8pzBxWJpAhDFycAjARnTJGhnkfGI64v1mpu7hO
 1aY7aUXinKuzldSXH7RJeSYux3xtLyvDbzaXr3P0A5++fslsnPmFo+uGhMpqrbDOljsyN7Ncds+
 /ywQA
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> This series adds conditional initial-arrival delivery rules, intra-pull
> message deduplication for Gmail and JMAP, and Gmail OAuth scope upgrade
> handling.
> 
> Cross-posted patches and delayed list copies currently re-apply every
> configured label on import, resurrecting already archived or read
> messages in Gmail and JMAP. To preserve user triage state while
> keeping literal delivery labels working without extra lookups, targets
> now accept initial labels applied only when a Message-ID does not
> already exist account-wide.

Thanks, I had also come across this in my experience as well. I've
merged your series with a few tweaks.

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
