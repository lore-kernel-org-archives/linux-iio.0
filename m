Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218768;
	b=vgEoZ3CO8q0HpB02O/qBbM737g/7AKAxJibi4iO0yqiOkhn35vmBMQxl4HANHsDDW1gk
	 rqFNYYCREr8iZe9XR2u9LEMpoXomSAZYF45aZJLPva+6bEjKsHk8VikO674BOZR8/PNmH
	 OsAs3wHWFkGu7GVA7WGeqTKlmads3PtynwsQyvE7KxSp/jDZVn8P7XuqxS+9QPUrESO+Y
	 ggbc8ZfYrtlv8HKxK3GL50e8tCVhbhnybigxj0HHN/7yzlf8/a3S0Suvu0aiwC3AfjbGS
	 IsVmZza57taZk4f1B4kFMe1AueBYpYP88W64p8vD6G6bE3sr8IE66b5ygkzzBjJ+AsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218768;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BXooIMlIURBIdknkgmPv/1srdS0u+WDFWu5gCYWL3mc=;
	b=sbXs+jiR9oqSbv+QsrbKprfKzLtISdUsuYE7r9TTX/ra+dlyri8E7EAYPI5JtTV/L9Yj
	 +n+YP7KnlO7kT7VOBzbRB6RyHRhGj/9p+nXr/3D3TQa+InElJWT7+S6oftmzNgVH9fiyB
	 IqN51j1wE9DHmOMeC7lHeemrZ6nTYXDCAA5oOtqeov6BGxDadrp4YFn6rfFAxrrlLbFfF
	 wZi7e9bBff0C1Q5JhKmwdSyWpsf/NEWYSdJKbokSBvgkbVuQeFtzhJIK5nf4cQj5JFp/b
	 LPOP6F58g8KwSZbvzNdUeCmsY5mDwTfmBXNixy3sLAN/HAUp4dEOIw4j79V0capVgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rh46NnIT;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECA8606A325
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 13:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECA8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rh46NnIT
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZRNkjw3vKu8QFdmpfDN5tQxTz5jmNHFKVPeuc4OeA/A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218765; v=1; x=1796823565;
 b=rh46NnITmIwt0PpwfF6eCjj+tJ/+y1z6hf12ICvVkB6x1WKs2leYOw3NkNzdePMEcK+jXE3y
 zUitMrhCTBHNmAQ+ggrctn8tnIg+7d7mihdW4/mYFAGtl9Ygq3LwYQ11/AQ4XgWVc2DssLx7Y3/
 HbpemHwHaR5nxMj2sa/VGNDA=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id a073a6167f8a4247;
	Wed, 02 Dec 2026 13:39:25 +0000
X-Mizu-Trace-ID: a073a6167f8a4247
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 15:39:21 +0200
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
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] bd79703: Support ROHM BD7971x DACs
Message-ID: <dad8730304665b9a8bed56c3b7b5eaf3d58c78fb.1796049052.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796049052.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="rxBe38RIoxL84mar"
Content-Disposition: inline
In-Reply-To: <cover.1796049052.git.mazziesaccount@gmail.com>

--rxBe38RIoxL84mar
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
 drivers/iio/dac/rohm-bd79703.c | 91 ++++++++++++++++++++++++++++++++--
 1 file changed, 87 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/dac/rohm-bd79703.c b/drivers/iio/dac/rohm-bd79703.c
index b6508e1e1c4f..32f283714852 100644
--- a/drivers/iio/dac/rohm-bd79703.c
+++ b/drivers/iio/dac/rohm-bd79703.c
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
@@ -38,11 +40,27 @@ static const struct regmap_config bd79703_regmap_config=
 =3D {
 	.cache_type =3D REGCACHE_MAPLE,
 };
=20
+/* The BD7971X uses 16-bit data transfers. Four high bits define the chann=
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
@@ -72,7 +90,7 @@ static int bd79703_read_raw(struct iio_dev *idev,
 	else
 		*val =3D data->vcc_mv;
=20
-	*val2 =3D BD79703_DAC_BITS;
+	*val2 =3D data->cd->num_bits;
=20
 	return IIO_VAL_FRACTIONAL_LOG2;
 }
@@ -82,14 +100,17 @@ static int bd79703_write_raw(struct iio_dev *idev,
 			     int val2, long mask)
 {
 	struct bd79703_data *data =3D iio_priv(idev);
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
@@ -156,30 +177,84 @@ static const struct iio_chan_spec bd79703_channels[] =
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
+ * The BD7971[0,3] have same amount of channels as BD7970[0,3]. Also the S=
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
@@ -200,7 +275,7 @@ static int bd79703_probe(struct spi_device *spi)
=20
 	data =3D iio_priv(idev);
=20
-	data->regmap =3D devm_regmap_init_spi(spi, &bd79703_regmap_config);
+	data->regmap =3D devm_regmap_init_spi(spi, cd->regmap_conf);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev, PTR_ERR(data->regmap),
 				     "Failed to initialize Regmap\n");
@@ -247,6 +322,10 @@ static const struct spi_device_id bd79703_id[] =3D {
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
@@ -256,6 +335,10 @@ static const struct of_device_id bd79703_of_match[] =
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
--=20
2.56.1


--rxBe38RIoxL84mar
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsQH4kACgkQeFA3/03a
ocXDOwf/d9yT2G1XiIfbQYupomSpNXlS/2yHSRpRykmEzrLz97+JdA3DPrjPsTu+
6JHNSinlf5iEYPF7p27b7+WzP7pOV4iz8skP6svBVYROIuRaIFQhq6sH/Zb1bYs3
cmHNNukfC7UCgrzr4S/HodEz1bqrmX696aBTGWF9M5ihdxLNbIE8HKv3JiXVkKDd
GdcCuCK8VokL7R2S9LabZ3a9uP8/tGxoJuKX936QqrN5cVAWySy2kkytwop1xOI0
ZP1hq7FY2YeODpXcmjJGkKDJA+O8V2mzsOTecCh4SpBSBDlE0J7FXH4MC6vD/nc8
oLcwegEY7zwSsY2tpBzPbsp5W8H2+g==
=0/X7
-----END PGP SIGNATURE-----

--rxBe38RIoxL84mar--
