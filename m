Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796453803;
	b=GRNNmRyTwjPdcJ+OsXe2rXqucsuRVwAu0vQZCZQ6Y0z+WmTrknh8qOXaebmFKVq83F5V
	 KjGjsMr+b4cdSlQswOYB0Wu9ygJM+Ev0JdF9cs2T4w+rUYysovkZjVwmOgjDrkqUk0m+5
	 5nT7r1rw1PtI5prWaxrEQJBAqHm1kzPq4Pj/DDqMeZl+mkbVvragLlOB9frZmikPB7vry
	 0s+pHFy2mRgdhADX5PGsn6bUZryuWYap4uMNNbj3P60bStm6StR+ZzkDxqMKix1+0Za/Z
	 JUB6TiM1exN6aaAq8C7RwPN/8Oc6bcUnMwrEhPAXS3Bkqi+oQeZdeFHZTl1HjuzhQxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453803;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=5ju0qQuVo9PidOpj3iSP8+1rWPUs/rMY0iBWqoA9RAQ=;
	b=RmCsDp0kXqw6rhNwumhBLiWA8UauRJ7H2EybZ3Kqpgl0v0CVHcwPCzZ/OUPbIfThGEzp
	 4VJNkLCzEWy30gRN+PpOxk5Hwq3ut9E/+e5rfy+Ds0ugNyX3P+OD2/gSQ+ZNMoeKG67d+
	 1zlI+06C8uROgwEPVkLIWWIJXIEelKRLv80Ynqcy/lZGbztUK4V8LVvps9uEZYXROmgRH
	 nWS2B2cWv4nngRnUmRt1DZPd633acFUUmR4wWJ+L/0PdwfHnkAHC1eUXpbxThpAtf8dvf
	 3ZH+yHrg/LxZ8aRMwC81p++GQtjS1WgTK353E2jSP6Dn20DupYiSRxgpAwrneZkY7aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKFwaH4k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D48606A322
	for <tools@linux.kernel.org>; Sat,  5 Dec 2026 06:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKFwaH4k
Received: by smtp.kernel.org (Postfix)
	id ED68D1F00A13; Sat,  5 Dec 2026 06:56:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796453802;
	b=wTyFJ59YDxAzzy0QKAqohuwwnuWv6sXjqMZw7EJ1sv5swArgSoJ9o3c4f90IAlSrRhuT
	 zaTLoUggTgGCUa5sngN+o3mnqlqUtdNZRFKuLiTGX9Lm323fziq+Dwwq2l/9ApaPsOK3y
	 ZkikTboTDh2YvCp2dOt6QMxNN/LwUL9yMBwDcwNY+pzZ1uK6E+EHJbj8/nexGLTGg1TnD
	 J6t7W73el96dP6TI55OvySmUykd0/5F42rqhPnkFxVCq5s9yCVM59xc1ZYWpj91fIhJjC
	 QVZxyS1OHveWqZZdS8m+mgko7aRWWKRSheOhelCo0kJbn53aZA/SIUh0SOGJy3JVNcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796453802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5ju0qQuVo9PidOpj3iSP8+1rWPUs/rMY0iBWqoA9RAQ=;
	b=IddObrCTahwFCBOO9hkdPXQitfLLBKuFVDBKnYULFHMBhOiXlwgo0xFdYP1HIYlPAu/z
	 QPpVimOfxGMIxi95Xx8sxyG4J1+ehauFy3SxJrJKPWyO3hl0OVASgqg0lSxOJkYXkq7V8
	 u8k/U8wgoJ3J3McSeUj7wuKQN80krFdKb2lvt49fYKuP9fxe1nxX0t9bNq8s+sRD67nSE
	 tW2XRCNSZ8SasPILZ5777YDFhTnGstr6fBOTI77NSo3yiVrItoDUv3v4/4ssjv9PpTr/+
	 lI5nH3ZlFvyYMlM0vjIXRow4wq6cq1C93b5iSylRr5N2TobxUkvAH1qymP3V+eDheFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKFwaH4k;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 050781F00A14
	for <tools@kernel.org>; Sat,  5 Dec 2026 06:56:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKFwaH4k
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 050781F00A14
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so35208c88.0
        for <tools@kernel.org>; Fri, 04 Dec 2026 22:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453799; x=1797058599; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ju0qQuVo9PidOpj3iSP8+1rWPUs/rMY0iBWqoA9RAQ=;
        b=CKFwaH4kymIPuc/8JrEqLrBFhi3161jR28ekrD57NU9ksO7T1Fp0qMZT8xWHFavBOA
         ipBfwtBYV/Bwu99CFYDfgQqJrzGx4o3mokd2wxllKUW+bZZKSx8H0n/Gqom31qxiNjVi
         sYFlnNMm6bcA+a44PQ5Ou+8bIBTZGfS4NJgymaP+dS37bSJ6plC6GpqLcglZ3F5748QF
         Hky5+9Kj6AIXXPnh3wUF4H93Av1h8k92AtEAnqWpVBHf7AcJnZEaWEI9Fo6wkQUjqDtt
         d/DGRcTQj4Hr0q7IYL1xJR4/XLFkQFrihFfdYozniAoXTizwHy4kCb5tD+a7fedogqzh
         vrIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453799; x=1797058599;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ju0qQuVo9PidOpj3iSP8+1rWPUs/rMY0iBWqoA9RAQ=;
        b=tcGOHMSso1LBqPd3w1RSqMguIw+wbl5inyQ2mKl1A5bwVJgg1cJ0YCOXo5NjeR4Ujo
         HMePMRQPfZj5undW4Ui7CImUA0BjLsZVQXykrzko0rXgsWGzXCMaC1ktNshetKyFcenJ
         VigopyyhTgwRxl8DRrXPFQgJTf1PEl3GF0xlZUfzLsVNZuQ+MSpD5FP6XlgBOLEKb0x6
         Jg/k9EHaoDIrgS+tVobezM9JRXOisMdyI/+syoy9ExiP3DeGS0QgoDy6hVXbuB4L9pg1
         wsfOtpO7PpgkAYc33U5IPYVDP0n2HWArQmsbJ69MBD+a/J1hRRg+3/65haQHrGeD6K54
         RJ/w==
X-Gm-Message-State: APuU4Z8ZFRWOJyDKDx1MjA2FGUF+eGEv92HyCU39N0YEaKDysVAAsf0y
	lRMhDf4myMPHmHpJI+qcaGJBDuQwx17vwdv1NuyZjkwYSsEEWaLm+A70
X-Gm-Gg: AZFdTZdu7J5wf4V5AoQYNJJPHSv1SO8hO/GyHwW6KA2B/JQxajWhN4Q/XAGIIgGL1sz
	ti+0dGhC+9I1N7QzHmsmvUC797Haw5m1R0pWiV0eM8TJEVqDP3KMSYKTpxC4nqnItfz8J89Xucm
	JgpAsbCuCJhiqpmcSiZVKQZIBbFIN9/epSOItoq80K04dBgE0E2WMi8UoV8/8ZbMFBBzAWx2+Iy
	xLAeqFbcByXhbxuppUTF6Papc+idlw+1nweoCGkgZrT7fjqVkcCHU9hkJxPIh9WWbfGN/GsGNpI
	w7DIv+61M3GLz7A5maqkdiXu2faJHbdS3LqBj3kD8M26TeGDnHwfDtl5iDn5E1T61hSJwROyN+L
	JhZq6KipNJQC/4Lc3py/IwMHzXykDpMRlqvsIYLElXhN77PUmmyv/gIBL18tjwatlGNvj1RJUrl
	v/q7U3gM4RK+4q/J43p4DKletaQVOtx4+6hMqjz//TuSeBmpTbqGudI5ch69rufpzBh1zxxiAeS
	6MzEnvHdIMe+Hag6t0EUdA6ERZeKomfY3EnsykqPQPrSfsYuQGQmfyNM5EPjmr7NBAxaCyeSz/P
	K/8rjcuGHqpymasUetDyHzAz7mAMKi6rMYdsGws2P4Kjdq4eFUEPPh1qnDxi0p2Kc2rZ2kioBRv
	03lcbEcvxy6H72p9Pcw==
X-Received: by 2002:a05:7023:a4d:10b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5d712bfeamr4068094c88.31.1796453798625;
        Fri, 04 Dec 2026 22:56:38 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm12389873c88.3.2026.12.04.22.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:56:37 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:56:19 -0800
Subject: [PATCH kgl 4/4] Add conditional initial-arrival delivery rules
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
Message-Id: <20261204-delivery-rules-v1-4-80af76016200@gmail.com>
References: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
In-Reply-To: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Applying labels such as INBOX unconditionally causes delayed list
mirrors or cross-posted copies to bring already archived threads back
into the inbox on stateful targets.

Add rule parsing and evaluation for target and delivery configurations,
matching message headers against address, subject, and arbitrary header
criteria. When rules match, pass their labels as initial labels so that
stateful targets like Gmail and JMAP apply them only when a message
newly arrives in the mailbox.

Restrict delivery rules to Gmail and JMAP destinations, rejecting rules
on other target types or on digest deliveries at configuration time.
Reject empty parsed label lists and % strftime templates during
thread-tracking --labels validation, and automatically require modify
permissions on Gmail targets when rules are active.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 docs/configuration.rst                |  82 ++++++++-
 korgalore-example.toml                |   5 +
 man/korgalore.toml.5                  |  31 +++-
 src/korgalore/cli.py                  | 144 +++++++++++++++-
 src/korgalore/rules.py                | 312 ++++++++++++++++++++++++++++++++++
 tests/test_cli_deliveries.py          | 173 ++++++++++++++++++-
 tests/test_gui.py                     |  37 ++++
 tests/test_pull.py                    | 119 +++++++++++++
 tests/test_rules.py                   | 222 ++++++++++++++++++++++++
 tests/test_tracked_thread_delivery.py |  49 ++++++
 10 files changed, 1163 insertions(+), 11 deletions(-)

