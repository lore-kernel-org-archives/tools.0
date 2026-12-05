Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796453796;
	b=ry5IU4uhpewGwfmRAOXNbzOhumgdavUJkkPYWPqV0wxsMA/SJF9xZKvPc+dE6bnsmQG5
	 I8ofQlDRu3H3St1Ul+oi37k/BoV6AxnntgPw/D8Bwu/L8zrYNUUL7maax4zENT5t2Jizj
	 XXIAIsYzh0Csz23CK3WhiTGlA4+v9Al0cKsbcdomEvFpXUt8Qxb15b/FC/IWjDDd+iNig
	 EYaLKc8zkGqg9C9+iPFQSbswoy0TuFebnCHp0YSDCHii7E37sQUpgz307AAmP0bjthHGN
	 EQEI6WFwMqrsbjYU3P3lG3n4aFYjAK0fGWRUCcGkX/SEXLpj+pwn4pfg5IyNRfdJUOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453796;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=rhoH5R43mER5OD28UNChUQJ3nwhTu5HHokmfxRy7rjY=;
	b=WENZ/D/DkZjt1+jmIhj0ouA8GXgSvVV5Sr+KQb6atVALG9TTQURMZFmHJVP9/L4AF/+Q
	 XqoRGzIBrd5rt7/J7ZWBbBT7C1OfDO6LkD/qm3KyLQ56KeXPxdad+CXEfNe2HzX0Bf0St
	 pdj3YhWN1BsBAK2kWpd7QeMDqfkgQkUOm2p45nrF7mACfFEuqVE+YqSgNWZrgij7o9xET
	 CTIB1adC/3/4l/x0tdByM768xeFF+GJ6jEpxsn25W42q/OCNQue7TCDjfLwSoagII1v4n
	 Ai2JbUjnrhR089xYJakqCuaZ3P13PUQj9ZZcc+1b2kBXTISX9fShEGkrJzvOuRJkuQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=socg5POO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17585606A322
	for <tools@linux.kernel.org>; Sat,  5 Dec 2026 06:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=socg5POO
Received: by smtp.kernel.org (Postfix)
	id A97ED1F00A13; Sat,  5 Dec 2026 06:56:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796453795;
	b=ae+/+m2aYAqo0nXxWJd+3NKnn8RO2AzxzNg8ImHEEv3WdOu0lXLEXjbwh2MJIUxxbJ8R
	 bDLbrVew6dKwefOONPcOSDBoyX3Tb48eUjhvyXMtzg4Qt1sVAs0Zm1vriRk4WfWLR3oGM
	 oaKIB+kzlewGfEx6QiY5yRdlQyFWxwBXWkCRl89EtxjJdBEC/TpGEI703A7zgCtr4PBoU
	 kfPUnJTTmsj4AoDZzVkX+hbOLu5w2McgJrrUXDfZrC8DtD59J7xnGBS20KLIWnYf8fpph
	 4zvGHBBsJyaXv6AwGbFr8PgjPGQWx3kdgR4LwrqElG6SK0NySgJ06OJqj8goc0XbZbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796453795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rhoH5R43mER5OD28UNChUQJ3nwhTu5HHokmfxRy7rjY=;
	b=zvoi7/gacLo1zZr9Q5y4Fat0aBMMrm/TGNWVDWl8A/wS1E/AXzRFp+jFkdR4Y2eKP8Bf
	 s0j44Za6qSFT4clM19xUowUQ6IccYgE+hVgjS9jt0TVDimngSjRgFkx2TSdQTK+idBsUi
	 39M5xg2whoHB8TocH39zN+hkfh8kpE3rDVK9j+dXNc4H+oAS0zt3j0B90SJ7xmTjH7NLu
	 2vEoH+astMCdZysRZAyf9LAQ16jFe+3BUdakNWX6K+lExxBDIMIPAyzFXGcCaq9+JBpJy
	 m/hyHKF0GO48o6bAGL743G+7KcR31B/zjgy3QuE5xPy50o0ssNGktFOlAG8bqN3zHvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=socg5POO;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1400F1F0092B
	for <tools@kernel.org>; Sat,  5 Dec 2026 06:56:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=socg5POO
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 1400F1F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so2231778c88.0
        for <tools@kernel.org>; Fri, 04 Dec 2026 22:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453794; x=1797058594; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhoH5R43mER5OD28UNChUQJ3nwhTu5HHokmfxRy7rjY=;
        b=socg5POOZLC0LUGu58bY2v7i64CzfoukqfkZxUxY/XE04J4osUt7bVj4kLdmcA34ra
         fQXffbRvq0h+3FipUZoMN5wOrainVBI32kTaVjOsfZmiWzWqGuXcxgL75ABaP9ekSsWv
         4ogY4wARVqF/WZBCgq0YiFJGKrIBzFnKG1JgIuZXxBQrqRKg8I619k4eTX9UwakRjBYo
         HHL5lN0BACyF/UC1TaTKdII2hVc8nPDdJJsbybHtxvbAIv612ieasU9iooNtNlyV25Uf
         saIKANsUXMddQynW4xoOmvncWCRtPC7rcA7Efhujv94mqMZdVcya7tW/ni5sXYKtBAz+
         KnFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453794; x=1797058594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhoH5R43mER5OD28UNChUQJ3nwhTu5HHokmfxRy7rjY=;
        b=22gfHsW45WWUpc1ryd63Qk9b2kDFUXJMj/TFEqX3v1QBj7CyM3W2sx59Uut1I8ND7F
         XU+O5jTfivoABr7JfdCcXweui7JzA+nItgg0ko+pvsA3UW+poD4Z0PTTKKAmS8+ld8Qh
         F5np6YE4HkPwwCaBrtMi0j7lF3kZrONk1RzfKq+j5A3G9QbipYqc/DDjrVLujbbcJyka
         l3CnuCK+Z3UgIo9xY/yzwBXkX5eTx6yfuz55RdnWWeniZEYilIqOQIhrTFPYm23NbJui
         8RDsTydg1kKFufELPgnhtfr240LXTJynqQpml8gAuAR9K7wfJOGhQ7yf/22f8y0bgBo5
         so1A==
