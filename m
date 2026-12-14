Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265255;
	b=5StEiOXx7vSXa3lhdWtKhtXCk3WbcRdjruplJQ3mmxBhl0k7AT4aswtkv/wlb2/7vYeT
	 aWlMFn/+U+ZpeRBFjr2mwfYmPN/HoeqJ5WQFtFxkgi3cxAnH+0cMhqdmWCFl+6eVCXFuJ
	 ssXZcOgKJfMQnj9F/1flcPA+XjlrbYL9An6Ira708lTBfKfWN/59a7SGqsfr7cEhBshie
	 nBh6bEQ0wjRHK66PmOuUCJK0qnpLnwLyv/zZFVIUdrGDz6cqDIrx6tCymVuIsfe0ZheNr
	 gpBPsVGGJy+lJ9ni1GQQP9I0VWLS4Iv01Wa8RlVl8DtSyZ0ttj39+s13PWfTqBYtmhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265255;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:From:To:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XrWDzu7+imvu15PAj0mPuvnN6H1EDvZU1mDyB1eU5lQ=;
	b=EKpPNNGeqJC6cSuoR3RrcCw8vN/CSPi4HO3VzIZaAcSvKYiURp3u4eIqrdszsiCeK+dp
	 EBYydGAQHGgKpdq1PdERJXNWCl2PUJ4UtuHj/rf5hREBNxNuborJR4RgX9F39jVEve6M+
	 FSS3fn5yqjqzY/tZtwrr61AgO251IPGAYamvVKRiOutD/P8dpM1b7fGFUGyAJXUNGJXMn
	 hIoPKkA3/gGkkSB3IhiX3ePhNqO8CBBcAGLW1LpWeFtcemhjfVIpxWBekxg63WvACkfJu
	 k76Y1TG2CF8KQwnrJmAnAOx+jQGVMtl15x4r/5gNDHmngKLA07YnbXxQ9/accVoBLrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1ziAGEG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCicZPAT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6C3606A327
	for <tools@linux.kernel.org>; Mon, 14 Dec 2026 16:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1ziAGEG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCicZPAT
