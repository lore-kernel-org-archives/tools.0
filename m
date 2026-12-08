Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760277;
	b=dhHtvkL2lHJSf1XreJv8o7unuvZza8BNkeBHkDWptIvrKpb/RKpMsOWYI0XA7nE2YD9J
	 ybvCoZxC40In7KCOhtywSV7lKBkDLXRTNEO3j5JASUX6NE2UQrfvF3/ghaRXTGJEvNQ80
	 oAXukwGOYUI6IG83B6Mq/Kjep869fjeVcwGAqBfiHrCvJ/JtoUFNsqfIpAyzx1CtuQfHS
	 dfvQ29gf8Pdit4odSuyJMVE5sFqqlbUe1OHxxF4OFM1xANCzIRxpIwhDOoCQKJeM/qJkR
	 H//cVInofNsG0EDLAgzm5+cR4jgxTIEaR92toJ/4DlKJUJ7+E8v7QNKE+AGzwjexutQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760277;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Cookie;
	bh=G+19v6ERMsCgXwWB/gq+3LiVsjUMhm5PzYpZFmXNKnI=;
	b=icQ9UNcflnPCwsSwEBvkXIVa1HuGuMErCI8cEVaXYbyjlOri47PFy6JJ0tifb7qbgmc/
	 VWZBnb1MCtvNULdxyOb8IUb4GuiE3eWbSjMgvHw5JU/Hpjzg0N2FBVgVRfe55XHUWAH3W
	 9bb5zC8WpoizIzeArkzUU8cXihCFq5cUJmJkQG3WySHkcfKBBQaNdxlR7RF5WFWpTepT0
	 sqhbJq9JNvjipExXvMPyoMf0aayGs5Ppipj6HT/zWZw8sXp0Zom1qp3UU9+IUk3VhuEni
	 QX7Y4BFKXTBYpqVzlkw38IJo96vkaYfCHV6bbFFGBEVtbwyyLNkVEMKLdzEdf1gvxBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb8rkXSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF60606A335
	for <tools@linux.kernel.org>; Tue,  8 Dec 2026 20:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb8rkXSx
Received: by smtp.kernel.org (Postfix)
	id 9781C1F0092B; Tue,  8 Dec 2026 20:04:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70D11F00936;
	Tue,  8 Dec 2026 20:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760277;
	bh=G+19v6ERMsCgXwWB/gq+3LiVsjUMhm5PzYpZFmXNKnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wb8rkXSxjj4T6HwjcipKhpMFGzFR03h4uHK8z6MgnJ85VPCxG25bRDPv2ZC12hooU
	 rUQZIQR4WPltD1UUpX0yUwCPZGsGXS9soveYyv6ss86yprW6pDUV19ui31Du+vhuKe
	 POfUBE3OwA0y/8ZlCJqEapst1mx9K931u8he/sfeDNKpLReaenVdgPLJNyKCA+vLS0
	 ncGz7AXANrr+PzgktCXJXXy/dsPzq4i8iQMSP04Pct5IHjw/3X2Br1Jsuyru7Ivj+S
	 s5IfP71fLut01vSOrTs7ebu8HYHyt3pJkD940CwPKbhM4XL/0Vy1dWMscJDzzSOZSN
	 G9xiXiXxdpZaA==
Date: Tue, 8 Dec 2026 20:04:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: tools@kernel.org
Subject: Re: b4 review confused by incremental serieses
Message-ID: <4016a8f7-a8e4-461a-ac9c-127de0f391b0@sirena.org.uk>
References: <a5b4701a-e4c3-443c-a559-83ccfa919cb7@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="h5U0a7k1cl5Assmf"
Content-Disposition: inline
In-Reply-To: <a5b4701a-e4c3-443c-a559-83ccfa919cb7@sirena.org.uk>
X-Cookie: Vax Vobiscum


--h5U0a7k1cl5Assmf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 05:48:27PM +0000, Mark Brown wrote:
> Hi Konstantin,
>=20
> b4 review track appears to be confused by:
>=20
>    https://lore.kernel.org/r/daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st=
=2Ecom
>=20
> which is a patch following on from an earlier series which it mentions,
> b4 appears to think it's already got a v2 tracked when in fact this is a
> separate thing.

*sigh* it turns out the reason it's confused is that the submitter sent
it in reply to the old series which makes b4 think it's the same series.

--h5U0a7k1cl5Assmf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYYtEACgkQJNaLcl1U
h9Cuewf8CaRMXfQ7JLzyXFegJbeGW185HSPoL6mjTxeL+BpXFd+a9MpF5cx4Qjc+
xOHrYORJsICzGkRYLa4wRfLnX8wq9ImasvdnnbzzuwLNqlHfrKOYckeiG231ad/g
bDbYZCx6MLc2RwYZ4SDSToSgK5FqNgbbfNN0iUNeAaZZki8VMHL/4cK0nFNOxQMG
s9vNvD/vefCe8oWmlB1XKvykjIXMfyR4GF2qPl3I+V0lsiea++4kpDdHYawHglk0
Hp4VHkOMjQ+Nk7rF4ujwiTzjHsh6xQD/nXdUb9T/lWdRtzm8vHdFci+GvyWO9NZI
7FUGAjhxLTWhhe+YV9Ost/a3hV5IRA==
=zf8k
-----END PGP SIGNATURE-----

--h5U0a7k1cl5Assmf--
