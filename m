Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454611;
	b=DnNd05Fua5klqV/V1si/w4rzWEi77N+BeMxQWpcw0CKpw181NfRq9IQ51w69Jyp32U2T
	 zrAUvGtNmese9EWD6maLQDLWw9OEtpSOQWc9pRxLE0pKAuR/z3HJt3u8s5GWwDE4a1GV2
	 KMyRDH+/0weKXhNYEtUEbf1xh2fDpbUP/+L8M+ay7+r/7wZJmvC+VVN1ubUd+x/y6aa9E
	 JvbVXsqZlhBE2nv0mZ5mqmFtCF5mO+ZZMCumnMa+RJVqej+xSh3hARkDcXjrWTeqsj1bh
	 2wU2w1IWgYXdyzAcplxxHO1Vpl2783jCx1H+dtjDHyfBrAaDTD4m5aImW4s+ZILHzcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454611;
	h=Received:Delivered-To:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hoLCcdjR8VuNvfSGyyOSOx2Vf9MPk32TTBDdrVufemI=;
	b=XZTW62DYiPRpA8M5zedFL9++W70a1w6NF54V1fIy5UgRJ2wtQHd0eJj+7Jbc34qDKF/I
	 qlvPP/0vg67475eaix3MZJpk+hCRIbtJJXjKchmjOPWpQm6RQVNuvsUly0MMSf49tprtQ
	 wSmLQ1KYspq2d4ELGmzx4SvuZ4N43krVr73XmAvgcPk3k4b3YsPAPrp4NF9kL0qevlq5r
	 eLPWHAHd1OFHQ+o5EsuGmg2/S49FJSIGK9Pe+kLDJSl4P5wUu0u4ftS+fpBli/7VpPq4h
	 BhpQYlqElietKR6Al3gA9flDl+kt+2ZttzjXctMQdAIreEWVujRZF5c+PH9vcYpJOvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OF2rJfBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCC3606A689
	for <tools@linux.kernel.org>; Wed, 16 Dec 2026 20:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OF2rJfBR
Received: by smtp.kernel.org (Postfix)
	id E75201F01568; Wed, 16 Dec 2026 20:56:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915321F00936;
	Wed, 16 Dec 2026 20:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797454610;
	bh=hoLCcdjR8VuNvfSGyyOSOx2Vf9MPk32TTBDdrVufemI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OF2rJfBRLy2UvGhtB1oGmdwrYIamqqWzjBChCdjCmQ/yzXQF4xrp3z2K51T3svR/H
	 gu5+dTxieHZOhM1iDOxoqph/Rm1lzSC487SgQKEADdxF1MH83U2CZ28R6r8LuveuzO
	 Rl+7E8UIMBqwfSGgLsYhS+og/LPweR7+MYTqX8fQ=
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
Subject: Re: [PATCH b4] Include revision in exported patch filenames
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: "Kernel.org Tools" <tools@kernel.org>, 
 Konstantin Ryabitsev <konstantin@linuxfoundation.org>
In-Reply-To: <20261210-master-v1-1-ca0e61e90f71@gmail.com>
References: <20261210-master-v1-1-ca0e61e90f71@gmail.com>
Date: Wed, 16 Dec 2026 20:56:48 +0000
Message-Id: <179745460841.1384495.4117563496270778338.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=357;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=XTjm6N2rxkH74ADrY4OYKF1yQQ6dC8YCftK6wOCD5p0=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLKVfgumiO9++6tn8tGn81TncP2LSLphr5ReVqOde2tzZ
 nJxQ9+8jlIWBjEuBlkxRZayfbGbggofesil95jCzGFlAhnCwMUpABP584iR4djVVM3/ISo8Fxr1
 4zh6TN+8vh7u96pghurnGWLT1ZOThRn+R/9zMkpdJL5j49a1ggu57XdM5f0m+M89+Cn39rfS+5N
 XMQAA
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> Exporting different revisions of a series to the same directory can
> overwrite patches with identical subjects.
> 
> Include the revision in exported patch and email filenames when it is
> greater than one, matching the behaviour of git format-patch.

Merged with tiny tweaks, thanks!

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
