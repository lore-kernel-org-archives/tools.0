Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271384;
	b=vo99gZNGW8iceLI47CL3m7JbadVjRwaew0esbsWIei6DXjGwJG7OOt5WUl6z+3uD59wj
	 gRHTmKU/icZ5zlx669dD6KhmX4DmvPTKThm0A//RLMzsqUWqRE5DKS9WVtXzPc1E626jU
	 kasF8iYwIG9Sh/j1sZSCpNQgsK1aqhHaphNoZKnagA445zSMQ6gg9dUpYMIp/uh7vpf5u
	 11OQFv5Z8DG/TkIugJrdXneOOD4N1Q54BAMIJaF4vyuss89tDAKTLyYXyGjG4abhfBC4p
	 Vi6RAQksPcEx4LC8mwhc4qtzr8QAOqgMHqrRF6spQ/HXq21VEvTk6aOSV+3TIcwFxbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271384;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zMZiVqD5GJJ1dRi1OJkVMSOF0GJXwe00kjQoCLWkg6I=;
	b=rKsfHDM32XwlIQZEoBdAPvrg6lFhuHUVPrJzeyTBQQ6krbVqPzDXNjMHtj8YimP86Qqv
	 J8WbWF5Zb9rzKIsKSCb5AJmUKP9+iU/Lvp6vORCc30lxzf3RAf/NA/X1x32PHzgBuORQc
	 7Diq79sNcLyEz+VAe3/TMH29+UV9JK2nOvaZYpbX13oHFTgdf1ofSjDjHypqSuzNwCSV2
	 XFCKJFwS/DJ/Z6kAjMw6pkMU1cML5d4UDiNX0qcMQUv9yks20I91uUiwP+A05OWDX0RP5
	 4qg5Fg9lOtmfkHaBqBPg934vjtyjJtVPr0s86y4GVLkkjaC6BoJOTuDPvpVpxuk58xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfCRgQzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11860606A31D
	for <tools@linux.kernel.org>; Mon, 14 Dec 2026 18:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfCRgQzK
Received: by smtp.kernel.org (Postfix)
	id DCCE71F01564; Mon, 14 Dec 2026 18:03:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93A131F00936;
	Mon, 14 Dec 2026 18:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271383;
	bh=zMZiVqD5GJJ1dRi1OJkVMSOF0GJXwe00kjQoCLWkg6I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QfCRgQzKyiOmM5plAk6r7p/DY5khVfliHyWWUtJPwTZWIysUHqQBox7xx3TntN39e
	 PbGJo0NyBZ42gW6ysAt+N3YTvEGGqj7FAsfsUnoDovjCKWbcYN4xdQdTnB27bTec6+
	 TvULFaUCi3AJw9QSz81wC4h0tIkvmq2LtXcXmvKqOmBBFV/mNj3L/Q/CNwokG85IIG
	 4M4Yyl2NgfIlQGl23AYfU+bVSqUXCG6LK/LUPW8V9XG+Hmp7vHzm86dkWmjXR8KS4e
	 RMBVtygnr8dH5afifeK436hGsGc6yhFh6KlEShNDG9E4vaAP/vM13BaE2rceyFttoM
	 fAlyWFEdeYpaw==
Date: Mon, 14 Dec 2026 13:03:01 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: tools@kernel.org
Subject: Re: kgl pull failure
Message-ID: <20261214-adventurous-colorful-kelpie-b3a1c9@toolbx>
References: <05a7f241-be66-4586-9097-26e18eacf5b1@oss.qualcomm.com>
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
In-Reply-To: <05a7f241-be66-4586-9097-26e18eacf5b1@oss.qualcomm.com>

On Mon, Dec 14, 2026 at 08:20:48AM -0800, Jeff Johnson wrote:
> I'm getting the following kgl pull failure today:
> 
> Reattempting delivery  [####################################]  1/1
> Updating feeds  [####################################]  8/8                                                  
> Delivering to personal  [------------------------------------]  3/241  00:09:55  netdev       
> Traceback (most recent call last):
>   File "/usr/lib/python3.12/email/_header_value_parser.py", line 2079, in get_msg_id
>     token, value = get_dot_atom_text(value)
>                    ^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/usr/lib/python3.12/email/_header_value_parser.py", line 1344, in get_dot_atom_text
>     raise errors.HeaderParseError("expected atom at a start of "
> email.errors.HeaderParseError: expected atom at a start of dot-atom-text but found '<1797240895402460774.63e37816fd13@ik.me>>'

The original message is broken because it has an extra set of brackets around
the message-id:

    Message-Id: <<1797240895402460774.63e37816fd13@ik.me>>

Let me see how we can not crash when we come across something like this.

Thanks!

-K
