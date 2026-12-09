Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784944;
	b=RO5YVUb8FOenCx/MDAFaaGOpj/2gN6klOHCGYGPsq3HpF7/2Ge9Yn2FCIuU9A4Ahkz31
	 /EfxL2hBBNhjpQR6qtrHgxNwicW4M/IOWxfz/9ZJ1baGdJP2Lz14qrnAnSKJO0lkHXprc
	 x8xctd5pMc+JKFJfTHyLfJemic7T1Y0H90s8MHvtvGhUnKs2T5IOr4DYRpSpnTuvtUa6V
	 EG3dns3mhYXU+z+ThC0qtjW8WUd3itXo3lGOelIjxYXRArYxBsqhPWXGNm8xyWsCDOGJn
	 Uyxnv/BW67QNPYwZf7XqkKb/WQggv/JMOVSiiMDwgHyaHObYBXwvL9LdKZ4jT7Yxa9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784944;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=U7O2ti9Rczda14KInAArx6tvOHGrGT14+LvIcUCuJ04=;
	b=MJYtSGdU8m0b7fgHH/nlbfDQlCjiCSB/vC6DKnjHku8oGyU3eJtoV4Cgvu98u3cTTVJ6
	 jfiokeHh6ayyFlUorhvlY15KOV8eaeH0CmS4crEjhwaVYN4q36fGKWXT1jW3jQJoW38tY
	 24w92cDqPfdwmrdRGkyPcWF9vZ0cYE4BASPr+LclI5/a+7ExrGH1+Vu5o7W9MAJW4hyId
	 xNo+9eHQfJOuQjqNOUuGtayOWxJS6x/DX4bXuqCCkveNL06XG+pJXimLSOTTvBl3V8cTm
	 XHEiaFB8NSMcBajXx4ykt61iuBILkcFpItlwmDl3WWTq50M33dZZKzMT63NdzlXw6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b="E9k/c9l0";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=gd2dSqjw;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA20606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 02:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=E9k/c9l0;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=gd2dSqjw
DKIM-Signature: a=rsa-sha256; b=E9k/c9l07mmgkBuZPZjptgZnS0GB1nCIUAr+Ln7V4W4Bjzqr1Jbq96E34qcI5CKMk4E7p7YcHWSMAc9E1wtC7fjR0sDxQSJ3L57RNPA5TAuyomA9FysdSUgBr4mhfGrmroQQeFiwIj6yPTSpTcDUVByLLjbNqnyjmgV/syhLmsIl6razEvyfHQVArju8FY01vP/fhI8osA46c5jv4LeRB5wakUD9bWF8ptXlrlTNNcXX0lCMTe8Is7cATcFFHIANQzu3rghXoYL3yYc7nTEhWMbSynHMuqF6kqI3l16wjzEql9dHz6SsPdGiWtZEWlIg35l1937Ke5Yhu8ZF8chQjg==; s=purelymail1; d=jakkapong.dev; v=1; bh=jvrbVmtvOu6DWcOcZr4sQ64n3uuqkLc3XVqo7fJ1Oi0=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=gd2dSqjwbDcykTPlyBlyWr0gDE3OiM0RbPucgONQ2T0kQpbRjeUTQTCk4RaASm0MZHbMnIHzWlODlOzVWdDfLERasDckSL7buMpXic6bg/jBpL2qle/5u1QaECS9zxD3XybNfp2kC+KkfsYqDZiYAJFuQvpWo66cKJ2Kw9B0aCDxHNgzwkn0SypxR82onJb1O8hUwmnMUb3n1PINbZhTiD3GsGvsObzoWPJJNK+5NTSN2JThgZ2v9pGrY+Aa8pxJaJXDwXerIPEyIc1LmtYaNudRvryGo+pNpCH0qvfGzAYYEfnBm9y65Y55+CoLIJV2l0pJpHIBCbc5c1nD1BkV7Q==; s=purelymail1; d=purelymail.com; v=1; bh=jvrbVmtvOu6DWcOcZr4sQ64n3uuqkLc3XVqo7fJ1Oi0=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -675884972;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 09 Dec 2026 02:55:33 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: nuno.sa@analog.com,
	Michael.Hennerich@analog.com,
	eblanc@baylibre.com,
	jic23@kernel.org,
	dlechner@baylibre.com,
	andy@kernel.org,
	linux@analog.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH] iio: adc: ad4030: Add support for AD4032-24
Date: Wed,  9 Dec 2026 09:55:23 +0700
Message-ID: <20261209025523.80747-1-me@jakkapong.dev>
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

