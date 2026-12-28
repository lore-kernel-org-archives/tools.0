Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798457866;
	b=gSKbdk2HajWFAirgxTHfrOkmTV8YqerKOd1YKAwcuczKDuYWclbq898n8AmxqV4aazqV
	 y4wioGSpNsXBi32glATnAIXyGzSLbigC9C2W+MuLBSdciE3ShFjR2t4AYcrOrITCwYOPp
	 pJkjRkAIujb8UvfuJGLzIXWeDKhScanx89EZeYGJ6O4S8NvZklX3zE1Jiwk/WRDtnlDqC
	 ORpdZR//pruAyddmC5StbHDrc5sUFIZySzqZfuDVv/W7q0z7FcnWXk1QdrIiTphU9yZ12
	 vq2pqfGrPRUY5XmMbKEtvYephtDn1MDOyWD/9kNJpLYfVZn6g/rk/uCNZ/+EzyPM9+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457866;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=2wP+pyqqi6FbKcehSy1LbrftJy32mmvTvFuFqo3DN8c=;
	b=4/PTB5uHSePwsZVIm9zuznt1HsCdnPftTTnEZY7jCJ5JHovf0xdVDGVc19iHIAVO7NM0
	 n0x91NfcwF+wFXNG2ldKFdqs1Qk7FlRAUOtosRw8+bWww8IZtG74mNXSIFIGuxPh4tT6o
	 t/w1RkSrydYyNSa3Ooq7jolElBx7CdJBGazbht0i4YMXM85BZEYXPwWX76rLyeGft3tpK
	 MyfzcxTCV0lm6RUmo0bwWnQe7KfZmR5Eam12PAz5hR+3X3gXIo746BXsxVEFqvVnPLGXa
	 5ANHnj5i+3zGtYe3VgZGltVoODimtOTaAobedzuun0DGlFbJ7oxH9ieM+QDkDUQBk5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMEHTlyh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE75606A31F
	for <tools@linux.kernel.org>; Mon, 28 Dec 2026 11:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMEHTlyh
Received: by smtp.kernel.org (Postfix)
	id 71F0E1F000DB; Mon, 28 Dec 2026 11:37:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798457866;
	b=Goc+fJI/si+r3ULJY1SVasXVN4zGkIxPkDkMV7gPkvjWYNUv9ivfJspRQ88GLlNt0Tk9
	 IjSciGTeFlM4ljFMO2EF+ukP3Z65PDnGgXBchZQoPkqIcjzsd7bJl0Kri7p2zPvc1KqMb
	 8lNz4PvyaVFXADy+30TxbN7KnXB7i5Jzj2VXlz0s3+u0OpWzaDAlgVDz/A4mtBWgh8ipO
	 FeAUGa7UAsHn37v0kxi8r1fCnutJjuFc+C/RlHbCjoO9FZsR460WCvCH6bkzhnqBokGaK
	 lzOpC825GEoAp3KTNiRQ/9ihhodiXokK4QjkAoYv/m6xYeFVg64p4Izv6DzkisSiXDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457866;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2wP+pyqqi6FbKcehSy1LbrftJy32mmvTvFuFqo3DN8c=;
	b=HOEP3PsPQEwp6T78MzPeNF0QEYpxwRZIqZ6k+tzJqZdmCjJEBUHQzRZ17C0wipc16hEp
	 8yfxx9qQSpU7zCuma+7JqtEogk6PSk4TdK9X56TLD9BRgsfmnhA+fLqYyrDLeQ2b1b2q/
	 HIv1N0LOoMalm2hJW1N4Ux+zNzG9SNo6t+eqp+2vOXLJ+Mma1TbsEAD51aHZpuiHUY37O
	 zy8X1A3HyvABkBYT/8vehb5376mGMTup7sCNuPNuID8QQkU3fEQYWAJWiDS9AvvPRrWxG
	 GBGsVKFMn7YeXNXCDrNmJIu8Pd/QCn6vu7hqepE6J79QILOkuS+HohHSh1L9/eMs+/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C33951F000D9;
	Mon, 28 Dec 2026 11:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457866;
	bh=2wP+pyqqi6FbKcehSy1LbrftJy32mmvTvFuFqo3DN8c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kMEHTlyh7fGdTiYLYP2Nadv6QiiQbc7G09KRt9MddDS311ICQPlUGlVLxD9TmKMju
	 UQGpclHOyc+aiRamVcjftfyn/lM746JvXGBAunCZ50k6H4ydxJAtBKe6eYhTwsreuV
	 803B1DpBd5zj9Zt3u3KpTZtaO6GKnYFcKb8mnTeSCggsz1tFXOeywT806h1fWR4Ouc
	 0E1BWdVUsdb2F5jyCe0fUURJBDp+ZGIzwyJPRRjkvESeOh8u/DtLWi0wOpWvCshOKn
	 Go34daIJRSBhLaTwWv22NSf/bYuwdw/A5ubJ0W0lrVkpGNQva8bTRsB8h59U27vASh
	 Use2qsiTfn5Wg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16CA25831C;
	Mon, 28 Dec 2026 11:37:45 +0000 (UTC)