diff --git a/docs/configuration.rst b/docs/configuration.rst
index 74946a9..7fd086d 100644
--- a/docs/configuration.rst
+++ b/docs/configuration.rst
@@ -437,11 +437,15 @@ Gmail Target Parameters
   ``token``. It is split like a shell command line, and ``$VARS`` and a
   leading ``~`` are expanded, but no shell runs it. The bearer token returned by the command must carry the OAuth
   scopes required by korgalore (``https://www.googleapis.com/auth/gmail.labels``
-  and ``https://www.googleapis.com/auth/gmail.insert``).
+  and ``https://www.googleapis.com/auth/gmail.insert``, plus
+  ``https://www.googleapis.com/auth/gmail.modify`` when
+  `Conditional Delivery Rules`_ are configured).
 * ``message_date``: (Optional) ``'date'``, ``'received'`` or ``'import'``
   (default: ``'date'``). See `Message Dates`_
 * ``never_mark_spam``: (Optional) Set to ``true`` to stop Gmail from putting
   imported messages in Spam (default: ``false``).
+* ``rules``: (Optional) Conditional initial-arrival rules
+  (``[[targets.<name>.rules]]``). See `Conditional Delivery Rules`_
 
 Maildir Target Parameters
 ~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -515,6 +519,8 @@ JMAP Target Parameters
 * ``timeout``: (Optional) Request timeout in seconds (default: ``60``)
 * ``message_date``: (Optional) ``'date'``, ``'received'`` or ``'import'``
   (default: ``'date'``). See `Message Dates`_
+* ``rules``: (Optional) Conditional initial-arrival rules
+  (``[[targets.<name>.rules]]``). See `Conditional Delivery Rules`_
 
 .. important::
    Either ``token`` or ``token_file`` must be provided.
@@ -760,6 +766,80 @@ Example with date-based archiving (Maildir only):
    target = 'archive'
    subfolder = '%Y/%m'  # Results in ~/Mail/Archive/2026/01
 
+Conditional Delivery Rules
+~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Targets and message-mode deliveries can define ``[[targets.<name>.rules]]``
+and ``[[deliveries.<name>.rules]]`` tables to attach extra labels (such as
+``'INBOX'``) **only on initial arrival** of a message:
+
+.. code-block:: toml
+
+   [[targets.personal.rules]]
+   recipient = ['alice@example.com', '@example-team.org']
+   not_from = 'noreply@bots.example.org'
+   labels = ['INBOX']
+
+   [deliveries.lkml]
+   feed = 'lkml'
+   target = 'personal'
+   labels = ['Lists/LKML', 'UNREAD']
+
+   [[deliveries.lkml.rules]]
+   subject = '\[PATCH'
+   not_subject = '\[RFC'
+   header = { List-Id = '<linux-kernel\.vger\.kernel\.org>' }
+   labels = ['Inbox/Patches']
+
+On stateful targets (Gmail and JMAP), rule labels are applied only when the
+message's ``Message-ID`` is not already present in the mailbox. If a delayed
+copy or cross-posted mirror arrives later, korgalore adds only any missing
+literal ``labels`` and does not re-apply rule labels, so messages you already
+archived or read stay archived. Using rules with a Gmail target requires the
+``gmail.modify`` OAuth scope (run ``kgl auth <target>`` to upgrade, or ensure
+tokens returned by ``token_command`` include ``gmail.modify``). Rules are
+supported on Gmail and JMAP targets; defining rules on IMAP, Maildir, pipe, or
+dummy targets raises a configuration error. Rules are not supported on digest
+deliveries or ``kgl yank``.
+
+For Gmail triage, two common patterns work well:
+
+* **Unread feed folders** (recommended for tracking mailing lists): keep
+  ``labels = ['Lists/<name>', 'UNREAD']`` on the delivery and use rule
+  ``labels = ['INBOX']`` so all matching mail promotes to your inbox while other
+  list messages stay unread in their list folders.
+* **Quiet read feed folders**: keep ``labels = ['Lists/<name>']`` without
+  ``'UNREAD'`` on the delivery and set ``labels = ['INBOX', 'UNREAD']`` in the
+  rule so only rule-matching messages arrive unread in your inbox.
+
+Keep ``'UNREAD'`` consistent across cross-posted feeds targeting the same Gmail
+account. Korgalore preserves ``'UNREAD'`` across feeds within a single
+``kgl pull`` run, and never re-adds ``'UNREAD'`` when updating labels on an
+existing message; however, across separate pulls, Gmail's duplicate import
+clears ``'UNREAD'`` if another feed omits ``'UNREAD'`` and imports first.
+
+Rule fields within a rule combine with logical ``AND`` (a rule with only
+``labels`` and no matchers matches every message), while items in a list matcher
+combine with ``OR``. If multiple rules match, their ``labels`` are combined in
+order.
+
+Rule keys:
+
+* ``labels`` (required): Non-empty list of labels/folders to apply on initial
+  arrival (``%`` strftime patterns are not allowed)
+* ``recipient``, ``to``, ``cc``, ``from``: Case-insensitive exact email address
+  (``user@example.com``) or ``@domain`` domain suffix matched against parsed
+  addresses in ``To``/``Cc``/``Resent-To``/``Resent-Cc`` (for ``recipient``),
+  ``To``/``Resent-To`` (for ``to``), ``Cc``/``Resent-Cc`` (for ``cc``), or
+  ``From`` (for ``from``)
+* ``not_recipient``, ``not_from``: Negative versions of ``recipient`` and
+  ``from``; the rule matches only if none of the corresponding addresses match
+* ``subject``, ``not_subject``: Case-insensitive regular expression (string or
+  non-empty list of strings) matched against the decoded ``Subject`` header
+* ``header``: Table mapping header names to a case-insensitive regular
+  expression or non-empty list of regular expressions, matched against all
+  instances of each named header
+
 Digest Deliveries
 ~~~~~~~~~~~~~~~~~
 
diff --git a/korgalore-example.toml b/korgalore-example.toml
index b639217..bd03410 100644
--- a/korgalore-example.toml
+++ b/korgalore-example.toml
@@ -8,6 +8,11 @@ credentials = '/path/to/personal-credentials.json'
 # Prevent Gmail from marking imported messages as spam (default: false):
 # never_mark_spam = true
 
+# Optional: conditional initial-arrival rules (applied only if Message-ID is not yet in mailbox)
+# [[targets.personal.rules]]
+# recipient = ['user@example.com', '@example.com']
+# labels = ['INBOX']
+
 [targets.work]
 type = 'gmail'
 credentials = '/path/to/work-credentials.json'
diff --git a/man/korgalore.toml.5 b/man/korgalore.toml.5
index 3f3236e..1b7df9e 100644
--- a/man/korgalore.toml.5
+++ b/man/korgalore.toml.5
@@ -43,7 +43,9 @@ stdout. Mutually exclusive with both \fBcredentials\fR and \fBtoken\fR.
 It is split like a shell command line, and \fI$VARS\fR and a leading
 \fI~\fR are expanded, but no shell runs it. The bearer token must carry the OAuth scopes required by
 korgalore (\fIhttps://www.googleapis.com/auth/gmail.labels\fR and
-\fIhttps://www.googleapis.com/auth/gmail.insert\fR).
+\fIhttps://www.googleapis.com/auth/gmail.insert\fR, plus
+\fIhttps://www.googleapis.com/auth/gmail.modify\fR when \fBrules\fR are
+configured).
 .TP
 .B message_date
 (Optional) The date that Gmail keeps for each message. \fI'date'\fR and
@@ -55,6 +57,10 @@ Default: \fI'date'\fR.
 .B never_mark_spam
 (Optional) Set to \fItrue\fR to stop Gmail from putting imported messages
 in Spam. Default: \fIfalse\fR.
+.TP
+.B rules
+(Optional) Conditional initial-arrival rules (\fB[[targets.<name>.rules]]\fR).
+See \fBrules\fR under \fB[deliveries.<name>]\fR.
 .RE
 .PP
 .B Maildir Targets
@@ -144,6 +150,10 @@ must be provided.
 .B message_date
 (Optional) The date that the server keeps for each message. See
 \fBMESSAGE DATES\fR. Default: \fI'date'\fR.
+.TP
+.B rules
+(Optional) Conditional initial-arrival rules (\fB[[targets.<name>.rules]]\fR).
+See \fBrules\fR under \fB[deliveries.<name>]\fR.
 .RE
 .PP
 .B Pipe Targets
@@ -199,6 +209,25 @@ and refreshed before each GUI sync.
 Ignored for Gmail, JMAP, and pipe targets.
 .RE
 .TP
