Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797840;
	b=Y+iBUGpFIpiGJxZa1A2la1qWWeWVLMMuZ0IEGoPvIm82CR3x3BtIYm22NRK8CjZumkSZ
	 GlTYnFjSVEobPDHS4RDBx5nLt6aSqEJp5UL7NqiiLaxnaR6qZg3oQAkJPSf/Fz2l94Z/v
	 Y+yjTy9MnUyYVmT7wlYGHXCXX7bnD9X4n4wsOJHwv9hrJvw+GpYW+cw6R9uU42OJ8b3Pw
	 BJkuvQ2fokyz25SlRo3GZGw1VXYMkGRaIumDLsYp+WgF544CTFCgBqFRRbqI03p65FjZI
	 yjUVs3a39Sb8vdBj/xTloovwts7dH8aZUwEfddRhG1hUniTY8eBbQDJY66xWhDtRjwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797840;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=34aHd0sMWp2nauiLDcSPW6EwCflhN38ZSNu0wW9XF2w=;
	b=aKAxfuV83ZL0H3akW1E95KzmvrcTpI2/9a0DMjIk93sLIlPVTetgR+uoGtLwxBnE1Wll
	 prMi71gcXPjAYV0JCT3ttw98Be9TwbnPwDmi7XId4cyDxhH1UsW/SSRFwW4ZmsWrotkAJ
	 XVWokVmBOc5JeQnnLjGVCbGmKINQAppJFTD82B4CByk2iUsi4B4AyUSKy6/pA9MocXIeT
	 U6ofGNOgxPbkX9tTFBTQD1SsgbK9+h8mA4lO6qrRvk8i3my59FjgOW+MxP3BUuq4aaqpp
	 EiCvo+DkW7MIglda6OJc8CX9iptEX+XO06xo1NGvWprdLsKGuWMYunou4t37Lra36dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H4gHOgZ7;
	arc=none smtp.remote-ip=95.215.58.52