From: Tom Fitzhenry via B4 Relay <devnull+tom.tom-fitzhenry.me.uk@kernel.org>
Date: Mon, 28 Dec 2026 22:37:30 +1100
Subject: [PATCH b4] ez: support openssh keys in auth_new()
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
Message-Id: <20261228-openssh-web-auth-v1-1-d4217d65ea7b@tom-fitzhenry.me.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMzQqDMBAGX0X23AUNGqSvUnpw9avZHqJk/QPx3
 Zu2xxmYOcmQFEb34qSETU2nmKG6FdSHLo5gHTKTK52vnGt5mhHNAu8Q7tYlsAiGxpdeGl9Tzua
 Elx6/5YOkpuff2Spv9Mv3Rdf1AcesOb94AAAA
X-Change-ID: 20261228-openssh-web-auth-bbed5606b564
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>, 
 Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1798457863; l=3944;
 i=tom@tom-fitzhenry.me.uk; h=from:subject:message-id;
 bh=SCC3REPgnPOFpSB2z4mLQOCs4xTv7ISJwaMZrgXizN8=;
 b=U1NIU0lHAAAAAQAAAEoAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAAAgDXehCuTKA
 LHgb0dV4iN0i0u2llSZLYgKMx+YPQY94aMAAAAEc3NoOgAAAAZwYXRhdHQAAAAAAAAABnNoYTUx
 MgAAAGcAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAABAiLMfPf0FGXqWCGRfMzi6WO5
 6T70+nJJlbEHLl6a07aixkFgCe++UwDmY4zm/wEyBl3ckTBzM8SEkQJCcyS3lCQEAAPL3
X-Developer-Key: i=tom@tom-fitzhenry.me.uk; a=openssh;
 fpr=SHA256:iW7ZhkItpYkdkVqq2vhEns5lEAcinyFe0f7Wyyt9NdA
X-Endpoint-Received: by B4 Relay for tom@tom-fitzhenry.me.uk/default with
 auth_id=2025
X-Original-From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
Reply-To: tom@tom-fitzhenry.me.uk
Content-Transfer-Encoding: 7bit

From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

The web submission endpoint (misc/send-receive.py) already delegates
signature verification to patatt.PatattMessage.validate(), which
supports openssh keys, including FIDO2 (ed25519-sk) keys.

Read the OpenSSH public key in auth_new() and send its '<type> <key>'
representation so contributors using openssh signing keys can register
with a web submission endpoint.

Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
---
 src/b4/ez.py                   | 16 ++++++++++++++++
 src/tests/test_send_receive.py | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/src/b4/ez.py b/src/b4/ez.py
