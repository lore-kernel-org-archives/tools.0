Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229311;
	b=yhEa8CsscCI6ZIZDiAEktF1V1pKU3dIvIGpYSIJ23A6nYTrZger0Y+iz/jY9ZiPHwre6
	 YxMsA6z7SGnmrbb60xfCABi5cQ7w7rrzkPcNlSweZDa1M84hIwU0JmQ3mPoQBPs/5F1CP
	 fYjRZ+SOcCgYFvsrbKWrJASbgIxsjhCjzP/HLH1We1FF0Ajg1/eM9M4HKSv90cEyEMTy5
	 QweXfvsy3nhiSJBz3Mn+xr2ufTIiD8AoWwgYsUgxGilAJbacgB1n8Lzz7Fuk6ghnSy2XE
	 JxtZW9Shfjhcbvckmmmr1ip8slAp9mrLR6zoP9GweqoErVfdvP65W0+CuI/IHpHV3uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229311;
	h=Received:Delivered-To:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=EjASpKYxLefi8hJFeVKeJxACq3XpFLoVXExez5A0RzY=;
	b=WUN53zbyHRXbexkrXpAds3nz3giILNQueRhH6UP2oHxWU7piLSM62Rzo0tSsjJ9N2ZCK
	 wox66d8jay1lqLOsxLTNmKPx9BvMgG7xjUdQqZ6Po1t5pNH4qgVkk8+ki219kIdnrOAIp
	 7S55leNtbM5/ckMS7cVOnBSr6oEPtJMLQFhdmzbN9PnJ/zjHVGeof1u+jTXPr47Cx1GA/
	 b0J09tfyMF9SNReWMosvJT98IO4ekj3zW80En94LP7entiH5hOSveCOiJrHEIW16ohcBu
	 dvgkm7GG2VrfQCwxsM64EFpSRTOeSd4aXxokTRbuY2rTdscDl8HuG5g01pM64NUwlkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGeff51C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA7A606A327
	for <tools@linux.kernel.org>; Wed,  2 Dec 2026 16:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGeff51C
Received: by smtp.kernel.org (Postfix)
	id 51B681F008A0; Wed,  2 Dec 2026 16:35:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAC01F00893;
	Wed,  2 Dec 2026 16:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796229311;
	bh=EjASpKYxLefi8hJFeVKeJxACq3XpFLoVXExez5A0RzY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PGeff51Cdr0QumQqaLQSnsBjdc3mvTsBA0+L4CC9W2BLIKjud+D6wUpZxMoVigEYl
	 /jFsmnydcg175zKexFVhOgc5O12zZQ3Psmtyo2mAzkXkQjfF6VW7uiyIXMfzGHj9V4
	 58Ea3ghy509+6n8SRNYoxhe2zt2G9i6OtzrpqMKY=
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
Subject: Re: [PATCH b4] review: append patches that reach lore after the
 branch was created
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: "Kernel.org Tools" <tools@kernel.org>, 
 Konstantin Ryabitsev <konstantin@linuxfoundation.org>
In-Reply-To: <1796202190.8631fc262581453bbf619ec5b2062170.1a235fe5529000637a@vates.tech>
References: <1796202190.8631fc262581453bbf619ec5b2062170.1a235fe5529000637a@vates.tech>
Date: Wed, 02 Dec 2026 16:35:03 +0000
Message-Id: <179622930348.734714.4899446722893580415.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1096;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=pm5Qw05YBNpHYJb6a3lDx+EkRamE618xhM/Ffi+vbPw=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLIFPHbxWt+YdOuc8+V/rCts9dXKJn9uWfI2Zec6Y88rf
 Ut+8f6521HKwiDGxSArpshSti92U1DhQw+59B5TmDmsTCBDGLg4BWAi5ycy/DPqzRa7dvJvQA/3
 PtFi+83yXG5n7zvEbdbJ/SCxypg/IILhv9P5OW/NZeTVGBVj1jFtTA/N3lMufU7AcPFG270xD7Y
 8YgAA
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> A series tracked while its patches are still reaching lore (sent a few
> minutes apart, or not archived yet) gets a review branch with only the
> patches already there. An update then refreshes the follow-ups of
> those patches, but never adds the missing ones, so the branch stays
> partial until the series is forgotten and tracked again.

Very good idea, but I did not like the automated nature of it. There are
some decisions that we deliberately leave to the maintainer to decide,
such as the presence of "badchars" (unicode spaces, direction reversals,
etc), which are known attack vectors on code review.

So, instead of auto-applying the late-arriving patches, we now show in
the UI that missing patches are now available and can be applied,
leaving that still as a manual step for the maintainer to do.

A (somewhat modified) series is in master now, though I've only lightly
tested it. Please give it a look over and let me know if this still
leaves some gaps in what you wanted accomplished.

Thanks!

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
