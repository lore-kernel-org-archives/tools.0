Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222136;
	b=yRWzK61xcY9kurl4dmXcdQbhQ3NL4KeThWh5Q2UG+pjp9xRZjYFZlbKdaPXTP0VpZGec
	 LesZV4LV9ZEl5PzCMYWJSxBPZzxTXCPoCSB3RuuiUE/QZNK7Dvxbnxkj+i0J0Gq2WOvwy
	 ScS1JQdaJeor1lPBWaBr0Ym8WC2E7/Sn7NkFLL3G5pD+7NXhWrpkqKB4GE+sbLROt0VkF
	 MEH0IMn9VQkXbw1RsjsRCNmZ9N/qzgYQg1DFkDEyM4lDK0Ycnq6t6aOd9v0T8JYHjQE1/
	 +2p8ZN6R6JVVozYXb0mSIa3t9RDSWCH3u3ETNQgxEIRoQPpHqr11rlMNvpegEUMWBBA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222136;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=d4de4tosc100+IXGQOOlpEuPeTIL9iTctaP3ylOv/a8=;
	b=ZoGeKZXm29B3LyyfhQous9EiPJQsYR65bsyESPqKgYoagPLbfBsdAYx/WaCiQNaC6wL/
	 0e5+oSSka6PS2g32lWRcazTDKfvuu8H5t0EYiTCLwYPjJ+OTbGFGznT0XzRcEAd8M1W4I
	 KIrSQqXZ7j8qX+Z5Nrlo+4YcabrcDGJZItnrqreAtZNRHJyA0MJHTuk2E6bm6KI78IRTj
	 55L6+qfRpRUut83Q2pkE8R6ZEU4+PFAyCzzh2mHijcyxm/wk+GnLQWywGNGW0lorLGhoF
	 z6KW/9G8n0kwUvCQzm3fER3HUixpaUVhv12utdbUS5zHrlwwUuMzFeinP9Qi3LYRDcg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qtzZ7mKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0A1606A322
	for <tools@linux.kernel.org>; Wed,  2 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qtzZ7mKK
