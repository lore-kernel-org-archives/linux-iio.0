Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636046;
	b=svfrZHFoDgXY9Hoh8qbh9NYHjCF0QQ2PZhkWuBPMwDzZdfQ8b/JK5YtXlYCmpMUv6td0
	 ZCtlVIcoulObEIs1rMR851IFwHTuqFcVpl6VpZqNdRCjQLu2RtuZ3tpvbubVQyShpRjz1
	 jo43sqkZ7vPXpP6qHBQ531wSFzP8+ur/OBM5rjMWjIH26TDFPgpcfzPSDeWH83RCA/zYE
	 4QRxP3NPV5KRmNZRnYKf4mzVlsyZUK52Lhc1tm+fPWL8VY2erH2X2/7hU84Ozqbyz4kd6
	 dYooohDN+Gy6Ff121Pwimnf7J6Srfvy+jTGIfair2vh/e+9jJtoVqO5h3nlERTIrQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636046;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5bHaHwUjv3lEN3RnHfMywsRVh/rwWz9WNYl2z+PXTr4=;
	b=33kAEBgU4+RBJ6v3lYAiyjNj4aTZg/e2cyNXNUKe9phiiolOi9z8Vd7ifczyB3n4dGuA
	 WJFRta5Nxx1qZf7eJQU8UrmEKa64dClJysLYj5ddN/hRQ9RR1bex3aCHNrt+xvjjOVj29
	 9X1TjN1h8bUMqtp+CStmcu9fAnGgmxa7B4TKdsazuSuyvrBxHj63JBG5jd1oBigTAL/rB
	 Gyfwzlix3gNLVSezF6LexZflGyM6y8dfbzjIlytakhWm5FdI1L0roc6orDw9N0HMxiRQy
	 tDbGrmOuWCZygHGJoQmxkM/tT06QEZgIrciJw0a1tPSRWwIdKHIf/qfvRYVhMbTQ0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jFv61hWi;
	arc=none smtp.remote-ip=91.218.175.16
Received: from mta0.migadu.com (out-16.mta0.migadu.com [91.218.175.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A190606A687
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A190606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jFv61hWi
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=e4HlybsiD1B6pqjyF0Rd+MLQolZl2mzATvqak7GLJ6k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636043; v=1; x=1797240843;
 b=jFv61hWi8c4dUBfx1K6UaAJkWHlgR0R6icvYiejmej9rdukdLaJg392mU1inyYp2rkm37N0e
 a1CWOD4tsNs/v+XwoQm4R2QOzDicfIEG2i9X+04p1AaGKnK7IOLPIBXlS34VjOMrPS+/Wvh+eFT
 av1BfsYK/tS5PVQgnnr18ltQ=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 4893a26b7b8d4b27;
	Mon, 07 Dec 2026 09:34:03 +0000
X-Mizu-Trace-ID: 4893a26b7b8d4b27
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 11:33:57 +0200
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
Subject: [PATCH v2 3/4] iio: dac: rohm-bd79703: Avoid copying chip-data
Message-ID: <7a39414ab0afba1a8d92a1a307a459a802f9cc04.1796635514.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="HNDOD2A377bqLowb"
Content-Disposition: inline
In-Reply-To: <cover.1796635514.git.mazziesaccount@gmail.com>

--HNDOD2A377bqLowb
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


--HNDOD2A377bqLowb
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsWfYUACgkQeFA3/03a
ocXVEAgA0/eUsZIizpz9Jb+y64I/On9s/XkNZVQGm6fvfrmYidChDdFqYD3LiAYM
A6fZQ9VT9+PM9UMJT2Y0GhOyRyV0rEUdSs3LgOKur7kqry+ooLl4CgbxBDLT4MLR
52KcgdGxRm34Wtk1erYahv4ikJelWJDfBQSMosSzGG/ncyu7K4Wv7QKGSx0h2drp
HSUBVPoX2pzM9JAyhKQznWhT0/GvEpE95d8f0nbPf9Mx+CX0EqM4nQzXrfAFf5dJ
M0mTJxgKUGcZnb+HOtiftOfhpesg0vyDzx6IcoU90kUPZc4juI//LJhBTAIMZYqB
WiMks8izQGBr2eaGqWc+XWExuGk+Zg==
=G1YP
-----END PGP SIGNATURE-----

--HNDOD2A377bqLowb--