X-Gm-Message-State: APuU4Z9I1HZvqnqUtEBrTp0YWgO5E+CEenJ7yWjl/xW6ZPHjkbfu1XAt
	yf79OKOKTGjc4z0jcN6c1bofnJjTAywyVpkMZx7KC3nPu822ZXLJLY2/bUHVcQ==
X-Gm-Gg: AZFdTZcdlsT+G4yySRj+baAu+e6VarUSmAHTRFKQ2sYrYtFJXd/pwgeTVZw3Zr/ZYEd
	NwyT/VWEERRTtuB7ZkAPD7k6Qx9lQSafMhNsOwuxAqnTdG3iySl/R7EvEp4sViMka/lxhTKAvfr
	o4VHEaoAyRUlZe8sCvH/julfEnhqf/GS8JpkkfjhEr3KOOLRV3Z3DlBLzTeppW+5xIv1c1lLPg9
	hwYHUGHhwYHEr/Tgtb6B+f6YdRbiUwwPdjPWtfQX/Tv9rCg1t4y5F74vxZymu6OYK2PTa+Gp1E1
	kLYQjHbkb/mPqjdQYUoMBVHVWfrxcKSEEXP4VaFS72j6hGotBkuQtyufWKGr2T3+zsYgRc6T7Qd
	ycwXw90xhTknIM65UvZg8Wn2eAm7Qxeb/aw5WvYKiHQtxMh/KmElAyb4h/no7crzpcAk8lwZjlR
	ObW8FdAfayI1GAvqdj7GmubHhlH+dB/EmITo+8lSyc+pQl/hYg2r+CaFzznk38hsCQzyX+RRRyK
	LX2zdRMLR1K83eM3g0zCBzWb87EkJrhvSVavtKFTRJA0mR3d5Grw992CPLyysNLpoceN8xUzhmD
	LAE4nzmOGVZU25UiCZBwiOQBciZ4A0wngxaw+tt6FvnwEK6DP93EQAKu/8vL31s0nLY2V9hRL0i
	tVrW7YezzbaaeJXLjvA==
X-Received: by 2002:a05:701a:cc82:20b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b5d70c4fc1mr3593987c88.12.1796453793935;
        Fri, 04 Dec 2026 22:56:33 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm12389873c88.3.2026.12.04.22.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:56:33 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:56:16 -0800
Subject: [PATCH kgl 1/4] Disable interactive OAuth flows when stdin is not
 a terminal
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
Message-Id: <20261204-delivery-rules-v1-1-80af76016200@gmail.com>
References: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
In-Reply-To: <20261204-delivery-rules-v1-0-80af76016200@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Target initialization previously treated any CLI invocation without
GUI mode enabled as interactive. When running unattended under systemd
timers or cron jobs where standard input is not connected to a
terminal, missing credentials or expired refresh tokens could block
indefinitely waiting for a browser OAuth callback.

