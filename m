Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269897;
	b=nGjZ7VFNORCJjxPDMXS//MS/L1KCIgRyo0/DmYOG7BjMZybOOEQ7wyPwhJLlIPzIClW3
	 YuDI4QD729mvOkY8dRLUgS6LW0WmJiiUcgpUn+e0NO24lRzd0QvOXV8ICKq0LdQ/4dfnh
	 TjkV9HIRHY6mXnVjigsa5t3jwbrL17WRFkeqMIJUa7eEHbjk/0+Ak0qZlkKuyrtb8rG26
	 pA9hQ/UQD83tlw9cU+lBxTVr6K5f/dfgHbGqSvjV6zSLpizbvqdDWlvIcD2QT1OO3xaJo
	 Dtc5CX5/UdtVLJ73DFN8Yj5rG3WovAzCHuTmtwtgxx1sbWW+UnLjgv080cGZchpmgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269897;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EY9+kMY28sXlbSoOjUsgrap/FyF2+F+OEzaUnaXyvVg=;
	b=05uZBPrctSVw0g9jat+EYfKijgml4S8wKd6VBhLT4d/GsJ8yYYRbapKkzhEfmk+KfUTF
	 gdLb/fnXYiFg6nKENv+Uoeqot5jhBKW1R/J4F9A5pA9SMEQJ0fEsL1aMlNlMVhekbtRhU
	 qEEP+Swu1EHXHYxP9ea7LbLERE7CzAmOc6V85B4oTgDwMQ/HDRhnOf3sWfbnOMa2tpgKU
	 b9hTwowK7D8d6tbWK3jcgCQJPy++WcRazcSzKD9KvMtQHDXLuJKoa34FATr7RjbeSHPdE
	 M2/wW5mOdhUJFTtHB80GxNgQXhBYd3CkcCXGz6pX18umwJCYb0sr3rYeXCwkKWAXQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr8+fzcm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3F5606A32F
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 03:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr8+fzcm
Received: by smtp.kernel.org (Postfix)
	id A77E11F00896; Thu,  3 Dec 2026 03:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604341F00893;
	Thu,  3 Dec 2026 03:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269896;
	bh=EY9+kMY28sXlbSoOjUsgrap/FyF2+F+OEzaUnaXyvVg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jr8+fzcm5WaafILGicTUWTVfUuxjRSvTwA1UYukNAyePrBzXPkhQNIPi1RamPN2bR
	 t2lJFqlpUS18ybIrRLWj+zeyizkSCN5JyCjeS9178XHHlsabGVauzeGaVXR1ByL4Po
	 2Z12SLxgYT2gzFD8XfXqqlcMhNlqwVb2GKK4Vwj1ZrvbFyGMghLQGjc0aor4B5e2jo
	 Is1pWV881k4doKAlzaNBXin1udddFGLXA1N0vobH8823eJA+RbAZGHG7tkQdlwsovr
	 vGjl2uLF3kgvcYj4RKAEirsqT7ZqP/ci45AGoY3FwUqsSn76vBf2NPvw8Z1woyTPyy
	 BOfjXs2N0HoUw==
Date: Wed, 2 Dec 2026 22:51:35 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: tools@kernel.org, users@kernel.org
Subject: Re: b4: `b4 --offline-mode shazam` still goes online
Message-ID: <20261202-unyielding-woodpecker-of-lightning-c5fc14@toolbx>
References: <CANiq72=x1ePiA_rHQ7zmcXf2qtQ4aARWD6DufMzh39j0LDnd0Q@mail.gmail.com>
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
In-Reply-To: <CANiq72=x1ePiA_rHQ7zmcXf2qtQ4aARWD6DufMzh39j0LDnd0Q@mail.gmail.com>

On Wed, Dec 02, 2026 at 03:29:44PM +0100, Miguel Ojeda wrote:
> Hi Konstantin,
> 
> `b4 --offline-mode shazam -m x.mbox` tries to query lore when the
> series has a `prerequisite-patch-id`. Is that lookup intended in
> offline mode?

No, offline-mode should really be offline.
Tracking this as https://git.kernel.org/pub/scm/utils/b4/b4.git/bugs/02c4d6d19f1c

Thanks,
-K