Received: by smtp.kernel.org (Postfix)
	id DE4EE1F01564; Mon, 14 Dec 2026 16:20:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797265254;
	b=WVXOnTNWm/5pDRmGmop5kNWZWFO7XH4VKberA1CgMonduf3btbBz28vrJCAlZ7w7wlNO
	 3vO1kA1fgLpy858hzUZ/W1CKxXzXoepkiEsodyoywsKaT9ZqpSqLY/HLM94xkQtG6Lw5p
	 Ag6QOCi+mXk3Ae2VQINwY7Ki3DllbGnygSZzzEyETd9a1uWmjIBlMhWpT1LuDglnsEdjd
	 37AAPCsVpmkjSKxAiiyV1TAvjUHx0vZ2XJNrcIbzBESHINfaaLTAfPe6jVyw5Qm/1h3pd
	 0kQTavNdxgNdcJG0+vVsIQD+nYiyE5y0MKH+S5/Vm4w0DaVMSUb+s5vtdKD2OHRY7iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797265254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:From:To:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XrWDzu7+imvu15PAj0mPuvnN6H1EDvZU1mDyB1eU5lQ=;
	b=tshqbJcewEJBz9LQsdszz9qf3GYbszbMAVDsMocXlVYXG0nlX8+wMwdZ2vEa5x2ngX1g
	 Xh6xae8GBfFIXgq8prqOZbWCBOz3IsmbMVjrPlKM22sNu5NZmRkPrtx+gWJ/HTe5mx6DG
	 U93EXcyUYkT2JnkcxFrxMZkSCotW0zo1Nkf2irEkatMm4pl8REEjwKygrxHHn7pC3PoqE
	 IkxN2h7oVw6FX0azdGkQLk4YSA7KQ9ce3j4LHrUTTqhjGE4E8BHDAcQsxXbqu+hmZEifG
	 Jnw+WtO3nnpG/ArRpmVxR4ChXrhRYXFy+asH77oTKUK/JSmNHuaFxiQgiQPQEF1IywQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1ziAGEG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCicZPAT;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B67D1F0156C
	for <tools@kernel.org>; Mon, 14 Dec 2026 16:20:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1ziAGEG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCicZPAT
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9B67D1F0156C
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBCSb2634957
	for <tools@kernel.org>; Mon, 14 Dec 2026 16:20:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=XrWDzu7+imvu15PAj0mPuv
	nN6H1EDvZU1mDyB1eU5lQ=; b=Z1ziAGEGGE9e1j9aQa0+hUvjiHjODaCXEcRaeG
	RGqwK7k6Uog++C6D7KPuzrUqM9yXWaunx8gp9bLPqTK0pMHb/y4LhpG7OcITBwcb
	Y555wZYaOK+AJhTqugb4FTXorP2dHSzN/Xc2gT4A+kS+fDcTp2rPxtIJ34jR0QcQ
	HIFFqNlokrTFdghdCTTjLN+ENVd89p2abLNTIypnlBimbYJJNaZhy053sz3K6xFn
	EJT7t+jGAvfJdKeHjF6xqQ+UNen+rHRCODR64FRKIlzr7RI4hBp/+ZeeyHxnakTL
	/uo+YjO4wDoOJ5c3tOHTfAsR4HX6yGBmGo73pAT30cqNBtPA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9pyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <tools@kernel.org>; Mon, 14 Dec 2026 16:20:52 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so1395590c88.1
        for <tools@kernel.org>; Mon, 14 Dec 2026 08:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265251; x=1797870051; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:to:from
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XrWDzu7+imvu15PAj0mPuvnN6H1EDvZU1mDyB1eU5lQ=;
        b=ZCicZPAT9P+Pi1265zLa2fDIaUVqUZwolT/x0GHWZFYyV2m00sJglQDywViAuVLMou
         Ix4U92CWnMycPapCM+JOgFvXcoBSSXmOLJm3vThOIh1yRUJqjDJ1pA0R29YbVdys+LJB
         rSHykmYDBv13I6wjhDLdhV5vmjNDgdt39GS341QbtSgmOI6l0h/EV32OXt1LanWdD7cF
         qYw6hpxQSfQfz/zAssTS9uQs4m98u6yI66Ii9nAB8iJ4Z0zT4uyQV1Vg708mDh+agLo+
         gZ2SCN1BtNGWBGNvrs5GkMGsH6Azu1os8wwu7aXsm1LT1sZT7Tk6DER/fTvgQNf+r7mu
         wdHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265251; x=1797870051;
        h=content-transfer-encoding:content-type:subject:to:from
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XrWDzu7+imvu15PAj0mPuvnN6H1EDvZU1mDyB1eU5lQ=;
        b=wpBX0myfSen2Ay2gzEtXRORD1/Btug0sEpKeKlAtogfj5ooT/kstqvqjWO8ZQT2i9e
         fR7o1846aPBI9+28J4Rb2b5VxlMVVC2fujP3nNEM7bizDaM32QRvpNfrqhL+s0IkQFn5
         9AT0Si/eb57h4HQNN8vR1zapPoIj5dIyKgNpJQqywzdKNemf91egOBx0ah45FEB2cFOY
         xhPh9VrKGm1kR7zASIymSh872doS7VKd5vKr7XXNUucqv7mlxxm5vGR9kX3f4vcajX0j
         N66+cc+8NNP9cbqF4fNR/89H1MYUdiuP1H3p3BTBAMBXvTiomdklh63YMTcRyE4nY9k7
         fvVA==
