Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796615791;
	b=hbuz78g59zKJGTERbmOEYcu3etOefPDFeroCNhSd2fB9Wbf6GWIMlRZRJsWMZLYEuWV/
	 HIvqbr2pIx4b3h3NJQzzXKNT9zTYqdDJy+Vdb7gOCPqfJHFowY6QrBrgVwfvxgn3e6FqD
	 xPQoh1Z5P4ddmHl1xyWP9SurU4JpkncEZuVQwT4XJhcM+qmZYh7PWqrYGhwPtR62SQ3Yf
	 snHkjeziIC3IcOTFr8TIgVvpzhi6Boj8cXKX9NvakmWG8z1vkDGLQVpBhzWSA9rPWg81z
	 cw0UisptWqSjoCzBh+5+NoUgcgDOPQQb/4d/nb+4W+WRz3Q8IQH70K6Gr/5VMYufdTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615791;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=VJ9V8WoJGIzYyUWWZeNpl0JeaE3eJHehGl4IFKEyiSc=;
	b=eI3gLktll3EHm9GRA5v/ikseBY7PDKK0NvOQPglWGVYMlb0zPw3L4M4RJyDNkEsU5nGH
	 oxaxrE+bQMrQgdI7V79RzcNPYmVC3eEoAfTf8hg/OQw1+4lLwuyJqsAxk68vqrDVbXli/
	 uyc5iIBRFBqE7mD/aKB75UCdK7OnROGnLaC/XFTNzblBAUyvEw7JdGt4daquLo78q2KjF
	 /hJkltfvEjhdzndaDHErUf4Px8J0idDxAQ6CFkgadmG6NVR8g90Nk68AYbzUj7RgGrpL9
	 yVeV8/5pMecT4gl/+sGau9cD1+8Z5uQ7tCIl7oWXnZZTbSL8XDrnDys8TktqCyUQB0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3yEnxqu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD546606A322
	for <tools@linux.kernel.org>; Mon,  7 Dec 2026 03:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3yEnxqu
Received: by smtp.kernel.org (Postfix)
	id B3E331F00A10; Mon,  7 Dec 2026 03:56:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796615791;
	b=ypwTKSzE7AixcjoX3neJlFMZrtIaGd90nk3Xo6Btx/rVscPompMPXeyMyw9Vs1oTsUwK
	 nXi1mf0/gzVNtEID2IRio/guBsX6fDpSgnDrma12kpYR92jY6sQgDNASY1+k/ZuO+lUwt
	 +xV/m45CcgF582so1UhlU3BgIX7JGpbkcXOf6ZgEuDnl8nt5az84SjeCGrbkdwcA943C8
	 UFGviCIRoE6an3QGESkX6wbfO4jwq/Pc5gjxOCRr2aw2poN5uw1t/grPsch9qwsE8CzmH
	 OJC8Ma4GXAtv/5VljvxmtPBTqXk9ziOwv+ytnBqogUjWbFyN5KGY5xvURE5DRaWkq4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796615791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VJ9V8WoJGIzYyUWWZeNpl0JeaE3eJHehGl4IFKEyiSc=;
	b=pBsNcYg6CDlj7HpJOrwUl4Mw33D1fB+N+eDqjtf/zk9gB1yEzvS4HMRiyePDDKf9E2KN
	 2QlwWf9FX2IxrXqAmsFnjqSXtqjUDePLcy1XZgj0E+Kalc7yPg8Y8fKjMWKIJuSYJ1PGO
	 9jzUdY+yUyWWscjLWGgEg6ui/8ToaHgvTBziwcgAFoORhbKUgOJ5L4Fgb5U8ac9VvgFNl
	 yP3lwbPsjzWcdy/hyjfvKeYNnUzjhnRWbNDV4xP7naJDJapEC01pO1zh/8nBpA1N4lTGS
	 1UCl4OQ6/JclKstax/A1LFsTLCoceWVynRBD2VrkE+fJjh0vyrX50jJp/JjbcE2SVRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3yEnxqu;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 08A211F00A1C
	for <tools@kernel.org>; Mon,  7 Dec 2026 03:56:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3yEnxqu
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 08A211F00A1C
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3380320c88.0
        for <tools@kernel.org>; Sun, 06 Dec 2026 19:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615789; x=1797220589; darn=kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ9V8WoJGIzYyUWWZeNpl0JeaE3eJHehGl4IFKEyiSc=;
        b=p3yEnxquPEVX4Pp3tolO8WomKyDs1s0eQf8RsQcZttLSg8ySGV3bqek97L4rSwqZ/T
         RAkVipVrT8Sm0WlgQ56RsV7FTcJ0iEzpXm6RkKkyTOiS6sNl/wpQNqt4Trltade1bAxz
         atN650Nbc5Wrn26v48uRogvubH2DtsDAYPt0yxr1aa0OCIpQ7HJqQ4M3EazKDYZPG/h6
         OfrLNfPSBF6ZRo4mHMIz7mgotfNidE6FVNb/jaTv7AFiIzJTmzk6bzgpas6ho5LjKAo6
         ZdSWd/NaJoPweoSRVXkGRo4tZGOOwQCQ1ewdKR6VKhDx1H4U4L0chr0nmdi6P47IsI7E
         IEtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615789; x=1797220589;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJ9V8WoJGIzYyUWWZeNpl0JeaE3eJHehGl4IFKEyiSc=;
        b=ZnTmwCRF4ITi9mkjWmescP9NjgT5T5qkv1fgZim269Wjj++23jrPmX4ncHkN3KVbwS
         Yx/uxh8GYocoTjBb65mYeBcEaI+wtoDmtUfpDh8a19dHBzoFf7cGaD856/LQHRs35OX8
         W4xgbKeG5DB/7wnAx5TakfCm6HScwiErivuPIJtbiAuU6O6eS0kXcexxbzPDUumt9aYh
         HiBEQ8XYORLbqGde2H2Q1sCkKf+1bG3OQPxZnvgZyNVVZJifIx1+Y6xQqq+D1xkxmSSm
         qJXMwosMpuDx8N9Ts0dRj0gzL/3SV2Ikwok7IMo6hiWmQuTSKsqDh2dzYLA8cLs9n1Uv
         AzHg==
