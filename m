Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627247;
	b=0pCU+rYWX5Ajn+ocKBb/RYgeJGhf6dgrVJLDONDVIhsECqXLm65H98h8ur/H9cPiwyEI
	 0Pc4pKRLejP4IQ2bd8sb4geWcoNPN6beSliyfw8fyg0tHBG2R11H4LDE9RDf5yGzSAKsh
	 +uvoFJbBRT3dkZzSb1c2eSWEjI9c1v0PH5phq8KJC1UhcMh7fwFFANlpF9cuxD5XNVbBr
	 4CRaSEML14jqLRCB/9PIHP2IdeOgWfqLcxI1dvCJxTJh5Qtc3TeTxNn9PQpnwqnOEmLuX
	 v7is6bb9go/xp5Ag4L8kfcqEd93vorGU6C19AsapwECGzkWAALKLsCa05WYdKIzGXZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627247;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Zone-Loop:x-campaign-type:x-transaction-id:x-swg-uid:X-Mailer:
	 Message-ID:x-swg-bid:Feedback-ID:x-campaign-id:x-client-id:Received:
	 From:Subject:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:
	 X-Bm-Milter-Handled:X-Bm-Transport-Timestamp;
	bh=dgjkBHwQM3ycBAvP0MQpJIPtI25RhbuScQf2W6blQQM=;
	b=x4JS4I2UXByqImRcmCmUXNmHp63NekmdDptjaKhjj6adW3kNfq+hmM7BHFMSsXE97V+m
	 zhmL47wKcOmDgsBLC2LCUcUepPCkqQg/WObGTiKwzEiZs9bEtzGS6SdCiH9gstjLaH8Do
	 FECXNZ2XNmeVf1l6ovZs4EZ91EKwIPV2DeY2zrbSyWwMGZCjj2jPY22shmZFDKlchuxiy
	 sCAovprUa9jjw0p2+BExKd4tez/bh1ylzYavbBc+4GBQPOej70WyOK6RpTAMQyTzIGb+P
	 lwo5CKqFdzLaGjvuMnrywx8kQQ9KbNP5LJGtmN/feklz6XqZX8ab9/EvVO+dX5EAabA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=K6aPr7BF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D8B606A31F
	for <tools@linux.kernel.org>; Wed, 30 Dec 2026 10:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=K6aPr7BF
Received: by smtp.kernel.org (Postfix)
	id 0B5601F000DB; Wed, 30 Dec 2026 10:40:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.255.28.34
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798627246;
	b=s7ZbSorHobha3b/kX+LijqmjdjCR4gBg3Do3FK0I/urKeUpKXm7cHlcEQZh5+Lb5iGJC
	 PlIfCB/W1r9xI1+lmBUaGZ5dPoZZvER0JH5YAWTpw7ChbBhMAdGMYIt4xhs3liHhwn+2O
	 laJlGJKc7LFm7ewvZXnNUJ4yOo9BQtNboEiJQJJcfpSOWtRqTkgAGY07XF47ESDaEiVlR
	 i+MlFAYu8zdb+jJfPwGqDRFCS7ai9yUV0Kbx/kS6wOrdo2+2LWn+eV7yqPPwqf4d6/Vbr
	 rHhVGXgvsV2kzWO3Y1lNmU8dnTqcU/P40n9IdnCNX0ajQv8aRTBOQDGR6k1MlCRgDQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798627246;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:x-campaign-type:
	 x-transaction-id:x-swg-uid:X-Mailer:Message-ID:x-swg-bid:Feedback-ID:
	 x-campaign-id:x-client-id:Received:From:Subject:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Developer-Signature:X-Developer-Key:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=dgjkBHwQM3ycBAvP0MQpJIPtI25RhbuScQf2W6blQQM=;
	b=IQ6NuT8HeScJPG2w6JFshvmPyIMwYr1ltEYrxHsxV59cmWNCEA5pF2laN0vXeH6sBCYK
	 UE4sbxgj2k9SR9OIe+3DKKjOR8U6NteaIqTJAfS16tMM8DO6cBIkO/lnS6LZMl+P1uKX9
	 LVGDBczJyEPXTKXm+W9UZKAuhqq8Gj9r9gQLFtHrcfM/KYO3Dsdg2YUkQoVpJrGX1xR+a
	 q71edGltRNtFeczYi2y0rxb41aeKTyzP5JjPE3Rtu1NTfGRYjctFuWQnbuE4OCgO8/8AK
	 /senwtsPlysSL35U/NlZRmG1CypY8VN4IXa9p2CfZgDCzbbMmR+eLCWh2fvbXw5F2aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=K6aPr7BF;
	dmarc=pass header.from=vates.tech;
	spf=pass smtp.mailfrom=swg.vates.tech;
	arc=none smtp.remote-ip=185.255.28.34
