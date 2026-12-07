Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636058;
	b=UfIe3RJg8w0UfA1G2eU4G26e8yH7fFkSr+xF7jAlHQgvavKPgB4GVtbX3aPYVxRnjNfr
	 VSx5xYTqnVxsxL5HF8M+V15gpNUhXwbEoAWiwqVohQIhZMSLrY8+LwoCCQZ+9H3aMUGou
	 ltdyHMoIqmeadqG+9o/yztQfhvnRsN3O2DseeVx1FtFWH5oQeDDQbEYb2J4bZD1RBG44P
	 BbYWkh4JdW3Xroxjq2dESqgB8u0SSqp8sG2oU74LkRrlE4Gh6y3k7OI+4ZFELBkFemojI
	 7cC12cB01vJyUomM/S0mQINyrw1EzTMy4omijwWotHcs36sS+adjzTaY+CFEVutj9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=EL7hWHVkT/bV+LgljyzYP1z8KjwG1B/KCv1nxNDWHws=;
	b=U1eFDctEziyiVY/7AwDh9ib/OIXy0/KS9CMr6r4NQovyO5iuqx2BPE9Fn0xN0ThH/gwN
	 Z4Cvzhqm4eXCOGROMMXmchzbrjk42oqa0HtiZK5SX8isbGtcKQM4qRbYDVrkgqIPYI1Yc
	 0EViVGvd43YGmx7jIdN4L8kBXIm/Twb/ScYjdoWnN72jepZ0ok8hoTPLHa7L2/0gl63bh
	 caYSDNd1TB3+2NuEVJtxnnEpke4PKMZjReRxi8zewCusJOfQwF27xgn0xdF3algvOROhv
	 A46uFA57EvoydsaVRnulMcDDbF12WjB5UVs0B9vbMVWCBQdFOifhs56BZPc0PDKeZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gXbIrGkl;
	arc=none smtp.remote-ip=95.215.58.159
Received: from mta1.migadu.com (out-159.mta1.migadu.com [95.215.58.159])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C38660A5BC4
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C38660A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gXbIrGkl
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GaGolV2ZKH70IqLUKxVZzKIbuhUQVPFrSKCHJm/hZaQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636055; v=1; x=1797240855;
 b=gXbIrGklfU5abUbkLjjXloMXrp+l3EuzRpt6VFGMoB/dXP3dMM4hyFFUbfCmpPYH6Bka8QO5
 hbKPBZJzPUbHytY+ohhhdJM2uZ/q3w5C8cvw9/JEBwxSujcgJ5BOidumTeeQEp2VlIbIoMfNYW0
 uqVC3Mp16gdfFEEbc+Aedib8=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 061be29980fd4bc0;
	Mon, 07 Dec 2026 09:34:15 +0000
X-Mizu-Trace-ID: 061be29980fd4bc0
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 11:34:10 +0200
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
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] iio: dac: bd79703: Support ROHM BD7971x DACs
Message-ID: <02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="3nx4zXhlaksqtoCL"
Content-Disposition: inline
In-Reply-To: <cover.1796635514.git.mazziesaccount@gmail.com>

--3nx4zXhlaksqtoCL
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
 v1 =3D> v2: (As suggested by Andy and Jonathan)
 - Fix the subject line (add missing iio: dac: -prefixes)
 - Improve comments
---
 drivers/iio/dac/Kconfig        |  12 +++-
 drivers/iio/dac/rohm-bd79703.c | 103 +++++++++++++++++++++++++++++++--
 2 files changed, 106 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/dac/Kconfig b/drivers/iio/dac/Kconfig
index e373885e7c7a..a31208b62abf 100644
--- a/drivers/iio/dac/Kconfig
+++ b/drivers/iio/dac/Kconfig
@@ -429,12 +429,18 @@ config AD8801
 	  ad8801.
=20
 config BD79703
-	tristate "ROHM Semiconductor BD79703 DAC driver"
+	tristate "ROHM Semiconductor BD797xx DAC driver"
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


--3nx4zXhlaksqtoCL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsWfZIACgkQeFA3/03a
ocWAogf+MOFiV80kE4LjGZTC5ZX8ua5EVI78WRLN9Un3Vy332hstcGR5xKJ/ucop
eRmqoyPm+eina47s8Qxae0Cd+xZpcMWalEX5SssfqcRFazuiSEIvJ8EEzG/kUfWk
0wq21nGD7rnhiYSfEmf3OwKljttljEB4xLTn+2QPBpJ+ER4lLiYAhJa6Pl8PaJs5
7fWBaNexIBDYoQFSQhgjEEs+2kC8vS0wj3ZQFQoVefjaoA/eqNOX9VBiGtp+6IK0
Q9i5TABio8IkiQsQKJOS8m9YOxhCGv4CWPE9J9lyGaFhfRJVv9Us6rpeANmSosHW
9pu+ltGJmRy1nKPksesGIegTnzNrOw==
=iLmP
-----END PGP SIGNATURE-----

--3nx4zXhlaksqtoCL--