X-Gm-Message-State: AB4q+uFVJCkb2XqifaZPztfJvN5ytuPC0vdKGNmhInAii4bW3XoI54HI
	IsxWAHt7L4TExHLSL+UkqCansZMNZx7qcdqOXq7UKiI3tm84b6ASb5fX0937JQ==
X-Gm-Gg: AZFdTZfdIsNHHnBEwJSg+lCo1oORQIL7mCFJDM5xTMjhJP1iQVOxong3DKLp5CNvQAL
	E9+3f+hTIuZIZjPTO2UMOz5bw/R/40Vur160GOR8jrzqdorxcrE80gdFixCsM91ziVIRwSDqmnX
	kuoJNWA35UhdxA5Up2TokxOXgjYHIXNRHBOsk0Xnpluio8X1RLFbqLRAYgJwnx/Lwq65U+sJRiy
	xbVwxzYEM5oSo8dWn/o9/rDsCiPBWkLFK5iAwDVomize66iD/iXucVZdJ+mDiK7A9CCAtgxHsQD
	glYL9AEDOIib6nso21ULOp5i7ZNWKaaLMz9f3i7r1nmiPoiI3bH2s2b6wq30PvcDWQzcoIaGTxc
	7OZyZrAXo5klDezx7YJgK2XzZ97uGMBrwvIaa6/QGWVj7n8xwgvEhKQ2UPhyxPonYIZiPVRiIfK
	2eKYj3o80sSfJXsfCZ/4JS2jIvSdHKw+mGi4kxnoj78oERfIHzB42tVbMNtYdDxbWseqhAJvYnN
	+KIrvosC7WHV4/6xQ/zVA9rOmJTrc8vBYq5zjdtbl3GLmZqT+DgqOnVyuYyVKdWf/idc/b9IIgF
	f3fjNuZKoi2DMnsKE8b0zBxPc0SprpOfauWdImCjQQRNWDf08xBupT6jZnk1uc9OKB1sqnbeziS
	jRFIeMhMOOLVfKhXE7g==
X-Received: by 2002:a05:7301:d805:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-3875216c2a3mr9585521eec.28.1796615788869;
        Sun, 06 Dec 2026 19:56:28 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:8fc2:4cfc:baab:4039])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40762404eec.11.2026.12.06.19.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:56:28 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 06 Dec 2026 19:56:13 -0800
Subject: [PATCH kgl 4/6] Make Gmail target thread-safe and enable built-in
 retries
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
Message-Id: <20261206-perf-v1-4-f35288175d42@gmail.com>
References: <20261206-perf-v1-0-f35288175d42@gmail.com>
In-Reply-To: <20261206-perf-v1-0-f35288175d42@gmail.com>
To: "Kernel.org Tools" <tools@kernel.org>
Cc: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
X-Mailer: b4 0.17-dev

Gmail delivery previously built a single googleapiclient discovery
resource over httplib2, which is not thread-safe across concurrent
worker threads, and executed API calls without automatic retry handling
for transient throttling or server errors.

Pass num_retries to googleapiclient request executions to activate its
built-in exponential backoff for transient transport errors, server
errors, and rate-limit responses. Maintain per-thread API service
instances across worker threads, synchronize credential refresh and
label translation, and serialize in-flight imports for duplicate
message identifiers so concurrent deliveries share authentication and
deduplication state safely without connection contention.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 src/korgalore/gmail_target.py | 352 +++++++++++++++++++++++++++++++-----------
 tests/test_gmail_target.py    | 236 +++++++++++++++++++++++++++-
 2 files changed, 493 insertions(+), 95 deletions(-)

