Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316390;
	b=efs74R3DD35ln+MUE656YC1Q0JUOFnLe3YxHyjJe72rkr7dmjCz1RSK0Z8ZjG2EvrkP7
	 csKZOFZFkWpXyhGniSz6/ipagzXY0nK4ixjxuvv+JJUfw65CoPISTWHnHaC03W3fjSQeT
	 vE83QagAiTdzIdgB5rj3am3ndy9ogilaZUI58YPCKe0WXl2xXKcyXfeW+YET+J9dfZK13
	 ROyGEpEju3ICoKogJwz4NxJN9auqugpoqdDV07/noT+HLYPOkXXj0qDnkzvEqsRkLpbK6
	 yYGEHBWK07XOH5KxxuYI7ZKyxCfovH0N6Z3pCL9Shfm6NxdbU/Z/A3oarKENLpC3Xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316390;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:
	 References:Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:
	 Date;
	bh=pfhKAI0rOrHLZP5v7MWn6lshysPghlA/GcSLxUqW0vM=;
	b=xkSsH8kvHJqk21cxHg6iRbmQWJ8aOvJmA+hSExWHNTJmtIpnnxrYSm+NfyYKejiBQ/U9
	 5TpRBak/GA39Zb9xpXQ4GeS4zCRxdKcR/LUopK19eZ1kGr4NLiHAmCJ/AM5NLgEo7weQT
	 kFgYZzcGjQ9fHLR6tnZLEnyiylsY6YRHUgsvBU6u4qHNlyrZJ/7StcyEW1OFEmDq3wzZy
	 dxD5KXwM8DaJ4XpytLletjBVVgUFWsxTd+E9SauGlxu7l0/6hkMGSZx2Kp5cHmUVM5ZWy
	 4zcLTtAvExSGfEMqp9Q9maJnck0LM+yhSPivEV6h0wwv21bYgFSL9uCkQr0mCU4a22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c6rOL/aB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68815606A322
	for <tools@linux.kernel.org>; Thu,  3 Dec 2026 16:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6rOL/aB
Received: by smtp.kernel.org (Postfix)
	id 0A8921F00893; Thu,  3 Dec 2026 16:46:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B2D1F000C1;
	Thu,  3 Dec 2026 16:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316389;
	bh=pfhKAI0rOrHLZP5v7MWn6lshysPghlA/GcSLxUqW0vM=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=c6rOL/aBfHPVFVwAmgSwibtEmCWKbcIvpFIEFZH+FVnB+/RbdtFzCkntDKVBhq2Qo
	 HDZDVRnBxHaDnx7lcel0hP5GHzNslDJVkJ7pz/VhO8o/7ghgnkTSd9mXmYk/0YLKCU
	 NYcrH3f3Jlw0XEDoZnv/r0bMKFT52zoyGaSKpNSMeOHvd+YrAckZb3cKud8otIpE5u
	 4H2QK6QygVDBi1Ru5tYguOKQIJaAPKeO8nIJMiwy8L159adsoIUrUq0wbVCDQcRiVG
	 Cv0Kg1WwzCxWMlx8noJexsmka+nTAuysUX3uZuh+PySJxGYhK+XZgE00LgIRTJTXr/
	 d6BGj9DIP3L4g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D60FF3805D97;
	Thu,  3 Dec 2026 16:46:29 +0000 (UTC)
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
From: Bugspray Bot <bugbot@kernel.org>
To: konstantin@linuxfoundation.org, broonie@kernel.org, tools@kernel.org
Message-ID: <20261203-b222375-7cd737e90c61@bugzilla.kernel.org>
In-Reply-To: <aa4a44c9-7fee-4dd3-aafe-dca46c7038d0@sirena.org.uk>
References: <aa4a44c9-7fee-4dd3-aafe-dca46c7038d0@sirena.org.uk>
Subject: Re: b4 dig not finding commits due to alternate sender emails
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:46:29 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222375

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

