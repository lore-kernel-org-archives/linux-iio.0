Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020223;
	b=sCMv9Fsk3I1SDg3Ze/qQSaDGZbe3yz9vgsmHYRULVLO90gUhcy213YEQDOWQH5zBQpjc
	 XwJrQacysVrQv+7Av+CIPyoSdeJq3xkUzCiIIObejDzsKq1WwJz/4gTAojvw1U0shT3iF
	 sMmVX9KWq60TcA5HW5Krnc0gbD3ZZoPN4za5y4vTLyYwWr2+DtTlNkJkKvIQRp/pxI4Mj
	 jerHZgoviypl+ukZKDGvdAXS69AJKjBOVz6TXqt/Ybc0VJcqapWdsmdlE8GTmByurP2Xp
	 Vrh/y9xuakW0/ysTv1AOYmzuOg0SnHb74Mvi+CxBowgqqj0U9bDBNdjr0Y3f0CmdzBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020223;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rh12gNu7wouh/5J246Tjadz41S9pnehqyfC9sAdtu/Y=;
	b=x06i01BFVw5Mf0bVIjJkclGlCmGUs7iAMdSgYg36fNHYqCkcgtyO7m2sVY55IyK8u8HS
	 s33MqRI/HajbB0ujnq3KlXeWKxC+EG1oaW7oMvAVAO1IeTR6bN4b8u+L11kz3D8Bb9cxn
	 v4mvksgr1M0eacfOUuWenG6We4pFHguM6LyvhC+/0YSPEe8xG/ur/WH3SaonoOQnExsjy
	 sDj+ahp2A6mvIXZwKUlp/3r6fHHHaXP/O9XjXdLcQKhg5SJb+Etx94qbZxBaLOEOsVXTM
	 j08qW0Igan/TLUV8d+ReOqNUWxVwo427ImnbVd1ktf1BCHZx3u730gc4R3bdxCkim9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TUcuP3/d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F731606A68B
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUcuP3/d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020222;
	b=x2tN62D1I5LrTILXCPTC+LnVoGtWtn5uUOH0JcT2yWghzBcKHXP6B4EXDVhmKnFcy0O9
	 fRKb5dhkdCmQypUr2aTZsdKTBpeI1mNTTkrDAHqHiS9PgvYFSpMU0EA0f+Jri587UgNrP
	 nTxuex66+SpoRbg7aXNz0932doIXPf3xAXjYma+Rirfrk5KfmtnPSIu6P2pDNQ1tBCfai
	 pf3dIW3NkueEUnN+TBHQ4as6aVAb1Kkwj6TGai2iYNj2gnxchfdFopx8JuOFUxKes5KaA
	 lMn0zLzbOAqA6/Wv8Ggb2Zoa/+aJrkHPfvr05Egsd3fl7QRFcPHJOJyffOMzjZg3Z+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020222;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rh12gNu7wouh/5J246Tjadz41S9pnehqyfC9sAdtu/Y=;
	b=SRuh0wiBz5VRuH4bbcKZ4uOYqT+X3/W7R3N/D4GWHiY/taqH71K+RROSXLCef8st1dpx
	 CD+yQiNJ1uvi7aYKgOfSWhEK5XFa/WBtZQX3zb2kKnrVhh1NadHZ0QE5aC/b0/QboLofx
	 04wEH9plmM2Ncd29eATubB2ktOmkb3c76PtR38LTgdq8e9ateABkZebguoITyOKxf8zWV
	 O4TxdC7boTnpakOn98Su59TD0FwEeBU0HShsYx/U5u3N/Yv4rH940lEObVXEVBoKvrOPB
	 xVM/l7Eu4sbihoQ9hk+hQfpMoyfIrXD9rEMuercUIRwTt5kIThXs0LVv3kG6g0aKuLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7AE001F000C1;
	Mon, 30 Nov 2026 06:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020222;
	bh=rh12gNu7wouh/5J246Tjadz41S9pnehqyfC9sAdtu/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TUcuP3/d1FXmC9o92KrvjzrHO8n/LjdLb3jlUyl/Fny0r7O0g9S+qRCgaDC6sJREf
	 uIx1MOGvex+8a+K/p8eto0ifUt01o1A+l0dIspoM+AZc+ISMik5mZk+r4hgMUVvnwI
	 MioR3jLgivf8lDr51yRkbzCr7SNN2FzjLIk3LDTo2Ku5nvU55xsCIzESummC6z7Zpf
	 tgx+MDfaRAi3MBZlRxMfq37zyY93eMBbizXcC6FPPh2GwZpmaTh1hzQYFfhkshEjbU
	 OnvQWbg/STSUun8tv4PeLNrJA7vipNAyeB8iF4may3oUpHTuEMWtHsJpVsg6IoE1kV
	 +rg8hPbz1U/SA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19A774E726;
	Mon, 30 Nov 2026 06:29:57 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:44 +0800