+.B rules
+(Optional, target or message delivery) An array of rule tables
+(\fB[[targets.<name>.rules]]\fR or \fB[[deliveries.<name>.rules]]\fR)
+whose \fBlabels\fR are applied only on initial arrival of a Message-ID
+in stateful targets (Gmail and JMAP), preventing delayed copies or
+cross-posts from resurfacing already archived messages. Requires
+\fBgmail.modify\fR on Gmail targets (including tokens issued by
+\fBtoken_command\fR) and is not supported with
+\fImode = 'digest'\fR. Supported Gmail setups include unread feed folders
+(\fIlabels = ['Lists/Name', 'UNREAD']\fR with rule \fIlabels = ['INBOX']\fR)
+or quiet feed folders (\fIlabels = ['Lists/Name']\fR with rule
+\fIlabels = ['INBOX', 'UNREAD']\fR); keep \fIUNREAD\fR consistent across
+cross-posted feeds targeting the same Gmail account. Supported matchers
+(combined with AND across fields, OR within list values) are
+\fBrecipient\fR, \fBto\fR, \fBcc\fR, \fBfrom\fR, \fBnot_recipient\fR,
+\fBnot_from\fR (case-insensitive exact address or \fI@domain\fR),
+\fBsubject\fR, \fBnot_subject\fR (case-insensitive regex),
+and \fBheader\fR (table mapping header name to regex or list of regexes).
+.TP
 .B mode
 (Optional) \fImessage\fR (the default) delivers every message.
 \fIdigest\fR sends one summary email per period instead, listing the
diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index 1b048b5..a94e777 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -71,6 +71,7 @@ from korgalore.maintainers import (
 )
 from korgalore.message import DEFAULT_MESSAGE_DATE
 from korgalore.pipe_target import PipeTarget
