Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665955;
	b=aXoKd+1hirdYEBD1Ivz3+Dmvrl+i6069NhCVGTNKfiA5l+Ph2/WLGph8mecXfLBP5EX0
	 d5YDHnRjkXZq7C0O6eu0zvxGYVfnoCRqkI4KnI5hX3+olAsihPvoXML9hB3V03b8iGcDm
	 8DeeigF9zYC5/Iuj7xljfIoSzM3jrBHXTY9ULW4V0qYEY8w210aXkey5x+R0DdsR8gfbW
	 ihqeRGElsft00deGns0+AR68FODxuOF7JN/cmNRloAd6KKMtyNeEF6uXwkKpSQGI7Yixo
	 Owpfb96V3hpEDfJTCWTblxpfKa0vRIM2hKpIME+tJYXy4ZXVr7zMES34i41Me0yxT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665955;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=WGkcXmKlaNLiat8TJmY74t1xpZb0MSPK3ogley8hg2U=;
	b=Ad3sNIsqp6Rp1s5WI0uzmUaXzze8hEUm1R5uU4oMtEGSXH8VcBefDvg0tjFmefQZ7ZsB
	 m6k5aeTy/8bE0eSOpbIem8WQBVrdrUCz1F0pq7DcpYWGojrvI+9+5/xWs/jadxKFVEJ4j
	 rZs8+3xPFAXrNgoLQ4mK5BYJsFETughJ9vuh+ccf8JFoB9VteQGnXDn/8oD1T4TrLNBm8
	 pmpdhxYBtWamJwtIz4Oenj3W8hRsV3EXEAUfdviUeBQu9+utzL2y4L7KRaLz0URNsF12X
	 2yiMflLPsgmTKFSOx3tOgaKwom/iAF5ySUZfPtjLc/QESX4JQpzhEI+1L9ttuD89MBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=iZg6eVfR;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=c1LK+Urj;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88FF606A338
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 07:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88FF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=iZg6eVfR;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=c1LK+Urj
DKIM-Signature: a=rsa-sha256; b=iZg6eVfRxa4MFrY9t0rLvnmv+QSWYbNrwHzKA28AAxc6NxnqFLrmyzsOzWgeJMxakRJSZlwQc0n96iHT5BxIkZS8kLGH/nP3hggEbIkZ7aJVkR5lAumO8TiszLHI93xglzURIlY+PM9uOOwBUyB3bDKMFv43v78NVZPP9jBqyJQUuAqX0a25C3NVuiI02ekOcsGG+0lDcaRlsyeK3jAj12evcXKkiBDoaL59RzYFFSZ4Zd8cTwe0eiMndo5Ko+chSHep9Sge1pnT5xKs6t/XJOyem2jxPz5nOt1vBKI3q2r/5Pu1IoxpfFIg9Z424kjn2b3ZtI5+V4NQHoxY8VPErA==; s=purelymail3; d=jakkapong.dev; v=1; bh=f4l87lTsXqq3K1oAk3TvZjIETwOKvk+FN6yb8VSQFKw=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=c1LK+UrjgO5xRaaBetAob4kbkkryF3oFOJn23xhIuDX+C+M1LVDk2WzwUjmxufrL+sfzYsT8RgjKqqQZNs7e01ZxRln9MMCxMQ8fiUgcOS5arXLa38I7Y0XOtAqdWokvjHxwoHIIZkABeyebg0FEU+l2rPxB2RdasaGXMwEFFpo+G5D7PJCtRY8u0XGSs2HjaB34hj+hOHt9nWOta0mlznNj4jmJeactogSAFnVj9MqWvth0b3cJRdEQ6rlzS8edAcgnEHHkzkyz3XKa5TnRvCM94baQTxS5LGJCVLQSk53+wh84gOYTW/xt0xYVQZkixYivc6Agnx90yjCPKxexZg==; s=purelymail3; d=purelymail.com; v=1; bh=f4l87lTsXqq3K1oAk3TvZjIETwOKvk+FN6yb8VSQFKw=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1312071283;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 07:39:08 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	josua@solid-run.com,
	architanant5@gmail.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 2/2] iio: adc: ti-ads1015: Add support for TLA2021
Date: Sat, 19 Dec 2026 14:38:39 +0700
Message-ID: <20261219073839.8387-3-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219073839.8387-1-me@jakkapong.dev>
References: <20261219073839.8387-1-me@jakkapong.dev>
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

The TLA2021 is the member of the TLA202x family without an input
multiplexer and without a programmable gain amplifier. It has a single
channel measuring AIN0 - AIN1, with a full-scale range fixed at 2.048 V.

The driver exposes only one channel at a fixed scale, and refuses any
other scale. A "ti,gain" devicetree property asking for another range is
treated like any other invalid gain: an error is logged and the default
channel configuration is used.

The compatible is already in the binding and used by
cn9132-clearfog.dts, but the driver has no entry for it.

Datasheet: https://www.ti.com/lit/ds/symlink/tla2024.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    I have verified the chip details against the datasheet (SBAS846: device
    comparison table, input multiplexer and PGA sections, configuration
    register). Build-tested (W=3D1, C=3D1) only; I do not have the hardware=
.
   =20
    Josua, if you have the ClearFog at hand, a test would be very welcome.
   =20
    AI assistance: Claude read the datasheet, designed the change, drafted
    the commit message and rewrote the gain handling; a local Qwen model
    applied the other edits.

 drivers/iio/adc/ti-ads1015.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 416e1121f2eb0..a25d3edb67651 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -86,6 +86,7 @@ struct ads1015_chip_data {
 =09const int=09=09=09*scale;
 =09const int=09=09=09scale_len;
 =09bool=09=09=09=09has_comparator;
+=09bool=09=09=09=09has_pga;
 };
