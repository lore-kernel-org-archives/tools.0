Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059198;
	b=Ni9V2IFX41XX9w/JcgvlJ+VkbgBmX6JLJvlbb8ihhr9WM9ZozH/BF+1/0Ok8MCeDNC/W
	 0ZwU3Z6dgBSicapJHjr2EVem0VmMNWipStmd/TzajSR57Mpax4VZkO0LIFLis2Dz4QNwB
	 804F7cnsVmsfBNaARDrPCf2V+BF8CJ+PLnlvYxIzXgbOq/Nd+4yGZKQ7iBE+lH5vakXSj
	 SQCDekv4wwNSJ1zCpSK6RMVgxO7ePPl+CntC2zdh8cmJOOMHolT10jOUImW+JIetooO+O
	 mzC26Hnpsr/j3MhG4uFzaagrWbzQS1tmzoG6BdZFerqtv7KfNxNpjTIfUcGHoswmcwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059198;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Received:
	 Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=BHf7XSkYvgRP/Q/7AB5wrk/UlES6Uhm6cUKXlo+ts38=;
	b=fFN7y3S1U8QEfLnfMZzPE9Du1CkQxk3PGxg4gbGnskN7UPWSXifVz9Wzn8RT6niz6OQD
	 A0CJ8uhDvR1W2JqNn9sfZBbhqlzVFDRDmRUxamXsSirqUJuBj2FoWLkp0dqclZU+xwaCS
	 4VrMlRqbZIKr5J6k+LDqfftLnOue79nFLlpeEld27Q1jBf0fBdOjEYyaCiQIUuHnTxBKp
	 NiaOUl20PatdrGIH0npOQ+d5QggwaTqzsej4leD40TOBbVTwTKZc1qnUh5dYu/0oCPLpx
	 cuL8aSBwAzlClf/LaeL1RP0BCyLp9tGPk1sAbv5GzHs3LsqLGpSVU3KNZHEHKgk94GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SqgdbjVK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC477606A33D
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 17:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SqgdbjVK
Received: by smtp.kernel.org (Postfix)
	id 407D51F00896; Mon, 30 Nov 2026 17:19:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796059197;
	b=PcPg01B4HF3bQutOBd4Kf+to4Vz43TzXbODOIm0dwtwXoGv3haKl4DJUbNleLhzFFbib
	 eX3yIUCh4KLfFK/wPa2/iFgaIVGNCLRap95jAOQ2x68TziS9H7oz9MOEh2YZaBwMFLrpC
	 Jb4TQaEny/AelP3PsQIsUjPiyHl3fnVX9FAUW51veMS/PXXMM5Ih9Ara0ZG/9TKF6HUe1
	 PnTdJUnbmiUBoFdQNLhZk2v6OG5DXeBUz5TUOlx6N15y2DkVqVzAdF0hkYBl+sYa/PxeY
	 HTDqcXf0Wt68jjUG1Z3mssd05VdSOclbHvmAmXyCQCR7Nuz5FdlOVDl0g9sMn2c8EVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796059197;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=BHf7XSkYvgRP/Q/7AB5wrk/UlES6Uhm6cUKXlo+ts38=;
	b=iBUR5sZ8ctcpwE/Cmy1vvy1vsMWWX5rQuAxREAl3Og6gCIm1ZhsPDLcru2473PmDFPRA
	 VNofl5nfLwait39ojnf8JlNXCEod0u9vWDv6VPzIRWqcMJEg6yh2g8a3JJR2b+GXRp+hq
	 e7ZymS+aUvQb0V3n85pn1GGzWhjlpOkarv+W/Ey/xMlzo/pPzQ2A+oDy6iefseGIkDo48
	 B6ZqJfm00ULClPCSIeKt0otYcqSdOH5QYaX3eBs/rKXQxfoLaqKMrJ6mGHAz0EBMXdctE
	 9MTgg/Do02vPXwK6plOAY8XlhntLAopJZiSEu5Y221afuzwmbEMadIyeTI/eJhRQezg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SqgdbjVK;
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAFC31F00929
	for <tools@kernel.org>; Mon, 30 Nov 2026 17:19:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SqgdbjVK
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org CAFC31F00929
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 51CE6C2AC6A
	for <tools@kernel.org>; Mon, 30 Nov 2026 17:19:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1D0DF6007C;
	Mon, 30 Nov 2026 17:19:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7CA0B11EA0562;
	Mon, 30 Nov 2026 18:19:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796059178; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=BHf7XSkYvgRP/Q/7AB5wrk/UlES6Uhm6cUKXlo+ts38=;
	b=SqgdbjVKxyYd1AxaINXzZag4ge7yv3OfPZj0Tcc/VIgURL+1wGBiURd36U8NgMcK2zzO/R
	JBI5XUdEg5hZEBJWDqdc+IIKgBnqqg33LHmVW6WfTR/rbT0D9DWf2EWdlLJxI8mejf8ZQL
	hFkZXwQGVYIOJEfkjSEFrE01DIbh2NoaBzSbdWO0AlbJTNqEUm8IlQexDRYRH8akGU9oMa
	3GvkbeJlp4NDfxfqQYcJqHegTosLzZXOeawldVADLmK6PmbHaDNUWcY2xECHKXkHf7tPQw
	fH29lFtD8bigrDnydGxuNUHF+UwsssXeZ8tARuzi7K3fV9MbUyB3KsaH7h+oNg==
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 18:19:36 +0100
Message-Id: <DN8PUAYHJDG8.20XTSW00A2PIN@bootlin.com>
To: <tools@kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: b4 review tui bug: per-patch trailers to patch 1 are promoted to
 per-series trailers for coverless series
Cc: "Konstantin Ryabitsev" <konstantin@linuxfoundation.org>, "Tamir
 Duberstein" <tamird@kernel.org>, "Kory Maincent"
 <kory.maincent@bootlin.com>
X-Mailer: aerc 0.22.0
X-Last-TLS-Session-Version: TLSv1.3

Hello,

I've been quite happily using b4 review tui for a while, thanks!

I think there is a bug for a coverless series, seen in [0]: for a coverless
series, a Reviewed-by to patch 1 is shown in 'b4 review tui' as applicable
to all the patches in the series. It should instead be applied only to the
specific patch.

A patch by Tamir [1] looked like fixing this bug, at least from what I can
understand from the commit message. But that patch is in v0.16.0, and I'm
using 0.16.0 already:

  $ b4 --version
  0.16.0
  $

So either I misread the patch or the fix is incorrect, or whatever.

[0] https://lore.kernel.org/all/80f86f05-c12c-445d-a7ad-e75888562081@bootli=
n.com/
[1] https://git.kernel.org/pub/scm/utils/b4/b4.git/commit/?id=3D0fe1408d31e=
05241d8fc5ba34d6e92becfd448f2

Kind regards,
Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
