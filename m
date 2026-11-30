Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067296;
	b=gajB9PALxGl0RtbTQ9+41y1ROfIrhuT+Vm5IEu/0rg8O4XZW8WlYP9dAv4aOwM4ZpOpg
	 S977yf7Hsx7inqKH/hUrCTl+vjzQdN4wSv5t5wAGOiZce7e9j0HgW0Z9rsMIGKPG5sWbr
	 e/InkOKaYzIs4AB3WhLkdhpuLSuq/cSCa2Owek0/vH8hYHLd2edBau23h68lBcxXi1lig
	 ctViKjpfBYrrFlasV/hW3XS+TCEZbz16s69pCgB/c5Z7AKtS1wNlsNbzTjv03z/DUUq4h
	 qElXaSvHFScbno9zSOEQGIm3AvOM+z+7OJVirD6iFrlAKJ8s0MSUjjWotgVWMcM7z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067296;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Cookie;
	bh=zstvaPSuo7BbTt/9wADrjU34FKTq779LuC/CPJwTGUU=;
	b=T8+HuEGDOOw/5h7BDJvE/eSykxwq0MgNAx+NHTPZwTT6jel2hC2NXi0YuZn0R2D5w+Ne
	 LZ/zmmYGBKECAGLK9S0z4FXvqH8Re3DpYIu9xuuZsZQeTyaIL2/VrbV7H7sie8r+q7vuZ
	 ljAzwMMNfRUDutXG54LbdJCcaRKMUolAQTbeJJ0LVOG+bg1IjzbBKcjQSaPjwqm0qP1CN
	 MS+XZS85Hek/kBmlplU8gjJWZDtnZLpYOVC6Km4ZzT6sNIFgdU7TzUUhtgZ4N0JJt4JOk
	 lImNC398iXFweehguC9QgF1fLVOLlTdYyjjXAGti2WLEacSIAdnwktySWilmKv7J4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbTrSAcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A1F606A327
	for <tools@linux.kernel.org>; Mon, 30 Nov 2026 19:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbTrSAcO
Received: by smtp.kernel.org (Postfix)
	id 9B8301F000C1; Mon, 30 Nov 2026 19:34:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6F4D1F00896;
	Mon, 30 Nov 2026 19:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067295;
	bh=zstvaPSuo7BbTt/9wADrjU34FKTq779LuC/CPJwTGUU=;
	h=Date:From:To:Cc:Subject;
	b=RbTrSAcOQr5Z+HjCUo5e2VqJOXgg1MS8xHhtyc+r+YobEF2c45L0VIUaMqU4aexWV
	 S7Mzy4XEnkZoPmjdRjGpKAmLtpwcBK/JJotPRe1KiRah22yJARvlUDUqaokOpr+Q8s
	 hddS4bsZEkfsM7eh37zs/4wSk+kwm1pghuYqRKr2rhPj8Q61se1tw/DIzYAMZdqWFC
	 DRO/poZkIw0IoJEU0n2R6eWCYLP0YI+rBq6QbdzNiNN6B3UnlnYZzix67thy0RZpNt
	 Q567wrFZNsAKyP8aXr6Av4Bvqp539IhA75xCdt71tjGAnEgC+HE8msOn4FJA+Ziw6a
	 9L4mb0nvifLCg==
Date: Mon, 30 Nov 2026 19:34:51 +0000
From: Mark Brown <broonie@kernel.org>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: tools@kernel.org
Subject: b4 review crashes
Message-ID: <4aa17bbe-5bbd-4f48-affb-2645e4c01cf5@sirena.org.uk>
X-Mailing-List: tools@linux.kernel.org
List-Id: <tools.linux.kernel.org>
List-Post: <mailto:tools@linux.kernel.org>
List-Help: <mailto:tools+help@linux.kernel.org>
List-Subscribe: <mailto:tools+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:tools+unsubscribe@linux.kernel.org>
List-Owner: <mailto:tools+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vLURE7Y7qrjdL92Z"
Content-Disposition: inline
X-Cookie: The Moral Majority is neither.


--vLURE7Y7qrjdL92Z
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Konstantin,

Attempting to open a series while b4 review cron is running in the
background I can repeatably get a backtrace on current git:

=E2=95=AD=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80 Traceback (most recent =
call last) =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=95=AE
=E2=94=82 /home/broonie/git/b4/.venv/lib/python3.13/site-packages/textual/a=
pp.py:4082 in on_event                        =E2=94=82
=E2=94=82                                                                  =
                                              =E2=94=82
=E2=94=82   4079 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   # Shouldn't occur, since at the very least this will find the=
 Sc                =E2=94=82
=E2=94=82   4080 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   self._mouse_down_widget =3D None                             =
                     =E2=94=82
=E2=94=82   4081 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82             =
                                                                           =
   =E2=94=82
=E2=94=82 =E2=9D=B1 4082 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   se=
lf.screen._forward_event(event)                                            =
           =E2=94=82
