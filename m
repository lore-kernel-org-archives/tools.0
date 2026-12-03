Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338576;
	b=DfkXQQdUSzEyUz3+LlGx6zTNXHrkV+ZYaEpl3lzPq/LExWl//usecHP23jvrxg4ATaLG
	 8HxA7dauhdvxKVg/3n+2vRRGC7xf+rAJuOzRc/IcU2pQVHefitx1tbo0o9uv2U2DUb++h
	 WTGO4w83/0yFvfvEgBl7SGPqSrHEWC/9dkq14Alx7Rp5ZFV+vPf9CI/nhglRhz6BMyEtC
	 lAuBshHO42ijW10a4ukmq6lhJ1o2KaXfFiXD1+jX99gNuC14GWfTVONsHsbmt8xrU2nb4
	 rks1wQQVZQ6Awq/pcEHqx1IoGpJsmeba7uxbuTgJu56VKgr0qqjupvh6n97jiV/XYcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338576;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l7i+Bk1U6GobSOikX+iznfyPzzG7A4dOV1wzff6A1JU=;
	b=OJAp/wz7uWnffpYwU0aUVYd6gD3WYaTk8F2ee+rvlNa0Xt7xYVHh7CWIyTSzJ6+y39pE
	 zDCDxB/e0RJRNxe7fdB8fJgSnMHM6JKMFABd+xGpA4NIUjXWeleWrjumul057AU/8iEmZ
	 og9HCwTMn6v0z38u25C/YRjgjUlSFwC3TIf2LvhbbNF71o0bx/yJcvIgu2PlTe+a3qSbJ
	 x/2r7wVJ4Mg9J3dwVPmckAqovzCD4Id0UnpnAKNcbi3klpaujVA3VfYkYaWvDki8i2kQ/
	 Xn5cijaHvnFz48aZiDJTqBs3J3YwZ9WdIo58HZZOYnHQW+1i5XTJBAs8iWwQkktn6Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZnXPHjs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7DC606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 22:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZnXPHjs
Received: by smtp.kernel.org (Postfix)
	id 0CF201F000CE; Thu,  3 Dec 2026 22:56:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7FBB1F000C2;
	Thu,  3 Dec 2026 22:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796338575;
	bh=l7i+Bk1U6GobSOikX+iznfyPzzG7A4dOV1wzff6A1JU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eZnXPHjsx8zRsGXnfeHMIlo14QYqIL5pxOVjHkYZnrw2aZBP+EJnWZEwcw9OvAp7d
	 TU/WBC407KgYfWJKdqYCXFsVlSXPrvCYu2xBJ7tF4gjqY4tza/syenxL6X/m0IwxnE
	 pYmVosk+9MKsSPJwJwoe0ti6FiSKQyZ7rCDoUKxUHfmfT3cTUVOM11HJHBqAIxQQQM
	 x2wQMRGDq8pPmGcr+zJb7d8+5XOf5g+ViRLXPnbbyybXG7AEs/bFsJraDgdYn4HE/M
	 /hlcE59t++ajWzGa8nMD1TbV8vmc5K6UESOpRQZZkawqek/JR5b/U+sUVySQqgHKt6
	 CxVuIaDSMuCog==
Date: Thu, 3 Dec 2026 17:56:14 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: tools@kernel.org
Subject: Re: b4 endpoint registration doesn't send conf email
Message-ID: <20261203-heretic-congenial-mantis-2976af@toolbx>
References: <680017fc-7ca0-4088-b4ce-9315c30154fc@ixit.cz>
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
In-Reply-To: <680017fc-7ca0-4088-b4ce-9315c30154fc@ixit.cz>

On Thu, Dec 03, 2026 at 09:54:41PM +0100, David Heidelberg wrote:
> Hello,
> 
> my friend tried to register his email address
> 
> Marco Mattiolo <marco.mattiolo@hotmail.it>
> 
> but sadly b4 endpoint never send the verification email.
> Can you please verify what happened?

We're sending it, hotmail.it is just not accepting it:

    Dec  1 21:38:17 ... postfix/smtp[1973718]: 9BF02623E1: to=<marco.mattiolo@hotmail.it>, relay=eur.olc.protection.outlook.com[52.101.185.25]:25, delay=1.2, delays=0.06/0/1/0.1, dsn=5.7.1, status=bounced (host eur.olc.protection.outlook.com[52.101.185.25] said: 550 5.7.1 Unfortunately, messages from [172.105.4.254] weren't sent. Please contact your Internet service provider since part of their network is on our block list (S3140). You can also refer your provider to http://mail.live.com/mail/troubleshooting.aspx#errors. [Name=Protocol Filter Agent][AGT=PFA][MxId=11BE96D873F864ED] [ZR1PEPF0000E6B7.eurprd07.prod.outlook.com 2026-12-01T21:38:17.783Z 08DF4B6C41AA2EFD] (in reply to MAIL FROM command))

They blocked our entire internet provider just because. Unfortunately, my only
recommendation is: don't use hotmail.it or any other outlook/Microsoft/Google
services, because they tend to be unreliable for mail delivery from anyone but
themselves.

-K