diff --git a/src/korgalore/gmail_target.py b/src/korgalore/gmail_target.py
index 393b1cd..1d2056d 100644
--- a/src/korgalore/gmail_target.py
+++ b/src/korgalore/gmail_target.py
@@ -1,5 +1,6 @@
 import base64
 import logging
+import threading
 from collections.abc import Mapping, Sequence
 from pathlib import Path
 from typing import Any, NoReturn
@@ -20,6 +21,61 @@ from korgalore.message import DEFAULT_MESSAGE_DATE, RawMessage, check_message_da
 
 logger = logging.getLogger('korgalore')
 
+# Number of built-in retries for googleapiclient HttpRequest.execute()
+GMAIL_NUM_RETRIES = 3
+
+
+class ThreadSafeCredentials(BaseCredentials):
+    """Thread-safe proxy around BaseCredentials that serializes refresh."""
+
+    def __init__(self, creds: BaseCredentials, lock: threading.Lock) -> None:
+        self._creds = creds
+        self._lock = lock
+
+    def before_request(self, request: Any, method: str, url: str, headers: dict[str, str]) -> None:
+        with self._lock:
+            self._creds.before_request(request, method, url, headers)  # type: ignore[no-untyped-call]
+
+    def refresh(self, request: Any) -> None:
+        with self._lock:
+            self._creds.refresh(request)  # type: ignore[no-untyped-call]
+
+    def apply(self, headers: dict[str, str], token: str | None = None) -> None:
+        with self._lock:
+            self._creds.apply(headers, token=token)  # type: ignore[no-untyped-call]
+
+    @property
+    def valid(self) -> bool:
+        with self._lock:
+            return bool(self._creds.valid)
+
+    @property
+    def token(self) -> str | None:
+        with self._lock:
+            tok = getattr(self._creds, 'token', None)
+            return str(tok) if tok is not None else None
+
+    @token.setter
+    def token(self, value: str | None) -> None:
+        with self._lock:
+            setattr(self._creds, 'token', value)
+
+    @property
+    def expiry(self) -> Any:
+        with self._lock:
+            return getattr(self._creds, 'expiry', None)
+
+    @expiry.setter
+    def expiry(self, value: Any) -> None:
+        with self._lock:
+            setattr(self._creds, 'expiry', value)
+
+    def __getattr__(self, name: str) -> Any:
+        if name in ('_creds', '_lock'):
+            raise AttributeError(name)
+        return getattr(self._creds, name)
+
+
 # If modifying these scopes, delete the file token.json.
 # We need scopes for reading and inserting new emails, but not
 # modifying existing ones.
@@ -119,7 +175,17 @@ class GmailTarget:
         self.never_mark_spam = never_mark_spam
         self.requires_modify = requires_modify
         self.service: Resource | None = None
+        self._pending_service: Resource | None = None
+        self._owner_thread_id: int | None = None
+        self._service_generation: int = 0
+        self._local = threading.local()
+        self._connect_lock = threading.RLock()
+        self._cred_lock = threading.Lock()
+        self._safe_creds: ThreadSafeCredentials | None = None
         self._label_map: dict[str, str] | None = None
+        self._msgid_lock = threading.Lock()
+        self._inflight_condition = threading.Condition(self._msgid_lock)
+        self._inflight_msgids: set[str] = set()
         # Per-pull session cache: clean_msgid -> (remote_id, applied_ids, created_in_pull)
         self._imported_msgids: dict[str, tuple[str, set[str], bool]] = {}
 
@@ -181,43 +247,77 @@ class GmailTarget:
             RemoteError: If token_command fails, times out, or returns an
                          invalid token.
         """
-        if self.service is not None:
-            return
-
-        if not self.creds.valid:
-            self.creds.refresh(Request())  # type: ignore[no-untyped-call]
-
-        logger.debug('Connecting to Gmail service for %s', self.identifier)
-        for attempt in range(2):
-            self.service = build('gmail', 'v1', credentials=self.creds, cache_discovery=False)
-            try:
-                self._label_map = {label['name']: label['id'] for label in self.list_labels()}
-                if self.requires_modify:
-                    # Probe messages.list so tokens lacking metadata/modify claims fail upfront.
-                    self._find_existing_message('korgalore-scope-probe')
+        with self._connect_lock:
+            if self.service is not None:
+                if self._label_map is None:
+                    self._label_map = {label['name']: label['id'] for label in self.list_labels()}
                 return
-            except InsufficientScopesError:
-                self.service = None
-                self._label_map = None
-                if attempt == 0 and isinstance(self.creds, OAuthFileCredentials) and self.creds.interactive:
-                    logger.info("Target '%s' lacks required scopes; re-authenticating...", self.identifier)
-                    self.reauthenticate()
-                    continue
-                raise
-            except Exception:
-                self.service = None
-                self._label_map = None
-                raise
 
-    def _api(self) -> Any:
-        """Return the connected Gmail API service, connecting first if needed.
+            with self._cred_lock:
+                if not self.creds.valid:
+                    self.creds.refresh(Request())  # type: ignore[no-untyped-call]
+
+            logger.debug('Connecting to Gmail service for %s', self.identifier)
+            for attempt in range(2):
+                with self._cred_lock:
+                    self._safe_creds = ThreadSafeCredentials(self.creds, self._cred_lock)
+                    safe_creds = self._safe_creds
+                candidate = build('gmail', 'v1', credentials=safe_creds, cache_discovery=False)
+                self._pending_service = candidate
+                try:
+                    label_map = {label['name']: label['id'] for label in self.list_labels()}
+                    if self.requires_modify:
+                        # Probe messages.list so tokens lacking metadata/modify claims fail upfront.
+                        self._find_existing_message('korgalore-scope-probe')
+                except InsufficientScopesError:
+                    self.service = None
+                    self._label_map = None
+                    self._owner_thread_id = None
+                    if attempt == 0 and isinstance(self.creds, OAuthFileCredentials) and self.creds.interactive:
+                        logger.info("Target '%s' lacks required scopes; re-authenticating...", self.identifier)
+                        self.reauthenticate()
+                        continue
+                    raise
+                except Exception:
+                    self.service = None
+                    self._label_map = None
+                    self._owner_thread_id = None
+                    raise
+                else:
+                    self._label_map = label_map
+                    self._owner_thread_id = threading.get_ident()
+                    self._service_generation += 1
+                    self.service = candidate
+                    return
+                finally:
+                    self._pending_service = None
 
