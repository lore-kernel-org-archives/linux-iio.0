Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348509;
	b=QYUr5YdA5EPGWFgpT+CpaNDbuXF4zFcfOHHTafEG5Tv68OYGVlQ7lYCnOy3xAblRN+t9
	 wKKpTVGgoxa4JeoeXZXDCEYKuHFrS9lZfMGiZcr1ZAaiupOrWUtHbzI59OhHVZcRdO9ju
	 Uy4TEvSI35XAawGORDPqo+78fzgv/FcvvKeisfFHM92TXVylw6MgRhIE4SaEoRxC3Uy//
	 e+z+GBJ0kjiwfJsBjdxGvhtNGkfb641uvZBPoR1O8sJkhk1DswVM94zQrsKow7gl4Mt6s
	 +JHYqTFcZkniE/4h4DE9zk0MDRrEVoxIfZSf8KfAnriEQpJLj2bBom4khKgMp6r+vGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348509;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=qfvmjDhNFmltLO6v9r0DxlHvaO9Lj+BnDuxio+mNrh8=;
	b=wVlkglmxnMwyi4e7qkf3aN2YOhJdthUGSxHXQ0KRpxZestE+Pp9aZOvLCnCg4JqB3TNX
	 y4V9IMgjIKlLFLgT9v/2VAM+Up6T2OaF4DzTtAAHnoPWdRlJ0jLbhj69QLwVnc8sEHjhW
	 XsFdrNM6WhU4ijsM0UxuTl/tlMWqrZSU9OaSpszNPufVsCmUuZWGPLZ3ISGP+G9474MF1
	 lH9n33/hbgvEHBUycVzvfS3PqzCY3FOy9F0cGsjGKzp7PlJNe7lfF8gKlnG0M6rU9P8PQ
	 O1fOVHmkNYPRMiaxKQSIyd6Y9g+lC3b72sV9AsqPmGoUy4mU1LJLZX3khb1j9p9ARVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=OsKqh1qs;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=QVFGy+lg;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA383606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 01:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA383606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=OsKqh1qs;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=QVFGy+lg
DKIM-Signature: a=rsa-sha256; b=OsKqh1qsScA/E32JsykDoiElkhf/uD745EZBo2tMH8U+zNGTCrbKD0rNTprlRBaUtuNnNVQWcfEXddGoOHXZJK5GF3xTk8CBzgJIywr99GNXXTWo5Icmdlim+TTl/ZNLm/T5JNI4ninVAtMesfGXwgsmWcovBlc1i1gb1UHR8wOshn1EIPeD1ET+Fbos6qz3mnLfeXOdcPLHv00CQCzpw0kowWjR12uHDLk53QuZ9bS8SXDrHAJKKCzZIsBp2L3vy8dE+bbG1z4W5DQIGxEMIEblwUgZU/9umAmQ/6AQJFCIjk4cW+DOjUVFoOqRImPUyfIkgsJH3gb4z2AenYvPiw==; s=purelymail1; d=jakkapong.dev; v=1; bh=KySq1pKRwQxNieP6wUfuD01lJZcn4ViI20/1A8EuDwc=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=QVFGy+lgj4FTT8P7Dn+Rg4wctUofguagm1UI18V9MhjwuGsIDqvGuQutR4Sxt/DaiuGdzIqOCGT2CtCQ/7qiTpWb0om4i559FNx4HVNutJBqeskHHFxM5nD+bWFVnrSMgmDgB72b7lzKU/wNSj1VTm2lPYSfGxlaY4qOIrM95imAhqiTldCSkmdtwdaHOFMuvzOeA7OvgdRNNf2aeW7OHawIod6zSRy7aZFxVfMf2zNrkBPKYqJQPCCQmQoOJlQglioUv4nKgg+LabUaY/DHWLb3myH9vAcWBwRLatZejO4WpioeLcQLMK3FFvbMiN5H68dMVhSbt16SwfRKzoxEbQ==; s=purelymail1; d=purelymail.com; v=1; bh=KySq1pKRwQxNieP6wUfuD01lJZcn4ViI20/1A8EuDwc=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -294492619;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 01:41:44 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	kapoorarnav43@gmail.com,
	gizero@gmail.com,
	me@jakkapong.dev
Subject: [PATCH v2] iio: adc: mcp320x: Fix scale of the MCP3301
Date: Fri,  4 Dec 2026 08:40:23 +0700
Message-ID: <20261204014023.19018-1-me@jakkapong.dev>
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
Datasheet: http://ww1.microchip.com/downloads/en/DeviceDoc/21700E.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---

Notes:
    Changes in v2:
    - use a Datasheet: tag instead of Link: (Andy)
    - add a trailing comma after .resolution (Andy)
    - collect Reviewed-by (Arnav)
   =20
    v1: https://lore.kernel.org/r/20261203041911.99384-1-me@jakkapong.dev
   =20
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
index 18cb957e7095..9b3f4fc058e2 100644
--- a/drivers/iio/adc/mcp320x.c
+++ b/drivers/iio/adc/mcp320x.c
@@ -341,7 +341,7 @@ static const struct mcp320x_chip_info mcp320x_chip_info=
s[] =3D {
 =09[mcp3301] =3D {
 =09=09.channels =3D mcp3201_channels,
 =09=09.num_channels =3D ARRAY_SIZE(mcp3201_channels),
-=09=09.resolution =3D 13
+=09=09.resolution =3D 12,
 =09},
 =09[mcp3550_50] =3D {
 =09=09.channels =3D mcp3201_channels,

base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
--=20
2.47.3

