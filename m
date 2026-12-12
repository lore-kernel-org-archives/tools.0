Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075251;
	b=TlGiV+Zf4h/QhZytU/EGek5IV49Eq3vN56VgdQpj0x3j02i17apCM7bl0BbN7CSkgXHx
	 mosX8RnEH+eQG6N/LaEB1C5Pv8ll1bTTly3grxeiHYNIx4PmG8gKflx/AsRoiiPE/yXZ+
	 zzOlbqM6P9AQOLyYwhlD8Wh/EB5sNcm3JEUpj8IeYK8siPZCIhGDWeVX48uMU5zHolETT
	 3Gq+TsueaDsjxYYTHtlEDRxCaLvse6l4kCUtnr5JVDxw2x/19ZWoqqXOzDPOoTIJwQfpI
	 9I4v7waweCeC7+fvKnPAZjBEce2X9MOPXcyuFZ6FJXO47ahi7uW4c3vYQ0u5+kptrrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075251;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Received:Date:Mime-Version:X-B4-Tracking:X-Change-Id:X-Mailer:
	 Message-ID:Subject:From:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qA0e35EMfOCgnIl43rHwnMQqWm0kPwmE3Z9hp9rj/R0=;
	b=fMfGN57oV1W7581Jxf961WnG/zf7PikuXG+eTyIMao+lqt0oCMY8WP0mu05V0LYFNHmR
	 oXuwtl4Yy//w+/5MBC16kL+OlK2dXQzGmU3e4lbBJ3jPAjavNiW+FxQ//qT3I2+rsbxTB
	 O6Y6jw3uy4lybgpimMYT4uUaqO6T38qkZf6PUwI5PyPT7j0JQnTUMdclDoR1PXqHs7nnh
	 YNUPyNL0NMv679Yd7MdmdpCXBb2HQWmKm3Sj4fHu/vSaZHa2gxL+mz6PccHcjTPxd8RED
	 SE778ltXd4sA9HPbxa+fXk7ekJNrYHsYoXD9bhfm9mPGyVkCGvQWX7B7U/7lZCTXVcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=prXtwxGc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BF2606A32F
	for <tools@linux.kernel.org>; Sat, 12 Dec 2026 11:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=prXtwxGc
Received: by smtp.kernel.org (Postfix)
	id DA96C1F01566; Sat, 12 Dec 2026 11:34:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797075250;
	b=bUfes78a7uMpxqGq22PBzYMHfjsUZ8y7DXIEDYdYTfgPqGBUP4yDPIvcsuqbwTdv/Oyk
	 TeX5OZpbhwKHZcYSbWmZg0T6Q0nBwu7FCliMaORaAghaG7IeIQGRmuk+euYb8Yyb55+Ki
	 arnBHAU+rH6JKLRFD59AuAWEfJn4Ib751WxXmkpt28iMszvFjOduqACJsLjLVDFmYLEyH
	 B78rulduETRy9ac/ODuvUEgxL4MC0yH7JxiUXVwLIlBQCWVNv8RzQ2crSG0UMJEhCUkZI
	 5KMTfKNoPMWIFijAtUICLVUg+6VHvsMyVWJ5hDaeVeXSycKer7nkRj5qwxjRiGuHrWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797075250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qA0e35EMfOCgnIl43rHwnMQqWm0kPwmE3Z9hp9rj/R0=;
	b=FrGXuOwc7oMggWcRaw0e92o4IflZVe4YjKPXvSrTSR2Jt4uuI+euMiUM47gjTTjrO1hD
	 WZ8mMMmMWB1n9ldN9RT8OCun4xMa+8mfY0EdLTWR0OOpavFjvoHSziIKfVFrutYtOTN7J
	 thSfDKbDkWvziyhv3xZY80rGy/1kS0QXrLOJhn8B74nZfc/FJfLsB+YAlHVKrLczwN5Pe
	 EGXrGYKd7/n4ZgJMMGkH3iEwaMe5NDaxdiv+tTtfb7ZnLQaubpPXbWjUEraLyKQ5r+OXP
	 EJrZtpBi8OdnTLIY8A/qSnXrlHr7BT8qffQ2uBmmdDo8nwej2ENFXPCMAnbNr1KUPlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=prXtwxGc;
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED59E1F01564
	for <tools@kernel.org>; Sat, 12 Dec 2026 11:34:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=prXtwxGc
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org ED59E1F01564
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55f07466aaso25509366b.1
        for <tools@kernel.org>; Sat, 12 Dec 2026 03:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797075248; x=1797680048; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qA0e35EMfOCgnIl43rHwnMQqWm0kPwmE3Z9hp9rj/R0=;
        b=prXtwxGcp4W8XkoI4YdQkkIyoNqx8tDAvhlOrOhIsK2Z2T3dsrkKwGaarmIbt1oHZG
         VDdua9eBA/RQZR4ROjNKLFKmZj7K/vC3xaUm5gAlBnY37aHQ5WftHCT69/knxcuAWJHK
         S8PLhD7Wo3/pmejCpibDQ1zfiHGVVjfdQrGsazsI8nA5McK9Owo/Xjoo5akNr8b7HuhP
         pVpH5ZghfYQIlZRGq4rKFZcPY8YKjlCAURcTb/NKl0KuBhJIawahRYK/6GKdY6ZpOYMh
         FsMmUdwrojU33rGm4Xnhfb1G2XB9DtdVCRJcYBwGeB5NFLhq5tRxpG4QBXqyPi3c8cjN
         ynbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075248; x=1797680048;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qA0e35EMfOCgnIl43rHwnMQqWm0kPwmE3Z9hp9rj/R0=;
        b=0REuoKFBvZeuI+gfJ7wbOggPmGRIbC9IAQTWGc1M15iTuomcnYjJHIlozpOQKOWYMv
         edc5OAmhUpb/z1QVErQ0Uv1DHu1R3iH2s4qrtSAACcOAwjWLRSZe4THex7npz81X65v1
         c2NbqqYpdp5jHueS+pB+y2F1HZOFUYU6Gk9mpwXIA37rEMF1yseYqwSg0Zu3uAXKLICV
         RnQf4nEIx1V1CqbVVImmAGznmbSc8O1v9TyKF+5QNDbQR+NtSkfTsTpJr1KWaNhYdYOq
         7gcqPmJlJgS6uPLMZg/chcXat/oqv4mvABMdGV9yJ7Vq3IBXZ39Noo08U5o3ezNN4IfQ
         6eMQ==
