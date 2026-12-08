Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761466;
	b=vxlX5D3bw5cm82gGPs1boCmIwNUeJ02EXLN3s+4AxbcDquvYyI5Wthld1QAkbTN3V7tC
	 vR1zpQrzmr3KmDlT5RUa6M8XXwTBh8JvmjGHSiLwLiIBhTFp+3otFfaeC9eTjklzDea2E
	 QjRl+CvwEu/QFX/N0Lt6rIMD6k6aGRUy4ipBqxj9YW9I6HbRnjIH3+qeb/oZloT68fLuL
	 98Vt8RGMW921hta2WWV5E+mGRhS1nAq4ioxJHVIIqtE30yrqsozRfD0e3bAaSH7XomWKn
	 SvrbUPYjPpTN6Pio/GgqG1dmsHqWG5u5uvsW7Ry/LQ+wRK69KUPDCcl9YX+aagAgUpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761466;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=B/liG7mwmcgOBfftjEpj5o0BOf6MT5JXyuM+yszyEFU=;
	b=2yZTweKRrSKFRGXVXQoWj8VWzdBLpFJTpIXN+kEBUVqltyRTDVUUzQMgbLgslBqUwZbh
	 Lk73A+CFM7Qa2Cv7zBwnN9o8XgFR6hM4yDeVTKZvZcUqXEkY6SVzOoGWjTrJAwHDZ7wdD
	 gCEOoel4isb4hjpCiqIG3LD1ZaH8kXz4NoEp1sRMBgaY3palhQGP6R/U5Yzrpgpy+znsq
	 3Ox/BzNlrl+QmcrZNZj/ETzOkdUYTm/Lghdz78TubNdqeYXAncR0wcIf6q584BWxfTVwF
	 U+E4OBSu4+Rbs1Ee7VCYVNCoGaiyDbGEvYRCyhKgDPlHWVmjBkiLtQ2f9jZJZKMZojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nqahwqwR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4306606A31D
	for <tools@linux.kernel.org>; Tue,  8 Dec 2026 20:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nqahwqwR
Received: by smtp.kernel.org (Postfix)
	id 8D9E81F00936; Tue,  8 Dec 2026 20:24:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4625C1F00A04;
	Tue,  8 Dec 2026 20:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796761466;
	bh=B/liG7mwmcgOBfftjEpj5o0BOf6MT5JXyuM+yszyEFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nqahwqwR6EAGdgiq/8km52G3iD7K1PpQ40gtWzXba89MC1jLUA2zMNy2rzUWZ6IiD
	 ssFgMARanck/DDmyoWW3gnyhPZo+bzHvAWo3yu7jqqsKPj4d9yUdFO+uyBQ3HzpQlh
	 m2xrPVJ4mOu2QSQZGL/cwPdpkAGaFvss4Su0ulLw=
Date: Tue, 8 Dec 2026 15:24:24 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Mark Brown <broonie@kernel.org>
Cc: tools@kernel.org
Subject: Re: b4 review confused by incremental serieses
Message-ID: <20261208-gentle-winged-gorilla-f2c64c@toolbx>
References: <a5b4701a-e4c3-443c-a559-83ccfa919cb7@sirena.org.uk>
 <4016a8f7-a8e4-461a-ac9c-127de0f391b0@sirena.org.uk>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4016a8f7-a8e4-461a-ac9c-127de0f391b0@sirena.org.uk>

On Tue, Dec 08, 2026 at 08:04:34PM +0000, Mark Brown wrote:
> > b4 review track appears to be confused by:
> > 
> >    https://lore.kernel.org/r/daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st.com
> > 
> > which is a patch following on from an earlier series which it mentions,
> > b4 appears to think it's already got a v2 tracked when in fact this is a
> > separate thing.
> 
> *sigh* it turns out the reason it's confused is that the submitter sent
> it in reply to the old series which makes b4 think it's the same series.

Let me see if we can better recognize this situation, because it's definitely
confusing. E.g. in this particular case v1 is arriving after v2, so is clearly
not an upgrade to the previous series...

-K
