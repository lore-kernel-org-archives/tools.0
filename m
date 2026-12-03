Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316322;
	b=loQQ3GfCNsOjIsZAF+WOT1WABx3RBttrWuGc5Bgcev2Vs5fINwt77cjO1IdOAqjj9+sj
	 6Urcp1mbETM/czAwdzbA9zVcVp7wpmf3ZeakFlthvn+zLfoAM8Z8vPo2yp2N9Hy5XJ2f7
	 oXnip0WZRkn/G1VtkXUJtBO+/yUcJvxCQdIxRAw57k8ZZq4+e7QIH8kTB4B7oaxzpUvsI
	 oFtVQBQSNJ+yLJxmaaf2akYKz1N3ZO3mVx4IR3MFqEtpA2ZE9Iygf/tkUFlHOg1s6ADYx
	 KSs3FC/71mkNsVSUHmRPUbsSpZUETm/MPxjCXBL4N6gSNtDxVyTrDoXS4Id67oISJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316322;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:Date;
	bh=SYTUjS6E2ER2PqEdIQP9YcWs0NWJ6xOjUwGRog18zeM=;
	b=QTS2uG3b1kv5u4CsM9afgjH0C9khi89ECSBQTraC2I2PP0ebpJHDcfVQThT1W0TvvoWu
	 bp8OdBeT82Qn6vLO6cT5z/su4KnxbBXHxPZEJ9cyJRhWVO4wLuMg0Ks//eK9fKGRa3BCA
	 SJCsdVltXwJAxJq7RxQHYANWYrElz2ghCtOzbAz+31K4zYigqN/96xFx7m0mVZqLafFsX
	 k0exK0fnj/qjWC4eAnDxIjuXuNeQ7WjU3Tk7rX1xOa4f0Utow2Aq6SSeLlCFGijEY0BaA
	 38E4YTDo0FBe7YcJE5hgUrDGErIEK3Jc0whwoE7SX5FZd9VMgLKJMr/9waz9L3PxwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbspPHJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AE7606A32C;
	Thu,  3 Dec 2026 16:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbspPHJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D071F00893;
	Thu,  3 Dec 2026 16:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316321;
	bh=SYTUjS6E2ER2PqEdIQP9YcWs0NWJ6xOjUwGRog18zeM=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=MbspPHJpnBvjS7ousEE0DZS+7Umg2QLfVTt4mO3fVZ6OGVakQLXXMs4mcMxBFlZ+f
	 JsEjL8H5ll+d4GTn5Z0E8MgMxdmG48eCtuFtSNKJx8nMQRN1zZYJc5QWuZo1jtq3pA
	 aTEdvpkyVdOTusvkIUAIW8U43WKAA6LI5Oyp5vsdQ2zPku1koFX+k+yOTtycA8yi9N
	 U4TH9qEAlBcS6Vj9q1j6XmqRwKwolFG0UFJKHf6NBlZgGnr9xC8njHQwzDvXbkarbA
	 3nGJvADm6ForR4P7jtjrgBB8df6KV/I1f1B2AaMGAKrJVG1UqIAyUxB4flBgnjbgi3
	 gVF0nI787MEbQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D503805D97;
	Thu,  3 Dec 2026 16:45:21 +0000 (UTC)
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
To: konstantin@linuxfoundation.org, tools@linux.kernel.org, 
 tools@kernel.org, users@linux.kernel.org, toke@redhat.com
Message-ID: <20261203-b222370-2d167f4beaba@bugzilla.kernel.org>
In-Reply-To: <87ttdkrylx.fsf@toke.dk>
References: <87ttdkrylx.fsf@toke.dk>
Subject: Re: b4 feature request: run command before rewriting history
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:45:21 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222370

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