Received: from prod-mta-13-01.swg-srv.net (prod-mta-13-01.swg-srv.net [185.255.28.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C87551F000D9
	for <tools@kernel.org>; Wed, 30 Dec 2026 10:40:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=K6aPr7BF
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org C87551F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=vates.tech
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=swg.vates.tech
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=dgjkBHwQM3ycBAvP0MQpJIPtI25RhbuScQf2W6blQQM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=K6aPr7BFYDXw7O+gSSI821psk3/hyoBdt7OAqkfYhd5iFEfXPsnaZ6gZ9PdXrnVhN/4UBub8m
 1p4KQLTknVPE1j0edED4g6SFJMWqmiP+CLUiJjuETBG0BpVRFeQFAAd9SbqEOOJLuyM338htn4r
 tCLliQD1dDkfzezFlt0FI7UQ+yAkBtj2Stvca4qJsZ7vwyPu7huULAuJbSyBfRLvyTQTaaKeuap
 gQw01FPr/p+t0rDeeAA145erxpP378F1HLGv9ApGqz5a3pHXwslvkz7Tr8NgKG+mw7hizlF2HPW
 7OUNVxSeLkMkGSpKrwMeLddXnM8H8t850iOEt30OCAzw==
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id 1a2c689b5550004b69.001
 for <tools@kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 10:40:43 +0000
X-Zone-Loop: 7c619339ae3e88ee65139bf3a18e7108442a18ee710c
x-campaign-type: default
x-transaction-id: f81b1a7e-75ff-4dc7-bb95-1de4d5e295aa
x-swg-uid: 01-457bedfa-5a53-4802-8867-a710d82e9ab0
X-Mailer: Sweego
Message-ID:
 <1798627243.8631fc262581453bbf619ec5b2062170.1a2c689b5550004b69@vates.tech>
x-swg-bid: 1798627243.8631fc262581453bbf619ec5b2062170.1a2c689b5550004b69
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr [2.7.177.32])
	(Authenticated sender: baptiste.le-duc)
	by mail2.vates.fr (Postfix) with ESMTPSA id 7DCD192003E;
	Wed, 30 Dec 2026 10:40:42 +0000 (UTC)
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: [PATCH b4 0/2] review: tui: allow to send only some of the review
 emails
Date: Wed, 30 Dec 2026 11:40:36 +0100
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM2wrCMBBEf6Xss8E2Fon+ivQhSaftiqayWy9Q+
 u8m+jIww5mzkkIYSudqJcGLleeUS7OrKE4+jTDc5062tsfGHmpTILyNIvU5boiLwcn5AbVrbXS
 Ujw/BwJ+f9EKhpe6/6TNcM15shQpeYYL4FKcyzcIjp/3d6wKhbfsCuW9+XJoAAAA=
X-Change-ID: 20261230-review-send-select-e98afe0842c8
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798627237; l=1958;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=iuSBb/ky0s4SeXa20mm2aP2DX3RhPuQL6D5ht+haR3Q=;
 b=oPzCxuk/DJ6y0atLLmTOD82rjykq9fkZ/b0wE9PdyHoW+Kbtf/pfe3zvEZwErF/Rzega2oUNg
 qdZJZSRXfYqCrlVB95VJzlQl8X4FXOkHVv2dazhRsoPnNS9rmqCSh5H
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798627242586

When the replies to a series are not all ready, the review TUI can only
send all of them or none. Sending one of them today means saving the
others elsewhere, discarding their drafts, sending, and then restoring
them. Marking a patch as skipped does not hold its reply back either,
as skipped patches still send theirs.

I ran into this with a two patch series, where the reply to one patch
was ready while the one to the cover letter was not.

Make the emails listed in the send confirmation selectable. All of them
start selected, so confirming right away behaves as before. An email
which is held back stays an unsent draft, and the next send offers it
again.

The first patch only moves code, to make the second one easier to read.

One change of keys to be aware of: Space now toggles an email in that
dialog instead of scrolling it. PageUp and PageDown still scroll.

ci.sh passes up to pytest, which gives 2910 passed, 18 skipped and 2
failed. The failures are test_real_smtplib_against_local_server[data]
and [recipient], which fail the same way on origin/master here. I have
not used the new dialog for a real send yet, only in tests with the
mail delivery mocked.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Baptiste Le Duc (2):
      review: tui: split the email summary out of SendScreen.compose()
      review: tui: allow to send only some of the review emails

 docs/maintainer/review.rst       |  13 ++-
 src/b4/review_tui/_modals.py     | 172 +++++++++++++++++++++++++++------------
 src/b4/review_tui/_review_app.py |  70 ++++++++++------
 src/tests/test_tui_modals.py     |  84 ++++++++++++++++++-
 src/tests/test_tui_review.py     |  35 ++++++--
 5 files changed, 284 insertions(+), 90 deletions(-)
---
base-commit: 106ec9d7f7a8d9da96812dbd76b66e936cb35ece
change-id: 20261230-review-send-select-e98afe0842c8

Best regards,
--  
Baptiste Le Duc <baptiste.le-duc@vates.tech>

