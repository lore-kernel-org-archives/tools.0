Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764627;
	b=3XuzwknmKWus7l3deFrQpEbkoxPYpVHc9xkmqakit2dguStX/tmLeX8hTUgZy1euXMpt
	 53jYnV20UJaJcMkop6l4XC1CTFF7bjRH6V404hhBSXgosO2iF23w6iwBQzDVXmpaeXAfG
	 7JEH6+Mo7NG4o1FfXYd467fe4yYYhe4UZ7/hSUcWNswdMtgikFXoEn9qzvmwQIMacvEOD
	 oR8asKtcu7iaBsRGxTX7DD5caSAqftvN75Knz2cAAC0T0PeXdfeImug6X6v5r/G56+RdQ
	 cn8ikhPDTuiFAZtooS5r9ZXb1JPG89yzyX9q9SzUaNvJrMbfe8UkTyWd6D0C+EqRwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764627;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CNKYXO3lSo2s1CYuAXZjltSpqIbF3Wg9UiVYpZ1BoJI=;
	b=MYVAQ9SlZyRL3C6ahFnD3xWYfeFy4xy9gCj0NWzZQ2/2uQ6floODUv6+Yvt9yyXa/8Ts
	 waR7Ka8GeTMs/Q05424AOSinNyqH3Gl5WCET02uq/tJ/8P3HiTf6EbIM+/Y9GFjb3m2gH
	 mtMfspszkW9nfYKWm3jcmMRylG+3UqsxOOy+C5AQcR7lXc81C3A78uv4jyMqmyfnNZemX
	 nY3ekUuxedNgw5GjqeaWVYfmaHHGhnTSfqMmUWioJpBKcfYqiUKQYP5vPLzrO0FHNWi/c
	 5XjOJN/a3YzYm40d9jUga4JG/13MK5J7V7D3n76m/sD9CdNJDgxucTtS2o+Fc8v9hsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Q/I9Yq0J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57486606A31D
	for <tools@linux.kernel.org>; Tue,  8 Dec 2026 21:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q/I9Yq0J
Received: by smtp.kernel.org (Postfix)
	id 01F261F00936; Tue,  8 Dec 2026 21:17:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6A01F0092B;
	Tue,  8 Dec 2026 21:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796764626;
	bh=CNKYXO3lSo2s1CYuAXZjltSpqIbF3Wg9UiVYpZ1BoJI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q/I9Yq0J+AcBqfWU5kocqQAYaLvc9iJzN0pJnAb4dqWWthNr31CBgcO70jxmSPDSi
	 NUim4EhBK7DMOamfkHYR32XlQ0AY6uAPAGa4Pk9/e5WNXF5UyT99ROXMA+mUcahK6D
	 Z8aEGUSVtxf1nyKKGQe+a1ziSGdUKgk8FHDiaUKQ=
Date: Tue, 8 Dec 2026 16:17:04 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Mark Brown <broonie@kernel.org>
Cc: tools@kernel.org
Subject: Re: b4 review confused by incremental serieses
Message-ID: <20261208-industrious-skylark-of-will-e721ed@toolbx>
References: <a5b4701a-e4c3-443c-a559-83ccfa919cb7@sirena.org.uk>
 <4016a8f7-a8e4-461a-ac9c-127de0f391b0@sirena.org.uk>
 <20261208-gentle-winged-gorilla-f2c64c@toolbx>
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
In-Reply-To: <20261208-gentle-winged-gorilla-f2c64c@toolbx>

On Tue, Dec 08, 2026 at 03:24:24PM -0500, Konstantin Ryabitsev wrote:
> > > which is a patch following on from an earlier series which it mentions,
> > > b4 appears to think it's already got a v2 tracked when in fact this is a
> > > separate thing.
> > 
> > *sigh* it turns out the reason it's confused is that the submitter sent
> > it in reply to the old series which makes b4 think it's the same series.
> 
> Let me see if we can better recognize this situation, because it's definitely
> confusing. E.g. in this particular case v1 is arriving after v2, so is clearly
> not an upgrade to the previous series...
 
The latest master now tries a little harder to figure out if series sent
in-thread are actually related series at all.

-K