-        googleapiclient is untyped, so self.service can only be Any | None.
-        Going through here keeps the None out of the call chains below without
-        a suppression at every use site.
-        """
-        self.connect()
-        return self.service
+    def _api(self) -> Any:
+        """Return the connected Gmail API service, using a thread-local instance for workers."""
+        with self._connect_lock:
+            if self._pending_service is not None:
+                return self._pending_service
+            if self.service is None:
+                self.connect()
+            assert self.service is not None
+            service = self.service
+            owner_tid = self._owner_thread_id
+            generation = self._service_generation
+            with self._cred_lock:
+                if self._safe_creds is None:
+                    self._safe_creds = ThreadSafeCredentials(self.creds, self._cred_lock)
+                safe_creds = self._safe_creds
+
+        current_tid = threading.get_ident()
+        if owner_tid is None or current_tid == owner_tid:
+            return service
+
+        gen = getattr(self._local, 'generation', -1)
+        if gen != generation or getattr(self._local, 'service', None) is None:
+            self._local.service = build('gmail', 'v1', credentials=safe_creds, cache_discovery=False)
+            self._local.generation = generation
+
+        return self._local.service
 
     def list_labels(self) -> list[dict[str, str]]:
         """List all labels in the user's mailbox.
@@ -226,7 +326,7 @@ class GmailTarget:
             List of label objects
         """
         try:
-            results = self._api().users().labels().list(userId='me').execute()
+            results = self._api().users().labels().list(userId='me').execute(num_retries=GMAIL_NUM_RETRIES)
             labels: list[dict[str, str]] = results.get('labels', [])
             return labels
 
@@ -246,12 +346,14 @@ class GmailTarget:
             ConfigurationError: If any label is not found in Gmail.
         """
         # Translate label names to their corresponding IDs
-        if self._label_map is None:
-            self.connect()
-        assert self._label_map is not None
+        with self._connect_lock:
+            if self._label_map is None:
+                self.connect()
+            assert self._label_map is not None
+            label_map = self._label_map
         translated: list[str] = []
         for label in labels:
-            label_id = self._label_map.get(label, None)
+            label_id = label_map.get(label, None)
             if label_id is None:
                 raise ConfigurationError(f"Label '{label}' not found in Gmail '{self.identifier}'.")
             translated.append(label_id)
@@ -261,7 +363,9 @@ class GmailTarget:
         """Map label IDs back to human-readable label names using the loaded label map."""
         if not label_ids:
             return []
-        id_to_name = {lid: name for name, lid in self._label_map.items()} if self._label_map else {}
+        with self._connect_lock:
+            label_map = self._label_map
+        id_to_name = {lid: name for name, lid in label_map.items()} if label_map else {}
         return [id_to_name.get(lid, lid) for lid in label_ids]
 
     def _find_existing_message(self, message_id: str) -> str | None:
@@ -286,7 +390,11 @@ class GmailTarget:
             # Include Spam and Trash so previously trashed or archived messages
             # are still found and never re-imported with initial labels.
             results = (
-                self._api().users().messages().list(userId='me', q=query, maxResults=1, includeSpamTrash=True).execute()
+                self._api()
+                .users()
+                .messages()
+                .list(userId='me', q=query, maxResults=1, includeSpamTrash=True)
+                .execute(num_retries=GMAIL_NUM_RETRIES)
             )
             messages = results.get('messages', [])
             if messages:
@@ -332,50 +440,91 @@ class GmailTarget:
         msg = RawMessage(raw_message)
         clean_msgid = msg.bare_message_id
 
