Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842906;
	b=uvqPsybHTFAJ1KcZByfcKUsY3N9vf6UUILxjWrL1nuNd3TONhwFF2DEW8BFL8UBlz3Js
	 /j7YxHcbNYZ/387uXQmBwEtMqhqi2YFfLNmrOsV0I8D88EHZdHgIgnj8BuvCljPo1xHtN
	 CMXnRMB9KIaMkFD8HZCuGbnc1NJAFDEAr7v81eyLIce4mzjp6aNVjSMXYA3u8hgrd95Fu
	 KpCT3W49W5cphEWcaE031Rosmy5Lrl6ughA4xQcJWwc0hTWQ67PVyIxRH+scaGCu2YECN
	 pKqe7CDkQCXn7Dgr2LWDMGbZEyekrpY22s+vlMOw+dTnp7VlOSuw1buBvnrfhkHbXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842906;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MfjGWbCvC9N0oLRsxW5ePLT6MPboCZ2qbMcR2xomglk=;
	b=wgyYD32XuZPbAdpZHsx+8ONHwiIpTLkJNlA9kzUEYH42Mionznc/2+vbwfXW/+K3TIJh
	 zSqFRWpYoEapwQTnf3LxhYM5mjCejewkhutXrhWpocunjcffIP06LQYEgd4WVrZ/A0gdp
	 ofdnBZXSDVFLjmlWvtDVLz3t/hiuqgrrfLiLEZfb5HO8YJW5KFLDNQNP++iarS4D3VNh8
	 87NB2jqaVdxeCT8s9Toe/ywnTdYADnv5acoy3BrxB3pnop69PBuLElrhUwFg3iNgb4Mzy
	 aaR/YZfU06iUOpRv3NlZT2/ottGYcnbH2/eof+lQwX6atFtSRp37W44QEl2V2ON5ixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NV6/DcvJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F192606A32D
	for <tools@linux.kernel.org>; Wed,  9 Dec 2026 19:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NV6/DcvJ
Received: by smtp.kernel.org (Postfix)
	id AF1C61F00936; Wed,  9 Dec 2026 19:01:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689381F0092B;
	Wed,  9 Dec 2026 19:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842905;
	bh=MfjGWbCvC9N0oLRsxW5ePLT6MPboCZ2qbMcR2xomglk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NV6/DcvJEku2jHVarAwhW/oUU2T8vPO+GDRA3L0Zk086RjwIjMj9JYaQLZkZkYvjc
	 B0lbx3PbWabxRpz0EQi7IKxKXl1NpItLSR6PyHXKjM7DpD1UAf95Me4y3fFLStXT0K
	 P7xqQk4WYls10Z2Oabcew/VAGsutfZf/D7xvUP72uW4G1T/S+q1UzOEkLblo33F22U
	 Ju6Vy0KsfsvN4mbGLnsnNQ3hjboG3RyhUmNU3UjaSB2KYhBCw5p+LeaziTMy+GveQC
	 CMBNR/SgFd+2VnvIH/o18OWgGjSlhKX3WwEchCaMo6MzE5gvhJVrz9pu/9wLpDXn24
	 FR8uFkzN3VCXg==
Date: Wed, 9 Dec 2026 14:01:44 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: tools@kernel.org
Subject: Re: [PATCH] prep: put reviewers in Cc
Message-ID: <20261209-tidy-strategic-ammonite-7fd77d@toolbx>
References: <20261209145557.32899-1-siratul.islam@linux.dev>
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
In-Reply-To: <20261209145557.32899-1-siratul.islam@linux.dev>

On Wed, Dec 09, 2026 at 08:55:43PM +0600, Siratul Islam wrote:
> Per https://docs.kernel.org/process/maintainers.html docs,
> reviewers should be CCed on patches, but b4 puts them in To:.
> So move them to the Cc list instead

Hi:

Thank you for the patch.

What is the best thing to put in To: and Cc: on patches is debatable and the
claim in the maintainers.html it's not necessarily correct. The current
decision to put reviewers in To: and lists in Cc: has been carefully weighed
and used now for many years.

Besides, To: and Cc: headers are pretty much cosmetic, so with all this in
mind, I'm going to leave it as-is.

Best regards,
-K
