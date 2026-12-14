Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272912;
	b=f3teqt9wwAZE0HCZJYOdTEvkemPafJnzNk+z7ours8IYeodLftBQLKmPSBHe5FM4mE7A
	 51aHxIadY6o9hRMTjBh/8su46l9ZdAVcqVKNqiCWAcl5gYywXjJDS3SZP82Xvx8YBVNQk
	 Q8DhuBnpYjl5BhmRhFKabeK4iEaPcKvFBe2WIPgxmzEQqryhsVXM49bwo2sDxJbLGfk5G
	 o+bNLoEwzx30tZkXvqaXxgKe/I7uMV2SUxyRd8EIPKeMGtnQCKWNWf1nhqyCZ4jQ+40Om
	 QrAyIemIp2zO2KfElZhtjMN85+vQqJqdF40FCTngUkzIg6AFdiUSvOCb81LKUckVOag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272912;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uwyMjQxL/0zAOlJe2bLxzNJvNq2AmySs/nGJYnKZB7g=;
	b=fM++p4a2eU9ewGwKpMve1hKU5/pLG+TtYHWlVOjJqGHXxIN6CDHHymWz8FbnDZvpaQK6
	 DMTgJSJPzgaSZwjww0WE0Q20s5IsRfO1U4c2wuJfq4lfcLhvAU17zc5uNZQOu34eYdKGe
	 xPGqxvVPgImWyCyRa79EbuWXDx/qEd5SPiiDgF7k6iQ7RH1/tId4jh4sWkYIr1pPGgRRx
	 Gag0PdoJJxKdhc06SYTPAneQrzZ35d6swKQ6aTJcx5EsxFYF1rDGbkmCfh054g0JURdey
	 iph++Ym9GAk9jm8NoAgyTc+iXQRgvkKOGenzgWDzTZDDKjlUEdW6ANaYlHnVmXN8E5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4MNpBeT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3A+ejkY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5B5606A31D
	for <tools@linux.kernel.org>; Mon, 14 Dec 2026 18:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4MNpBeT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3A+ejkY