index 20278bc..009b8fb 100644
--- a/src/b4/ez.py
+++ b/src/b4/ez.py
@@ -222,6 +222,22 @@ def auth_new() -> None:
 
         sk = SigningKey(keydata.encode(), encoder=Base64Encoder)
         pubkey = base64.b64encode(sk.verify_key.encode()).decode()
+    elif algo == 'openssh':
+        keypath = pathlib.Path(os.path.expanduser(os.path.expandvars(keydata)))
+        if keypath.suffix != '.pub':
+            pubpath = keypath.with_name(f'{keypath.name}.pub')
+            if pubpath.exists():
+                keypath = pubpath
+        try:
+            parts = keypath.read_text().split()
+            if len(parts) < 2 or not parts[0].startswith(('ssh-', 'ecdsa-', 'sk-')):
+                raise ValueError('not a valid OpenSSH public key')
+            pubkey = f'{parts[0]} {parts[1]}'
+        except (OSError, ValueError) as ex:
+            logger.critical(
+                'CRITICAL: unable to read OpenSSH public key %s: %s', keypath, ex
+            )
+            sys.exit(1)
     else:
         logger.critical(
             'CRITICAL: algorithm %s not currently supported for web endpoint submission',
diff --git a/src/tests/test_send_receive.py b/src/tests/test_send_receive.py
index 8178c08..9af8992 100644
--- a/src/tests/test_send_receive.py
+++ b/src/tests/test_send_receive.py
@@ -13,6 +13,7 @@ import importlib.util
 import logging
 import pathlib
 import re
+import shutil
 import smtplib
 import sqlite3
 import subprocess
@@ -267,6 +268,44 @@ def test_auth_lifecycle(endpoint: Endpoint, tmp_path: pathlib.Path) -> None:
     assert endpoint.rows()[0][0] > 1
 
 
+def test_auth_lifecycle_openssh(endpoint: Endpoint, tmp_path: pathlib.Path) -> None:
+    if not shutil.which('ssh-keygen'):
+        pytest.skip('ssh-keygen not available')
+
+    keyfile = tmp_path / 'id_ed25519'
+    subprocess.run(
+        ['ssh-keygen', '-t', 'ed25519', '-N', '', '-f', str(keyfile), '-q'],
+        check=True,
+    )
+    parts = keyfile.with_name('id_ed25519.pub').read_text().split()
+    pubkey = f'{parts[0]} {parts[1]}'
+
+    res = endpoint.post(
+        action='auth-new', identity=IDENTITY, selector='ssh', pubkey=pubkey
+    )
+    assert res['result'] == 'success', res
+    challenge = endpoint.last_challenge()
+
+    patatt.KEYCACHE.pop(IDENTITY, None)
+    msg = email.message.EmailMessage()
+    msg.add_header('From', IDENTITY)
+    msg.add_header('Subject', 'b4-send-verify')
+    msg.add_header('Message-ID', b4.make_msgid())
+    msg.set_payload(f'verify:{challenge}\n', charset='utf-8')
+    signed = patatt.rfc2822_sign(
+        msg.as_bytes(policy=b4.emlpolicy),
+        config={
+            'identity': IDENTITY,
+            'selector': 'ssh',
+            'signingkey': f'openssh:{keyfile}',
+        },
+    ).decode()
+
+    res = endpoint.post(action='auth-verify', msg=signed)
+    assert res['result'] == 'success', res
+    assert endpoint.rows() == [(1, pubkey, None, 1)]
+
+
 def test_auth_new_replaces_pending_challenge(
     endpoint: Endpoint, tmp_path: pathlib.Path
 ) -> None:

---
base-commit: 106ec9d7f7a8d9da96812dbd76b66e936cb35ece
change-id: 20261228-openssh-web-auth-bbed5606b564

Best regards,
--  
Tom Fitzhenry <tom@tom-fitzhenry.me.uk>


