Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331286;
	b=ZASJRAv6IQf2nYlY9NuzndJ0jWC9Ul1B/zL874AX0h2tlPvcRt56eQdTVk78CBZJisVn
	 L/ZNt69CAfcSogHOBlG360foZLRnRQV4Mbq6XQpaEwoNP3NEVchh+fEnwin8L3c3PdaaZ
	 gI3ObfNCdlFJUdKT2BfLGUkMSAQ9uKEqy4Yj0x2T591+oexNFJ/2wz4MAnuLiCdf+gkd9
	 KzPrwFT1ILsZK1SfW+3nvAMkjEHKQe7LpKTa3BHtiBrbInsQg6z57z4Gcwoz98ppGDuU1
	 Oy706j1JlvZ8duJIKX8PDr9Uak92BKWPRV0E4al9XE1P+RFNt1Em3it5jIzaKOFopag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331286;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:From:
	 Subject:Autocrypt:Content-Type:Content-Transfer-Encoding;
	bh=oXK5H5HhDiOZrI7BCLHQTkhuyYUEZjFQM0dcYQFH7Ic=;
	b=uuiVF8uiqhfNrOclJ2nIpA6uofCgI6kabGG1Q6TYqPIepK988SD62scOrjjGwzZ5O3Al
	 g4I3mJRIWwxLhzJ+sxTD4/fjRvuqrR/T2dZ6L1R6x0Rm2jHnIF30PFwYRIoaCBA5W1PkA
	 bSbFN7vOYCxPUjdwHHWUzHulggG5FEj7pBr4L3qg8whcMQyjdAmdcihcXbhjfEOlgBgbR
	 2NS6IrhL4NO0UJlEwloygjkbB1n7v01meUgBB/DyynfA+BYZF3ebTevk70momsKUg/cR0
	 WK2WGo1ZolkwlAMrMInsjk2TEPJSVvoFrxx4ilmpawLcxLs/rcRyJHDXHQFBQ7IBQzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=105g0xdB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80512606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 20:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=105g0xdB
Received: by smtp.kernel.org (Postfix)
	id 31D0A1F000CE; Thu,  3 Dec 2026 20:54:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331286;
	b=cTUH/fDzrMrGCA1h2N6XqKporlnmRLXvWHxIL+3hMjERU6OEcqueCk3kVYD/YtrpdAI+
	 S+LRR1jf1KQ53/c3tfQMRG1zNUCic8Re+UL6ZFKuoGxmag4oe7tVtEd51uMEmTSK0jOEe
	 i3UNO4qe5Gw6u/SrQ/FrZ+vtH33SX3kBzfxh/sV9baKaDeaFJ0WBkMZTNIiHa7ZgOsdEQ
	 5JTnxS13SfaBjkP/NKRC8EieIpuAYkwylaWpa9DgYNztnIq5z7962rNILzG1wexUBxsWn
	 lv5Sd3wjmAph3RQdhknEn7AVehuBdJRdpuYxkD3JuXX26ugKciAah2GBtYFN05AafKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331286;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Autocrypt:Content-Type:
	 Content-Transfer-Encoding;
	bh=oXK5H5HhDiOZrI7BCLHQTkhuyYUEZjFQM0dcYQFH7Ic=;
	b=a82ecwPsaEEVzTHM4bN32xR6CCmPPWkRibG3jm/G4kzx7sV+MCtBu37KMwFpZaPo6l53
	 t2N397eJGP6u1+S6q79mZSXouypykVxBCZpDiOPvuKVmIZAttFiULtNgAnGts/Sg9NhZ3
	 gmUOGA3r1pQTOQ6sh/41xpbZb0lgvJppfNaz65bFOWEAUR3meoXm+E/pFx7CJ2KAWf3v1
	 oIduK6OADVJTTfNdnKDXjcoSS1OtI8yeVlW67h8agUONnfWE2vWSsKrXS4whQZixrEiE7
	 ScROL64cPLU0VOoDoG5JW+6FlHMhMuM8tStihKPzZsLFjoPFkFIk0f/diyQir/LSv4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=105g0xdB;
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1ECD41F000C2
	for <tools@kernel.org>; Thu,  3 Dec 2026 20:54:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=105g0xdB
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 1ECD41F000C2
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 2252B5340271
	for <tools@kernel.org>; Thu, 03 Dec 2026 21:54:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1796331282;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:autocrypt:autocrypt;
	bh=oXK5H5HhDiOZrI7BCLHQTkhuyYUEZjFQM0dcYQFH7Ic=;
	b=105g0xdB0lFKsDOenOl0TRqFmrhsFRSfBZDXm+2ETDGce7RJD4eDYCT6rmSHp2Djb95qDR
	/qz4oHj26MNK+pQ/1IOo3bPyU4W6T/VR2HQHdskpckXYrN2MPRsHuY9jI9wUl7E9zwgatQ
	S1rrFp3QcCF5oMbDf7eDZJsYXgvlN7A=
Message-ID: <680017fc-7ca0-4088-b4ce-9315c30154fc@ixit.cz>
Date: Thu, 3 Dec 2026 21:54:41 +0100
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US, cs-CZ
To: tools@kernel.org
From: David Heidelberg <david@ixit.cz>
Subject: b4 endpoint registration doesn't send conf email
Autocrypt: addr=david@ixit.cz; keydata=
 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
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

my friend tried to register his email address

Marco Mattiolo <marco.mattiolo@hotmail.it>

but sadly b4 endpoint never send the verification email.
Can you please verify what happened?

Thank you
David
-- 
David Heidelberg