Received: by smtp.kernel.org (Postfix)
	id A07B71F00936; Mon, 14 Dec 2026 18:28:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797272911;
	b=Xow+IN/JX26tqBSRfPsBoSulV9vNV/5Bi1Q9izJsde9Rf+3XpfUJEveNfgTlesElFqsI
	 I2HxyDIw3BhMxqo2XVe6TkgKB5JveVMf/EzM0vWCjgErMHheY1qZYoBwEYAd/L5SYDLBX
	 bP2RARLmpWJZeqVaOIUiAXxJWFJwXblwq7AIViSeTGg/qyNLyFgUJvOuyVvqXKlyquMrB
	 X2vuC4SHUGSK0IYp1wLkBev5I37O1jKXYhUKFw2b2fYGFThPRGYjhHns9ZSgQ4XXlpR04
	 laWG9DUp86BSgXSApma2hzgEEvrCeNC5ISTem+lJzDFU+Br9hUA91VntB0sUdZZbD5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uwyMjQxL/0zAOlJe2bLxzNJvNq2AmySs/nGJYnKZB7g=;
	b=ws1OrvySsfYq6colSS2Ojj8/aEmwPlOpXtyijdYyeWP1N9xq79UIblh2+l3+a4MyGElr
	 9WA5NhkFOsutpmtsyrmKWPfbYswi9ueXoJPm6ssFSr4n6siwaT/gz2/uJM2nPQSCpQvS/
	 Ej8b8BTzF27CqtG7soS6+0Sw2UTerZ6clz6weoPyi8DuCCUW7gr1uk6T/5ZQO346yB0VV
	 igWSpsY/VMEpLsZhKV0b143FKUAfLEEm3WTSU3VICVKxFqBqen3FXPWmAL/yZDMRpHaCy
	 vWexDVs0ATAKsz6ovmLeJvAYFMqby0iXZaqEzje8XSlP4KQDszLNM/Y8CZbPmTVuKyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4MNpBeT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3A+ejkY;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E99C61F01564
	for <tools@kernel.org>; Mon, 14 Dec 2026 18:28:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4MNpBeT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3A+ejkY
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E99C61F01564
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB0YN1464984
	for <tools@kernel.org>; Mon, 14 Dec 2026 18:28:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uwyMjQxL/0zAOlJe2bLxzNJvNq2AmySs/nGJYnKZB7g=; b=o4MNpBeTWNly8hhK
	YnCZ6cGPtereZKFCcuGfxnJppk8jbMBImCWgiqRm+y3yMz/dHwqosaMuyIOTB3h1
	o4K9h+tcH8zBYB9jDlyMyRfDUrCh9dcJoWkv0RG8IYuE2dbFUAlk/HpZO+X0V/+N
	nRYYhHsQSrt0uTr8U2hcwABY2LZ5sOFtIce7LJKh4pd7mCNP3NowSlYMVFrI0urH
	WiLmEYM3DY8jZ1MkfVDl9fJkypwdpvV8WvqDcKS6ikn5gTkurxu+Sr78RVByfNgR
	X331jdxAYgDzhmwwrNUOkkESEvVO9eiHPM5fAi0sEHKGE8ibiFfeG57Pl56igCPe
	zJbWcA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpjcms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <tools@kernel.org>; Mon, 14 Dec 2026 18:28:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so11095851eec.0
        for <tools@kernel.org>; Mon, 14 Dec 2026 10:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797272909; x=1797877709; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwyMjQxL/0zAOlJe2bLxzNJvNq2AmySs/nGJYnKZB7g=;
        b=S3A+ejkYFrrnDwBDKBryQILT7ESDjWXcJBKaBGBaZ0KhXJNvLTLlZITuaBVzU3fkFA
         8Q96Ya5qkafMDFAOS17Rn0erQZW2OqGvvVXRNfuTHj3ZglO9w7WaMNBM4GBg3Z2nkbmJ
         V1my6WltEzHfFa3pdVBANX99Td1xKUqmadlTQBQ8idybAL0Q6xzNzWj/MGOuXVLC+CYD
         iAvpgxSEDAna+WRjhrLztGxycjD2W6G0ViXkWskn+ryxxg1WkzUdrD5LfDow5mWS85qZ
         iHq5ZJvAuAv+L89XMIU2MhzmtHzPc+eef9cqeeje9mVYAL/sxeVLSYGA4XJ2E6j5akeZ
         mu1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272909; x=1797877709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwyMjQxL/0zAOlJe2bLxzNJvNq2AmySs/nGJYnKZB7g=;
        b=SRUTYcJtzrG2NAyIyxskRq01fd4DUO4PT46wwilWaXuMNZ2bZ/6IueRnD1VH5P5O3/
         Z3rz6H7CSrOjmuG40XLmlStd7ZqltyYnT8ApcOLEUPEOtv/bkPnqOIPkOLPP9trRBeyD
         wihkV1CuI15dqKFRGbOleLA1e8smDtCGfMZD5R6wkev2b22YjtNLTOsk5BtQ+2T+Uva1
         HoQnOxRbRkp+1Vml/+35nBy2R4joVknUXBkwLmJbUVEtNXjD3oPu0R8z7cp8rZ0ArDdQ
         dH5V/W8fOmqaLiX9xvpHCR+WnS98OKAnRca0q/6GUy7Sjtok7HWMcweCNmwbe/huBqVG
         9dUQ==
X-Gm-Message-State: APuU4Z80QxpEJhOA7QF4+U/Gh89VpJvooSXHoIrJt1Wfo1QZ4u621x7j
	K2hZ4XxUjrHrHkSt5BGvwyuQw02Vem1b/Q0Q6/dY3Xojb/RpOmBlfsI+5X0tgtKeXUP9/72Tj8s
	5R/WwCPdFJKcEdmiAERFg3HoIpwq2J3Ph2qoAIU9jeYmNb6hXZ1tXFGK6Pbc=
X-Gm-Gg: AZFdTZdTRDams3axTPR3L8n0dnk0MyCrW0iKAzU0I/kZcuk2hWWwnwliZrCUGtlkSdT
	Sd8E5iJrRsInhuNhVTGKabEWne70oeFutVxDcUTOO4lWU6Pa6woYO3ACETYVgmjzMPawuI18s/P
	5MQd8+LLk2R7s9r5pnQ/YOqXgEvafg9HeGqUlfbQS+fAysOcqIC2Gsz6ESPteYsxSiLsitguMv0
	WH/pEcMOcuPGiHH5zv+bqPxbhAO4r38RK7ozpYl3rhTkeVlWMJCMRcfLrtY1VOpoFVRnKYAPwTi
	MK9E3Qcw7EwOCAN2UfhmFGn+adVfx4ebDiRmxAE/TmNfw7ZDOFVFrFyjL7LqYTNyQaiyD/Bl7+o
	52s4A1mVNOKpms8s4StOCSLmQCYaaivOBI/EgCAfQQMYl9GDUoEDmBS1w1DhDBCzghqMC9qhy5y
	5rZveSJU7vb6DYxxW1XY1X2AZJQ2viqoLC+mDA9n0=