Subject: [PATCH v2 15/18] iio: accel: msa311: support mount matrix
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-work-v2-15-9eccecc71702@hexin.host>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
In-Reply-To: <20261130-work-v2-0-9eccecc71702@hexin.host>
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=2442;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=fHbGzkXhyUDGaVIc1eLNh6psGrSyYmyhdwVjl55ZX5E=;
 b=3kwx4BbrsKLaI32DqbMkp1qPbCZGmGMccXxT9dvvEnwe+wsQAHKsytGjDj7D8hNZcD/b8DCGG
 qX0FZUjUc3FCzgBjxSMggVKDc4RGldjg5XUuDBj0gX7WdRw7tKz5iIN
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI
_DSD "mount-matrix" or the devicetree property), so the orientation
reported to userspace is wrong whenever the sensor is not mounted
axis-aligned with the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/msa311.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/iio/accel/msa311.c b/drivers/iio/accel/msa311.c
index caf9b1b639..ccbdcaf524 100644
--- a/drivers/iio/accel/msa311.c
+++ b/drivers/iio/accel/msa311.c
@@ -351,6 +351,7 @@ static const struct regmap_config msa311_regmap_config = {
  * @chip_name: Chip name in the format "msa311-%02x" % partid
  * @new_data_trig: Optional NEW_DATA interrupt driven trigger used
  *                 to notify external consumers a new sample is ready
+ * @orientation: mount matrix describing the sensor mounting orientation
  */
 struct msa311_priv {
 	struct regmap *regs;
@@ -361,6 +362,7 @@ struct msa311_priv {
 	char *chip_name;
 
 	struct iio_trigger *new_data_trig;
+	struct iio_mount_matrix orientation;
 };
 
 enum msa311_si {
@@ -370,8 +372,23 @@ enum msa311_si {
 	MSA311_SI_TIMESTAMP,
 };
 
+static const struct iio_mount_matrix *
+msa311_get_mount_matrix(const struct iio_dev *indio_dev,
+			const struct iio_chan_spec *chan)
+{
+	struct msa311_priv *msa311 = iio_priv(indio_dev);
+
+	return &msa311->orientation;
+}
+
+static const struct iio_chan_spec_ext_info msa311_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, msa311_get_mount_matrix),
+	{ }
+};
+
 #define MSA311_ACCEL_CHANNEL(axis) {                                        \
 	.type = IIO_ACCEL,                                                  \
+	.ext_info = msa311_ext_info,					    \
 	.modified = 1,                                                      \
 	.channel2 = IIO_MOD_##axis,                                         \
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),                       \
@@ -1149,6 +1166,11 @@ static int msa311_probe(struct i2c_client *i2c)
 		return -ENOMEM;
 
 	msa311 = iio_priv(indio_dev);
+
+	err = iio_read_mount_matrix(dev, &msa311->orientation);
+	if (err)
+		return err;
+
 	msa311->dev = dev;
 	i2c_set_clientdata(i2c, indio_dev);
 

-- 
2.53.0


