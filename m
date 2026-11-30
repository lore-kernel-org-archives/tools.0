Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074132;
	b=I4AchgUqf+DhQ5YcC7PwtPnyyYeOE1ADE6QCOXEQ6l3itH14NEd6+AO3SAfMNSKnPcD1
	 fToptABVY1a7i6hLWfaYQ4gRVeKbJ0WQN7Rpo0FD6MJgviszmIOemKoqQkYWHx96ojPHJ
	 DAer/rZMoD8SBy8jY9vGRBpS/7CORe4xSk2aWw3ZITZisMWTsNRZE4BsMwFq6zaIfhTlw
	 WxAcxUvQecik0lHK9JYb3/uCt6Q1NiyZAAi3qtC1dhHu5S9jqG7PQDuy8ZZnaNFNRxVf5
	 HuLTsiuRWTYqHXe55Akb2vo/bZ3b6R4B55qxpyJ6iQ7Y70oUuzLYfcOQyxZ3c16/Lng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074132;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KweUfnRJzSUnxeqyioLYBn2m4021hpRLa5visuvfX/c=;
	b=A2QWIR2aQbZPxg9Fr2mnRoSNJFelMXmcyUgHDnzOSGK5UFvYfqZrYNhkjmmk+ZjVBfKE
	 JniW6txxJSM1Eo6I9rylP/I5glo5GbpN2uEgM77kgLgnuhDZLX4CsByTZMAV+rKiZx5gt
	 n6IDHYCxXruV9YGYie8cLsZ0oeDMTI5t0AICCUkahbSDcLj79FD5WPnxhs63l1ImxuKRO
	 rImiOqJKglMv8pv0PMoUemT3NVde9WMI9T+FNqK86dxNcnhK/Haou4o5riz08Oh5d+cBm
	 OMiCgM2trPCCG+PHdyLTwBGmFjYfvSKDIko8On0g0n5nhgpTG5bHVqlQSgpaQqAbX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J7p5d1Wj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7F1606A327
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 21:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J7p5d1Wj
Received: by smtp.kernel.org (Postfix)
	id 639011F00924; Mon, 30 Nov 2026 21:28:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1C61F00923;
	Mon, 30 Nov 2026 21:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796074132;
	bh=KweUfnRJzSUnxeqyioLYBn2m4021hpRLa5visuvfX/c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J7p5d1WjEZhknhxYiauGg8SXaXnujKisUsgMwlFyfWksS4QeNLV9kNMVQpkbAuEj6
	 W7Il0Muz73r62G9c+IkjZH3MMHM/+NUX4Lz5EUifYs6slxhX+3JEmPg9Zg4y2wWFH7
	 xmVEU06e3dq3LjDKZW/P5H63dYd4CcpZ/1QK6RZ4=
Date: Mon, 30 Nov 2026 16:28:51 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: tools@kernel.org, Tamir Duberstein <tamird@kernel.org>, 
	Kory Maincent <kory.maincent@bootlin.com>
Subject: Re: b4 review tui bug: per-patch trailers to patch 1 are promoted to
 per-series trailers for coverless series
Message-ID: <20261130-beneficial-mandrill-of-democracy-dfb39e@toolbx>
References: <DN8PUAYHJDG8.20XTSW00A2PIN@bootlin.com>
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
In-Reply-To: <DN8PUAYHJDG8.20XTSW00A2PIN@bootlin.com>

On Mon, Nov 30, 2026 at 06:19:36PM +0100, Luca Ceresoli wrote:
> Hello,
> 
> I've been quite happily using b4 review tui for a while, thanks!
> 
> I think there is a bug for a coverless series, seen in [0]: for a coverless
> series, a Reviewed-by to patch 1 is shown in 'b4 review tui' as applicable
> to all the patches in the series. It should instead be applied only to the
> specific patch.

Thank you for the report -- this was indeed not the wanted behaviour. I've
applied a fix for it in master and backported to 0.16.

Thanks!

-K