Received: by smtp.kernel.org (Postfix)
	id 3D31C1F0092A; Wed,  2 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.25
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796222136;
	b=DK56DkidQtbX5sanb1RgZwhlF8O+N3ZMjuESTlSSS+09FR/WPVnfuz9zVQ6pH9iXe3Eu
	 J0OiLLiYTeOaAzRwpww6E/OSp16QxrCby4Sbj/UVBfDEYuaBXYDhTv9ZIW0zMxeIiPHF6
	 noAVAneZw/Yu1FnMUCQXj7I9phH3hGhthWfXg4nKkeblPlJSMEBuvMWsNAaLJNfhWkhYH
	 GtljZds5RNXDXWds117tlI9UIMCaROArnpF9EYsKaXpdx7xHmXL9RM3dCfI9XbFVmvyRM
	 kbH4P31jeEjNKPSsIPlmbyRlPNeK2iLOkmXYKNwXlQRvDZerKEH1n7FSWdRhqRV/PEw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796222136;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=d4de4tosc100+IXGQOOlpEuPeTIL9iTctaP3ylOv/a8=;
	b=coX1dnIxMpQcKUAxl2Z37j13OLLhYJ02bc8C4E/BEtj3A6+I6zxy14ao/VKvD6BXGQlw
	 RBDwmMK+j0FFVm25nfqsdK3oJHohOlbEw935a16qQoOsGzXhDF9Dbo9fYVTiWbvdqiteU
	 kCAHisOEoCIgxLej38yUyemBUIV8KKgJIIGCxXsbC0Pz5ZlnZaE/XvYxB47UxhpUErWbb
	 tEbfsPYpxSKWziV1zWcLVs+b5kOoYA/aQJcKQeLpKPTJV6xJ/e0Lk0gcWZJlP9xD/pOvM
	 OKoyV115C4zkRWSWYDYzei2aIab1m+VfCEgjXqbCfCEREGFgp6DwIYZDvnI4UZbsn6Q==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qtzZ7mKK;
	dmarc=fail header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.25
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012025.outbound.protection.outlook.com [52.101.48.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41DAC1F00896
	for <tools@kernel.org>; Wed,  2 Dec 2026 14:35:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qtzZ7mKK
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 41DAC1F00896
Authentication-Results: smtp.kernel.org; dmarc=fail (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Je1RjLu+nsB++pGLFNpI1RV5tBXRY4JPb6p/KiV9Hse1BW03Hhu3q4jX5l1Gx30z+P0E3RlRkYWsPXwakQR3zCYErNe5KEUFh/Nz5Sx4arMvtCOL+hykxk9xv6sjXedX7vE6zdUwW3PRT7D2hxcXsXw/vo9kRtFnf1CZBUwKjARP9bmlEOs4m3OOCx4a6O4xwvwLxYOxe0wXnk9jhwrQKfAQsOh896bYVzcs+F4AmxygDWPS+GAmO4KDkmhFbgRmLjjt6En+TLIDmoJrcQP1cs/+qPcb0Qw6J8m2XvN0A2tkeYuiR6WWRMkGr4+eRUtMzfILzo1ZEPrKe0jML8o1EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d4de4tosc100+IXGQOOlpEuPeTIL9iTctaP3ylOv/a8=;
 b=JOtyDpedOaZUpsN18a2uIWZnMQSR+yVaSO0JNljwFnc051ndWFJLPC6EIllJUG0vGVaGkF/lEyAtTZvyzwC4DHZV/6Z9mCGd1rvYZchRkUXRl0r0ZdSD3eItra+zmY4HOeHAsUVqR5rlYMEPrR5qj0UzCNx67zPsSJbub/M//d84YrQUT0FDfw3JhMaDYej8LWlwYixnhJJVx29KgqxuAq0eKP46TbmwDoHTSx6IFvJKkZTkv1VtjkwBY0wFS9mHTG/KRDqzjYfNnioGfViEY7Vyj/x+w8CTI7PZ41Kfc3mlyXcsG7w/37aDGxoAqhfME/W+jGCU97mPfO3+kGxBuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d4de4tosc100+IXGQOOlpEuPeTIL9iTctaP3ylOv/a8=;
 b=qtzZ7mKKfPlroggM8+28t9r4dcqEktmHhtlIvLMpA1oMZSnMoZaT7koZu7EWogqMMkVIVRYIz0Dhbn8THrVQAon9HchjAETVh0Hme6MADNzuf6H9SCso6Vfv3WRciXQmGByulg801+BYTH4lK801xasgt9rmHq0z12YXqcAmjEnOH5aJfmnnWmc4z+9YNuNLgsxMWVLo149tbJn4CHNe1j3m9Z3qxd5bVQoGSy8aXu02vmnebEdi8sqZyGJTgo8bk6q5A2Pifi1jB6K7xlatMnPzAME2c2qTIrSXPrzwvzapqCzbJsBbXD7mFeLY7gWpcU2cCdjvYScR3en9UUmlwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DM4PR12MB5913.namprd12.prod.outlook.com
 (2603:10b6:8:66::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:35:23 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:35:23 +0000
Date: Wed, 2 Dec 2026 10:35:22 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: tools@kernel.org
Subject: Re: [PATCH b4] review: Preserve waiting series without a review
 branch
Message-ID: <20261202143522.GA1283721@nvidia.com>
References: <0-v1-e6b4f8140fd7+20c192-gone_fix_jgg@nvidia.com>
 <179570929474.2978564.13664564585725620400.b4-review@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179570929474.2978564.13664564585725620400.b4-review@b4>
X-ClientProxiedBy: YT4PR01CA0503.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10c::21) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DM4PR12MB5913:EE_
X-MS-Office365-Filtering-Correlation-Id: fa673c9e-818c-4aa2-985f-08df50817fc2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|6133799003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	JgE3+gLd+GazqETJCrqjOio+iqUPfMyN8QrNiAJLB521UVtCvumT3kSE2t0slJHIGt+Q9qupHuFCFj3dGRVQOlnbUMoBbmBUTBxi+S0R3gGt+6wTQHnGHzMBmavHC2w0aQXBfC+rW7uw0xicSGzUAAJAKz8bfidHrxajz2nqkre0LU1i8ACzvhYJKCr+T3jnC+tlzvaK93J0kW0Zp87qZmlT7GK3DdGLyPKlvqXUTVMYzIQS9BZdt1QNl4yB2PDtaqY5Z3rcSymhHRqSuB0o7FZRnsAOBSuot9oBK1UZp92c1/vUuryBA7LsjNVwL5/QHtV4O7bHWXq7tkOTg+NbimXKDtjosoBcSyu+YRd5U7tLrO/k8luOV3qv/fECJtgF7x5cwbJmkbGK96x0Ld/N/xV3EWx1Z7yFOES0CcFhYu5x/0GgIlUz283WVaw6Dto6mm2Mb/7uU4zDYZl0+q6zxVcBm+wVdcLq2WzdZTiOofyQ5V70lulC7ORVX/h8kbGKSlH1lUw0V2s1BijezRSqGmBgj2+9SLiu10YFO1IkFVi/ZylWFFHWtMZi9lU3MgTIDzEAHpwyxQKV9vI0aas4OVPWQ/PF9ayAMj3ioeWErLJPIwKcSpQA1t+bPPWhOMJgmYqU4sixEVh58JisyfTNf9UTsAO7pSOAQ1avn0oKInQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DgKe3bYQVnDQOt8t33AZteq3Z0MML+RukdDh8L3FOEpfDchq+Fl5uy53/Elw?=
 =?us-ascii?Q?zJcHtUAKfznXVnoumSgLbIo6rZQ29hNq/nzrVlDSB3ASx8Pk8SV/9QNJC3rZ?=
 =?us-ascii?Q?kIbWUHgjE/joLuvHqleGFRILildnPVDJWqVmGXq2e/9l8VvMtgWD2P8utYs9?=
 =?us-ascii?Q?dKZkSOnQmcJw3yzUs49lGWra8TqoBdr7Rw5CN7AaBIZbjt0mfE8V6AxAkTJK?=
 =?us-ascii?Q?0fI7ri3kDgv7jd9PKDL27kGQQ6DP/4W8DJxdy25NQm4HIB3/lZ/OGfxL986C?=
 =?us-ascii?Q?6p6O5mszYQQ8DJ7iPZufDrU+CV5ovQ5yv6sLfcw1i7r0Z6PsA+Izur6FFsiO?=
 =?us-ascii?Q?vwmg7Gh779bqZZ+3Y8SRQ2FTSHMkb+T4+67WIf5EivQ4FXG4r/Ck5I6MvT/P?=
 =?us-ascii?Q?BM4phhZZrt7PnV0J7WPNAIxH24NJ81MQgw8+SyGI7Ms0B1yTFYizGCDrieeQ?=
 =?us-ascii?Q?3n/859Tdm6ZqL5zrAZEAj4HrTNGGwJGTj3F6n7UPDy3lO2ax9/yjRMJrb9cr?=
 =?us-ascii?Q?JnSzvCnQoqB4sTwUhPCRUQgdgi/huCa+KLcAzZijy7u4DNwffVIHWF1tuSP9?=
 =?us-ascii?Q?MPzzDC/fsGez/qJtQhKNpIEVNu/rdOOHzKMsct79wT9NB69ckWokBd6h4oxI?=
 =?us-ascii?Q?Klt3IhIULwwlz/bLe/DwgUvjHZefrcpFrfmiYaSJOthkVz1W58sk3BBJLepW?=
 =?us-ascii?Q?+EIzY0cfaMmzqWStbHT/VxAzXYqBUmoEadsTjuUfqCkaJTBG6jbkK9KlEG6s?=
 =?us-ascii?Q?nPB29ufaH9w5FBD9aRZmFplTcndJyfDfxkw/PEvIfWcWZxPR3iuhWJkn9DVC?=
 =?us-ascii?Q?JU5qAIQySe4NVAu9LMtA6MdoKW9m3uIRyh/Q4oRM+5nhaZUMbsN3UmRa2E0K?=
 =?us-ascii?Q?SN3LTsUMrGdaCFq+MaIr6XHDC0bpaCQYtazELZr+FjldI3+bs1yvjBQH8tEM?=
 =?us-ascii?Q?6ieR8N5/jCAG8zOAK9f97mJWLl0Ap7eR5mAZcHTPCio7Gg9IaMc6n3w6OOav?=
 =?us-ascii?Q?u9LzMXAo7ynnfvRM0B7ozqyb3B1Ra5+2U34EaY8V0Y4zu0h+67jPonR7H2b8?=
 =?us-ascii?Q?SD3pHfLwOgMb3zu4CJTs5G7DJAWaskUDhRk/YM1+eRNOA9rsU1uJaa5O/kFd?=
 =?us-ascii?Q?uYvJDnKE+bjBN4cSHhdWPXl3Y+fkKnhl8/EEmD6n2G357/CfXdpCq5tazSVm?=
 =?us-ascii?Q?f/FFxh3IRd4NlYWezRgYsBe/S11+412yHt7rTvm2H8O6nqkEpcUTkwi7daIS?=
 =?us-ascii?Q?1hcyd9vVudWaGCRmzdhpY+orsIkHpVj8VjE9kULgi3+YrCVxnQaTB+uwGVCi?=
 =?us-ascii?Q?vEXHpqCB416HvCWtZ0auXVKT2qaiN0lq0UEmOXqhS++ZVPONOGWvYl5GKQcv?=
 =?us-ascii?Q?JI8O5RnYHnwUa9jB7ZUlFxJhakQXQlUXTLGG9N56O5VR5QaW/M12EF9C3vxt?=
 =?us-ascii?Q?GShhsPgoVCnAS7VPCEr6mQcTKMsfmWOxlNERIeB/vyNgDKkL7bBE65Cfze5T?=
 =?us-ascii?Q?eByOFGTXbXjg3Q7RUWiFtZ9hK7Jia1DZtML07GYHA/EzqPYxKcFm97QTV4FG?=
 =?us-ascii?Q?9djSLpN4cDPxBz4YFnGhxmExMkI/gd1RW8nQWKefGbMfNtd5UgeYk6jBXjva?=
 =?us-ascii?Q?XZAzMRY5hLDSP0cCXVtlVqpXUkahIbs/xXg8Z0zzZKJOjWQKJIiUr8p9DsiZ?=
 =?us-ascii?Q?Mp0mMwii4AHz/w4aTxUOo0dvMGWYZWb5i/RuwksFC0n/RDMa?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa673c9e-818c-4aa2-985f-08df50817fc2
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:35:23.5401
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5WvEXEh1vB3FsZbXcM4YJebNfQ2jOiVVl3HdJ9pVedhvggWmYdalrBvXBYSIhJjO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5913

On Thu, Nov 26, 2026 at 04:08:14PM +0000, Konstantin Ryabitsev wrote:
> > A new series can be marked waiting before a review branch is created. For
> > example if something happened on the mailing list that warrants deferring
> > reviewing it until a new version.  Full rescans currently treat that
> > absent branch as deleted and mark the series gone.
> 
> Looks like this was already applied as 3dc3f091.

Yes? It looks like you saw:

https://lore.kernel.org/tools/0-v1-ae4a80b77311+75402d-discard_review_jgg@nvidia.com/

As a series of two somehow?

Regardless, thanks!

Jason
