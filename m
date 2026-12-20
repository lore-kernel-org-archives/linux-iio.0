Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759455;
	b=MliJWsXfyEvcnJ4DO/JKK/RT1mU7Nyaon3B26c0f2N3rVNCpExprjBzsR9pUDo7LAQPm
	 KZa7ES37ia22iFDrsr9Otgr0l31z1tCtptk5f+0OO0Gg/7+Iq5r3HTVQgy90gWh5kkVnM
	 /sSwd0mC6RmdE5x+My08riOJPgehwjXzVdGrP3zVn/u1xbrf4/lF3o7KWKGKJTfe2M+dw
	 uFBnk2ueT6HfvLn7k5nGLf5geMKRJcZ+kTrHdLdpZoxNSFHm4JUkRC9WCiHsGxPZDEbqT
	 /SfrnMwdD/78DUPbgr/gqoRmBO8j32xE7PXVWrfgPdnVHWpQ7fYJ6dvLVN1/LEhlQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759455;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=GK/BQJePg8fssNkpA0dBVp1u6iIs5GpVfneoAd+jUxs=;
	b=wPNxM2Nzok6IaPIWbIBRR8FZCdsXh+/sf1D/Bozml80aH5qFzQkhJQ16glLbhUNxznc0
	 aNEEiIxGlHGgJZ6MVbIdbP0vCrDBhN4QDhtgIx5k5Zzyah3C4yRspo6co5jJu9KS9Ge2t
	 3NGTeDQNFNjyUToPuV0DgrdlzbMXmYLbNoieUX7Cz4kLpKuNF30v4DLUcz2jfz+qF1sKB
	 pzENEsyAOks6TmOlS+OLOmPnvxK/o+4nJ4Lar90cy1PWq3e+nUit7XGs/H0IDqq95d2tX
	 KHp1c1s41tzyXy+560ELm3TcKfEbxlKlDl27GYjWzJeP8fuBAaBLAXvadxrmg6WFVyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=X0h0+084;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=YQZ62Q4u;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19E3606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 09:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D19E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=X0h0+084;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=YQZ62Q4u
DKIM-Signature: a=rsa-sha256; b=X0h0+084hh710U15nxhtiYxH38jGVRtU0l11ZzHeJCI9axexAYoV+MFrgkHoqGwUWlQy0AYBxVDbQfFVmd9S2lX94APCVjYSunPJ7eDoWey3ui+qQXnx/8XpimNGztADTZHrW8WerU78PKaPMhre7tfCjMr9lutZULylFdgfocON5IB/L5V+lW2PG4B+NuM83m9iGWDdjTysgVvGpFOYb2+5SHzERWdVb/Jfhu/Ps2vVdDlsAw6zALrA4BOw3HcdLfE2eITjs2PxMgEpISxZVrsrE5WFbNhSmq1KLi6jHATAtP/cGSI8hVqOk80XbBAwjpNf3RbFx5nM9JAV8DhhAw==; s=purelymail3; d=jakkapong.dev; v=1; bh=GK/BQJePg8fssNkpA0dBVp1u6iIs5GpVfneoAd+jUxs=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=YQZ62Q4uVhooAAaPJqae+I8xYvyPeUOotAl6b6BRFd+uePQn38CcYv5XRGDf5Vesj25cRogsCnxU7nOBBrPPEMzFyq6v5JlzUtoZHoPTIhsCrh/9IJaX5m+JRzr7VMKqxOgXcLujpbj8TuwPfbXV9huL9Lu05jP5CWnqZlcWFmsU3QliRzYOMwzYv+dKn1lJ+OZM4dTrLSG8pDGVgu5It81hqRuQdsfcYJ77uZaKo4hw4Zd2ei2J9Fzdbq3t2dFG9brPmS4cJ7s9za9JqYLqXmhj7YrboMEXKSJkOBzoAKgsSO8V2leUxZt8kWZ5QB8XsXyHdgMJdBJT28cVxxVt9A==; s=purelymail3; d=purelymail.com; v=1; bh=GK/BQJePg8fssNkpA0dBVp1u6iIs5GpVfneoAd+jUxs=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 318204172;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 20 Dec 2026 09:37:26 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jorge.marques@analog.com,
	nuno.sa@analog.com,
	Michael.Hennerich@analog.com,
	jic23@kernel.org,
	dlechner@baylibre.com,
	andy@kernel.org,
	linux@analog.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH] iio: adc: ad4062: Reject non-power-of-two oversampling ratios
Date: Sun, 20 Dec 2026 16:37:14 +0700
Message-ID: <20261220093714.23284-1-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

AVG_CONFIG register only support the oversampling with the power of 2.
Reject values for which is_power_of_2() is false so the driver does
not silently program a different averaging ratio.

Datasheet: https://www.analog.com/media/en/technical-documentation/data-she=
ets/ad4062.pdf

Fixes: d5284402d28f ("iio: adc: Add support for ad4062")
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---
 drivers/iio/adc/ad4062.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad4062.c b/drivers/iio/adc/ad4062.c
index 8dadb978d762c..3c69dbe3a6dc4 100644
--- a/drivers/iio/adc/ad4062.c
+++ b/drivers/iio/adc/ad4062.c
@@ -333,7 +333,7 @@ static int ad4062_set_oversampling_ratio(struct ad4062_=
state *st, int val, int v
 =09const u32 _min =3D 1;
 =09int ret;
=20
-=09if (!in_range(val, _min, _max) || val2 !=3D 0)
+=09if (!in_range(val, _min, _max) || val2 !=3D 0 || !is_power_of_2(val))
 =09=09return -EINVAL;
=20
 =09/* 1 disables oversampling */
--=20
2.47.3

