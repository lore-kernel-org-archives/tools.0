Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272296;
	b=qZIbiYafyY1m7GypN1opcFa7Px43JAnrNjfdEVeJ1uholglhRYkzyfEZXlxWoH8OYau5
	 WIO/U0syQxEwplff6QflaJHcPf6ia1V2RLwzu4NomEWYBNZGOzYde5CzZ0mtJRMHVIfEW
	 /Cl9WVorMe5QPd9l/r/JwkI8NWMoS7Z5wBdx8Y3cJO/Wzn074H5W298cGJf1Y1mxGwo8b
	 AvevWyPJk8CxwTydyv+A54KHEwINTM6Les3bB0CTza0SLZ8Ljzr+kWRSnrYQ3KSXC9//o
	 d8N4lY1SskO8rlGqt9yf8Ff0lKwt1ZgkAkRZxE8iU2vZsr3U9j/dq0i7VFDrdreroXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272296;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1X2gGUugmXKq4PncD29AYyWKc6mcXLXI+hm3AZ2/mgQ=;
	b=3gBDCJ2EE0ZM0S4/ea5XKhO/xq0IBYHzmjeDJlWGwpW01u+CR7EsE44kq+lzxH4RQwZX
	 DyXK0DdeU2Mvjq3wFM3gaMEFD60+7yE5uCNSJORyCaxXEtUtOO+KpE42n3eOyXA4bn0mT
	 lmQIQCs2x1hzMnXiGPQ4m3J9SESXSa4yUSn3BgFKKWaZvgjgLP2Rr5ww9peAK2LzhFxkE
	 uZ7X8wt/X9yJXrEHHrXgATxL/S8gIWfkD7q09mP2C8KiRqtdioy34MLHCw9gHq9vj+JTn
	 bHLM9YjB+AtaDYr9lxnP6yjuZ5Z0lYXypJVD6dPqescUWBMjPtHoRTTscxDARAyBenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiUHaftP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38568606A31D
	for <tools@linux.kernel.org>; Mon, 14 Dec 2026 18:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiUHaftP
Received: by smtp.kernel.org (Postfix)
	id 13C1E1F01564; Mon, 14 Dec 2026 18:18:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3F21F00936;
	Mon, 14 Dec 2026 18:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272296;
	bh=1X2gGUugmXKq4PncD29AYyWKc6mcXLXI+hm3AZ2/mgQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KiUHaftPf+MWhavoRd2dYdcNSyqewwMCiq6iyWKWJNPoH74R0mZI5ahKuyK1kKf2g
	 T3jpDxHQPlHss1qoQZVWxL/dyDdnnmz0HwUjLs5BKEpgyWaHT/SiZoT5k1EjRqxL4y
	 piaKjgLFoKCUZfvJl5LEME+5LWIFyMBXLhHmFy91zW1ShmqZF1hPwM5QkzkgZO7X8N
	 nJm2gBlgcwLKVJMbABOLr8TKgI1lFJavZzY+/rOekqyFzLwhyzOZd24oPuusMSOQGX
	 XAi4UcL9m2ezn8DcmJ/HfFdCw1uLC70nnT97Q6EpPi6yDtVuwQr5/b7OH8EIRYZjgQ
	 2PPxoG2REDyxw==
Date: Mon, 14 Dec 2026 18:18:14 +0000
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: tools@kernel.org
Subject: Re: kgl pull failure
Message-ID: <20261214-outstanding-tidy-wallaby-5b44ec@toolbx>
References: <05a7f241-be66-4586-9097-26e18eacf5b1@oss.qualcomm.com>
 <20261214-adventurous-colorful-kelpie-b3a1c9@toolbx>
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
In-Reply-To: <20261214-adventurous-colorful-kelpie-b3a1c9@toolbx>

On Mon, Dec 14, 2026 at 01:03:01PM -0500, Konstantin Ryabitsev wrote:
> Let me see how we can not crash when we come across something like this.

This is fixed in master:

    https://git.kernel.org/pub/scm/utils/korgalore/korgalore.git/commit/?id=3bd70b65c4bf

Some Python versions crash when they parse a malformed Message-ID header,
and we weren't prepared for that, so a single bad message was enough to stop
the whole pull. We now handle that case and deliver the message as usual.

To get the fix before the next release, install from master:

    pipx install --force git+https://git.kernel.org/pub/scm/utils/korgalore/korgalore.git

After that, "kgl pull" should deliver that message and carry on.

Thanks for the report!

-K