+        if clean_msgid:
+            with self._inflight_condition:
+                while clean_msgid in self._inflight_msgids:
+                    self._inflight_condition.wait()
+                self._inflight_msgids.add(clean_msgid)
+
+        try:
+            return self._import_message_locked(
+                msg=msg,
+                clean_msgid=clean_msgid,
+                literal_ids=literal_ids,
+                effective_initial_ids=effective_initial_ids,
+                feed_name=feed_name,
+                delivery_name=delivery_name,
+            )
+        finally:
+            if clean_msgid:
+                with self._inflight_condition:
+                    self._inflight_msgids.discard(clean_msgid)
+                    self._inflight_condition.notify_all()
+
+    def _import_message_locked(
+        self,
+        msg: RawMessage,
+        clean_msgid: str | None,
+        literal_ids: list[str],
+        effective_initial_ids: list[str],
+        feed_name: str | None,
+        delivery_name: str | None,
+    ) -> Any:
         try:
             # Check intra-pull session dedup cache
-            if clean_msgid and clean_msgid in self._imported_msgids:
-                remote_id, applied_ids, created_in_pull = self._imported_msgids[clean_msgid]
-                if created_in_pull:
-                    # Message was freshly inserted in this pull, so all literal and
-                    # initial labels from later cross-posts still apply (including UNREAD).
-                    target_ids = literal_ids + effective_initial_ids
-                else:
-                    # Pre-existing message: omit UNREAD so already-read mail stays read.
-                    target_ids = [lid for lid in literal_ids if lid != 'UNREAD']
-                missing_ids = [lid for lid in target_ids if lid not in applied_ids]
-                if not missing_ids:
-                    logger.debug('Skipping duplicate Gmail import for %s in same pull', clean_msgid)
-                    return {'id': remote_id, 'skipped': True}
-
-                if self.requires_modify:
-                    missing_names = self._label_names(missing_ids)
-                    logger.debug(
-                        'Adding Gmail labels %s to duplicate message %s (%s)',
-                        missing_names,
-                        clean_msgid,
-                        remote_id,
-                    )
-                    try:
-                        res = (
-                            self._api()
-                            .users()
-                            .messages()
-                            .modify(userId='me', id=remote_id, body={'addLabelIds': missing_ids})
-                            .execute()
+            if clean_msgid is not None:
+                with self._msgid_lock:
+                    entry = self._imported_msgids.get(clean_msgid)
+                if entry is not None:
+                    remote_id, applied_ids, created_in_pull = entry
+                    if created_in_pull:
+                        # Message was freshly inserted in this pull, so all literal and
+                        # initial labels from later cross-posts still apply (including UNREAD).
+                        target_ids = literal_ids + effective_initial_ids
+                    else:
+                        # Pre-existing message: omit UNREAD so already-read mail stays read.
+                        target_ids = [lid for lid in literal_ids if lid != 'UNREAD']
+                    missing_ids = [lid for lid in target_ids if lid not in applied_ids]
+                    if not missing_ids:
+                        logger.debug('Skipping duplicate Gmail import for %s in same pull', clean_msgid)
+                        return {'id': remote_id, 'skipped': True}
+
+                    if self.requires_modify:
+                        missing_names = self._label_names(missing_ids)
+                        logger.debug(
+                            'Adding Gmail labels %s to duplicate message %s (%s)',
+                            missing_names,
+                            clean_msgid,
+                            remote_id,
                         )
-                        applied_ids.update(missing_ids)
-                        return res
-                    except HttpError as error:
-                        if getattr(error.resp, 'status', None) == 404:
-                            logger.debug(
-                                'Existing Gmail message %s vanished before modify; falling back to import',
-                                remote_id,
+                        try:
+                            res = (
+                                self._api()
+                                .users()
+                                .messages()
+                                .modify(userId='me', id=remote_id, body={'addLabelIds': missing_ids})
+                                .execute(num_retries=GMAIL_NUM_RETRIES)
                             )
-                            self._imported_msgids.pop(clean_msgid, None)
-                        else:
-                            self._handle_http_error(error)
-                # If not requires_modify or modify hit 404, fall through to import
+                            with self._msgid_lock:
+                                current = self._imported_msgids.get(clean_msgid)
+                                if current:
+                                    self._imported_msgids[clean_msgid] = (
+                                        current[0],
+                                        current[1] | set(missing_ids),
+                                        current[2],
+                                    )
+                            return res
+                        except HttpError as error:
+                            if getattr(error.resp, 'status', None) == 404:
+                                logger.debug(
+                                    'Existing Gmail message %s vanished before modify; falling back to import',
+                                    remote_id,
+                                )
+                                with self._msgid_lock:
+                                    self._imported_msgids.pop(clean_msgid, None)
+                            else:
+                                self._handle_http_error(error)
+                    # If not requires_modify or modify hit 404, fall through to import
 
             # Look for an older copy before every first import, not only when
             # this delivery has initial labels: a later delivery in the same
@@ -388,7 +537,8 @@ class GmailTarget:
                     modify_label_ids = [lid for lid in literal_ids if lid != 'UNREAD']
                     if not modify_label_ids:
                         logger.debug('Skipping Gmail import: message %s already exists as %s', clean_msgid, existing_id)
-                        self._imported_msgids[clean_msgid] = (existing_id, set(), False)
+                        with self._msgid_lock:
+                            self._imported_msgids[clean_msgid] = (existing_id, set(), False)
                         return {'id': existing_id, 'skipped': True}
                     modify_names = self._label_names(modify_label_ids)
                     logger.debug(
@@ -407,9 +557,10 @@ class GmailTarget:
                                 id=existing_id,
                                 body={'addLabelIds': modify_label_ids},
                             )
-                            .execute()
+                            .execute(num_retries=GMAIL_NUM_RETRIES)
                         )
-                        self._imported_msgids[clean_msgid] = (existing_id, set(modify_label_ids), False)
+                        with self._msgid_lock:
+                            self._imported_msgids[clean_msgid] = (existing_id, set(modify_label_ids), False)
                         return res
                     except HttpError as error:
                         if getattr(error.resp, 'status', None) == 404:
@@ -428,7 +579,8 @@ class GmailTarget:
             # state follows the latest one (see docs/target-quirks.rst). Repeat
             # what this pull already applied, or an UNREAD from an earlier feed
             # would be lost.
-            cached = self._imported_msgids.get(clean_msgid) if clean_msgid else None
+            with self._msgid_lock:
+                cached = self._imported_msgids.get(clean_msgid) if clean_msgid else None
             prior_ids = sorted(cached[1]) if cached and cached[2] else []
             combined_ids = list(dict.fromkeys([*prior_ids, *literal_ids, *effective_initial_ids]))
             if combined_ids:
@@ -451,14 +603,19 @@ class GmailTarget:
                     internalDateSource=self._internal_date_source(msg),
                     neverMarkSpam=self.never_mark_spam,
                 )
