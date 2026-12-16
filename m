Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460329;
	b=wFv/T3qUR1+doQBPsFGeI+dlGH205tD0o22JT5aAMXShzbO703QPoJkGKE8/HxEsctnY
	 TqLP78h8uvxOHvlCH2W3zL6y7+9iXs9OMgwGUj5KlARd3mLPIssUhsKTHFpcOfTUZ75X4
	 YaI+MRjMGxxZKBUrfND8xw5WmMoffD2/UZYxc3hBbgDTgGF6BshZRJYkb2FwrbRkWY9jH
	 /S7NNhrrwxYcqisT1AFbVY9XtmzuKsrbJiRshDIvMedz+g7qitfID8IBac0zF1FBeGHuV
	 RSwvuNxv64nuVzbVCB3F+gzaB7fNpCUGJDpT1icL3XwKGZVYBvizuH3bMUwZ9xumcGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460329;
	h=Received:Delivered-To:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fzHXzmNcYgitggUI6G4xY6i7WBvfgOcTQAwAfapQBDY=;
	b=JWVpieLducCrZ+UQg6HbB8kAucARdBGPGMm23R+2x1VkHbRRvTlncCoNB1DnQwRomSNG
	 AXx3a/8YQgIcBHV/EI810ty/h4JZPKpdQW9zJXTjiPSbbEEmKWttwZ0mVnrckutcJmWDG
	 PYt5Jo+kQeYZ+hh2YK29gdS+Pa4Ta10FgG3yfDPRlht6z8qOMPC3z4jss/4f7Q7D02D6X
	 BQkSyWusqb8OamoJJZC6SYVi1cas6WWNUfnZ7Z2WKGKM6laTP32bLYo2hdNh5JmdM29xk
	 nQIldC5QwDK4dN5M+Adc0zC//wVsa+2C+xhIC9y5sJs8xdEtOYKQFK4Au/Vofl0GF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wIyJfiM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F1C606A31D
	for <tools@linux.kernel.org>; Wed, 16 Dec 2026 22:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wIyJfiM
Received: by smtp.kernel.org (Postfix)
	id B67291F01562; Wed, 16 Dec 2026 22:32:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497F41F00936;
	Wed, 16 Dec 2026 22:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797460328;
	bh=fzHXzmNcYgitggUI6G4xY6i7WBvfgOcTQAwAfapQBDY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=2wIyJfiMHex6OD5Y81KI+gG36KI713TB7XDySqAtUXS0dWhbhlJkaEXxIUar2MMZ1
	 2k0xQlxiNY+61T96q2FWXe1oBrVcoZjg5rnxQ/36L/xbGP6pPjTFTCZXPCkDpdIG56
	 wHKirYBZmyhRUXCE71c8w97L/HEm//tcTIl8lNS4=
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
Subject: Re: [PATCH] ty: say in the body when only part of a series was
 applied
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Keith Busch <kbusch@meta.com>
Cc: tools@kernel.org, konstantin@linuxfoundation.org, 
 Keith Busch <kbusch@kernel.org>
In-Reply-To: <20261128203718.662862-1-kbusch@meta.com>
References: <20261128203718.662862-1-kbusch@meta.com>
Date: Wed, 16 Dec 2026 22:32:06 +0000
Message-Id: <179746032625.2946995.17627173877570906197.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=492;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=QLcuEj2+gNALzIRw0VmfaUtZ6Xq4+QYl87fAQy9XraQ=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLKVBdP+9L6cVFNl6Dbx6aJww9ffzs5N3fTXbusR7saeZ
 4tXCmw/3FHKwiDGxSArpshSti92U1DhQw+59B5TmDmsTCBDGLg4BWAiB04wMkxSSt4U59OxdcmV
 61zzS1puGJ+cYn+yPXrCpLsfRQt07q9mZDjC9HdXKnuWsPLdFu+Uat1kH6ugifN/PX6llPD4ypV
 pc3kB
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> A partial pickup only marks its thank-you with "(subset)" in the
> subject. Threaded mail views often show just the first subject of a
> thread, so the contributor can miss that the other patches were not
> taken.
> 
> Add a ${subset} template variable that holds a line saying so for a
> partial pickup and is empty otherwise, and use it in the default and
> example templates.

Applied with small tweaks.

Thanks!

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