Require both non-GUI mode and a terminal on standard input before
enabling interactive authentication flows for target services.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 src/korgalore/cli.py   |  4 ++--
 tests/test_cli_misc.py | 61 +++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 62 insertions(+), 3 deletions(-)

diff --git a/src/korgalore/cli.py b/src/korgalore/cli.py
index 0692ab8..68f5e2d 100644
--- a/src/korgalore/cli.py
+++ b/src/korgalore/cli.py
@@ -275,8 +275,8 @@ def get_target(ctx: click.Context, identifier: str) -> Any:
     target_type = details.get('type', '')
 
     # Instantiate based on type
-    # In GUI mode, don't run interactive OAuth flows
-    interactive = not ctx.obj.get('gui_mode', False)
+    # In GUI mode or non-interactive terminals, don't run interactive OAuth flows
+    interactive = not ctx.obj.get('gui_mode', False) and sys.stdin.isatty()
     service: Any
     if target_type == 'gmail':
         service = get_gmail_target(
diff --git a/tests/test_cli_misc.py b/tests/test_cli_misc.py
index e351b0b..9c7ed0e 100644
--- a/tests/test_cli_misc.py
+++ b/tests/test_cli_misc.py
@@ -10,12 +10,14 @@ noise into somebody's debug log.
 """
 
 import io
+from unittest.mock import patch
 
 import click
 import pytest
 
 from korgalore import format_key_for_display
-from korgalore.cli import progress_file
+from korgalore.cli import get_target, progress_file
+from tests.digest_helpers import make_ctx
 
 
 @pytest.mark.parametrize(
@@ -75,3 +77,60 @@ def test_hidden_bar_writes_nothing_to_stdout(capsys: pytest.CaptureFixture[str])
     # stream is what keeps it off the user's terminal, so check it landed here.
     assert isinstance(stream, io.StringIO)
     assert 'Hiding' in stream.getvalue()
+
+
+def test_get_target_interactive_when_tty_and_not_gui() -> None:
+    ctx = make_ctx(
+        {
+            'config': {'targets': {'test': {'type': 'gmail', 'credentials': 'creds.json'}}},
+            'targets': {},
+            'gui_mode': False,
+        }
+    )
+    with (
+        patch('sys.stdin.isatty', return_value=True),
+        patch('korgalore.cli.get_gmail_target') as mock_gmail,
+    ):
+        mock_gmail.return_value = 'target-service'
+        res = get_target(ctx, 'test')
+        assert res == 'target-service'
+        assert mock_gmail.call_args.kwargs['interactive'] is True
+        assert mock_gmail.call_args.kwargs['identifier'] == 'test'
+
+
+def test_get_target_non_interactive_when_not_tty() -> None:
+    ctx = make_ctx(
+        {
+            'config': {'targets': {'test': {'type': 'gmail', 'credentials': 'creds.json'}}},
+            'targets': {},
+            'gui_mode': False,
+        }
+    )
+    with (
+        patch('sys.stdin.isatty', return_value=False),
+        patch('korgalore.cli.get_gmail_target') as mock_gmail,
+    ):
+        mock_gmail.return_value = 'target-service'
+        res = get_target(ctx, 'test')
+        assert res == 'target-service'
+        assert mock_gmail.call_args.kwargs['interactive'] is False
+        assert mock_gmail.call_args.kwargs['identifier'] == 'test'
+
+
+def test_get_target_non_interactive_when_gui_mode() -> None:
+    ctx = make_ctx(
+        {
+            'config': {'targets': {'test': {'type': 'gmail', 'credentials': 'creds.json'}}},
+            'targets': {},
+            'gui_mode': True,
+        }
+    )
+    with (
+        patch('sys.stdin.isatty', return_value=True),
+        patch('korgalore.cli.get_gmail_target') as mock_gmail,
+    ):
+        mock_gmail.return_value = 'target-service'
+        res = get_target(ctx, 'test')
+        assert res == 'target-service'
+        assert mock_gmail.call_args.kwargs['interactive'] is False
+        assert mock_gmail.call_args.kwargs['identifier'] == 'test'

-- 
2.56.1.987.g2ec0ab4260-goog