X-Received: by 2002:a05:7301:9c81:b0:378:314:4042 with SMTP id 5a478bee46e88-389fc937113mr8577248eec.14.1797272908452;
        Mon, 14 Dec 2026 10:28:28 -0800 (PST)
X-Received: by 2002:a05:7301:9c81:b0:378:314:4042 with SMTP id 5a478bee46e88-389fc937113mr8577214eec.14.1797272907747;
        Mon, 14 Dec 2026 10:28:27 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm32192973eec.10.2026.12.14.10.28.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:28:27 -0800 (PST)
Message-ID: <230f8edf-a609-402f-bdfc-46444cfc7040@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:28:26 -0800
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
Subject: Re: kgl pull failure
To: Konstantin Ryabitsev <mricon@kernel.org>
Cc: tools@kernel.org
References: <05a7f241-be66-4586-9097-26e18eacf5b1@oss.qualcomm.com>
 <20261214-adventurous-colorful-kelpie-b3a1c9@toolbx>
 <20261214-outstanding-tidy-wallaby-5b44ec@toolbx>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261214-outstanding-tidy-wallaby-5b44ec@toolbx>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX+bpW/VXJ1et7
 1z5FgGB0X6rROVFx+U7GBd0E5EiYd1r5MLPSjLtmwtdDK84f74tPn7w94yh/TmZYpcjAmjBpkuQ
 GAEXb5BZAUF3u6JW/GTJAQLlxXqUpdcLVFtFgRE7XXeH1WH91U2D1r5uvuObG/uHneN5/LUOAs8
 CcG1JmEcPv6Jh3EUoGgRalSMSzZFmKgKdxKXoMngSOWSxtjtHF00p9rPyDctM8rOYVS9UdlYJg2
 nA3adwAfogjRfujeNHJmNXqRUsulOuKHTjsQyjjqMrjeUrb+XgVRwnb7fMfkHc97/rdN4vqfNHP
 cdU1114Ct0b2dw3tRJ/8CYr7C3y/UvVFbpbKyCY0Fe0sg5d5xDUAGnXhVV0hn41PfgVsxzXEiSk
 0JrKpjq/iyiGECS+GjauRUem26x/RddHDcp73w1tQ4LdPPaeN2SF0AkFHCBtje+He4hLYxurrHS
 tdlRUi9aYGiNNksgGUw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20354d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=kZM8jhgI4yQFIQ-pY9YA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: c-xFdpepukSyW7t4kvxc5G5snLCq92Lp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX2AEA5XLZdCRW
 Lz0sawFLC2TtcjzBM5lsjeI9aKEPfyPcQ96bPYrbAXQis2BIIoxJ8UtMWuKqSKdCeImSaS2ayWk
 77U4s760SzzFP7bAdCJCy8/UnrPVNEI=
X-Proofpoint-GUID: c-xFdpepukSyW7t4kvxc5G5snLCq92Lp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140073

On 12/14/2026 10:18 AM, Konstantin Ryabitsev wrote:
> On Mon, Dec 14, 2026 at 01:03:01PM -0500, Konstantin Ryabitsev wrote:
>> Let me see how we can not crash when we come across something like this.
> 
> This is fixed in master:
> 
>     https://git.kernel.org/pub/scm/utils/korgalore/korgalore.git/commit/?id=3bd70b65c4bf
> 
> Some Python versions crash when they parse a malformed Message-ID header,
> and we weren't prepared for that, so a single bad message was enough to stop
> the whole pull. We now handle that case and deliver the message as usual.
> 
> To get the fix before the next release, install from master:
> 
>     pipx install --force git+https://git.kernel.org/pub/scm/utils/korgalore/korgalore.git
> 
> After that, "kgl pull" should deliver that message and carry on.
> 
> Thanks for the report!
> 
> -K

And thanks for the fast fix! Only 434 messages to pull :)

/jeff
