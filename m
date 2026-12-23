Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038189;
	b=cejxKqYohnJa/1U5iMUu82kdL2WqZukVQ3WuErkxjjrlWcJeFsiAcR1NtNIOxziP+P26
	 SJrIXlI4mZHmfw3ZMHyTqUV9+R3KkpnAX1tR469fuaLaBSFTreddC8VUlg4xcL7ShqEUk
	 RhJ0MigvhSSQoPYABhPWvYwecPcsy0+s4YXDLQzN9UiwnUCStdGo27RLARgf70GWE9N6J
	 knzI78QxtQuNOUpSMdeeqHp1iF2Sb9su/Ez8qfqAIJK1/Vnxxh51vOpRZzLkd/XinJU2h
	 nLwXmFgwIWGO0Jz/xWpOfztHDJnOi7p7gpLMeLfqT8HTYh69Cuq+NxoSOpenoK4LzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038189;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Received:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=yvt1ugcdMXONyu5beAxmgez0sUkHr+yy8wjRP5ACC6w=;
	b=vdpyZowkvB/bylkLL2Rmy+J2SwbDpVoHbo5jtz9nK0248n89qzNjHQbSaSrfYMI+dG+t
	 jyl1EkfsqsVLyfbnnRXuPYRfgvE84S95d5gdNbsTC56aSw0Cx0yLcyCMtiHWPSxQFGhwd
	 9MDdTByIL73Qw1lnzPhPjVsUgYeIRJ4Ma++1uuFWZA4P10eoZp2Qz8pOjT2ZfCfpaZWuL
	 ABnfQysh8Ju0vqItnspICG1LjtkSEAL6CAJ5hBzv7E8hlNcxJGSAN59gsHBUMkygv6Rvs
	 YvmZJMLhVwmPN8659X1QNdsQIjRycB/qwX6rRQR+sEYKSQJ4XMtiOpSyHvS+TPfGS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMOvjvaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBF3606A31F
	for <tools@linux.kernel.org>; Wed, 23 Dec 2026 15:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMOvjvaC
Received: by smtp.kernel.org (Postfix)
	id 856271F000E4; Wed, 23 Dec 2026 15:03:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5774F1F000DA
	for <tools@kernel.org>; Wed, 23 Dec 2026 15:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038189;
	bh=yvt1ugcdMXONyu5beAxmgez0sUkHr+yy8wjRP5ACC6w=;
	h=Date:From:To:Cc:Subject;
	b=kMOvjvaC78eefIp/w1P6vgWGdq+pB+QEp5LWOdAnzXTDda3YukUUnHkNBlkOptZq+
	 COZ0s1lcAIDkyufghkCD2EzSgmyJB7fDJ1+nmjKmvCUWa/V+WrRz77sE0+Gajf1bH1
	 I6XacGAaQ+AoxYlp5Fqes+3gCQVRYv7R+7uFMyRwUCirdyma2leWwBOw6A1mLX23iC
	 U4tKsrfT1rmQmr3kYgkIML0h3HYpSNcxxZincVyx05fvT09r33bRAA1ooxhYUdtKMC
	 Pvtl8xsUoTOfmb0P8rh+I/qsnQbWXu9IRR3Vsvft5bMtiZXgJSeeE2Hft2c4KPB/sR
	 7May5JHXwAT3g==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id B39C8F40066;
	Wed, 23 Dec 2026 10:03:08 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 10:03:08 -0500
X-ME-Sender: <xms:rOIra_QvoEv5DH8TleFhGhcJtPJ1d_wrDTstoxGYGw_rvhrX-G4ASw>
    <xme:rOIra7l2yMZdWZlaP6VHp3C2U8tx_SBAS8VHRzZs3VS7Ax0PxmAcqScxulB9uIBsD
    0cvmkbj4e3zvr80vOrs4AXgeFVbGo-Tps8tfIONfQ6MItN0305rQxY>