+from korgalore.rules import DeliveryRule, evaluate_rules, parse_rules
 from korgalore.summarizer import (
     Summarizer,
     SummaryCache,
@@ -260,6 +261,85 @@ def resolve_target_name(target: str | None, targets: dict[str, Any]) -> str:
     return default
 
 
+def gmail_target_requires_modify(config: Mapping[str, Any], identifier: str) -> bool:
+    """Return whether a Gmail target requires the ``gmail.modify`` OAuth scope.
+
+    Targets configured with ``rules`` (either on the target itself or on any
+    message-mode delivery pointing at it) need ``gmail.modify`` so they can search
+    the account for pre-existing copies and add literal labels without
+    re-applying ``initial_labels``.
+
+    Args:
+        config: Parsed korgalore configuration mapping.
+        identifier: Target name to inspect.
+
+    Returns:
+        True if the target or any non-digest delivery targeting it defines rules.
+    """
+    target_cfg = config.get('targets', {}).get(identifier)
+    if isinstance(target_cfg, Mapping) and target_cfg.get('rules'):
+        return True
+    deliveries = config.get('deliveries', {})
+    if isinstance(deliveries, Mapping):
+        for details in deliveries.values():
+            if not isinstance(details, Mapping):
+                continue
+            if details.get('target') != identifier:
+                continue
+            if details.get('mode', 'message') == 'digest':
+                continue
+            if details.get('rules'):
+                return True
+    return False
+
+
+def parse_target_rules(targets_cfg: Mapping[str, Any]) -> dict[str, list[DeliveryRule]]:
+    """Validate and parse ``[[targets.<name>.rules]]`` entries for all targets.
+
+    Args:
+        targets_cfg: The ``[targets]`` configuration mapping.
+
+    Returns:
+        Mapping of target name to compiled ``DeliveryRule`` instances.
+
+    Raises:
+        ConfigurationError: If rules are configured on an unsupported target type
+                            or fail schema/pattern validation.
+    """
+    target_rules: dict[str, list[DeliveryRule]] = {}
+    for target_id, target_cfg in targets_cfg.items():
+        if not isinstance(target_cfg, Mapping):
+            continue
+        rules_cfg = target_cfg.get('rules')
+        if rules_cfg:
+            target_type = target_cfg.get('type')
+            if target_type not in ('gmail', 'jmap'):
+                raise ConfigurationError(
+                    f"Target '{target_id}': rules are only supported on 'gmail' and 'jmap' targets "
+                    f'(got {target_type!r})'
+                )
+            target_rules[target_id] = parse_rules(rules_cfg, context=f"target '{target_id}'")
+    return target_rules
+
+
+def get_rules_for_delivery(ctx: click.Context, delivery_name: str, target_id: str) -> list[DeliveryRule]:
+    """Return combined target and delivery rules for a delivery.
+
+    Args:
+        ctx: Click command context holding parsed rule mappings in ``ctx.obj``.
+        delivery_name: Delivery or tracked-thread name.
+        target_id: Identifier of the destination target.
+
+    Returns:
+        Combined list of target-level and delivery-level ``DeliveryRule`` objects.
+    """
+    target_rules = ctx.obj.get('target_rules', {}).get(target_id, ())
+    delivery_rules = ctx.obj.get('delivery_rules', {}).get(delivery_name, ())
+    if not target_rules and not delivery_rules:
+        return []
+    return [*target_rules, *delivery_rules]
+
+
 def get_target(ctx: click.Context, identifier: str) -> Any:
     """Get or create a target service instance by identifier."""
     if identifier in ctx.obj['targets']:
@@ -284,6 +364,7 @@ def get_target(ctx: click.Context, identifier: str) -> Any:
             identifier=identifier,
             details=details,
             interactive=interactive,
+            requires_modify=gmail_target_requires_modify(config, identifier),
         )
     elif target_type == 'maildir':
         service = get_maildir_target(
@@ -701,6 +782,7 @@ def deliver_commit(
     was_failing: bool = False,
     bozofilter: set[str] | None = None,
     subfolder: str | None = None,
+    rules: Sequence[DeliveryRule] | None = None,
 ) -> str | None:
     """Deliver a single message to the target.
 
@@ -714,6 +796,7 @@ def deliver_commit(
         was_failing: True if this is a retry of a previously failed delivery.
         bozofilter: Optional set of addresses to skip (from bozofilter).
         subfolder: Optional subfolder for IMAP/Maildir targets.
+        rules: Optional delivery and target rules to evaluate for initial arrival.
 
     Returns:
         The Message-ID of the delivered message on success, None on failure or skip.
@@ -744,10 +827,15 @@ def deliver_commit(
                 )
                 return SKIPPED_BOZOFILTER
 
+        initial_labels: list[str] | None = None
+        if rules:
+            initial_labels = evaluate_rules(rules, msg) or None
+
+        all_labels: list[str] = list(dict.fromkeys([*labels, *(initial_labels or [])]))
         if logger.isEnabledFor(logging.DEBUG):
             subject = msg_get_subject(msg) or '(no subject)'
-            if labels:
-                logger.debug(' -> %s (labels: %s)', subject, ', '.join(labels))
+            if all_labels:
+                logger.debug(' -> %s (labels: %s)', subject, ', '.join(all_labels))
             else:
                 logger.debug(' -> %s', subject)
         target.import_message(
@@ -756,6 +844,7 @@ def deliver_commit(
             feed_name=format_key_for_display(feed.feed_key),
             delivery_name=delivery_name,
             subfolder=subfolder,
+            initial_labels=initial_labels,
         )
         feed.mark_successful_delivery(delivery_name, epoch, commit, message=raw_message, was_failing=was_failing)
         return msgid
@@ -1640,10 +1729,19 @@ def map_deliveries(ctx: click.Context, deliveries: dict[str, Any]) -> None:
     summarizers: dict[str, Summarizer] = {}
     summarizer_cfg: dict[str, Any] = ctx.obj.get('config', {}).get('summarizers', {})
     logger.debug('Mapping deliveries to their feeds and targets')
+
+    # Parse and validate target rules
+    targets_cfg = ctx.obj.get('config', {}).get('targets', {})
+    target_rules = parse_target_rules(targets_cfg)
+    delivery_rules: dict[str, list[DeliveryRule]] = {}
+
     # Pre-map deliveries to their feeds and targets for later use.
     for delivery_name, details in deliveries.items():
         mode = details.get('mode', 'message')
+        rules_cfg = details.get('rules')
         if mode == 'digest':
+            if rules_cfg:
+                raise ConfigurationError(f"Delivery '{delivery_name}': rules are not supported on digest deliveries")
             schedules[delivery_name] = DigestSchedule.from_config(delivery_name, details)
         elif mode == 'message':
             digest_keys = [key for key in DIGEST_KEYS if key in details]
@@ -1653,6 +1751,22 @@ def map_deliveries(ctx: click.Context, deliveries: dict[str, Any]) -> None:
                 )
         else:
             raise ConfigurationError(f"Delivery '{delivery_name}': mode must be 'message' or 'digest' (got {mode!r})")
+
+        # Map target
+        target_name = details.get('target', '')
+        if not target_name:
+            logger.critical('No target specified for delivery: %s', delivery_name)
+            raise ConfigurationError(f'No target specified for delivery: {delivery_name}')
+
+        if rules_cfg:
+            target_type = targets_cfg.get(target_name, {}).get('type')
+            if target_type not in ('gmail', 'jmap'):
+                raise ConfigurationError(
+                    f"Delivery '{delivery_name}': rules are only supported on deliveries to 'gmail' and 'jmap' "
+                    f"targets (target '{target_name}' is type {target_type!r})"
+                )
+            delivery_rules[delivery_name] = parse_rules(rules_cfg, context=f"delivery '{delivery_name}'")
+
         # Map feed
         feed = get_feed_for_delivery(details, ctx)
         sname = schedules[delivery_name].summarizer if delivery_name in schedules else None
@@ -1671,11 +1785,7 @@ def map_deliveries(ctx: click.Context, deliveries: dict[str, Any]) -> None:
                     'and lei feeds can hold private mail. Set allow_private_feeds = true in '
                     f'[summarizers.{sname}] if that is fine.'
                 )
-        # Map target
-        target_name = details.get('target', '')
-        if not target_name:
-            logger.critical('No target specified for delivery: %s', delivery_name)
-            raise ConfigurationError(f'No target specified for delivery: {delivery_name}')
+
         target = get_target(ctx, target_name)
         # Extract and validate subfolder
         subfolder = details.get('subfolder')
@@ -1720,6 +1830,8 @@ def map_deliveries(ctx: click.Context, deliveries: dict[str, Any]) -> None:
     ctx.obj['subfolder_templates'] = templates
     ctx.obj['digest_schedules'] = schedules
     ctx.obj['summarizers'] = summarizers
+    ctx.obj['target_rules'] = target_rules
+    ctx.obj['delivery_rules'] = delivery_rules
     if schedules:
         ctx.obj['digest_worker'] = get_digest_worker_mode(ctx.obj.get('config', {}))
 
@@ -1946,6 +2058,7 @@ def retry_all_failed_deliveries(
             target_id = target.identifier
             if target_id in failed_targets:
                 continue
+            rules = get_rules_for_delivery(ctx, delivery_name, target_id)
             with record_target_failure(failed_targets, target_id, 'retrying delivery'):
                 deliver_commit(
                     delivery_name,
@@ -1957,6 +2070,7 @@ def retry_all_failed_deliveries(
                     was_failing=True,
                     bozofilter=bozo_set,
                     subfolder=subfolder,
+                    rules=rules,
                 )
 
 
@@ -2330,6 +2444,7 @@ def run_locked_pull(
                 if consecutive_failures >= 5:
                     logger.error('Aborting deliveries to target "%s" due to repeated failures.', target_name)
                     break
+                rules = get_rules_for_delivery(ctx, dname, target_name)
                 msgid: str | None = None
                 with record_target_failure(failed_targets, target_name, 'delivering'):
                     msgid = deliver_commit(
@@ -2342,6 +2457,7 @@ def run_locked_pull(
                         was_failing=False,
                         bozofilter=bozo_set,
                         subfolder=subfolder,
+                        rules=rules,
                     )
                 if target_name in failed_targets:
                     break
@@ -2766,6 +2882,8 @@ def map_tracked_threads(ctx: click.Context) -> list[str]:
 
     feeds = ctx.obj.get('feeds', {})
     deliveries = ctx.obj.get('deliveries', {})
+    if 'target_rules' not in ctx.obj:
+        ctx.obj['target_rules'] = parse_target_rules(ctx.obj.get('config', {}).get('targets', {}))
     mapped: list[str] = []
 
     for tracked in active:
@@ -2840,12 +2958,20 @@ def track_add(ctx: click.Context, msgid_or_url: str, target: str | None, labels:
         logger.info('Aborted.')
         return
 
-    # Resolve target and validate connectivity/labels before creating lei search or manifest state
+    # Resolve target and validate rules, connectivity, and labels before creating lei search or manifest state
     try:
+        ctx.obj['target_rules'] = parse_target_rules(targets)
         target_service = get_target(ctx, target)
 
         if labels:
             labels_list = parse_labels(labels)
+            if not labels_list:
+                logger.critical('No valid labels specified in --labels.')
+                raise click.Abort()
+            for label in labels_list:
+                if '%' in label:
+                    logger.critical('strftime templates in labels are not supported (got %s)', label)
+                    raise click.Abort()
         else:
             labels_list = target_service.DEFAULT_LABELS
 
@@ -2928,6 +3054,7 @@ def track_add(ctx: click.Context, msgid_or_url: str, target: str | None, labels:
         logger.info('Delivering %d messages to target...', len(commits))
 
         bozo_set = ctx.obj.get('bozofilter', set())
+        rules = get_rules_for_delivery(ctx, thread.track_id, target)
         delivered = 0
         for idx, commit in enumerate(commits):
             try:
@@ -2940,6 +3067,7 @@ def track_add(ctx: click.Context, msgid_or_url: str, target: str | None, labels:
                     labels_list,
                     was_failing=False,
                     bozofilter=bozo_set,
+                    rules=rules,
                 )
             except (AuthenticationError, ConfigurationError):
                 # Keep unattempted commits recoverable on subsequent pulls before aborting
diff --git a/src/korgalore/rules.py b/src/korgalore/rules.py
new file mode 100644
index 0000000..a55a632
--- /dev/null
+++ b/src/korgalore/rules.py
@@ -0,0 +1,312 @@
+"""Conditional initial-arrival delivery rules matching message headers.
+
+Rules attach labels (such as ``INBOX`` or ``UNREAD``) to messages only when they
+first arrive in a stateful target (``gmail`` or ``jmap``), avoiding resurrecting
+already read, archived, or trashed threads when delayed list copies or
+cross-posts arrive later.
+
+Evaluation semantics:
+    * All configured criteria within a single rule are combined with logical AND.
+    * Multiple values within a single criterion (such as a list of patterns) are
+      combined with logical OR.
+    * Multiple matching rules contribute their labels in declaration order,
+      deduplicated into the final ``initial_labels`` list passed to the target.
+"""
+
+from __future__ import annotations
+
+import re
+from collections.abc import Mapping, Sequence
+from dataclasses import dataclass
+from email.message import EmailMessage
+from email.utils import getaddresses
+from typing import Any
+
+from liblore.utils import clean_header
+
+from korgalore import ConfigurationError
+
+ALLOWED_RULE_KEYS = frozenset(
+    {
+        'labels',
+        'recipient',
+        'to',
+        'cc',
+        'from',
+        'not_recipient',
+        'not_from',
+        'subject',
+        'not_subject',
+        'header',
+    }
+)
+
+RECIPIENT_HEADERS = ('To', 'Cc', 'Resent-To', 'Resent-Cc')
+TO_HEADERS = ('To', 'Resent-To')
+CC_HEADERS = ('Cc', 'Resent-Cc')
+FROM_HEADERS = ('From',)
+
+ADDRESS_CHECKS = (
+    ('recipient', RECIPIENT_HEADERS, True),
+    ('to', TO_HEADERS, True),
+    ('cc', CC_HEADERS, True),
+    ('from_addrs', FROM_HEADERS, True),
+    ('not_recipient', RECIPIENT_HEADERS, False),
+    ('not_from', FROM_HEADERS, False),
+)
+
+
+def bad_rule(desc: str, why: str, field: str | None = None) -> ConfigurationError:
+    """Format a ConfigurationError for invalid rule configurations."""
+    if field:
+        return ConfigurationError(f"{desc}: {why} in '{field}'")
+    return ConfigurationError(f'{desc}: {why}')
+
+
+def extract_addresses(msg: EmailMessage, header_names: tuple[str, ...]) -> list[str]:
+    """Extract lowercase email addresses from the given message headers.
+
+    Args:
+        msg: Parsed email message to inspect.
+        header_names: Header field names to gather values from.
+
+    Returns:
+        Normalized lowercase ``local@domain`` addresses extracted from all
+        matching header instances.
+    """
+    values: list[str] = []
+    for name in header_names:
+        for raw_val in msg.get_all(name, ()):
+            # Unfold raw header values directly rather than passing through
+            # clean_header(), because RFC 2047 decoded display names containing
+            # unescaped quotes or angle brackets can mislead getaddresses().
+            unfolded = re.sub(r'\s*[\r\n]+\s*', ' ', str(raw_val)).strip()
+            if unfolded:
+                values.append(unfolded)
+    if not values:
+        return []
+    addrs: list[str] = []
+    for _, addr in getaddresses(values):
+        cleaned = addr.strip().lower()
+        if cleaned:
+            addrs.append(cleaned)
+    return addrs
+
+
+def address_matches(addr: str, pattern: str) -> bool:
+    """Return whether a normalized lowercase address matches an exact or @domain pattern."""
+    if pattern.startswith('@'):
+        local, sep, domain = addr.rpartition('@')
+        return bool(local and sep and domain == pattern[1:])
+    return addr == pattern
+
+
+def parse_string_or_list(value: Any, field: str, desc: str) -> list[str]:
+    """Validate and normalize a matcher value as a string or non-empty list of strings."""
+    if isinstance(value, str):
+        raw_items = [value]
+    elif isinstance(value, list):
+        if not value:
+            raise bad_rule(desc, f"'{field}' must not be empty")
+        raw_items = value
+    else:
+        raise bad_rule(desc, f"'{field}' must be a string or list of strings")
+
+    result: list[str] = []
+    for item in raw_items:
+        if not isinstance(item, str):
+            raise bad_rule(desc, f"'{field}' entries must be strings")
+        result.append(item)
+    return result
+
+
+def parse_address_patterns(value: Any, field: str, desc: str) -> tuple[str, ...]:
+    """Validate email or @domain address patterns."""
+    raw_items = parse_string_or_list(value, field, desc)
+    patterns: list[str] = []
+    for item in raw_items:
+        normalized = item.strip().lower()
+        if not normalized or any(ch.isspace() for ch in normalized):
+            raise bad_rule(desc, f'invalid address pattern {item!r}', field)
+        if normalized.startswith('@'):
+            domain = normalized[1:]
+            if not domain or '@' in domain:
+                raise bad_rule(desc, f'invalid domain pattern {item!r}', field)
+        else:
+            local, sep, domain = normalized.partition('@')
+            if not local or not sep or not domain or '@' in domain:
+                raise bad_rule(desc, f'invalid email pattern {item!r}', field)
+        patterns.append(normalized)
+    return tuple(patterns)
+
+
+def parse_regex_patterns(value: Any, field: str, desc: str) -> tuple[re.Pattern[str], ...]:
+    """Validate and compile case-insensitive regex patterns."""
+    raw_items = parse_string_or_list(value, field, desc)
+    compiled: list[re.Pattern[str]] = []
+    for item in raw_items:
+        try:
+            compiled.append(re.compile(item, re.IGNORECASE))
+        except re.error as e:
+            raise ConfigurationError(f"{desc}: invalid regex {item!r} in '{field}': {e}") from e
+    return tuple(compiled)
+
+
+def parse_rule_labels(value: Any, desc: str) -> tuple[str, ...]:
+    """Validate rule output labels."""
+    if not isinstance(value, list) or not value:
+        raise bad_rule(desc, "'labels' must be a non-empty list of non-empty strings")
+    labels: list[str] = []
+    for item in value:
+        if not isinstance(item, str) or not item.strip():
+            raise bad_rule(desc, "'labels' entries must be non-empty strings")
+        if '%' in item:
+            raise bad_rule(desc, f"'labels' must not contain strftime templates (found '{item}')")
+        labels.append(item.strip())
+    return tuple(labels)
+
+
+def parse_header_matchers(value: Any, desc: str) -> tuple[tuple[str, tuple[re.Pattern[str], ...]], ...]:
+    """Validate the [header] table mapping header names to regex patterns."""
+    if not isinstance(value, Mapping) or not value:
+        raise bad_rule(desc, "'header' must be a non-empty table mapping header names to patterns")
+    matchers: list[tuple[str, tuple[re.Pattern[str], ...]]] = []
+    for hdr_name, hdr_pats in value.items():
+        if not isinstance(hdr_name, str) or not hdr_name.strip():
+            raise bad_rule(desc, "'header' keys must be non-empty strings")
+        compiled = parse_regex_patterns(hdr_pats, f'header.{hdr_name}', desc)
+        matchers.append((hdr_name, compiled))
+    return tuple(matchers)
+
+
+@dataclass(frozen=True, slots=True)
+class DeliveryRule:
+    """Compiled rule producing ``initial_labels`` when all matchers match a message.
+
+    Attributes:
+        labels: Ordered label/folder names emitted when the rule matches.
+        recipient: Positive address/domain patterns matched against ``To``, ``Cc``,
+            ``Resent-To``, and ``Resent-Cc``.
+        to: Positive address/domain patterns matched against ``To`` and ``Resent-To``.
+        cc: Positive address/domain patterns matched against ``Cc`` and ``Resent-Cc``.
+        from_addrs: Positive address/domain patterns matched against ``From``.
+        not_recipient: Negative address/domain patterns that veto a match when
+            present in any recipient header.
+        not_from: Negative address/domain patterns that veto a match on ``From``.
+        subject: Positive case-insensitive regexes tested against decoded subjects.
+        not_subject: Negative case-insensitive regexes tested against decoded subjects.
+        header: Sequence of ``(header_name, patterns)`` pairs that must each match
+            at least one decoded header value.
+    """
+
+    labels: tuple[str, ...]
+    recipient: tuple[str, ...] = ()
+    to: tuple[str, ...] = ()
+    cc: tuple[str, ...] = ()
+    from_addrs: tuple[str, ...] = ()
+    not_recipient: tuple[str, ...] = ()
+    not_from: tuple[str, ...] = ()
+    subject: tuple[re.Pattern[str], ...] = ()
+    not_subject: tuple[re.Pattern[str], ...] = ()
+    header: tuple[tuple[str, tuple[re.Pattern[str], ...]], ...] = ()
+
+    def matches(self, msg: EmailMessage) -> bool:
+        """Evaluate whether all configured criteria satisfy the given message.
+
+        Args:
+            msg: Parsed email message to test.
+
+        Returns:
+            True if every configured matcher succeeds, or False on the first
+            mismatch.
+        """
+        for attr, headers, positive in ADDRESS_CHECKS:
+            patterns = getattr(self, attr)
+            if patterns:
+                addrs = extract_addresses(msg, headers)
+                if any(address_matches(a, p) for a in addrs for p in patterns) != positive:
+                    return False
+
+        if self.subject or self.not_subject:
+            subjects = [clean_header(raw) for raw in msg.get_all('Subject', ())]
+            if self.subject and not any(pat.search(s) for s in subjects for pat in self.subject):
+                return False
+            if self.not_subject and any(pat.search(s) for s in subjects for pat in self.not_subject):
+                return False
+
+        for hdr_name, pats in self.header:
+            values = [clean_header(raw) for raw in msg.get_all(hdr_name, ())]
+            if not any(pat.search(val) for val in values for pat in pats):
+                return False
+
+        return True
+
+
+def parse_rules(rules_cfg: Any, context: str) -> list[DeliveryRule]:
+    """Parse and validate a list of rule tables from configuration.
+
+    Args:
+        rules_cfg: Raw ``rules`` configuration value from TOML, or None.
+        context: Human-readable target or delivery label for error reporting.
+
+    Returns:
+        List of compiled ``DeliveryRule`` objects in configuration order.
+
+    Raises:
+        ConfigurationError: If ``rules_cfg`` is not a list of tables or any rule
+                            contains unknown keys, invalid patterns, or bad labels.
+    """
+    if rules_cfg is None:
+        return []
+    if not isinstance(rules_cfg, list):
+        raise ConfigurationError(f"Invalid 'rules' for {context}: must be a list of tables")
+
+    parsed: list[DeliveryRule] = []
+    for idx, entry in enumerate(rules_cfg, start=1):
+        rule_desc = f'Rule #{idx} for {context}'
+        if not isinstance(entry, Mapping):
+            raise bad_rule(rule_desc, 'must be a table')
+        unknown = sorted(set(entry.keys()) - ALLOWED_RULE_KEYS)
+        if unknown:
+            raise bad_rule(rule_desc, f'unknown keys: {", ".join(unknown)}')
+        if 'labels' not in entry:
+            raise bad_rule(rule_desc, "missing required 'labels' key")
+
+        kwargs: dict[str, Any] = {'labels': parse_rule_labels(entry['labels'], rule_desc)}
+        for key in ('recipient', 'to', 'cc'):
+            if key in entry:
+                kwargs[key] = parse_address_patterns(entry[key], key, rule_desc)
+        if 'from' in entry:
+            kwargs['from_addrs'] = parse_address_patterns(entry['from'], 'from', rule_desc)
+        for key in ('not_recipient', 'not_from'):
+            if key in entry:
+                kwargs[key] = parse_address_patterns(entry[key], key, rule_desc)
+        for key in ('subject', 'not_subject'):
+            if key in entry:
+                kwargs[key] = parse_regex_patterns(entry[key], key, rule_desc)
+        if 'header' in entry:
+            kwargs['header'] = parse_header_matchers(entry['header'], rule_desc)
+
+        parsed.append(DeliveryRule(**kwargs))
+    return parsed
+
+
+def evaluate_rules(rules: Sequence[DeliveryRule], msg: EmailMessage) -> list[str]:
+    """Evaluate compiled rules against a message and collect matching labels.
+
+    Args:
+        rules: Compiled rules to evaluate in order.
+        msg: Parsed email message being delivered.
+
+    Returns:
+        Ordered, deduplicated list of initial labels from all matching rules.
+    """
+    matched: list[str] = []
+    seen: set[str] = set()
+    for rule in rules:
+        if rule.matches(msg):
+            for label in rule.labels:
+                if label not in seen:
+                    seen.add(label)
+                    matched.append(label)
+    return matched
diff --git a/tests/test_cli_deliveries.py b/tests/test_cli_deliveries.py
index ccda983..a7c6419 100644
--- a/tests/test_cli_deliveries.py
+++ b/tests/test_cli_deliveries.py
@@ -8,9 +8,11 @@ from unittest.mock import MagicMock, patch
 
 import click
 import pytest
+from click.testing import CliRunner
 
 from korgalore import ConfigurationError
-from korgalore.cli import map_deliveries, refresh_subfolder_templates
+from korgalore.cli import get_target, map_deliveries, refresh_subfolder_templates, track_add
+from korgalore.gmail_target import GmailTarget
 from korgalore.imap_target import ImapTarget
 from korgalore.maildir_target import MaildirTarget
 from tests.digest_helpers import make_ctx
@@ -135,3 +137,172 @@ class TestMapDeliveriesRejections:
 
         for message in messages:
             assert message in str(exc_info.value)
+
+    def test_digest_with_rules_rejected(self, tmp_path: Path) -> None:
+        with pytest.raises(ConfigurationError, match='rules are not supported on digest deliveries'):
+            run_map(tmp_path, mode='digest', rules=[{'labels': ['INBOX']}])
+
+    @pytest.mark.parametrize('target_type', ['maildir', 'imap'])
+    def test_delivery_rules_targeting_unsupported_target_rejected(self, tmp_path: Path, target_type: str) -> None:
+        with pytest.raises(ConfigurationError, match="rules are only supported on deliveries to 'gmail' and 'jmap'"):
+            run_map(tmp_path, target=target_type, rules=[{'labels': ['INBOX']}])
+
+
+class TestRuleMapping:
+    """Tests for target and delivery rules parsed during map_deliveries."""
+
+    def test_maps_target_and_delivery_rules(self) -> None:
+        target_obj = MagicMock()
+        ctx = make_ctx(
+            {
+                'config': {
+                    'targets': {
+                        'my-gmail': {
+                            'type': 'gmail',
+                            'credentials': 'creds.json',
+                            'rules': [{'recipient': 'me@example.com', 'labels': ['INBOX']}],
+                        }
+                    },
+                    'feeds': {},
+                },
+                'targets': {'my-gmail': target_obj},
+                'feeds': {},
+                'deliveries': {},
+            }
+        )
+        deliveries = {
+            'lkml': {
+                'feed': 'https://lore.kernel.org/lkml',
+                'target': 'my-gmail',
+                'labels': ['Lists/LKML'],
+                'rules': [{'subject': 'PATCH', 'labels': ['Patches']}],
+            }
+        }
+        with (
+            patch('korgalore.cli.get_feed_for_delivery', return_value=MagicMock(feed_key='lkml')),
+            patch('korgalore.cli.get_target', return_value=target_obj) as mock_gt,
+        ):
+            map_deliveries(ctx, deliveries)
+            mock_gt.assert_called_once_with(ctx, 'my-gmail')
+
+        assert len(ctx.obj['deliveries']['lkml']) == 4
+        assert len(ctx.obj['target_rules']['my-gmail']) == 1
+        assert len(ctx.obj['delivery_rules']['lkml']) == 1
+
+    def test_unsupported_target_type_with_rules_rejected(self) -> None:
+        ctx = make_ctx(
+            {
+                'config': {
+                    'targets': {
+                        'local': {
+                            'type': 'maildir',
+                            'path': '/tmp/mail',
+                            'rules': [{'labels': ['INBOX']}],
+                        }
+                    },
+                    'feeds': {},
+                },
+                'targets': {},
+                'feeds': {},
+                'deliveries': {},
+            }
+        )
+        deliveries = {'lkml': {'feed': 'https://lore.kernel.org/lkml', 'target': 'local'}}
+        with (
+            patch('korgalore.cli.get_feed_for_delivery', return_value=MagicMock(feed_key='lkml')),
+            pytest.raises(ConfigurationError, match="rules are only supported on 'gmail' and 'jmap' targets"),
+        ):
+            map_deliveries(ctx, deliveries)
+
+    def test_invalid_target_rule_rejected(self) -> None:
+        ctx = make_ctx(
+            {
+                'config': {
+                    'targets': {
+                        'my-gmail': {
+                            'type': 'gmail',
+                            'credentials': 'creds.json',
+                            'rules': [{'subject': '[', 'labels': ['INBOX']}],
+                        }
+                    },
+                    'feeds': {},
+                },
+                'targets': {},
+                'feeds': {},
+                'deliveries': {},
+            }
+        )
+        deliveries = {'lkml': {'feed': 'https://lore.kernel.org/lkml', 'target': 'my-gmail'}}
+        with (
+            patch('korgalore.cli.get_feed_for_delivery', return_value=MagicMock(feed_key='lkml')),
+            pytest.raises(ConfigurationError, match='invalid regex'),
+        ):
+            map_deliveries(ctx, deliveries)
+
+    def test_get_target_computes_requires_modify_without_deliveries(self, tmp_path: Path) -> None:
+        ctx = make_ctx(
+            {
+                'config': {
+                    'targets': {
+                        'my-gmail': {
+                            'type': 'gmail',
+                            'credentials': 'creds.json',
+                            'rules': [{'recipient': 'me@example.com', 'labels': ['INBOX']}],
+                        }
+                    },
+                    'deliveries': {},
+                },
+                'targets': {},
+            }
+        )
+        with patch('korgalore.cli.get_xdg_config_dir', return_value=tmp_path):
+            target = get_target(ctx, 'my-gmail')
+        assert isinstance(target, GmailTarget)
+        assert target.requires_modify is True
+
+    def test_track_add_validates_target_rules_and_labels_before_lei_search(self, tmp_path: Path) -> None:
+        runner = CliRunner()
+        bad_rules_obj = {
+            'config': {
+                'targets': {
+                    'my-gmail': {
+                        'type': 'gmail',
+                        'credentials': 'creds.json',
+                        'rules': [{'subject': '[', 'labels': ['INBOX']}],
+                    }
+                }
+            },
+            'targets': {},
+            'data_dir': tmp_path,
+        }
+        with (
+            patch('korgalore.cli.get_xdg_config_dir', return_value=tmp_path),
+            patch('korgalore.cli.create_lei_thread_search') as mock_lei,
+        ):
+            res = runner.invoke(track_add, ['https://lore.kernel.org/r/msg@example.com'], obj=bad_rules_obj)
+            assert res.exit_code == 1
+            mock_lei.assert_not_called()
+
+        bad_labels_obj = {
+            'config': {
+                'targets': {
+                    'my-gmail': {
+                        'type': 'gmail',
+                        'credentials': 'creds.json',
+                    }
+                }
+            },
+            'targets': {},
+            'data_dir': tmp_path,
+        }
+        with (
+            patch('korgalore.cli.get_xdg_config_dir', return_value=tmp_path),
+            patch('korgalore.cli.create_lei_thread_search') as mock_lei,
+        ):
+            res = runner.invoke(
+                track_add,
+                ['https://lore.kernel.org/r/msg@example.com', '-l', 'Archive/%Y'],
+                obj=bad_labels_obj,
+            )
+            assert res.exit_code == 1
+            mock_lei.assert_not_called()
diff --git a/tests/test_gui.py b/tests/test_gui.py
index 55f8472..2a917fd 100644
--- a/tests/test_gui.py
+++ b/tests/test_gui.py
@@ -25,6 +25,7 @@ from korgalore.google_creds import CommandCredentials, OAuthFileCredentials
 from korgalore.gui import target_can_reauthenticate
 from korgalore.imap_target import ImapTarget
 from korgalore.jmap_target import JmapTarget
+from tests.digest_helpers import make_ctx
 from tests.gui_helpers import make_app
 
 if TYPE_CHECKING:
@@ -426,3 +427,39 @@ class TestTargetCanReauthenticate:
         assert app.auth_needed_target is None
         assert statuses == ['Syncing...', 'Auth failed: work']
         assert mock_glib.idle_add.call_count == 2  # only item_sync disable/re-enable
+
+    def test_run_authenticate_uses_modify_scope_for_target_rules_without_deliveries(self, tmp_path: Path) -> None:
+        """_run_authenticate() constructs GmailTarget with requires_modify when only target rules exist."""
+        ctx = make_ctx(
+            {
+                'config': {
+                    'targets': {
+                        'work': {
+                            'type': 'gmail',
+                            'credentials': str(tmp_path / 'creds.json'),
+                            'rules': [{'recipient': 'me@example.com', 'labels': ['INBOX']}],
+                        }
+                    },
+                    'deliveries': {},
+                },
+                'targets': {},
+                'gui_mode': True,
+            }
+        )
+        app = make_app(sync_interval=300)
+        app.ctx = ctx
+        app.auth_needed_target = 'work'
+        app.item_auth = MagicMock()
+
+        with (
+            patch('korgalore.cli.get_xdg_config_dir', return_value=tmp_path),
+            patch('korgalore.gmail_target.GmailTarget.reauthenticate') as mock_reauth,
+            patch.object(app, 'update_status'),
+            patch('korgalore.gui.GLib'),
+        ):
+            app._run_authenticate()
+
+        mock_reauth.assert_called_once()
+        target = ctx.obj['targets']['work']
+        assert isinstance(target, GmailTarget)
+        assert target.requires_modify is True
diff --git a/tests/test_pull.py b/tests/test_pull.py
index 910eb1e..328a2b9 100644
--- a/tests/test_pull.py
+++ b/tests/test_pull.py
@@ -643,6 +643,23 @@ class TestDeliverCommitDebugLogging:
 
         assert ' -> Test Subject (labels: inbox, review)' in caplog.text
 
+    def test_deliver_commit_logs_initial_labels_from_rules(self, caplog: pytest.LogCaptureFixture) -> None:
+        """deliver_commit logs deduplicated combination of literal and initial labels."""
+        from korgalore.rules import parse_rules
+
+        feed = MagicMock()
+        feed.is_noop_commit.return_value = False
+        feed.get_message_at_commit.return_value = (
+            b'To: me@kernel.org\nSubject: Test Subject\nMessage-ID: <m1@example.com>\n\nBody'
+        )
+        target = MagicMock()
+        rules = parse_rules([{'recipient': 'me@kernel.org', 'labels': ['inbox', 'urgent']}], 'test')
+
+        with caplog.at_level(logging.DEBUG, logger='korgalore'):
+            deliver_commit('test-delivery', target, feed, 0, 'abc123', ['inbox', 'review'], rules=rules)
+
+        assert ' -> Test Subject (labels: inbox, review, urgent)' in caplog.text
+
     def test_deliver_commit_logs_without_labels_when_empty(self, caplog: pytest.LogCaptureFixture) -> None:
         """deliver_commit logs only subject when no labels are specified."""
         feed = MagicMock()
@@ -655,3 +672,105 @@ class TestDeliverCommitDebugLogging:
 
         assert ' -> Test Subject' in caplog.text
         assert 'labels:' not in caplog.text
+
+
+class TestDeliveryRulesExecution:
+    """Tests for evaluating rules and passing initial_labels during deliver_commit and pull."""
+
+    def test_deliver_commit_passes_initial_labels_when_rule_matches(self) -> None:
+        from korgalore.rules import parse_rules
+
+        feed = MagicMock()
+        feed.feed_key = 'lkml'
+        feed.is_noop_commit.return_value = False
+        feed.get_message_at_commit.return_value = (
+            b'From: alice@example.com\r\nTo: bob@kernel.org\r\nMessage-ID: <m1@example.org>\r\n\r\nBody'
+        )
+        target = MagicMock()
+        rules = parse_rules([{'recipient': 'bob@kernel.org', 'labels': ['INBOX']}], "delivery 'd'")
+
+        deliver_commit('d', target, feed, 0, 'commit1', ['Lists/LKML'], rules=rules)
+
+        assert target.import_message.call_args.kwargs['initial_labels'] == ['INBOX']
+
+    def test_deliver_commit_passes_none_when_rule_does_not_match(self) -> None:
+        from korgalore.rules import parse_rules
+
+        feed = MagicMock()
+        feed.feed_key = 'lkml'
+        feed.is_noop_commit.return_value = False
+        feed.get_message_at_commit.return_value = (
+            b'From: alice@example.com\r\nTo: list@vger.kernel.org\r\nMessage-ID: <m2@example.org>\r\n\r\nBody'
+        )
+        target = MagicMock()
+        rules = parse_rules([{'recipient': 'bob@kernel.org', 'labels': ['INBOX']}], "delivery 'd'")
+
+        deliver_commit('d', target, feed, 0, 'commit2', ['Lists/LKML'], rules=rules)
+
+        assert target.import_message.call_args.kwargs['initial_labels'] is None
+
+    def test_perform_pull_and_retry_combine_target_and_delivery_rules(self) -> None:
+        from korgalore.cli import retry_all_failed_deliveries
+        from korgalore.rules import parse_rules
+
+        feed = _make_feed('lkml')
+        feed.is_noop_commit.return_value = False
+        feed.get_message_at_commit.return_value = (
+            b'From: dev@example.org\r\n'
+            b'To: me@kernel.org\r\n'
+            b'Subject: [PATCH] Fix bug\r\n'
+            b'Message-ID: <patch@example.org>\r\n\r\nBody'
+        )
+        feed.get_failed_commits_for_delivery.return_value = []
+        feed.get_latest_commits_for_delivery.return_value = [(0, 'c1')]
+
+        tracked_feed = _make_feed('track-abc')
+        tracked_feed.is_noop_commit.return_value = False
+        tracked_feed.get_message_at_commit.return_value = (
+            b'From: dev@example.org\r\nTo: me@kernel.org\r\nMessage-ID: <reply@example.org>\r\n\r\nBody'
+        )
+        tracked_feed.get_failed_commits_for_delivery.return_value = [(0, 'retry-1')]
+        tracked_feed.get_latest_commits_for_delivery.return_value = [(0, 'c2')]
+
+        target = MagicMock()
+        target.identifier = 'personal'
+        target_rules = parse_rules([{'recipient': 'me@kernel.org', 'labels': ['INBOX']}], "target 'personal'")
+        delivery_rules = parse_rules([{'subject': 'PATCH', 'labels': ['Patches']}], "delivery 'd-lkml'")
+
+        ctx = make_ctx(
+            {
+                'config': {'deliveries': {'d-lkml': {}, 'track-abc': {}}},
+                'feeds': {'lkml': feed, 'track-abc': tracked_feed},
+                'deliveries': {
+                    'd-lkml': (feed, target, ['Lists/LKML'], None),
+                    'track-abc': (tracked_feed, target, ['Tracked'], None),
+                },
+                'target_rules': {'personal': target_rules},
+                'delivery_rules': {'d-lkml': delivery_rules},
+                'targets': {'personal': target},
+                'bozofilter': set(),
+                'hide_bar': True,
+            }
+        )
+
+        retry_all_failed_deliveries(ctx)
+        assert target.import_message.call_args.kwargs['initial_labels'] == ['INBOX']
+
+        target.import_message.reset_mock()
+        tracked_feed.get_failed_commits_for_delivery.return_value = []
+        with (
+            patch('korgalore.cli.map_deliveries'),
+            patch('korgalore.cli.map_tracked_threads'),
+            patch('korgalore.cli.lock_all_feeds'),
+            patch('korgalore.cli.unlock_all_feeds'),
+            patch('korgalore.cli.retry_all_failed_deliveries'),
+            patch('korgalore.cli.update_tracked_thread_activity'),
+            patch('korgalore.cli.close_requests_session'),
+            patch('korgalore.cli.get_tracking_manifest'),
+        ):
+            perform_pull(ctx, no_update=True, force=True, delivery_name=None)
+
+        calls = target.import_message.call_args_list
+        assert [c.kwargs['delivery_name'] for c in calls] == ['d-lkml', 'track-abc']
+        assert calls[0].kwargs['initial_labels'] == ['INBOX', 'Patches']
+        assert calls[1].kwargs['initial_labels'] == ['INBOX']
diff --git a/tests/test_rules.py b/tests/test_rules.py
new file mode 100644
index 0000000..e15981a
--- /dev/null
+++ b/tests/test_rules.py
@@ -0,0 +1,222 @@
+"""Tests for conditional initial-arrival delivery rules."""
+
+from typing import Any
+
+import pytest
+from liblore.utils import parse_message
+
+from korgalore import ConfigurationError
+from korgalore.rules import evaluate_rules, parse_rules
+
+
+def make_msg(raw: bytes) -> Any:
+    return parse_message(raw)
+
+
+class TestRuleValidation:
+    """Strict schema validation in parse_rules()."""
+
+    def test_none_returns_empty(self) -> None:
+        assert parse_rules(None, "delivery 'd'") == []
+
+    def test_zero_matchers_rule_allowed(self) -> None:
+        rules = parse_rules([{'labels': ['INBOX']}], "delivery 'd'")
+        assert len(rules) == 1
+        assert rules[0].labels == ('INBOX',)
+        assert rules[0].matches(make_msg(b'From: anyone@example.com\r\n\r\nBody'))
+
+    @pytest.mark.parametrize(
+        ('bad_rules', 'match'),
+        [
+            ('not-a-list', 'must be a list'),
+            ([123], 'must be a table'),
+            ([{'recipient': 'a@b.com'}], "missing required 'labels'"),
+            ([{'labels': []}], 'non-empty list'),
+            ([{'labels': 'INBOX'}], 'non-empty list'),
+            ([{'labels': [123]}], 'non-empty strings'),
+            ([{'labels': ['   ']}], 'non-empty strings'),
+            ([{'labels': ['Archive/%Y']}], 'strftime templates'),
+            ([{'labels': ['INBOX'], 'first_only': True}], 'unknown keys: first_only'),
+            ([{'labels': ['INBOX'], 'unknown': 'val'}], 'unknown keys: unknown'),
+            ([{'labels': ['INBOX'], 'recipient': 42}], 'string or list of strings'),
+            ([{'labels': ['INBOX'], 'recipient': []}], 'must not be empty'),
+            ([{'labels': ['INBOX'], 'recipient': [123]}], 'entries must be strings'),
+            ([{'labels': ['INBOX'], 'from': 'notanemail'}], 'invalid email pattern'),
+            ([{'labels': ['INBOX'], 'from': '@'}], 'invalid domain pattern'),
+            ([{'labels': ['INBOX'], 'from': 'a@b@c.com'}], 'invalid email pattern'),
+            ([{'labels': ['INBOX'], 'to': 'has space@example.com'}], 'invalid address pattern'),
+            ([{'labels': ['INBOX'], 'subject': '['}], 'invalid regex'),
+            ([{'labels': ['INBOX'], 'not_subject': ['ok', '(']}], 'invalid regex'),
+            ([{'labels': ['INBOX'], 'subject': []}], 'must not be empty'),
+            ([{'labels': ['INBOX'], 'header': 'List-Id'}], 'non-empty table'),
+            ([{'labels': ['INBOX'], 'header': {}}], 'non-empty table'),
+            ([{'labels': ['INBOX'], 'header': {'  ': 'foo'}}], 'keys must be non-empty strings'),
+            ([{'labels': ['INBOX'], 'header': {'List-Id': []}}], 'must not be empty'),
+            ([{'labels': ['INBOX'], 'header': {'List-Id': '[unclosed'}}], 'invalid regex'),
+        ],
+        ids=[
+            'rules-not-list',
+            'entry-not-table',
+            'missing-labels',
+            'empty-labels',
+            'labels-string',
+            'label-int',
+            'label-whitespace',
+            'label-strftime',
+            'first-only-rejected',
+            'unknown-key',
+            'recipient-int',
+            'recipient-empty-list',
+            'recipient-list-int',
+            'invalid-email-no-at',
+            'invalid-domain-bare-at',
+            'invalid-email-two-ats',
+            'invalid-addr-whitespace',
+            'invalid-subject-regex',
+            'invalid-not-subject-regex',
+            'empty-subject-list',
+            'header-string',
+            'header-empty-dict',
+            'header-blank-key',
+            'header-empty-patterns',
+            'header-invalid-regex',
+        ],
+    )
+    def test_invalid_configs_rejected(self, bad_rules: Any, match: str) -> None:
+        with pytest.raises(ConfigurationError, match=match):
+            parse_rules(bad_rules, "delivery 'd'")
+
+
+class TestAddressMatching:
+    """Address matchers: recipient, to, cc, from, not_recipient, not_from."""
+
+    def test_recipient_checks_to_cc_and_resent_headers(self) -> None:
+        msg = make_msg(
+            b'From: Sender <sender@example.org>\r\n'
+            b'To: Alice <Alice@Example.com>\r\n'
+            b'Cc: Bob <bob@kernel.org>\r\n'
+            b'Resent-To: charlie@test.net\r\n'
+            b'Resent-Cc: dave@other.net\r\n\r\nBody'
+        )
+        assert evaluate_rules(parse_rules([{'recipient': 'alice@example.com', 'labels': ['A']}], 'test'), msg) == ['A']
+        assert evaluate_rules(parse_rules([{'recipient': 'bob@kernel.org', 'labels': ['B']}], 'test'), msg) == ['B']
+        assert evaluate_rules(parse_rules([{'recipient': 'charlie@test.net', 'labels': ['C']}], 'test'), msg) == ['C']
+        assert evaluate_rules(parse_rules([{'recipient': 'dave@other.net', 'labels': ['D']}], 'test'), msg) == ['D']
+
+    def test_to_and_cc_do_not_cross_match(self) -> None:
+        msg = make_msg(b'From: a@example.com\r\nTo: to-user@example.com\r\nCc: cc-user@example.com\r\n\r\nBody')
+        to_rule = parse_rules([{'to': 'cc-user@example.com', 'labels': ['X']}], 'test')
+        cc_rule = parse_rules([{'cc': 'to-user@example.com', 'labels': ['Y']}], 'test')
+        assert evaluate_rules(to_rule, msg) == []
+        assert evaluate_rules(cc_rule, msg) == []
+
+        to_ok = parse_rules([{'to': 'to-user@example.com', 'labels': ['X']}], 'test')
+        cc_ok = parse_rules([{'cc': 'cc-user@example.com', 'labels': ['Y']}], 'test')
+        assert evaluate_rules(to_ok, msg) == ['X']
+        assert evaluate_rules(cc_ok, msg) == ['Y']
+
+    def test_domain_suffix_does_not_falsely_match_superstring_domain(self) -> None:
+        rule = parse_rules([{'recipient': '@domain.com', 'labels': ['INBOX']}], 'test')
+        exact = make_msg(b'To: user@DOMAIN.COM\r\n\r\nBody')
+        lookalike = make_msg(b'To: user@notdomain.com\r\n\r\nBody')
+        subdomain = make_msg(b'To: user@sub.domain.com\r\n\r\nBody')
+
+        assert evaluate_rules(rule, exact) == ['INBOX']
+        assert evaluate_rules(rule, lookalike) == []
+        assert evaluate_rules(rule, subdomain) == []
+
+    def test_folded_and_encoded_display_name_addresses(self) -> None:
+        raw = (
+            b'From: =?utf-8?q?Doe,_John?= <john@example.com>\r\n'
+            b'To: linux-input@vger.kernel.org,\r\n'
+            b'  "Maintainer, Jane" <JANE@KERNEL.ORG>\r\n\r\nBody'
+        )
+        msg = make_msg(raw)
+        rule = parse_rules([{'from': 'john@example.com', 'to': 'jane@kernel.org', 'labels': ['INBOX']}], 'test')
+        assert evaluate_rules(rule, msg) == ['INBOX']
+
+    def test_rfc2047_quoted_display_name_with_embedded_addr_does_not_spoof(self) -> None:
+        raw = b'To: =?utf-8?q?Quoted_=22Name=22_=3Cbob=40kernel.org=3E=2C_ci?= <real@example.com>\r\n\r\nBody'
+        msg = make_msg(raw)
+        spoofed = parse_rules([{'recipient': 'bob@kernel.org', 'labels': ['INBOX']}], 'test')
+        real = parse_rules([{'recipient': 'real@example.com', 'labels': ['INBOX']}], 'test')
+
+        assert evaluate_rules(spoofed, msg) == []
+        assert evaluate_rules(real, msg) == ['INBOX']
+
+    def test_negative_address_matchers(self) -> None:
+        rules = parse_rules(
+            [
+                {
+                    'recipient': '@example.com',
+                    'not_recipient': ['bot@example.com', '@noreply.com'],
+                    'not_from': '@bots.org',
+                    'labels': ['INBOX'],
+                }
+            ],
+            'test',
+        )
+        ok = make_msg(b'From: human@kernel.org\r\nTo: alice@example.com, bob@example.org\r\n\r\nBody')
+        blocked_rcpt = make_msg(b'From: human@kernel.org\r\nTo: alice@example.com, bot@example.com\r\n\r\nBody')
+        blocked_from = make_msg(b'From: ci@bots.org\r\nTo: alice@example.com\r\n\r\nBody')
+
+        assert evaluate_rules(rules, ok) == ['INBOX']
+        assert evaluate_rules(rules, blocked_rcpt) == []
+        assert evaluate_rules(rules, blocked_from) == []
+
+
+class TestSubjectAndHeaderMatching:
+    """Subject regexes, header regexes, logical AND/OR combinations."""
+
+    def test_subject_and_not_subject_with_encoded_and_folded_headers(self) -> None:
+        rules = parse_rules(
+            [
+                {
+                    'subject': [r'\[PATCH', r'\[GIT PULL\]'],
+                    'not_subject': [r'\[RFC', r'\bWIP\b'],
+                    'labels': ['Review'],
+                }
+            ],
+            'test',
+        )
+        match = make_msg(b'Subject: =?utf-8?q?=5BPATCH_v2=5D?= input:\r\n  fix <bug@kernel.org>\r\n\r\nBody')
+        excluded = make_msg(b'Subject: [RFC PATCH] input: test\r\n\r\nBody')
+        no_subj = make_msg(b'From: a@b.com\r\n\r\nBody')
+
+        assert evaluate_rules(rules, match) == ['Review']
+        assert evaluate_rules(rules, excluded) == []
+        assert evaluate_rules(rules, no_subj) == []
+
+    def test_missing_subject_passes_not_subject_only_rule(self) -> None:
+        rules = parse_rules([{'not_subject': r'\[WIP\]', 'labels': ['INBOX']}], 'test')
+        assert evaluate_rules(rules, make_msg(b'From: a@b.com\r\n\r\nBody')) == ['INBOX']
+
+    def test_header_table_and_multiple_instances(self) -> None:
+        rules = parse_rules(
+            [
+                {
+                    'header': {
+                        'List-Id': r'<linux-input\.vger\.kernel\.org>',
+                        'X-Tag': ['urgent', 'security'],
+                    },
+                    'labels': ['Urgent'],
+                }
+            ],
+            'test',
+        )
+        msg = make_msg(b'list-id: <linux-input.vger.kernel.org>\r\nX-Tag: normal\r\nX-Tag: Security-Fix\r\n\r\nBody')
+        missing_one = make_msg(b'List-Id: <linux-input.vger.kernel.org>\r\n\r\nBody')
+
+        assert evaluate_rules(rules, msg) == ['Urgent']
+        assert evaluate_rules(rules, missing_one) == []
+
+    def test_multiple_matching_rules_preserve_order_and_deduplicate(self) -> None:
+        rules = parse_rules(
+            [
+                {'recipient': 'alice@example.com', 'labels': ['INBOX', 'Direct']},
+                {'subject': 'urgent', 'labels': ['Direct', 'UNREAD', 'Urgent']},
+            ],
+            'test',
+        )
+        msg = make_msg(b'To: alice@example.com\r\nSubject: Urgent patch\r\n\r\nBody')
+        assert evaluate_rules(rules, msg) == ['INBOX', 'Direct', 'UNREAD', 'Urgent']
diff --git a/tests/test_tracked_thread_delivery.py b/tests/test_tracked_thread_delivery.py
index 23308c5..f381182 100644
--- a/tests/test_tracked_thread_delivery.py
+++ b/tests/test_tracked_thread_delivery.py
@@ -93,6 +93,55 @@ class TestTrackedThreadDeliveryTuple:
         _, _, labels, _ = deliveries[tracked.track_id]
         assert labels == ['patch-review', 'urgent']
 
+    def test_target_rules_loaded_without_static_deliveries(self, tmp_path: Path) -> None:
+        """Tracked threads get Gmail modify scope and parsed target_rules without static deliveries."""
+        now = datetime.now(UTC)
+        tracked = TrackedThread(
+            track_id='track-rule1',
+            msgid='<rule@example.com>',
+            subject='Rule test',
+            target='personal',
+            labels=['Tracked'],
+            lei_path=tmp_path / 'lei-rule1',
+            created=now,
+            last_update=now,
+            last_new_message=now,
+            status=TrackStatus.ACTIVE,
+            message_count=1,
+        )
+        ctx = make_ctx(
+            {
+                'config': {
+                    'targets': {
+                        'personal': {
+                            'type': 'gmail',
+                            'credentials': 'creds.json',
+                            'rules': [{'recipient': 'me@kernel.org', 'labels': ['INBOX']}],
+                        }
+                    },
+                    'deliveries': {},
+                },
+                'targets': {},
+                'feeds': {},
+                'deliveries': {},
+                'data_dir': tmp_path / 'kgl-test',
+            }
+        )
+        manifest = MagicMock()
+        manifest.check_and_expire_threads.return_value = []
+        manifest.get_active_threads.return_value = [tracked]
+        with (
+            patch('korgalore.cli.get_tracking_manifest', return_value=manifest),
+            patch('korgalore.cli.LeiFeed', return_value=MagicMock()),
+            patch('korgalore.cli.get_xdg_config_dir', return_value=tmp_path),
+        ):
+            map_tracked_threads(ctx)
+
+        _, target, _, _ = ctx.obj['deliveries'][tracked.track_id]
+        assert isinstance(target, GmailTarget)
+        assert target.requires_modify is True
+        assert len(ctx.obj['target_rules']['personal']) == 1
+
 
 class TestTrackAddPreFlightAndFailureHandling:
     """Tests for pre-flight validation and mid-loop failure handling in track_add."""

-- 
2.56.1.987.g2ec0ab4260-goog