The AD4032-24 is the 500 kSPS version of the 2 MSPS AD4030-24. The
binding and Documentation/iio/ad4030.rst already list it.

Add it to the driver, with its chip grade, a 2000 ns conversion cycle
time and a maximum sampling frequency of 500 kHz.

Datasheet: https://www.analog.com/media/en/technical-documentation/data-she=
ets/ad4030-24-4032-24.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    The chip grade, cycle time and maximum rate were checked against
    datasheet Rev. B. Build-tested (W=3D1, C=3D1) only; I do not have the
    hardware.
   =20
    AI assistance: Claude analysed the problem, checked the datasheet
    with my confirmation, wrote the commit message, and a local Qwen
    model applied the edit.

 drivers/iio/adc/ad4030.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
index d619501290831..beebddacfb336 100644
--- a/drivers/iio/adc/ad4030.c
+++ b/drivers/iio/adc/ad4030.c
@@ -44,6 +44,7 @@
 #define AD4030_REG_PRODUCT_ID_H=09=09=09=090x05
 #define AD4030_REG_CHIP_GRADE=09=09=09=090x06
 #define     AD4030_REG_CHIP_GRADE_AD4030_24_GRADE=090x10
+#define     AD4030_REG_CHIP_GRADE_AD4032_24_GRADE=090x12
 #define     AD4030_REG_CHIP_GRADE_AD4630_16_GRADE=090x03
 #define     AD4030_REG_CHIP_GRADE_AD4630_24_GRADE=090x00
 #define     AD4030_REG_CHIP_GRADE_AD4632_16_GRADE=090x05
@@ -1646,6 +1647,24 @@ static const struct ad4030_chip_info ad4030_24_chip_=
info =3D {
 =09.max_sample_rate_hz =3D 2 * HZ_PER_MHZ,
 };
=20
+static const struct ad4030_chip_info ad4032_24_chip_info =3D {
+=09.name =3D "ad4032-24",
+=09.available_masks =3D ad4030_channel_masks,
+=09.channels =3D {
+=09=09AD4030_CHAN_DIFF(0, ad4030_24_scan_types),
+=09=09AD4030_CHAN_CMO(1, 0),
+=09=09IIO_CHAN_SOFT_TIMESTAMP(2),
+=09},
+=09.offload_channels =3D {
+=09=09AD4030_OFFLOAD_CHAN_DIFF(0, ad4030_24_offload_scan_types),
+=09},
+=09.grade =3D AD4030_REG_CHIP_GRADE_AD4032_24_GRADE,
+=09.precision_bits =3D 24,
+=09.num_voltage_inputs =3D 1,
+=09.tcyc_ns =3D AD4632_TCYC_ADJUSTED_NS,
+=09.max_sample_rate_hz =3D 500 * HZ_PER_KHZ,
+};
+
 static const struct ad4030_chip_info ad4630_16_chip_info =3D {
 =09.name =3D "ad4630-16",
 =09.available_masks =3D ad4630_channel_masks,
@@ -1770,6 +1789,7 @@ static const struct ad4030_chip_info adaq4224_chip_in=
fo =3D {
=20
 static const struct spi_device_id ad4030_id_table[] =3D {
 =09{ .name =3D "ad4030-24", .driver_data =3D (kernel_ulong_t)&ad4030_24_ch=
ip_info },
+=09{ .name =3D "ad4032-24", .driver_data =3D (kernel_ulong_t)&ad4032_24_ch=
ip_info },
 =09{ .name =3D "ad4630-16", .driver_data =3D (kernel_ulong_t)&ad4630_16_ch=
ip_info },
 =09{ .name =3D "ad4630-24", .driver_data =3D (kernel_ulong_t)&ad4630_24_ch=
ip_info },
 =09{ .name =3D "ad4632-16", .driver_data =3D (kernel_ulong_t)&ad4632_16_ch=
ip_info },
@@ -1782,6 +1802,7 @@ MODULE_DEVICE_TABLE(spi, ad4030_id_table);
=20
 static const struct of_device_id ad4030_of_match[] =3D {
 =09{ .compatible =3D "adi,ad4030-24", .data =3D &ad4030_24_chip_info },
+=09{ .compatible =3D "adi,ad4032-24", .data =3D &ad4032_24_chip_info },
 =09{ .compatible =3D "adi,ad4630-16", .data =3D &ad4630_16_chip_info },
 =09{ .compatible =3D "adi,ad4630-24", .data =3D &ad4630_24_chip_info },
 =09{ .compatible =3D "adi,ad4632-16", .data =3D &ad4632_16_chip_info },

base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
--=20
2.47.3