Received: from mta1.migadu.com (out-52.mta1.migadu.com [95.215.58.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF706606A320
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 06:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF706606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H4gHOgZ7
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CvQ9pV2pIS/Jsy5njPqQPdaR/6MZFJEHlX7agTp6C7I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796797838; v=1; x=1797402638;
 b=H4gHOgZ7OangHxmr6bvPUHYu2A1I1WsqPKCqIkSHfe4V3cDNyYZsxbMOYUuw8NBbNJWWbEDQ
 WwI56+Z+Ks6teSY1wnpQb3MtadwF6U2TT7UutUplHT3zEGaM/0+nNPVT/sQYbZ237JbxFRYXWTk
 kUo1yq10/CJCDQBvLH6ntX2I=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6a3d3add9eba9aea;
	Wed, 09 Dec 2026 06:30:37 +0000
X-Mizu-Trace-ID: 6a3d3add9eba9aea
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:30:33 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Angelo Dureghello <adureghello@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/5] iio: dac: bd79703: Support ROHM BD7971x DACs
Message-ID: <67adcdf861c0d722663b40fa8d16410f5e13fe3d.1796797097.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796797097.git.mazziesaccount@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="TPCrKv7Y2ls8wivm"
Content-Disposition: inline
In-Reply-To: <cover.1796797097.git.mazziesaccount@gmail.com>

--TPCrKv7Y2ls8wivm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The BD7971x are logically similar to BD7970x. Main difference is the
amount of bits in DAC-word. The BD7970x had 8-bit DAC whereas the
BD7971x use 10-bit DAC word.

The SPI data format differs. The BD7971x requires two least significant
bits to be zeroes, and carries the DAC word in following 10 bits. The
channel number is in highest 4 bits.

Add support for the BD7971x family of DACs.

Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>

---
Revision history:
 v2 =3D> v3:
 - Reworded config title to contain same part name as driver
 v1 =3D> v2: (As suggested by Andy and Jonathan)
 - Fix the subject line (add missing iio: dac: -prefixes)
 - Improve comments
---
 drivers/iio/dac/Kconfig        |  12 +++-
 drivers/iio/dac/rohm-bd79703.c | 103 +++++++++++++++++++++++++++++++--
 2 files changed, 106 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/dac/Kconfig b/drivers/iio/dac/Kconfig
index e373885e7c7a..675aa599e0a0 100644
--- a/drivers/iio/dac/Kconfig
+++ b/drivers/iio/dac/Kconfig
@@ -429,12 +429,18 @@ config AD8801
 	  ad8801.
=20
 config BD79703
-	tristate "ROHM Semiconductor BD79703 DAC driver"
+	tristate "Driver for ROHM Semiconductor BD79703 and similar DACs"
 	depends on SPI
 	select REGMAP_SPI
 	help
-	  Say yes here to build support for ROHM Semiconductor BD79703 Digital
-	  to Analog Converter (DAC).
+	  Say yes here to build support for a few ROHM Semiconductor Digital to
+	  Analog Converters (DAC).
+
+	  | 8-bit   |  10-bit | channels | voltage ranges |
+	  | BD79700 | BD79710 |    2     |  1 (VCC)       |
+	  | BD79701 | BD79711 |    3     |  1 (VCC)       |
+	  | BD79702 | BD79712 |    4     |  2 (VFS, VCC)  |
+	  | BD79703 | BD79713 |    6     |  2 (VFS, VCC)  |
=20
 config CIO_DAC
 	tristate "Measurement Computing CIO-DAC IIO driver"
diff --git a/drivers/iio/dac/rohm-bd79703.c b/drivers/iio/dac/rohm-bd79703.c
index b6508e1e1c4f..35c80a46ea2d 100644
--- a/drivers/iio/dac/rohm-bd79703.c
+++ b/drivers/iio/dac/rohm-bd79703.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * BD79703 ROHM Digital to Analog converter
+ * Driver for the ROHM BD79703 and similar Digital to Analog converters.
  *
  * Copyright (c) 2024, ROHM Semiconductor.
  */
@@ -17,6 +17,8 @@
 #define BD79703_DAC_BITS 8
 #define BD79703_REG_OUT_ALL GENMASK(2, 0)
=20
+#define BD7971X_DAC_BITS 10
+
 /*
  * The BD79703 uses 12-bit SPI commands. First four bits (high bits) define
  * channel(s) which are operated on, and also the mode. The mode can be to=
 set
@@ -38,11 +40,28 @@ static const struct regmap_config bd79703_regmap_config=
 =3D {
 	.cache_type =3D REGCACHE_MAPLE,
 };
=20
+/*
+ * The BD7971X uses 16-bit data transfers. Four high bits define the chann=
el
+ * and following 10 bits define the DAC word. Two last bits must be zero.
+ *
+ * Let's try having the 4 channel-bits as an address and following bits as=
 data
+ */
+static const struct regmap_config bd7971x_regmap_config =3D {
+	.reg_bits =3D 4,
+	.val_bits =3D 12,
+	.max_register =3D BD79703_MAX_REGISTER,
+	.cache_type =3D REGCACHE_MAPLE,
+};
+
 /* Static, IC type specific data for different variants */
 struct bd7970x_chip_data {
 	const char *name;
+	const struct regmap_config *regmap_conf;
 	const struct iio_chan_spec *channels;
 	int num_channels;
+	unsigned int num_bits;
+	unsigned int l_shift; /* BD7971x have DAC word shifted by 2 */
+
 	/*
 	 * Some ICs use VFS-pin for full-scale voltage for first N channels.
 	 * We need to know these channels to get correct scale
@@ -72,7 +91,7 @@ static int bd79703_read_raw(struct iio_dev *idev,
 	else
 		*val =3D data->vcc_mv;
=20
-	*val2 =3D BD79703_DAC_BITS;
+	*val2 =3D data->cd->num_bits;
=20
 	return IIO_VAL_FRACTIONAL_LOG2;
 }
@@ -82,14 +101,24 @@ static int bd79703_write_raw(struct iio_dev *idev,
 			     int val2, long mask)
 {
 	struct bd79703_data *data =3D iio_priv(idev);
+	/*
+	 * The DAC word is unsigned, so we can do this assignment w/o worrying
+	 * about the negative values. On BD7971x we shift this left. Even
+	 * though we know the DAC word on BD7971x is only 10-bits, let's still
+	 * avoid shifting signed values as it might cause problems if we
+	 * one day support greater DAC words.
+	 */
+	unsigned int tmp =3D val;
=20
 	if (mask !=3D IIO_CHAN_INFO_RAW)
 		return -EINVAL;
=20
-	if (val < 0 || val >=3D 1 << BD79703_DAC_BITS)
+	if (tmp >=3D 1 << data->cd->num_bits)
 		return -EINVAL;
=20
-	return regmap_write(data->regmap, chan->address, val);
+	tmp <<=3D data->cd->l_shift;
+
+	return regmap_write(data->regmap, chan->address, tmp);
 };
=20
 static const struct iio_info bd79703_info =3D {
@@ -156,30 +185,84 @@ static const struct iio_chan_spec bd79703_channels[] =
=3D {
=20
 static const struct bd7970x_chip_data bd79700_chip_data =3D {
 	.name =3D "bd79700",
+	.regmap_conf =3D &bd79703_regmap_config,
 	.channels =3D bd79700_channels,
 	.num_channels =3D ARRAY_SIZE(bd79700_channels),
 	.num_vfs_chan =3D 0,
+	.num_bits =3D BD79703_DAC_BITS,
 };
=20
 static const struct bd7970x_chip_data bd79701_chip_data =3D {
 	.name =3D "bd79701",
+	.regmap_conf =3D &bd79703_regmap_config,
 	.channels =3D bd79701_channels,
 	.num_channels =3D ARRAY_SIZE(bd79701_channels),
 	.num_vfs_chan =3D 0,
+	.num_bits =3D BD79703_DAC_BITS,
 };
=20
 static const struct bd7970x_chip_data bd79702_chip_data =3D {
 	.name =3D "bd79702",
+	.regmap_conf =3D &bd79703_regmap_config,
 	.channels =3D bd79702_channels,
 	.num_channels =3D ARRAY_SIZE(bd79702_channels),
 	.num_vfs_chan =3D 2,
+	.num_bits =3D BD79703_DAC_BITS,
 };
=20
 static const struct bd7970x_chip_data bd79703_chip_data =3D {
 	.name =3D "bd79703",
+	.regmap_conf =3D &bd79703_regmap_config,
+	.channels =3D bd79703_channels,
+	.num_channels =3D ARRAY_SIZE(bd79703_channels),
+	.num_vfs_chan =3D 3,
+	.num_bits =3D BD79703_DAC_BITS,
+};
+
+/*
+ * The BD7971[0,3] have same number of channels as BD7970[0,3]. Also the S=
PI
+ * command number for 'set DAC and output fir channel N' is same, although
+ * bits where the value is placed differ. We can still use the same channel
+ * config and only provide a different regmap config.
+ */
+static const struct bd7970x_chip_data bd79710_chip_data =3D {
+	.name =3D "bd79710",
+	.regmap_conf =3D &bd7971x_regmap_config,
+	.channels =3D bd79700_channels,
+	.num_channels =3D ARRAY_SIZE(bd79700_channels),
+	.num_vfs_chan =3D 0,
+	.num_bits =3D BD7971X_DAC_BITS,
+	.l_shift =3D 2,
+};
+
+static const struct bd7970x_chip_data bd79711_chip_data =3D {
+	.name =3D "bd79711",
+	.regmap_conf =3D &bd7971x_regmap_config,
+	.channels =3D bd79701_channels,
+	.num_channels =3D ARRAY_SIZE(bd79701_channels),
+	.num_vfs_chan =3D 0,
+	.num_bits =3D BD7971X_DAC_BITS,
+	.l_shift =3D 2,
+};
+
+static const struct bd7970x_chip_data bd79712_chip_data =3D {
+	.name =3D "bd79712",
+	.regmap_conf =3D &bd7971x_regmap_config,
+	.channels =3D bd79702_channels,
+	.num_channels =3D ARRAY_SIZE(bd79702_channels),
+	.num_vfs_chan =3D 2,
+	.num_bits =3D BD7971X_DAC_BITS,
+	.l_shift =3D 2,
+};
+
+static const struct bd7970x_chip_data bd79713_chip_data =3D {
+	.name =3D "bd79713",
+	.regmap_conf =3D &bd7971x_regmap_config,
 	.channels =3D bd79703_channels,
 	.num_channels =3D ARRAY_SIZE(bd79703_channels),
 	.num_vfs_chan =3D 3,
+	.num_bits =3D BD7971X_DAC_BITS,
+	.l_shift =3D 2,
 };
=20
 static int bd79703_probe(struct spi_device *spi)
@@ -200,7 +283,7 @@ static int bd79703_probe(struct spi_device *spi)
=20
 	data =3D iio_priv(idev);
=20
-	data->regmap =3D devm_regmap_init_spi(spi, &bd79703_regmap_config);
+	data->regmap =3D devm_regmap_init_spi(spi, cd->regmap_conf);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev, PTR_ERR(data->regmap),
 				     "Failed to initialize Regmap\n");
@@ -247,6 +330,10 @@ static const struct spi_device_id bd79703_id[] =3D {
 	{ .name =3D "bd79701", .driver_data =3D (kernel_ulong_t)&bd79701_chip_dat=
a },
 	{ .name =3D "bd79702", .driver_data =3D (kernel_ulong_t)&bd79702_chip_dat=
a },
 	{ .name =3D "bd79703", .driver_data =3D (kernel_ulong_t)&bd79703_chip_dat=
a },
+	{ .name =3D "bd79710", .driver_data =3D (kernel_ulong_t)&bd79710_chip_dat=
a },
+	{ .name =3D "bd79711", .driver_data =3D (kernel_ulong_t)&bd79711_chip_dat=
a },
+	{ .name =3D "bd79712", .driver_data =3D (kernel_ulong_t)&bd79712_chip_dat=
a },
+	{ .name =3D "bd79713", .driver_data =3D (kernel_ulong_t)&bd79713_chip_dat=
a },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, bd79703_id);
@@ -256,6 +343,10 @@ static const struct of_device_id bd79703_of_match[] =
=3D {
 	{ .compatible =3D "rohm,bd79701", .data =3D &bd79701_chip_data },
 	{ .compatible =3D "rohm,bd79702", .data =3D &bd79702_chip_data },
 	{ .compatible =3D "rohm,bd79703", .data =3D &bd79703_chip_data },
+	{ .compatible =3D "rohm,bd79710", .data =3D &bd79710_chip_data },
+	{ .compatible =3D "rohm,bd79711", .data =3D &bd79711_chip_data },
+	{ .compatible =3D "rohm,bd79712", .data =3D &bd79712_chip_data },
+	{ .compatible =3D "rohm,bd79713", .data =3D &bd79713_chip_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bd79703_of_match);
@@ -271,5 +362,5 @@ static struct spi_driver bd79703_driver =3D {
 module_spi_driver(bd79703_driver);
=20
 MODULE_AUTHOR("Matti Vaittinen <mazziesaccount@gmail.com>");
-MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
+MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
 MODULE_LICENSE("GPL");
--=20
2.56.1


--TPCrKv7Y2ls8wivm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsY9YkACgkQeFA3/03a
ocUAPQgAsS6f20Mcy9hXZ5oHuv/CuelL9EdHEInNrLKbq2qfR1EXxbaanVTxCzxU
AGeYo7mhPcjcRAn+SUnZLET2QrFz2szrd8zr60nM8U48YrSKrzqqBk8eJpW8Ctg3
g/sY3/rX6W8+9X8c80ORYhrGqeUqh4KaqQ//oO1s5WV7Nrt4bK+KMdgFL+yvnGdQ
dI4AxockP1ZXjtMSNGfeD7i6zCENBe/CaB88qa5Chpu3lWa/vh3VBRHYBdsBbj2H
7b4tTRwgUU3GxUOmMz6xku83q3UZN0vGhk1sqMmNu9Kd6wMa3tktVsEvj9qrYNIQ
FlDz8V9dw1nHoTpj13EaYlNxiPRXSA==
=NVKh
-----END PGP SIGNATURE-----

--TPCrKv7Y2ls8wivm--
