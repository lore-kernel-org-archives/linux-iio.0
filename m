Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797828;
	b=b2c8csWAv2fkiOKpFJpQzJPPSoDq1vftvQhwO3VYek0qPl+IZlJ5TzX+xCgL2dN5IQCA
	 vvx1cpkt3LWD8O5B0hxdoOZvBYm/r85rGIoTluZM2MNY9o3ES7pnVmbUS4Mc6URUOEYPA
	 c6eyKToAC7l0z/l/90sj+xYUJ/gkHB13S36U+7jtvoBVp/TefIgrhjlYE4ia3AchLXuJp
	 ct4PmQj5LzUpS+M/UnPsRAUjUdpJVNN1tV5QW0S0oFOsYJKYrxT9dZeW1HoscfuR+06W+
	 vmFxKtNDrft2bhTkySk4qDUeW4ZteW3E3GGw82h9wKJxdJj8zHtg7tFs6MPeqXHBnjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797828;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qnKANGdPww/4/UBkRPARTmVODpIaECdrCRA+CLDUIrU=;
	b=Fvtp/erRU0hmZayHTVBiRV76Wm8qwER2xfDCJyJAdJNEbcxScJhFEROHQs19muh748Bq
	 ImPi2Hbw4KjC5XlzSbKtf8zvyQ5Kbc2tq+HmMSvvxgy8QqDW/T5kvb5EFJjb9Css5JVVP
	 Wkef9Aozux8JhpO9gREE+LyXxyRD6BWYUKu8flTZqiq320uiYrBcXH/BLG7fKGJTTIg3i
	 3CnIWKF0ZARDAmy55nmmremhiTjSxOoT+a2RTcIi9brdLUeMJxCdOcuHBKzu3yNAKRXZ3
	 V254JG9cXS628YnCVliLHc4SJXWsQDa4jnL2RAPa+8WFjUmPhN5Am4sycJqrDfZr7Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vYsSYlef;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F967606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 06:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F967606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vYsSYlef
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pwvkK1C9LhWA978Ww+u/NiyNgKMqVZ6fRnFBQMYhuuU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796797826; v=1; x=1797402626;
 b=vYsSYleflmzRGE2aB8AMdlh75T+iQFlFZGkXlg7hkctBSN1vOoteYm8xJDm4fZ15QHVOBgIv
 V4MKyG7XU/aXRj2lS4tNfU0K7lZWQNBqHG/l3SM/tKa0SbzwteR9T46kT2o2Rpc2siT8Q+ykbHz
 SfsnP7PeqxnSoCD+p2BPSsM0=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id c5f19f7750f0f833;
	Wed, 09 Dec 2026 06:30:22 +0000
X-Mizu-Trace-ID: c5f19f7750f0f833
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:30:17 +0200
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
Subject: [PATCH v3 4/5] iio: dac: rohm-bd79703: Avoid copying chip-data
Message-ID: <cfcd7bbb1a22d2336095cc06b915324ac55bfb85.1796797097.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="FOUIvSRRd91eJ4Qw"
Content-Disposition: inline
In-Reply-To: <cover.1796797097.git.mazziesaccount@gmail.com>

--FOUIvSRRd91eJ4Qw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The bd79703 driver data has been divided into a static, chip specific
data, and to an instance specific data, which can be modified at run-time.

At the moment, only the instance-specific data is usable after probe,
and only chip-type dependent constant 'num_vfs_chan', is copied to
instance-specific struct.

Upcoming support for bd7971x family of chips will introduce a need to
use a few more chip-specific static values at runtime. Copying them to
dynamic private data struct would get wasteful.

Save some bytes and minimize data copying by storing a pointer to the
constant, chip-type specific data, instead of copying all the values into
the instance specific data.

Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

---
Revision history:
 v1 =3D> :
 - No changes
---
 drivers/iio/dac/rohm-bd79703.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/dac/rohm-bd79703.c b/drivers/iio/dac/rohm-bd79703.c
index 1d58bc1544a1..b6508e1e1c4f 100644
--- a/drivers/iio/dac/rohm-bd79703.c
+++ b/drivers/iio/dac/rohm-bd79703.c
@@ -38,14 +38,6 @@ static const struct regmap_config bd79703_regmap_config =
=3D {
 	.cache_type =3D REGCACHE_MAPLE,
 };
=20
-/* Dynamic driver private data */
-struct bd79703_data {
-	struct regmap *regmap;
-	int vcc_mv;
-	int vfs_mv;
-	unsigned int num_vfs_chan;
-};
-
 /* Static, IC type specific data for different variants */
 struct bd7970x_chip_data {
 	const char *name;
@@ -58,6 +50,14 @@ struct bd7970x_chip_data {
 	unsigned int num_vfs_chan;
 };
=20
+/* Dynamic driver private data */
+struct bd79703_data {
+	struct regmap *regmap;
+	const struct bd7970x_chip_data *cd;
+	int vcc_mv;
+	int vfs_mv;
+};
+
 static int bd79703_read_raw(struct iio_dev *idev,
 			    struct iio_chan_spec const *chan, int *val,
 			    int *val2, long mask)
@@ -67,7 +67,7 @@ static int bd79703_read_raw(struct iio_dev *idev,
 	if (mask !=3D IIO_CHAN_INFO_SCALE)
 		return -EINVAL;
=20
-	if (data->num_vfs_chan > chan->channel)
+	if (data->cd->num_vfs_chan > chan->channel)
 		*val =3D data->vfs_mv;
 	else
 		*val =3D data->vcc_mv;
@@ -224,9 +224,10 @@ static int bd79703_probe(struct spi_device *spi)
 			return dev_err_probe(dev, ret, "Failed to get Vfs\n");
=20
 		data->vfs_mv =3D ret / 1000;
-		data->num_vfs_chan =3D cd->num_vfs_chan;
 	}
=20
+	data->cd =3D cd;
+
 	idev->channels =3D cd->channels;
 	idev->num_channels =3D cd->num_channels;
 	idev->modes =3D INDIO_DIRECT_MODE;
--=20
2.56.1


--FOUIvSRRd91eJ4Qw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsY9XkACgkQeFA3/03a
ocWgBQgAnfiEq6E5gDjFvRvnWob0azKrJJxAQMPlLjOV370+0pBiywf+l1lrHoYN
muiD4ZnBCOMfBi4yYiK6rb8GppsmyCQwCH9JFAxyTgHEHHlM6fv6mK9P5TqEk/HS
V6BpuXmDCbhTVhmBQCZvpIXZ/E7TJabDtYR56v1xR6RCEfW4HphEBn0ymCbokWcZ
oSucsGHdBl4gxEn+/C5eDvyxPzhN3vk4Cw1klD6O+vBqgVIYhJvTi5NVIwJEkMmX
4UKzhGyh6b1gwE3c1h+ctLdqFJ6H+vg1PlGPyNwyhYdhRhOyNRvweNvZOlTDzpL4
eifklzKlkg2C9CrnsbmMbDUARMdd4w==
=p53z
-----END PGP SIGNATURE-----

--FOUIvSRRd91eJ4Qw--
