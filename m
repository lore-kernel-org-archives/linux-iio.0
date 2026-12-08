Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724451;
	b=lQ/jNFkN/XY02egHsqhac75cGFfWj0zisiUU4NJyEF4O/Yu26oZnzwuH7UwVnJA1DF8A
	 QTp6h9Jpeh6CGmVdAMUh7wJJCI1pOm573ApJy4rdrfla6cUV/6/61kta7o6ZM38Oli9rZ
	 Ft6he4ZuCKRF0JwUcdnh/9NHxJ0ZFnETiIkYlxH/u3hLWMF20YjnbeJ9lPEzr65Toi+/l
	 u5nGuuOVmIHlOz4q/ztzqZHQit2Qi/T8/+ERSV266WuqEKxCOClyXvy7emTg0HYGFME7w
	 KU5QW49i4achqwZPI8/t3pywUTwsTkFN8VubFlVwbHMAK+toqKpYmcDO6hqbhOTbjzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724451;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=FbQr1zMJ9V0wZ0hOd+dMlh4lg8pwNap+X2IOLCzRXJc=;
	b=NjPOHIV+Mp6gX+K9JhK+vBTYiAbO5QP6hdxbbpIzi/Ja1rmfp92flvORQjjzc0TZhHDb
	 ln1b7yatwqBa/BpLFiByC4lyudu2z2CuYwfWz5BR7zgI4TJ4ztyI6IZxsK5BDOlWsjZ1W
	 KBPYhTbMCgrFcWjbWbecyVcyxN4/f9Cuob4/pIzVuBJvDndIRHumRuyI4GmWRIyznj2YW
	 WUJBKgLtlC2UgjkZKQnlOfQUsMZazlZjt/m8R4jTl/dqM4heznHaWVIW8pcFybq/7LjbY
	 +iS1XwgYgQ2i2heNLQMI9oY5Dz/Zq7ot/FuM6E0Z+xrrZ+WHxdTL79RFa3Mr4vtUCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=ZdYtd8N6;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=W7Gp7yfM;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8110E606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 10:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8110E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=ZdYtd8N6;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=W7Gp7yfM
DKIM-Signature: a=rsa-sha256; b=ZdYtd8N6rhPZUKLvTeRB94peJf3+/0o4XrSX6HirOnW3zQXsniox7CIm7e9MuOstitjyE4bjYEriB+uUwxw1AkNhKMCE4p2mXD6Rvl3MO9ZsLAmchoWeZ2feOXwUaVfit54ndOQBhtXso03PwJTaa58KEAsPX6t6Itfy7Aq870KP3ox8wj1+FxTYazkO/cgUKJf1eTrqZsDkz+XmZmfqMetns7aROMUQGQe+eCPaYgpi7WP4vIYQAELcTTTt0ljEa6RZW/c2vFqrWlDbYdtN05D6JTGMDhJD9UYGqPlwQjKXOW/hmvgBjdmtgy6b7bC/vCiqdJi+25kAa6L1+EmXAA==; s=purelymail1; d=jakkapong.dev; v=1; bh=xt+wPUZ7aoq4jIco0XQAW0LyEHfC6swxyaTL3Mi5DNo=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=W7Gp7yfMq8QEwgeAONhbfcjFBe04ANXqEfrY6/zf9L/6D+HOd2ZzoDdkXKrKwGAbW2z8PItYRzmroLbhqskxCtXPtcrO3aw7IspxjCzJAqQ8f/ZAq8OT/9WyrezeQUwUsuGrvv/Ukm82QJIizn0CgzgW/zuPlpsWt8EvEaQyUXOcQRPZERR2rfpzWpy/BLt10muvKjM/1g8WtPLYD+GV7ItSXZtQGfl9y6uvfQ+9ncgFVFyWLW9WHpgrLdXHr8Vwy3zcQTOHMncMXmq2wHDjSkiIy2L+CsBR5FvEkk9AJXyO4eOiYdYsR7Lj4vqo4fypPH/J9cJqjAWSumwiB/UKMg==; s=purelymail1; d=purelymail.com; v=1; bh=xt+wPUZ7aoq4jIco0XQAW0LyEHfC6swxyaTL3Mi5DNo=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1978296353;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 10:07:24 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	josua@solid-run.com,
	architanant5@gmail.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH 2/2] iio: adc: ti-ads1015: Add support for TLA2021