-                .execute()
+                .execute(num_retries=GMAIL_NUM_RETRIES)
             )
             remote_id = result.get('id')
             if clean_msgid and remote_id:
-                existing_entry = self._imported_msgids.get(clean_msgid)
-                prior_applied = existing_entry[1] if existing_entry else set()
-                prior_created = existing_entry[2] if existing_entry else True
-                self._imported_msgids[clean_msgid] = (str(remote_id), prior_applied | set(combined_ids), prior_created)
+                with self._msgid_lock:
+                    existing_entry = self._imported_msgids.get(clean_msgid)
+                    prior_applied = existing_entry[1] if existing_entry else set()
+                    prior_created = existing_entry[2] if existing_entry else True
+                    self._imported_msgids[clean_msgid] = (
+                        str(remote_id),
+                        prior_applied | set(combined_ids),
+                        prior_created,
+                    )
 
             return result
 
@@ -500,9 +657,18 @@ class GmailTarget:
                 target_type='gmail',
             )
         self.creds.reauthenticate()
-        self.service = None
-        self._label_map = None
-        self._imported_msgids.clear()
+        with self._connect_lock:
+            self._pending_service = None
+            self.service = None
+            self._owner_thread_id = None
+            self._service_generation += 1
+            with self._cred_lock:
+                self._safe_creds = None
+            self._label_map = None
+            with self._inflight_condition:
+                self._imported_msgids.clear()
+                self._inflight_msgids.clear()
+                self._inflight_condition.notify_all()
 
 
 def make_gmail_credentials(
diff --git a/tests/test_gmail_target.py b/tests/test_gmail_target.py
index 63aece4..f4cfc5c 100644
--- a/tests/test_gmail_target.py
+++ b/tests/test_gmail_target.py
@@ -1,6 +1,7 @@
 """Tests for GmailTarget message delivery."""
 
 import base64
+import threading
 from pathlib import Path
 from typing import Any
 from unittest.mock import MagicMock, patch
@@ -10,7 +11,13 @@ from google.auth.credentials import Credentials as BaseCredentials
 from googleapiclient.errors import HttpError  # type: ignore[import-untyped]
 
 from korgalore import AuthenticationError, ConfigurationError, InsufficientScopesError, RemoteError
-from korgalore.gmail_target import MODIFY_SCOPES, SCOPES, GmailTarget, has_gmail_scopes, make_gmail_credentials
+from korgalore.gmail_target import (
+    MODIFY_SCOPES,
+    SCOPES,
+    GmailTarget,
+    has_gmail_scopes,
+    make_gmail_credentials,
+)
 from korgalore.google_creds import CommandCredentials, OAuthFileCredentials
 
 
@@ -105,7 +112,11 @@ class TestGmailTargetConnect:
         mock_build.return_value = mock_service
 
         target.connect()
-        mock_build.assert_called_once_with('gmail', 'v1', credentials=mock_creds, cache_discovery=False)
+        mock_build.assert_called_once()
+        args, kwargs = mock_build.call_args
+        assert args == ('gmail', 'v1')
+        assert kwargs['cache_discovery'] is False
+        assert kwargs['credentials']._creds is mock_creds
         assert target.service is mock_service
         assert target._label_map == {'INBOX': 'INBOX'}
 
@@ -720,3 +731,224 @@ class TestGmailTargetDedupAndScopes:
         assert import_kwargs['internalDateSource'] == 'receivedTime'
         assert import_kwargs['neverMarkSpam'] is True
         assert import_body(service)['labelIds'] == ['Label_123', 'INBOX']
+
+
+class TestGmailTargetRetries:
+    """Tests that Gmail API calls pass num_retries=GMAIL_NUM_RETRIES."""
+
+    def test_list_labels_passes_num_retries(self, gmail: tuple[GmailTarget, MagicMock]) -> None:
+        target, service = gmail
+        service.users().labels().list().execute.return_value = {'labels': []}
+        target.list_labels()
+        service.users().labels().list().execute.assert_called_with(num_retries=3)
+
+    def test_find_existing_message_passes_num_retries(self, gmail: tuple[GmailTarget, MagicMock]) -> None:
+        target, service = gmail
+        service.users().messages().list().execute.return_value = {'messages': []}
+        target._find_existing_message('<msg@example.com>')
+        service.users().messages().list().execute.assert_called_with(num_retries=3)
+
+    def test_import_message_passes_num_retries(self, gmail_labels: tuple[GmailTarget, MagicMock]) -> None:
+        target, service = gmail_labels
+        service.users().messages().import_().execute.return_value = {'id': 'msg-1'}
+        target.import_message(b'Message-ID: <test@example.com>\r\n\r\nHello', ['INBOX'])
+        service.users().messages().import_().execute.assert_called_with(num_retries=3)
+
+    @pytest.mark.parametrize('pre_existing', [False, True], ids=['intra-pull', 'pre-existing'])
+    def test_modify_message_passes_num_retries(
+        self, gmail_labels: tuple[GmailTarget, MagicMock], pre_existing: bool
+    ) -> None:
+        target, service = gmail_labels
+        target.requires_modify = True
+        messages = service.users().messages()
+        messages.modify.return_value.execute.return_value = {'id': 'msg-1'}
+        if pre_existing:
+            messages.list.return_value.execute.return_value = {'messages': [{'id': 'msg-1'}]}
+            target.import_message(b'Message-ID: <existing@example.com>\r\n\r\nHello', ['MyLabel'])
+        else:
+            messages.list.return_value.execute.return_value = {'messages': []}
+            messages.import_.return_value.execute.return_value = {'id': 'msg-1'}
+            raw = b'Message-ID: <test@example.com>\r\n\r\nHello'
+            target.import_message(raw, ['INBOX'])
+            target.import_message(raw, ['MyLabel'])
+        messages.modify.return_value.execute.assert_called_with(num_retries=3)
+
+
+class TestGmailTargetThreadSafety:
+    """Tests for thread-safe API service caching and in-flight deduplication."""
+
+    @staticmethod
+    def _run_while_blocked(
+        target: GmailTarget,
+        entered: threading.Event,
+        release: threading.Event,
+        waiter_fn: Any,
+    ) -> tuple[list[BaseException], list[BaseException]]:
+        """Run target.connect() on t1 until `entered`, block t2 in `waiter_fn`, then release."""
+        exc1: list[BaseException] = []
+        exc2: list[BaseException] = []
+        t2_started = threading.Event()
+
+        def run_first() -> None:
+            try:
+                target.connect()
+            except BaseException as exc:
+                exc1.append(exc)
+
+        def run_second() -> None:
+            t2_started.set()
+            try:
+                waiter_fn()
+            except BaseException as exc:
+                exc2.append(exc)
+
+        t1 = threading.Thread(target=run_first)
+        t1.start()
+        assert entered.wait(timeout=5.0)
+        assert target.service is None
+
+        t2 = threading.Thread(target=run_second)
+        t2.start()
+        assert t2_started.wait(timeout=5.0)
+        threading.Event().wait(0.02)
+        assert t2.is_alive()
+        service_during_connect: Any = target.service
+        assert service_during_connect is None
+
+        release.set()
+        t1.join(timeout=5.0)
+        t2.join(timeout=5.0)
+        assert not t1.is_alive()
+        assert not t2.is_alive()
+        return exc1, exc2
+
+    @patch('korgalore.gmail_target.build')
+    def test_worker_thread_builds_and_caches_per_thread_service(self, mock_build: MagicMock) -> None:
+        target, _ = make_target()
+        owner_service = MagicMock(name='owner_service')
+        worker_service = MagicMock(name='worker_service')
+        mock_build.side_effect = [owner_service, worker_service]
+
+        target.connect()
+        assert target._api() is owner_service
+
+        worker_api_calls: list[MagicMock] = []
+        t = threading.Thread(target=lambda: worker_api_calls.extend([target._api(), target._api()]))
+        t.start()
+        t.join()
+
+        assert worker_api_calls == [worker_service, worker_service]
+        assert mock_build.call_count == 2
+
+    @patch('korgalore.gmail_target.build')
+    def test_reauth_invalidates_thread_local_service(self, mock_build: MagicMock) -> None:
+        mock_creds = MagicMock(spec=OAuthFileCredentials, valid=True)
+        target = GmailTarget('test', creds=mock_creds)
+        s1, s2, s3, s4 = [MagicMock(name=f's{i}') for i in range(1, 5)]
+        mock_build.side_effect = [s1, s2, s3, s4]
+
+        target.connect()
+        worker_results: list[MagicMock] = []
+        t1 = threading.Thread(target=lambda: worker_results.append(target._api()))
+        t1.start()
+        t1.join()
+        assert worker_results[-1] is s2
+
+        target.reauthenticate()
+        target.connect()
+        t2 = threading.Thread(target=lambda: worker_results.append(target._api()))
+        t2.start()
+        t2.join()
+        assert worker_results[-1] is s4
+
+    def test_concurrent_import_same_msgid_serializes_and_deduplicates(
+        self, gmail_labels: tuple[GmailTarget, MagicMock]
+    ) -> None:
+        target, service = gmail_labels
+        service.users().messages().import_.return_value.execute.return_value = {'id': 'msg-shared'}
+
+        raw = b'Message-ID: <concurrent@example.com>\r\n\r\nTest'
+        results: list[dict[str, Any]] = []
+        threads = [
+            threading.Thread(target=lambda: results.append(target.import_message(raw, ['INBOX']))) for _ in range(2)
+        ]
+        for t in threads:
+            t.start()
+        for t in threads:
+            t.join()
+
+        assert len(results) == 2
+        assert service.users().messages().import_.call_count == 1
+        assert any(r.get('skipped') is True for r in results)
+
+    @patch('korgalore.gmail_target.build')
+    def test_concurrent_connect_and_translate_wait_for_inflight_list_labels(self, mock_build: MagicMock) -> None:
+        """Concurrent callers on an unconnected target wait until list_labels finishes without double-init."""
+        target, _ = make_target()
+        owner_service = MagicMock(name='owner_service')
+        mock_build.return_value = owner_service
+
+        entered = threading.Event()
+        release = threading.Event()
+
+        def slow_list_labels(*_args: Any, **_kwargs: Any) -> dict[str, Any]:
+            entered.set()
+            assert release.wait(timeout=5.0)
+            return {'labels': [{'id': 'INBOX', 'name': 'INBOX'}]}
+
+        owner_service.users().labels().list().execute.side_effect = slow_list_labels
+        translated_results: list[list[str]] = []
+
+        exc1, exc2 = self._run_while_blocked(
+            target, entered, release, lambda: translated_results.append(target.translate_labels(['INBOX']))
+        )
+
+        assert exc1 == []
+        assert exc2 == []
+        assert translated_results == [['INBOX']]
+        assert mock_build.call_count == 1
+        assert target.service is owner_service
+        assert target._pending_service is None
+
+    @pytest.mark.parametrize(
+        ('fail_stage', 'exc_factory', 'expected_type'),
+        [
+            (
+                'scope_probe',
+                lambda: http_error(403, b'{"error": {"message": "ACCESS_TOKEN_SCOPE_INSUFFICIENT"}}'),
+                InsufficientScopesError,
+            ),
+            ('list_labels', KeyboardInterrupt, KeyboardInterrupt),
+        ],
+        ids=['scope-probe-403', 'list-labels-interrupt'],
+    )
+    @patch('korgalore.gmail_target.build')
+    def test_concurrent_connect_failures_leave_no_pending_or_unverified_service(
+        self, mock_build: MagicMock, fail_stage: str, exc_factory: Any, expected_type: type[BaseException]
+    ) -> None:
+        """Failing list_labels or scope probe never exposes an unverified or stale pending service."""
+        target, _ = make_target(requires_modify=(fail_stage == 'scope_probe'))
+        service = MagicMock(name='probed_service')
+        mock_build.return_value = service
+
+        entered = threading.Event()
+        release = threading.Event()
+
+        def failing_call(*_args: Any, **_kwargs: Any) -> dict[str, Any]:
+            entered.set()
+            assert release.wait(timeout=5.0)
+            raise exc_factory()
+
+        if fail_stage == 'scope_probe':
+            service.users().labels().list().execute.return_value = {'labels': [{'id': 'INBOX', 'name': 'INBOX'}]}
+            service.users().messages().list().execute.side_effect = failing_call
+        else:
+            service.users().labels().list().execute.side_effect = failing_call
+
+        exc1, exc2 = self._run_while_blocked(target, entered, release, target._api)
+
+        assert len(exc1) == 1 and isinstance(exc1[0], expected_type)
+        assert len(exc2) == 1 and isinstance(exc2[0], expected_type)
+        assert target.service is None
+        assert target._pending_service is None
+        assert target._label_map is None

-- 
2.56.1.987.g2ec0ab4260-goog

