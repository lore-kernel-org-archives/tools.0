Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136266;
	b=qv5HeENVS8ojii8KviKgZ88b9hboJpmamyrn36k803DWcMUheSqzCPDhgPi+2/YW1MuS
	 8F6YIna5RV8+W94RgDv/gqWY36bJjlY8tyjDva6SVsYpcsVT80snY6EpoSM4QdaJ1IvjD
	 DkaESxfDIjCo7TZbz5FG0FideDKomBQlRMryl/AF/TnF9N/3qqt7pvcmB15udm+hzWN1A
	 6XSfO91BxMxXR/eFGC6Hd5yUCzNBU9jekilgbJ7O2YPrOGA7LQf/ujgyNwhR+JRys8zfZ
	 Vt5uomlskI+YK93rZ6za0y2pcxf4E3wzlzIhnjJk6rV6CLCZw2Xw96vqf1lj8vuFN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136266;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Cookie;
	bh=+o0wCpD5yTXsauZ1g4qa9FTwSZGLXaE+uVo9P3HUylA=;
	b=cIIID/tA26x4s4KnXiB5uBbXd80tGSDd/DWVFiKpZZmD6JhAvb59D5Ynfbr8m/8Y7jYS
	 BGEko9mi4MEEVUP4l9kCPK0IGYclcVcmx/W4FOxdnPI84oHF9K+7n0C3lPcaonHjzzLRE
	 wnTUWGkwIvJv2lt1qNciBnAlu+sXPWw7xFz36CimWJjB95saglJjXM+kfm+Yqf5YuztJt
	 b2P6/fu52iDsZk0prsRx9a9hEfTY0d+6HDak0xtk6wS1gj2DeiaBUGeYBMkoPlGge4Ql5
	 Ss3Ya0R6TQ1bEjJt59p2HbqjvxvnnqycRTQPjVYe/ISWuGSxU97RFrTmTl2Bs4kHguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+07kNXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E92606A31A
	for <tools@linux.kernel.org>; Tue,  1 Dec 2026 14:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+07kNXT
Received: by smtp.kernel.org (Postfix)
	id 9B74D1F00897; Tue,  1 Dec 2026 14:44:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A041F00893;
	Tue,  1 Dec 2026 14:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136266;
	bh=+o0wCpD5yTXsauZ1g4qa9FTwSZGLXaE+uVo9P3HUylA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N+07kNXT/dXZraQhhU5tPCijAANHXJkoIKpiiNGotEin3/b1z0B1EZxaXOeISXsUa
	 9jZJ11P9zqJan0SmiQfPp8xEpa0wdDOsUjVEVhwQRbieQ2oxsyJ8eql55qs/cMASYa
	 kh3z7ikYHs6DUyWDOzImNq3fRbuvLy790Vig30JPJETUjNTJoj/wiMPTRVyMc6UHop
	 UDcHoiLpPeEcPLB5gWFa5M0zHydmzLvfwYIpCs8LSHSqQiPU4kiMbu8IF8b33vNIxy
	 geSFWyw4ePQ/wYWSGB8D8zkwuRwg6BDHssMR5DshDTZry7zjIP0XlKec7X+d2ByZis
	 QN0fUU3mqOdqw==
Date: Tue, 1 Dec 2026 14:44:23 +0000
From: Mark Brown <broonie@kernel.org>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: tools@kernel.org
Subject: Re: b4 review crashes
Message-ID: <8b375a8f-b996-4174-8be5-f3394a596be3@sirena.org.uk>
References: <4aa17bbe-5bbd-4f48-affb-2645e4c01cf5@sirena.org.uk>
 <20261130-intrepid-uppish-cormorant-fb3ea1@toolbx>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NcsB/ER2IcSbyhue"
Content-Disposition: inline
In-Reply-To: <20261130-intrepid-uppish-cormorant-fb3ea1@toolbx>
X-Cookie: Teutonic:


--NcsB/ER2IcSbyhue
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 04:29:26PM -0500, Konstantin Ryabitsev wrote:
> On Mon, Nov 30, 2026 at 07:34:51PM +0000, Mark Brown wrote:
> > Hi Konstantin,
> >=20
> > Attempting to open a series while b4 review cron is running in the
> > background I can repeatably get a backtrace on current git:
>=20
> There is an attempted fix for this in the latest master.

It seems to have at the very least helped a lot - I'm not seeing the
issue with current code.  Thanks!

--NcsB/ER2IcSbyhue
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsO3UYACgkQJNaLcl1U
h9ChEwf7B0WFjXIpdGP7heBHPS4DpJRYLVKBrV5Zr/i6klT/eaFXUs2uRN7++lm6
JUnvxmTQ1Gl5CmrM0XOyHrb/+C4aZXEuZiUDbh/+pL/CfdQ5laGgNONS5uIZHiQ3
wGYgI5Toy0JhQEjEb08g1eFi7hyj+1U5oA2DcytRfLcoRmW09Ynz195t8gY2Soel
WLLeBYI+OrhW0d0+U8F0ZoHz6dU9fqtjw9A1WYzpZV9jN0GCQUVQg6pSQHgGuI5U
RM2d7V5H92GqrCx42Tr0rPDXeMWf/8Tsza3/E3BgxjwP+UHzg6D2ZyGb3OK1rc+a
k6JgheYXCbKCWQpF8qFnJZ0VUey5Sg==
=Y7/7
-----END PGP SIGNATURE-----

--NcsB/ER2IcSbyhue--
