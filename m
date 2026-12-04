Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371702;
	b=txYaqLuL6selzz+ZBo8E6bPM4ksM+0pL8Nh8KpBJXDND+J4tzsyDd6mreq/7Nmoe1MNu
	 thUVKilGmq74RTJbCn7U62+hGYQsCUw7v2H3t3kYSqHoCVonsPWX17Z7Ct3FZ/v50c9lw
	 n/CielJVSQ78TF5BuB5xjXwt71EZoF14b81FZiQAJgJlibgh4aH7ZWAcydsZ2taZ7fxVz
	 Q+OyKDyKFESIKbA1k0wL4C5eCIotdfUqdQM2h15c+wXBAqDvYlXNfo5PZSJHVKWnmAqKy
	 c16ocVXIEVI9NQ9KezZMgsbky3zFaDTIAD17QGocmL6Kq3AMLOSP7jgkd+HEPeGTZdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371702;
	h=Received:Delivered-To:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=vKyOZhNIhQoWDlqrfIN7KgakC3b68EJZ696VU3pVv+Y=;
	b=CZvCbTV68rLhn8plJAM9bCWhN/cAOxpqveF64DQTycEa/wmSjQhP8OdHh/DRk3eiOPIP
	 R5TqhWS/xKwfgBFurs/MphiDOtiqLjkU03kT6KeHwxp/IFzg/G4yk4vxhAbqTq4WxMOJo
	 EfNarT/7VJkS3zij/mVQqe7QDSHadstv/VOwb0QXfCDPNBi1B1OKiEWUBRntFAGQx7bRe
	 NGWb5b8hkOHBudH9jjUq8vuiVFJfWq+EcciKy548Sq03ZgqlXtnGSvSq6VOC1IM3Q0lqr
	 l/AiSjYA1L4eEC69n+3wc6x25jKFh4Ch8lj0rb7S/uyhzx6oX0uB3jT76c20qJfvORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QwRE377B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A66606A322
	for <tools@linux.kernel.org>; Fri,  4 Dec 2026 08:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QwRE377B
Received: by smtp.kernel.org (Postfix)
	id 9517A1F0092C; Fri,  4 Dec 2026 08:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39FBF1F000CE;
	Fri,  4 Dec 2026 08:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796371702;
	bh=vKyOZhNIhQoWDlqrfIN7KgakC3b68EJZ696VU3pVv+Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QwRE377BcB/mqej4/vUWKDUhebCqEV9l/lF78/QB3w2dwRyKbFznRBGVVSs8nxQj4
	 qWk6m4uyVfxWqkNAjJu353d1PXGL3s3GE5tAG/Sm/sAwO3lmHhFRdoCbl9t/ixTeSK
	 WzHTd4Sqq5APJqhJ9Wp4tfk9xrt5nS0/Y6T4JVSI=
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
Subject: Re: [PATCH b4] ez: escape the branch name in branch config lookups
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Robert Beckett <bob.beckett@collabora.com>
Cc: "Kernel.org Tools" <tools@kernel.org>, 
 Konstantin Ryabitsev <konstantin@linuxfoundation.org>
In-Reply-To: <20261203-fix-branch-regex-v1-1-d4d91be169b2@collabora.com>
References: <20261203-fix-branch-regex-v1-1-d4d91be169b2@collabora.com>
Date: Fri, 04 Dec 2026 08:08:13 +0000
Message-Id: <179637169386.2591847.446190710586621211.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=581;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=61yfxy4v+lvlvMFMx1jM+EGjF5sWIvzHlO+YGmAtn/U=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLKFSt5H1Z+Tv5H3X26Z4T3+JukTvCEe/OHip73zzwrUb
 dq2lGlJRykLgxgXg6yYIkvZvthNQYUPPeTSe0xh5rAygQxh4OIUgIn4vWZkaGk4vVKjgT/Q4PL0
 yG+xYkXr+iL/rD+/oI6PP0pkgkUwCyPDBSuDCJuF192/s537ePFrYMdX14Q5Ui9KvX2nL/Ka0vm
 fAwA=
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> The branch-description cover strategy reads a branch's config with
> "git config --get-regexp", building the pattern from the unescaped
> branch name. Names with regex metacharacters, such as '+', then fail
> to match their own config. "b4 prep -e" does not see the existing
> description and overwrites it with the default cover template, and
> the branch is not recognised as prep-managed afterwards.
> 
> Escape the name, as ty.py already does for its branch lookups.

Applied with minor tweaks. Thanks!

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