=E2=94=82   4083 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82             =
                                                                           =
   =E2=94=82
=E2=94=82   4084 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   # If a Mou=
seUp occurs at the same widget as a MouseDown, then we should              =
   =E2=94=82
=E2=94=82   4085 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   # consider=
 it a click, and produce a Click event.                                    =
   =E2=94=82
=E2=94=82                                                                  =
                                              =E2=94=82
=E2=94=82 =E2=95=AD=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80 locals =E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=95=AE           =E2=94=82
=E2=94=82 =E2=94=82     _ =3D Region(x=3D0, y=3D24, width=3D128, height=3D1=
)                                                   =E2=94=82           =E2=
=94=82
=E2=94=82 =E2=94=82 event =3D MouseDown(None, x=3D78, y=3D24, pointer_x=3D7=
8.0, pointer_y=3D24.0, button=3D1)                    =E2=94=82           =
=E2=94=82
=E2=94=82 =E2=94=82  self =3D TrackingApp(title=3D'b4 review', classes=3D{'=
-dark-mode'}, pseudo_classes=3D{'dark', 'focus'}) =E2=94=82           =E2=
=94=82
=E2=94=82 =E2=95=B0=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=95=AF           =E2=94=82
=E2=94=82                                                                  =
                                              =E2=94=82
=E2=94=82 /home/broonie/git/b4/.venv/lib/python3.13/site-packages/textual/s=
creen.py:1914 in _forward_event               =E2=94=82
=E2=94=82                                                                  =
                                              =E2=94=82
=E2=94=82   1911 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   event.screen_offset,                                         =
                   =E2=94=82
=E2=94=82   1912 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   start=3DSelectStart(                                         =
                     =E2=94=82
=E2=94=82   1913 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   =E2=94=82   container,                                       =
                           =E2=94=82
=E2=94=82 =E2=9D=B1 1914 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =
=E2=94=82   =E2=94=82   =E2=94=82   event.screen_offset - container.region.=
offset,                              =E2=94=82
=E2=94=82   1915 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   =E2=94=82   container.region.offset,                         =
                           =E2=94=82
=E2=94=82   1916 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   =E2=94=82   container.scroll_offset,                         =
                           =E2=94=82
=E2=94=82   1917 =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82   =E2=94=82 =
  =E2=94=82   =E2=94=82   content_widget=3Dcontent_widget,                 =
                             =E2=94=82
=E2=94=82                                                                  =
                                              =E2=94=82
=E2=94=82 =E2=95=AD=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80 locals =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=95=AE                     =E2=94=82
=E2=94=82 =E2=94=82      container =3D None                                =
                                  =E2=94=82                     =E2=94=82
=E2=94=82 =E2=94=82 content_offset =3D Offset(x=3D0, y=3D0)                =
                                      =E2=94=82                     =E2=94=
=82
=E2=94=82 =E2=94=82 content_widget =3D Label()                             =
                                  =E2=94=82                     =E2=94=82
=E2=94=82 =E2=94=82          event =3D MouseDown(None, x=3D78, y=3D24, poin=
ter_x=3D78.0, pointer_y=3D24.0, button=3D1) =E2=94=82                     =
=E2=94=82
=E2=94=82 =E2=94=82  select_offset =3D Offset(x=3D0, y=3D0)                =
                                      =E2=94=82                     =E2=94=
=82
=E2=94=82 =E2=94=82  select_widget =3D Label()                             =
                                  =E2=94=82                     =E2=94=82
=E2=94=82 =E2=94=82           self =3D Screen(id=3D'_default')             =
                                    =E2=94=82                     =E2=94=82
=E2=94=82 =E2=95=B0=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=95=AF   =
                  =E2=94=82
=E2=95=B0=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=95=AF
AttributeError: 'NoneType' object has no attribute 'region'

Thanks,
Mark

--vLURE7Y7qrjdL92Z
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNz9oACgkQJNaLcl1U
h9DYXwf/bPozdNtyeamrKYVOOuET2Z626XYQoAn4o2nUFcOsmTM+SROZ1jUnEd8V
Ek4DTtNXe0W2KKtSoHNc/c5TCKAClcsZqaecHat6uRhDJVszFpquTOZtyhsJ8UrS
+b+MJYY398wcN9DC6N/TRd7G6lE+63iuiU/MlCz2QipBiUg5t3sB4EkSyiS0G30Z
mqY/jIBdk0UUHTcYKUF31smHe68rQdAzKUkHlKzv/uh3t2jd0V5/OLfsqngSpB6B
qXN0zi8cUIqMFOg+XGFWck5F1vRbVg5apNolpqo57v93H7FSRVoePEEiJpaTsO3N
voN868J5dWK4iuvUofLzS+wRwLQeEA==
=nbtB
-----END PGP SIGNATURE-----

--vLURE7Y7qrjdL92Z--
