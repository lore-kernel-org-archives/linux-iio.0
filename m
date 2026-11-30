Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020222;
	b=mnJ25bSAoNep85Pr7nADjoL3r3L4mKgOjO9xJkxjpkHXWOuVPIEXFMd5UnoYqDx+797x
	 BDklZS/zXVkEp630eWUU1X0LygiwdYmHsq6W1/9vmbKeu206/BNhnhjdBg0Aka+MhMvlL
	 SZvABdQ5nmR08VIX3NZf4IB1FGjNqpTuWsVNKi8mBdh8YsxbWiukwWdyCWSy9GnGYF3f0
	 MdjdLGtLkpOvOeiURaHeMwSOgn40MtMBYsWOPpSKub2F+Ln7pCeihTM+umiQv/faW77Na
	 FWA9wb5b3FH39R5Sdx/mbwkB8TW9UAWNDRJ3GxgUcopNVL9XGRr8iBQt3yCt5mD0KfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020222;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a5sKD4cGP+iK6LzAiFhTKyDUFcfDIQ+kNL4niW/Q0fE=;
	b=XzrELkbkU3x0U4NPSvolLSfFuEEka3rC64MgxKpyf6dPiJgt5rjaxehZVvw4oGb+jJOK
	 JvneMPDL2DQw+/88SI7mcLP3qzWsNyv+AndLMhbRg2TQMc3luNmDoE+5XL7j7ovfqpwz4
	 Bmll4y57F8WLvRWf9yWkFsPvLaZsI3YuF1a6ZlDs2LNzq2MrT/YF8nHI2ryliyxq0/N84
	 5UcpKJFqGfra8jlzKQAevlQMPlIbyjR2fULmXBpKUuTELnoVs9HY3h6gLME4iGKJh5U9/
	 4W55IcWqNafD8RKRot1Tomsu6DIxy00q+mPOtwdHCc3PfpVQfLtIE6Z6tNlogB5Xa8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2V2L57m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95808606A69D
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2V2L57m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020222;
	b=X6vXR/J+zC01LCDyBBaKpzPdj2dojXVGgvIcCNT41dlTX3kgzfEv6wgSQ7vepEj/8VIQ
	 C4h3P3xcNu0WaKylWuKoqM8mu1JZO6PvTjME1E4ScQ0rvW3bLdDP5oM2MA9lgS/1HXDDc
	 PrpEa7p3xyYObZ4wjSIrdWeko9s2dNeai/vGSVFg9UI2WVQ7ym/JJKS0ZYa8ZGupulFNQ
	 wLlXIIvgEx/Ne0bZnrEsUm7yGr1obhSN7EQyA8E7KMlO08XVh4vJDvN9V1DfcFqJcg9B4
	 z3Nxbf5QpcJpGbfk+P4skad/GlKmlSEhZg1DdfOx8pLY69Zh6fQX6oxJBahZAZXslJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020222;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a5sKD4cGP+iK6LzAiFhTKyDUFcfDIQ+kNL4niW/Q0fE=;
	b=cfRa60q0C/kZP+wyZIc/FTIcuEaAFbBGXt6GjydNo5l+BtUmEYDS5PLDsKd11JcPdTT6
	 ItEmCUwQRMlakMjtLCM8j+6v7GyWpjSZ0ed6aCigLGuKy2XvkCJMhwSroHHljF7UAXsWA
	 dU5HNgTE5NHyEUuvJeRCkQkbbHknlvmFNrWkfFhnQ2ThDVcsdDJOILq2cYqTA4s44Psjl
	 CMuyTE1Q4koBgTBLepOfXnKhAZb1b/34vV8r+Sjg6OUNZ2obd/2RLy8ELveCbq5l2dFUp
	 sRNRHfJUVLz7MK3xUGTyRd59YheMDXOIwrRtxf3rc7lBY7p+fMybs5AL16F9Ikb9V6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 072991F0093B;
	Mon, 30 Nov 2026 06:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020222;
	bh=a5sKD4cGP+iK6LzAiFhTKyDUFcfDIQ+kNL4niW/Q0fE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U2V2L57mprZJ6kneNlyunqjM+3k18v3Co3yMb1tq8YegOZNU//8It1Ia+hVS9sgbG
	 hxKnX7HV/R8OeEAIB5BikW3rqMhWpzf5L6XcjZFlF8mweqMLe3GVn+bv4HGaFZvUz4
	 r+VsfKHp2WcgyZ90I4t7X9AU+aIuAuJfDNZGOHETFH51tFkPtkq89wDd79AWs9r1kR
	 Xey4KAvdD+zwbRyHWlKT31JYCvapkiJBCJ0lHMFrsonDWHwLp+isGdeu1buaL2GyTM
	 khcr8XOkkqnh5oS76byzsySn/J9ofjY+3Q3Mzm4VUFyzKB4fQPSg0p5J3xZDPOt53K
	 HHLXjQX7gDrZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 655EA4E72E;
	Mon, 30 Nov 2026 06:29:57 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:46 +0800
Subject: [PATCH v2 17/18] iio: accel: sca3300: support mount matrix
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
Message-Id: <20261130-work-v2-17-9eccecc71702@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=2377;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=8LRmt4gfdWD/+MXhxzM+lZBOElv/mVNDfNoxCjNKgBg=;
 b=1rBLvDQ+7a8/JWvaC3g4y2k3HJ8a+nVpv0/BswFyWTe+oYaggaGRguqjB3+vAHcZgVzzQGNJi
 +XA5A89AIZuBZUEen9itdmGlQ1JNi+dsbuoPL4cx6+7GjeFGcELHeFf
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
 drivers/iio/accel/sca3300.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/iio/accel/sca3300.c b/drivers/iio/accel/sca3300.c
index 67582cc341..2b4d0df48e 100644
--- a/drivers/iio/accel/sca3300.c
+++ b/drivers/iio/accel/sca3300.c
@@ -56,8 +56,18 @@ enum sca3300_scan_indexes {
 	SCA3300_SCAN_MAX
 };
 
+static const struct iio_mount_matrix *
+sca3300_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info sca3300_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, sca3300_get_mount_matrix),
+	{ }
+};
+
 #define SCA3300_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = sca3300_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -184,15 +194,26 @@ struct sca3300_chip_info {
  * @chip: Sensor chip specific information
  * @txbuf: Transmit buffer
  * @rxbuf: Receive buffer
+ * @orientation: mount matrix describing the sensor mounting orientation
  */
 struct sca3300_data {
 	struct spi_device *spi;
 	struct mutex lock;
 	const struct sca3300_chip_info *chip;
+	struct iio_mount_matrix orientation;
 	u8 txbuf[4] __aligned(IIO_DMA_MINALIGN);
 	u8 rxbuf[4];
 };
 
+static const struct iio_mount_matrix *
+sca3300_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct sca3300_data *sca_data = iio_priv(indio_dev);
+
+	return &sca_data->orientation;
+}
+
 static const struct sca3300_chip_info sca3300_chip_tbl[] = {
 	{
 		.name = "sca3300",
@@ -619,6 +640,11 @@ static int sca3300_probe(struct spi_device *spi)
 		return -ENOMEM;
 
 	sca_data = iio_priv(indio_dev);
+
+	ret = iio_read_mount_matrix(&spi->dev, &sca_data->orientation);
+	if (ret)
+		return ret;
+
 	mutex_init(&sca_data->lock);
 	sca_data->spi = spi;
 

-- 
2.53.0