Date: Tue,  8 Dec 2026 17:06:57 +0700
Message-ID: <20261208100657.76724-3-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208100657.76724-1-me@jakkapong.dev>
References: <20261208100657.76724-1-me@jakkapong.dev>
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
cn9132-clearfog.dts.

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

 drivers/iio/adc/ti-ads1015.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 416e1121f2eb..7837c8cc7898 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -86,6 +86,7 @@ struct ads1015_chip_data {
 =09const int=09=09=09*scale;
 =09const int=09=09=09scale_len;
 =09bool=09=09=09=09has_comparator;
+=09bool=09=09=09=09no_pga;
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
@@ -456,6 +466,10 @@ static int ads1015_set_scale(struct ads1015_data *data=
,
 =09int fullscale =3D div_s64((scale * 1000000LL + uscale) <<
 =09=09=09=09(chan->scan_type.realbits - 1), 1000000);
=20
+=09/* No PGA: .scale[0] is the only full-scale range of the chip */
+=09if (data->chip->no_pga && fullscale !=3D data->chip->scale[0])
+=09=09return -EINVAL;
+
 =09for (i =3D 0; i < ARRAY_SIZE(ads1015_fullscale_range); i++) {
 =09=09if (ads1015_fullscale_range[i] =3D=3D fullscale) {
 =09=09=09data->channel_data[chan->address].pga =3D i;
@@ -883,7 +897,8 @@ static int ads1015_client_get_channels_config(struct i2=
c_client *client)
=20
 =09=09if (!fwnode_property_read_u32(node, "ti,gain", &pval)) {
 =09=09=09pga =3D pval;
-=09=09=09if (pga > 5) {
+=09=09=09if (pga > 5 ||
+=09=09=09    (data->chip->no_pga && pga !=3D ADS1015_DEFAULT_PGA)) {
 =09=09=09=09dev_err(dev, "invalid gain on %pfw\n", node);
 =09=09=09=09return -EINVAL;
 =09=09=09}
@@ -1125,6 +1140,18 @@ static const struct ads1015_chip_data ads1115_data =
=3D {
 =09.has_comparator=09=3D true,
 };
=20
+static const struct ads1015_chip_data tla2021_data =3D {
+=09.channels=09=3D tla2021_channels,
+=09.num_channels=09=3D ARRAY_SIZE(tla2021_channels),
+=09.info=09=09=3D &tla2024_info,
+=09.data_rate=09=3D ads1015_data_rate,
+=09.data_rate_len=09=3D ARRAY_SIZE(ads1015_data_rate),
+=09.scale=09=09=3D tla2021_scale,
+=09.scale_len=09=3D ARRAY_SIZE(tla2021_scale),
+=09.has_comparator=09=3D false,
+=09.no_pga=09=09=3D true,
+};
+
 static const struct ads1015_chip_data tla2024_data =3D {
 =09.channels=09=3D tla2024_channels,
 =09.num_channels=09=3D ARRAY_SIZE(tla2024_channels),
@@ -1139,6 +1166,7 @@ static const struct ads1015_chip_data tla2024_data =
=3D {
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
@@ -1147,6 +1175,7 @@ MODULE_DEVICE_TABLE(i2c, ads1015_id);
 static const struct of_device_id ads1015_of_match[] =3D {
 =09{ .compatible =3D "ti,ads1015", .data =3D &ads1015_data },
 =09{ .compatible =3D "ti,ads1115", .data =3D &ads1115_data },
+=09{ .compatible =3D "ti,tla2021", .data =3D &tla2021_data },
 =09{ .compatible =3D "ti,tla2024", .data =3D &tla2024_data },
 =09{ }
 };
--=20
2.47.3