=20
 enum ads1015_channels {
@@ -125,6 +126,10 @@ static const int ads1015_scale[] =3D {=09/* 12bit ADC =
*/
 =096144, 11
 };
=20
+static const int tla2021_scale[] =3D {=09/* 12bit ADC, fixed gain */
+=092048, 11
+};
+
 static const int ads1115_scale[] =3D {=09/* 16bit ADC */
 =09256, 15,
 =09512, 15,
@@ -355,6 +360,11 @@ static const struct iio_chan_spec ads1115_channels[] =
=3D {
 =09IIO_CHAN_SOFT_TIMESTAMP(ADS1015_TIMESTAMP),
 };
=20
+static const struct iio_chan_spec tla2021_channels[] =3D {
+=09ADS1015_V_DIFF_CHAN(0, 1, ADS1015_AIN0_AIN1, 12, 4, NULL, 0),
+=09IIO_CHAN_SOFT_TIMESTAMP(ADS1015_TIMESTAMP),
+};
+
 static const struct iio_chan_spec tla2024_channels[] =3D {
 =09ADS1015_V_DIFF_CHAN(0, 1, ADS1015_AIN0_AIN1, 12, 4, NULL, 0),
 =09ADS1015_V_DIFF_CHAN(0, 3, ADS1015_AIN0_AIN3, 12, 4, NULL, 0),
@@ -456,6 +466,9 @@ static int ads1015_set_scale(struct ads1015_data *data,
 =09int fullscale =3D div_s64((scale * 1000000LL + uscale) <<
 =09=09=09=09(chan->scan_type.realbits - 1), 1000000);
=20
+=09if (!data->chip->has_pga && fullscale !=3D data->chip->scale[0])
+=09=09return -EINVAL;
+
 =09for (i =3D 0; i < ARRAY_SIZE(ads1015_fullscale_range); i++) {
 =09=09if (ads1015_fullscale_range[i] =3D=3D fullscale) {
 =09=09=09data->channel_data[chan->address].pga =3D i;
@@ -883,7 +896,8 @@ static int ads1015_client_get_channels_config(struct i2=
c_client *client)
=20
 =09=09if (!fwnode_property_read_u32(node, "ti,gain", &pval)) {
 =09=09=09pga =3D pval;
-=09=09=09if (pga > 5) {
+=09=09=09if (pga > 5 ||
+=09=09=09    (!data->chip->has_pga && pga !=3D ADS1015_DEFAULT_PGA)) {
 =09=09=09=09dev_err(dev, "invalid gain on %pfw\n", node);
 =09=09=09=09return -EINVAL;
 =09=09=09}
@@ -1112,6 +1126,7 @@ static const struct ads1015_chip_data ads1015_data =
=3D {
 =09.scale=09=09=3D ads1015_scale,
 =09.scale_len=09=3D ARRAY_SIZE(ads1015_scale),
 =09.has_comparator=09=3D true,
+=09.has_pga=09=3D true,
 };
=20
 static const struct ads1015_chip_data ads1115_data =3D {
@@ -1123,6 +1138,19 @@ static const struct ads1015_chip_data ads1115_data =
=3D {
 =09.scale=09=09=3D ads1115_scale,
 =09.scale_len=09=3D ARRAY_SIZE(ads1115_scale),
 =09.has_comparator=09=3D true,
+=09.has_pga=09=3D true,
+};
+
+static const struct ads1015_chip_data tla2021_data =3D {
+=09.channels=09=3D tla2021_channels,
+=09.num_channels=09=3D ARRAY_SIZE(tla2021_channels),
+=09.info=09=09=3D &tla2024_info,
+=09.data_rate=09=3D ads1015_data_rate,
+=09.data_rate_len=09=3D ARRAY_SIZE(ads1015_data_rate),
+=09.scale=09=09=3D tla2021_scale,
+=09.scale_len=09=3D ARRAY_SIZE(tla2021_scale),
+=09.has_comparator=09=3D false,
+=09.has_pga=09=3D false,
 };
=20
 static const struct ads1015_chip_data tla2024_data =3D {
@@ -1134,11 +1162,13 @@ static const struct ads1015_chip_data tla2024_data =
=3D {
 =09.scale=09=09=3D ads1015_scale,
 =09.scale_len=09=3D ARRAY_SIZE(ads1015_scale),
 =09.has_comparator=09=3D false,
+=09.has_pga=09=3D true,
 };
=20
 static const struct i2c_device_id ads1015_id[] =3D {
 =09{ .name =3D "ads1015", .driver_data =3D (kernel_ulong_t)&ads1015_data }=
,
 =09{ .name =3D "ads1115", .driver_data =3D (kernel_ulong_t)&ads1115_data }=
,
+=09{ .name =3D "tla2021", .driver_data =3D (kernel_ulong_t)&tla2021_data }=
,
 =09{ .name =3D "tla2024", .driver_data =3D (kernel_ulong_t)&tla2024_data }=
,
 =09{ }
 };
@@ -1147,6 +1177,7 @@ MODULE_DEVICE_TABLE(i2c, ads1015_id);
 static const struct of_device_id ads1015_of_match[] =3D {
 =09{ .compatible =3D "ti,ads1015", .data =3D &ads1015_data },
 =09{ .compatible =3D "ti,ads1115", .data =3D &ads1115_data },
+=09{ .compatible =3D "ti,tla2021", .data =3D &tla2021_data },
 =09{ .compatible =3D "ti,tla2024", .data =3D &tla2024_data },
 =09{ }
 };
--=20
2.47.3