X-Forwarded-Encrypted: i=1; AL+hErFrk2NNzDIpzWnH3jZqGsmWoSywOIbRzbq0UNJFXYch1PpmUgobDFqGV7GmRTp1l69jIx2Ung==@kernel.org
X-Gm-Message-State: AB4q+uF9wvwU+wynKm/dh7qihrEHNg5BOPQsPuOa6ljqPXfSNgtbO7/f
	V8TcN/SNNNuvt4lluz0H3NxPmpSr2eV09bW7TR5x2HtJ8AqGVJ0KTtnCicCtZg45nLSki1OQ5PL
	G8A==
X-Received: from ejdf4.prod.google.com ([2002:a17:906:844:b0:c32:b659:5925])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:4fc9:b0:c49:bc1f:fe2d
 with SMTP id a640c23a62f3a-c55eddc23d8mr73665366b.28.1797075248089; Sat, 12
 Dec 2026 03:34:08 -0800 (PST)
Date: Sat, 12 Dec 2026 12:33:38 +0100
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABExHWsC/x2MSQqAMAwAvyI5G7DBBf2KeKgx2uBKKyKIf7d4H
 IaZB4J4lQBN8oCXS4PuWwSTJsDObpOgDpGBMioNGUJ2wvNhT3Y46o2r1aW3PCP3lRR5XdBQE8T 68BL9f2679/0A9uL4v2kAAAA=
X-Change-Id: 20261212-checkpatch-fix-mailback-cb7e54952d92
X-Mailer: b4 0.14.3
Message-ID: <20261212-checkpatch-fix-mailback-v1-1-f66fcddc7622@google.com>
Subject: [PATCH] checkpatch: fix --mailback missing SoB/Fixes check
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Joe Perches <joe@perches.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Andy Whitcroft <apw@canonical.com>, Ingo Molnar <mingo@kernel.org>, linux-kernel@vger.kernel.org, 
	tools@kernel.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

In --mailback mode, checkpatch currently exits early on clean patches
before checking for missing Fixes: and Signed-off-by: trailers (as well
as author sign-off mismatches).

Notably, `b4 prep --check` enables --mailback by default, so the trailer
checks go silently unreported whenever they are the only issue.

Since those diagnostics were already emitted whenever any unrelated
warning or error was present, existing users were not able to rely on
--mailback to suppress them, but could already do so if desired through
`--no-signoff --no-fixes-tag`.

Therefore, defer --mailback early exit until after the trailer checks
unless the input is not a patch. In that case, reuse the pre-existing
--no-patch infrastructure.

Fixes: 8905a67c63ff ("update checkpatch.pl to version 0.12")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 scripts/checkpatch.pl | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index b8b64f720191..3bdd19d39b4a 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -1298,6 +1298,7 @@ sub git_commit_info {
=20
 $chk_signoff =3D 0 if ($file);
 $chk_fixes_tag =3D 0 if ($file);
+$chk_patch =3D 0 if ($mailback);
=20
 my @rawlines =3D ();
 my @lines =3D ();
@@ -7867,12 +7868,6 @@ sub process {
 		exit(0);
 	}
=20
-	# In mailback mode only produce a report in the negative, for
-	# things that appear to be patches.
-	if ($mailback && ($clean =3D=3D 1 || !$is_patch)) {
-		exit(0);
-	}
-
 	# This is not a patch, and we are in 'no-patch' mode so
 	# just keep quiet.
 	if (!$chk_patch && !$is_patch) {
@@ -7923,6 +7918,11 @@ sub process {
 		}
 	}
=20
+	# In mailback mode only produce a report in the negative.
+	if ($mailback && $clean =3D=3D 1) {
+		exit(0);
+	}
+
 	print report_dump();
 	if ($summary && !($clean =3D=3D 1 && $quiet =3D=3D 1)) {
 		print "$filename " if ($summary_file);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-checkpatch-fix-mailback-cb7e54952d92

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

