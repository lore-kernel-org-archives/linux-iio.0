Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796271638;
	b=eA4zNXgwmjdgmpCIKe4YGheyuVV8YiaY5YKIZQprW5SVNgazABTjFRQ4xJJ1h/9VaglP
	 FquFmkFJj16AYh6KE36UyG9IA5NLwbE88hH4tFVWAk5iH3cuBs8jTJrUjbZDBMrfo7uQF
	 WNbDAfgyBqZ18JJbh5iPiIlwpxc652/UysxaCyjGLqqR0cyVtzEpJg3IqcJx23Wr0mrYl
	 Anp0E6epvHSXzxpxExKMr9JpwNF50PjYxGMi+70xJUbdht0z79UrFE1CHbmVCzTY9oVC2
	 oAztlAT7aPEiJm85Dr3Cjn+AJ6XAhQnpJq6iNXk0DYDFdbNfFXIW/3FDX+uvXYQvEyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271638;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=Rxs1ke/kxOx3eOycZbNC8SQIfXcbhKRmAV3lF+fASp8=;
	b=VOg1TMVkXvzgPe2anuQ2fQoTVdluuOWnx5zBQrDMbW9n8RSx4cJT/Qwt81gGBppDPtDL
	 vkoUqOy5UQgVlc1dYbOzcdVQAcZXZK8TD1vkaskkjscjYNqnjkSBxTDgTbE5nFbSBSKiK
	 EhFZNEF+NOce4kWbhvjzheuEqEodIzE/nFbPEcfQzAVH1S8lYvUJgMHfLqjMv49T65Xx6
	 pTHdZ65rDqhBfUCI+8zvl5cmTesr+a/Iouq1eU16fxHr1WEr1fTCPJKPdYnxAr1rqKSno
	 hwoXsmV4MzloUy0X90smx8t8jNI0GAqbbXc97k63NNfPeR/DweUr5z6PcKe4CfIDliA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=upvhvFqP;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=J1gMWdkO;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F787606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 04:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F787606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=upvhvFqP;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=J1gMWdkO
DKIM-Signature: a=rsa-sha256; b=upvhvFqPCt0paxSJIzBnc+5szzB2qCaRwXwdn+xMk/HPy8aa4heJ1yDl/wJTS3PJAxGSBgqfBUXDwBr5JqsULvPQKVKDfqQwdc+DWj4UNB/IH/MDA6y4Zq4uCyXLjDHgxXoncchPYoh+DOLduuAPn+pE04zq0pSA5UHkKIlmWdLcmZcKSq1FmHV8CH4avry79dlO3ghTljsk6JKuetbwRm20MgE8V4e+HzByvhkafryw7PLVlqdZFPyvblnXfmgF3uU2qltt0Xf1cqqxXUanFc75OB/KEm53SEd2Jnvk75AvQFDTT73zXcTPQjxvla7y4o8ZCBbknoM2nDTLI/DAfg==; s=purelymail3; d=jakkapong.dev; v=1; bh=18EPRPODDuwYjEUnWz/VbrFkfZo0Av5bkORWvOY2Gi0=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=J1gMWdkO7cXYF6MKzBUhjsB788Cd0tOXdmKoJAYX9a/Vl37voRNy9wHBQ7eW9rKfx4drXDqlvIJMjgm+VuCKg7jArOCx97iyVKVzudIqFzHis4ILm+/4VFErh+07bo0o22C3o0Ypzl0iFN3sE1Aki3H91X5uEUf7aM1RlFfLKpjASriEC2i1J2Vo+TN3ToOZNN2EokQtIzQTU1LNTHl6seUlJOP3e42yr2Ywu32z9ScG8x/OQONrttiyC+GYERZ0g7hGerqs/ieuJVukQSRGtq4jHtnHILog/kqrd1YmhqwxGarA/x30IdeEsI2KakM7asiDnQxdcIlj9EQKXTTjAw==; s=purelymail3; d=purelymail.com; v=1; bh=18EPRPODDuwYjEUnWz/VbrFkfZo0Av5bkORWvOY2Gi0=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1360571816;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 03 Dec 2026 04:20:35 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	gizero@gmail.com,
	me@jakkapong.dev
Subject: [PATCH] iio: adc: mcp320x: Fix scale of the MCP3301
Date: Thu,  3 Dec 2026 11:19:11 +0700
Message-ID: <20261203041911.99384-1-me@jakkapong.dev>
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

mcp320x_read_raw() reports the scale as Vref / 2^resolution: it returns
Vref in mV and chip_info->resolution as an IIO_VAL_FRACTIONAL_LOG2 pair,
and the IIO core shifts right by the resolution.

The sign bit of the MCP3301 should not be counted toward resolution, so
set it to 12.

Fixes: f686a36b4b79 ("iio: adc: mcp320x: Add support for mcp3301")
Link: http://ww1.microchip.com/downloads/en/DeviceDoc/21700E.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    This is based on the datasheet (DS21700E) and the driver only. I do not
    have an MCP3301, so it is untested on hardware. Could someone with one
    measure a known input against in_voltage_raw * in_voltage_scale?
   =20
    The scale reported to userspace for the MCP3301 doubles with this patch=
.
    I think that is right because the old value contradicts the datasheet
    (Section 5.3: 610 uV per LSB at 2.5 V, the driver gave 305 uV).
    I searched lore for mcp3301 and found no earlier discussion of the scal=
e,
    and the commit that added the part does not say why 13 was chosen.
   =20
    I did not add Cc: stable; please add it if you think it is warranted.
   =20
    AI assistance: I used an AI assistant (Claude) to help read the
    datasheet and the driver and to draft this message. I checked the quote=
d
    datasheet lines and the code paths myself. Build-tested (W=3D1, C=3D1);
    not tested on hardware.

 drivers/iio/adc/mcp320x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/mcp320x.c b/drivers/iio/adc/mcp320x.c
index 18cb957e7095..b2d0a4a501ad 100644
--- a/drivers/iio/adc/mcp320x.c
+++ b/drivers/iio/adc/mcp320x.c
@@ -341,7 +341,7 @@ static const struct mcp320x_chip_info mcp320x_chip_info=
s[] =3D {
 =09[mcp3301] =3D {
 =09=09.channels =3D mcp3201_channels,
 =09=09.num_channels =3D ARRAY_SIZE(mcp3201_channels),
-=09=09.resolution =3D 13
+=09=09.resolution =3D 12
 =09},
 =09[mcp3550_50] =3D {
 =09=09.channels =3D mcp3201_channels,

base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
--=20
2.47.3