X-ME-Proxy-Cause: dmFkZTEuNtqaPD1b1pi2M6s792WGD6NRL6FNK0hKwfBf9kVRdnJie/CvmMEWWGLhS8a9pg
    Optgbwq2mFQxnF2RJOYnI0/KsEZxHbDniYlIegzx7EJjcM8uCm9VYjkoKAeXRVc4NMps8h
    j9bm+QTCzZXOSgbPe+2W6rd42VHxofoTrSNQa/zHfvRpyPCv2ycssabjL+5GsUqk5xmh9/
    JJiuB/QlyMf3eE9PaRMtVhor0s/UPXUVC97oFl6hjcPe7t/QgnRTZIb5s6A8CJiUXmLzX5
    SXTWcyhK9S8WraMwH8Cz3/3PKp96soslBjieQXl+d4xaDfJKjKLQaX+SC3FSkuDOW4lDT0
    lHi8SQYkeJBiqZY24yV5uxSFDEpuOC+dw8n2z7BXVo7+mA/Rg1i/+XbwhNZEMVVKxffcaL
    KO/cxd3uC5+rSEa11teZJZAo/s4egCGrz9aJOg+jkoua7zWIu6BdJ7L3FPHk3I9MA+z+Gn
    O/8o708IN6hvIywfiFkDLNUHofrgyHfTLsu/k10G+FzdUoaq1DcgTMmG80ls8Cd1PAs3I9
    JtL1dLtlpoGeFB3qfx0kiG+iZwgt0J1V8nkpSAJFeQcnMmPfCURPzA07DUfZEwdm3pdWHc
    9A5Ups5o+kfnKdJCPbSELyerPxJbd8418GrFtIEnQHDSbfMTpSDtczZ1f08w
X-ME-Proxy: <xmx:rOIrazxRbVazS9WNQqXKmaG8meYfGJrgL2nukDEFIk8-s2AYrIQfmA>
    <xmx:rOIrayt2qaCPrWBXH4Ye4ryp85N85XpV9Qd7hWPAvXdHLKKHeL2j0Q>
    <xmx:rOIra6v6cxahY9LiEEBAklXSi1CHdT9sxUwVcdVUTNjKoMKn72AciA>
    <xmx:rOIra3PgBQv2msgoE5S5CSiHlDvIBO6CyYM4KmWhWHOhCHcoN-qYEA>
    <xmx:rOIra41ejQdieJt6XhVn4XfWRsD90zwBQD1Ib8vz6Aoq8UKLkDxQ-CMP>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 9C0CE780070; Wed, 23 Dec 2026 10:03:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 10:02:48 -0500
From: "Chuck Lever" <cel@kernel.org>
To: helpdesk@kernel.org
Cc: tools@kernel.org, users@kernel.org
Message-Id: <84bf672e-f7e2-4831-a9ad-185010bce46f@app.fastmail.com>
Subject: Blocked access to git.kernel.org
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Good morning!

The below behavior is not helpful to me as someone who works from my
home. It looks like the entirety of Xfinity's consumer IP address
range is being blocked. I'd really like to send my 7.5 pull request
to Linus, but first check that my repo is in order.


403(1)                         User Commands                        403(1)

NAME
       403 - cgit pages are limited for your IP address

SYNOPSIS
       GET <any-cgit-page> from 24.127.49.254

DESCRIPTION
       We see a lot of automated crawler traffic from your network,
       24.127.0.0/16. To protect the service, we have limited the
       cgit web pages for every address in that network, including
       yours.

       This is not about you personally. The limit goes away by itself
       a day or two after the crawling stops, but it stays for as long as
       the crawling goes on.

BROWSING ON THE WEB
       You can read most of the same repositories on a mirror run by
       Google. The paths are the same as here, for example:

           https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux.git

GIT OPERATIONS
       Git itself still works. You can clone, fetch and pull as usual,
       for example:

           git clone https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git

EXIT STATUS
       403 Forbidden.

BUGS
       If you are a human and neither of these works for you, please
       write to helpdesk@kernel.org. Include both addresses
       shown above.

SEE ALSO
       git-clone(1), git-pull(1), robots.txt(5)

Linux Kernel Archives          2026-12-22                           403(1)

-- 
Chuck Lever
