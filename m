Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752108;
	b=HPujwpWZNyrK/RDa183b+U6F4xc5dxYN7lAIMuF7tK+6UXyl2pUkFJzZUjWWfHavjRE6
	 Nf856BqIO9bPzqDqz7gEDtgUlbf6sEYy4zHE2hbQXBcGNWb76C7qnfmQrRV6kcK0JsxKY
	 H5hxPws5KcLCFsAsNjOH4as6p9FTJQOe+uD97zQXY+a6q64p4sSJ531saom9dgypxuiDf
	 Z7wgwVvbyqZdRE7oc+bM6FHengcr73H2qF7XhCW4cYsfmJ9dDqA6oLJ3aax3MDzdYSBnl
	 ZJhHa9M+K2ynkWnOMtapXFh/5sM1SEa69N4ACu9VfaBLdMYujl5MENvHlQQ3z7+I+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752108;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Cookie;
	bh=8gAf+77sa7+virO0q1bXEfhGHUuUv4oD5yInBU2cR5I=;
	b=TPVxah30MPA/kVhaMlB59gOMz5QCNQkoTpX1L6sEa+8df9fhsURyEZkYUAj0UR2WnIbw
	 vG7dH/BR8QKaP57hX/cKh7Thp5M+rvWEjSZL5zo0fo6hcnGNBkkaW8a1E2/HcxBorZK8Y
	 V5ExbTzfe34zsRi5mE11mYGes771dab1bgjvMxJOaqz44g/ncb2pwyJyy2sP3GW04w58i
	 UbMOg420uHPx1SwAqykxQPg1xB7wgQDu7IyvLEbDTvQ7fNlBNuJW1UH/AR+Mreqg6mG0J
	 4U/yZCgKR3HG6I66KO0ZKgN4eSN/cbPbDzVMfBIvZqDLPuV7bC3uNX15BxlbCCOUD4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P69DYjXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CC1606A31D
	for <tools@linux.kernel.org>; Tue,  8 Dec 2026 17:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P69DYjXu
Received: by smtp.kernel.org (Postfix)
	id C78D81F00A04; Tue,  8 Dec 2026 17:48:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D941F0092B;
	Tue,  8 Dec 2026 17:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752107;
	bh=8gAf+77sa7+virO0q1bXEfhGHUuUv4oD5yInBU2cR5I=;
	h=Date:From:To:Cc:Subject;
	b=P69DYjXua/+4/zt4JKYn7M/XKRFA4u98FANzjQzjwjizI7aOip6hS1XAWqI/mu7xi
	 CsaDmdXWIIDt5cKIj9bMgCPLmXcf6pJSx4zyIXkv06slO2Ks8cVYBEMrA1bLjYDXoO
	 NtSKLq7OGRFz3o7pZHNsZsxgTxYxfqRYSafVHtPT743XzIj1OdfQ277CA5/O/83O5u
	 Dm1w+Xm943fHFksY58fXq3mjuCQ5HG6EEl1xTqgL0pQ75ZfejilKaj5CwrM+y4Y0nr
	 PryeECco0anJCpX4+K9U5A4mhbxnfl+FCRiqQcbpRlQRQI9rDZ3jFDnjryLw5QeW7X
	 vlgYblod1+wug==
Date: Tue, 8 Dec 2026 17:48:24 +0000
From: Mark Brown <broonie@kernel.org>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: tools@kernel.org
Subject: b4 review confused by incremental serieses
Message-ID: <a5b4701a-e4c3-443c-a559-83ccfa919cb7@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="emHEtMTr6tstrbKS"
Content-Disposition: inline
X-Cookie: Vax Vobiscum


--emHEtMTr6tstrbKS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Konstantin,

b4 review track appears to be confused by:

   https://lore.kernel.org/r/daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st.com

which is a patch following on from an earlier series which it mentions,
b4 appears to think it's already got a v2 tracked when in fact this is a
separate thing.

Thanks,
Mark

--emHEtMTr6tstrbKS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYQucACgkQJNaLcl1U
h9CIVAf/c/T7UgfbDrsIIposEn7TPb3ryp8syoLNOZ4MCkIQcgeick2Z0aFgu8KQ
gCdJar43oTJcl9+wsauXXKjY7CrONSHQhSobVdHZgKcJFiLk9siZQVHCwrrQDZzV
DqjCR1uDgexR58Q89CYZGVweNclHJOp2ATE71RjErv9tVKVkYhVL6MBAk8I0AcZZ
4VupHiiJR9wcz6H49UaGh8vPSgPhmue3wON3+trZpPn25Elfcqg4LPDgTUuG9HRd
TJ0bNfFdfrenUQnvdrsQQkHO6CCcKuEAnF4sp3Lk7w7rKKqHuKNbybvXwx+MeLXM
4l1mN9LekSyvGczDn2cutqxo+mx3sQ==
=YeUW
-----END PGP SIGNATURE-----

--emHEtMTr6tstrbKS--