X-Gm-Message-State: APuU4Z+5E8JNS4B8EF/NucgvhEwgR6J2CUJyNabbrObBYElKij0yilRf
	yQ/VB/UcGfFziRGSak7K5nuyNf8Haugv/KhsAcAWs/0Dvok6UUiA/k/+aI8ru3eJ/oHaYQVGXzr
	buf0jIKS2ugqAWF97UdO6pCIXlBrkNVwlX+SlnmufyDw3m2PsJl9hNDeUly4=
X-Gm-Gg: AZFdTZc5bdRw+mpO92rJDRanQPUjSftW9uLRm7AdsKOXu7v9zmj2athc56DkvFqXuw5
	tfCjFruqp2gYINUsE4pNqA8nj0ul+91YE3+9UtQ9MTPLyW6mXUKcQI9pdf5iOoILZsRifWiaKAq
	C6IYHKJrPiwqbJxNs4GxmBId3eVwlh0ySvNzNlVXrbwnoq3PzYedRj7i4ssPZ1wZzHKysORPvjg
	d81sBklPXF2Ltos3MQX93gM67EPE6/seZhx+EDQBff23aJG1BTdh3B7X9dVMNgeHfVp8QhKivCL
	wy0DS26KkSlxvL8qCaqLb4CQBjxRiGDnJLeTJUu/Jd9D85bSTh0Lhi9b62ExPHZiUCNn4adizKh
	tNXoA0tR7MPWw2gml3d++oKW1HU8i2bDuZZmpImsVEWfWLLo7BlBcaxTlpwZTKhWEsFYUQiOYLG
	K/IlfJ0+r5h5xyMjSNPYUtVviIxmdRMUwKC2UCbYNWkKn5
X-Received: by 2002:a05:701a:cc94:10b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1b621b69d62mr5220209c88.8.1797265250790;
        Mon, 14 Dec 2026 08:20:50 -0800 (PST)
X-Received: by 2002:a05:701a:cc94:10b0:1b2:3b5b:b80b with SMTP id a92af1059eb24-1b621b69d62mr5220180c88.8.1797265249916;
        Mon, 14 Dec 2026 08:20:49 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm22511673c88.10.2026.12.14.08.20.49
        for <tools@kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:20:49 -0800 (PST)
Message-ID: <05a7f241-be66-4586-9097-26e18eacf5b1@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 08:20:48 -0800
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
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: tools@kernel.org
Subject: kgl pull failure
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX/q4xTyle5X4U
 KIOikNMLgDh6PbZjU9lX2CTtcHvzvU0/wtMdPa803WSbOQso5y/Mm1Y/2q0+G0/efbPCWL4umMZ
 DygbgAo30KLTPIA/eRKti7MWKAChpEwS/6bi+Rr6YaPuuIv8ptR4HCg75YrtNjsjTjF3ban7QFL
 KTglXpe6JPdR04f9hHtSiPXsniJ69SLla1Kx9cW2DXppP5f8iYKkMWo/GZ9mm0YzK90uyv9T4cq
 25L6rGWv3DCVVDW3GKZqCxEJTxi6iYYGdtQjNB449NKjCDvFrqsEI3wK3yRFjtAz/MZ4zypF8Us
 tFIsf4mBEsX7450hvRkcUjOrhM3bk5LrSdf1mexQfo0IRK4vuiKpFaT/89rmTWcd4jqeRyJrOjX
 65g2AE01zBsNgxSb7X5QMVwaEuJgUASESwgDOYPEdEhOgP03UjJfP1jVH0gPUG0CRQtkboOb+R2
 18b3grOSRz10LG8baJg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b201764 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=1GGdPeoDW-fG-rPn8aIA:9 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: WP4UIM9haa3zRiHJLGu7hMGguV_CIDS7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX7WMNi5qYpiDH
 cAu0pJqGfNPZTbOYLm018W+1geFx/9CcYBjU+//Gsx2E6vy6lb+zdJgjBSTE0IJVTQGZ+QURMpF
 OmHmcTTy8df/ZqPncij/mY08yu3s3tE=
X-Proofpoint-GUID: WP4UIM9haa3zRiHJLGu7hMGguV_CIDS7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065

I'm getting the following kgl pull failure today:

Reattempting delivery  [####################################]  1/1
Updating feeds  [####################################]  8/8                                                  
Delivering to personal  [------------------------------------]  3/241  00:09:55  netdev       
Traceback (most recent call last):
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 2079, in get_msg_id
    token, value = get_dot_atom_text(value)
                   ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 1344, in get_dot_atom_text
    raise errors.HeaderParseError("expected atom at a start of "
email.errors.HeaderParseError: expected atom at a start of dot-atom-text but found '<1797240895402460774.63e37816fd13@ik.me>>'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/korgalore/cli.py", line 588, in deliver_commit
    msgid = msg.get('Message-ID', '')
            ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/message.py", line 503, in get
    return self.policy.header_fetch_parse(k, v)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/policy.py", line 163, in header_fetch_parse
    return self.header_factory(name, value)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/headerregistry.py", line 604, in __call__
    return self[name](name, value)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/headerregistry.py", line 192, in __new__
    cls.parse(value, kwds)
  File "/usr/lib/python3.12/email/headerregistry.py", line 532, in parse
    kwds['parse_tree'] = parse_tree = cls.value_parser(value)
                                      ^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 2136, in parse_message_id
    token, value = get_msg_id(value)
                   ^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 2083, in get_msg_id
    token, value = get_obs_local_part(value)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 1526, in get_obs_local_part
    if (obs_local_part[0].token_type == 'dot' or
        ~~~~~~~~~~~~~~^^^
IndexError: list index out of range

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 2079, in get_msg_id
    token, value = get_dot_atom_text(value)
                   ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 1344, in get_dot_atom_text
    raise errors.HeaderParseError("expected atom at a start of "
email.errors.HeaderParseError: expected atom at a start of dot-atom-text but found '<1797240895402460774.63e37816fd13@ik.me>>'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr2/jjohnson/.local/bin/kgl", line 6, in <module>
    sys.exit(main())
             ^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/click/core.py", line 1485, in __call__
    return self.main(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/click/core.py", line 1406, in main
    rv = self.invoke(ctx)
         ^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/click/core.py", line 1873, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/click/core.py", line 1269, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/click/core.py", line 824, in invoke
    return callback(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/click/decorators.py", line 34, in new_func
    return f(get_current_context(), *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/korgalore/cli.py", line 1285, in pull
    changes, _ = perform_pull(ctx, no_update, force, delivery_name)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/korgalore/cli.py", line 1244, in perform_pull
    msgid = deliver_commit(dname, target, feed, epoch, commit, labels,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/korgalore/cli.py", line 615, in deliver_commit
    feed.save_delivery_info(delivery_name, epoch, latest_commit=commit, message=raw_message)
  File "/usr2/jjohnson/.local/share/pipx/venvs/korgalore/lib/python3.12/site-packages/korgalore/pi_feed.py", line 583, in save_delivery_info
    msgid = msg.get('Message-ID', '(no message-id)')
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/message.py", line 503, in get
    return self.policy.header_fetch_parse(k, v)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/policy.py", line 163, in header_fetch_parse
    return self.header_factory(name, value)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/headerregistry.py", line 604, in __call__
    return self[name](name, value)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/headerregistry.py", line 192, in __new__
    cls.parse(value, kwds)
  File "/usr/lib/python3.12/email/headerregistry.py", line 532, in parse
    kwds['parse_tree'] = parse_tree = cls.value_parser(value)
                                      ^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 2136, in parse_message_id
    token, value = get_msg_id(value)
                   ^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 2083, in get_msg_id
    token, value = get_obs_local_part(value)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/email/_header_value_parser.py", line 1526, in get_obs_local_part
    if (obs_local_part[0].token_type == 'dot' or
        ~~~~~~~~~~~~~~^^^
IndexError: list index out of range


