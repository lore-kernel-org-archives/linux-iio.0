Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382850;
	b=vaVGfUf9ZhFnYSAMvJ3gxwYxzm9xVY4DhoOoJ+W8GEVo9XYzHD4A6Mejp+NIzcTyWLSv
	 NhpPSL+Q3tSCrjIzf7TGUWOe2n2rRdv6Rjul5eb9EWOixZscUOwJFwOij1rJ8Vc+ocdde
	 kuCRx/t5JHd932+TeSo2MOTjJ+liY29JFuKYTwEduntWg9xSfQsdwyw0qjYMWEGoDF+AV
	 OHa0InKm4hpnHB1VdIu5LitBXUvJXAnOlRuj8k5upVCp1zNXzyTGVO6HTaZGBnQDu8o2w
	 VjPci0rndlgm0IgH7l3G4jgdN+qy/Xr2L7aoVXOINR31lrqeQv5Ch7TNjnV7IvKkPdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HpYRimtTEbratAI52uxWkMs3dvzTHfAWdlJ8vKcPknA=;
	b=cxGOhqJny6VCnxJoLnemKSq2ylBr3ymUNTbAhjhlBUkEGWiYj/+bUPkCpefsaxWcA+AU
	 VJe88tFb64DKOery75Ud5r0613sQBIEIU+6bnecUaNTF6f0r+EWFoypOlF7PuWIsdqgzQ
	 7unVenCKgpFG+rZYwWexdD3M6BF1GX2wZG90i0Dq5gpGJ3pxQNrdsdeW13nt+uoJ961jw
	 LU/bOqFBKX5ugUBkxdSlhJd6I0aUgQZe2gPlIqzgOyXP2OMs5raNwoG9W7yACNqSr9gQw
	 9fhY6WqHGUntKFqQcopg8pksUgyivsxeIuey1GZRTPFVPw9zwcb4rbCjs28Tqg3VMGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ub1G6ijY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DF6606A339
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ub1G6ijY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382850;
	b=Emoh/LDroY06Vpwfgw3W9oejbQIswf4vZRxEFFU/qd1kzi3C/p602DqyKfO0yngxdYIp
	 RlCoiS6cAK+zrl51s7y8251AmOS9LMOalQZ9fdRzh4J7iP8fDwX0yZDfw4zqvBMpBpukq
	 NLzkdAGtVFKDrZShpHZqydAqsZWRyj6MuKrksp9b9gRGRnUyzCHYb8BMp0czQM/bdYLNJ
	 Vcg16M4IjdeuCC3XawP/lwOjqCIDppx9AbrEd1DRavKRYiMb2GMMJKs3wP6wnF4AaY/cp
	 g3CPV25WPlk8TR9ssrDWoHRvUNTBUB38kESbkevNROlx8by/12rdSeedXiddRsBJFxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HpYRimtTEbratAI52uxWkMs3dvzTHfAWdlJ8vKcPknA=;
	b=HNZjBELm1OjR/ntslMCdgMe7ktvZiuj0BtbK5ZmfCFd0XDcDRbbzepR5qowpR0MbTH6Q
	 V8AnIIl+jUKpDKmCpShNjsMA3EzdkVFKg7RdINdd00JgNBzzT+1sChfaA1VtTMfbHEBu1
	 C0LVQ0TiL6miDI6HpaZyVoQ27MTOCgAv8YcoYdSPA7Q82acTieNaeLquMlFyctpyHzC2i
	 NFf1AyVeSE6PvNgNPK+GBWcxPzgfJzpWXUG0LWefsU4YYZ0n0glqtuKSyxLde3C9sjMm5
	 b+1xX3PQJBdmyc8W7gV/Yk1Vk5qhA0z8u/Vkj3IgIJb162syLvkQtMKov2e9sVB6aJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D463E1F00939;
	Fri,  4 Dec 2026 11:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382850;
	bh=HpYRimtTEbratAI52uxWkMs3dvzTHfAWdlJ8vKcPknA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ub1G6ijY+IjutZG1/DTWnnXiiiAY5uueZWK/bUpRSD8x4g2adTiI2rDUFllihMN1e
	 sGZI4tUxqudKW4hv58UgdI8RAuxi9ZBTQCgQROxu2Ma93fqpTYhO4EEfo4K4+acdaY
	 W7jMj0Gcwh75uO2V/F0TBVZqCHKkdXgH+h4QLyH9IkB4tQIaYbfW+Zia7vRaF3CZNd
	 PVappcA1Dw2fKBZFwFypZMjTZl7WD1FmRyM4cenbj05RMSJww9eClLpzFx99cEDTZO
	 r1zwg/ddMozGTX/0tEkjzKD3O+trFpKh9vqWP48S5yEOB37ESMFS8vCcnEldniEJ51
	 6eLP41c94dgIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C38E4DA6B;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:58 +0800
Subject: [PATCH v3 07/18] iio: accel: bma220_core: support mount matrix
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
Message-Id: <20261204-work-v3-7-c7b74b9bc63f@hexin.host>
References: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
In-Reply-To: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2457;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=wXD+lqAiXP0uQOnmMAR8pw27jGmFLzzV8eJnHDFV4cQ=;
 b=5nNqMgvc+9cLRjD9zNWedn2OgBWOxpxI2tiJQhrSLwkVS/cVg6K0xn07zUlF2XsKkTSO1bHjy
 qnj743eMQDUAZZTH8HdqrM/W5wtsL9xk6WRYwAOLa1SVOTfiLn92CTJ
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
 drivers/iio/accel/bma220_core.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index b83abfdd84..150d8db2c4 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -94,8 +94,18 @@
 #define BMA220_COF_64Hz				0x4
 #define BMA220_COF_32Hz				0x5
 
+static const struct iio_mount_matrix *
+bma220_core_get_mount_matrix(const struct iio_dev *indio_dev,
+			     const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info bma220_core_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, bma220_core_get_mount_matrix),
+	{ }
+};
+
 #define BMA220_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = bma220_core_ext_info,				\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -130,6 +140,7 @@ struct bma220_data {
 	u8 lpf_3dB_freq_idx;
 	u8 range_idx;
 	struct iio_trigger *trig;
+	struct iio_mount_matrix orientation;
 	struct {
 		s8 chans[3];
 		/* Ensure timestamp is naturally aligned. */
@@ -137,6 +148,15 @@ struct bma220_data {
 	} scan __aligned(IIO_DMA_MINALIGN);
 };
 
+static const struct iio_mount_matrix *
+bma220_core_get_mount_matrix(const struct iio_dev *indio_dev,
+			     const struct iio_chan_spec *chan)
+{
+	struct bma220_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
 static const struct iio_chan_spec bma220_channels[] = {
 	BMA220_ACCEL_CHANNEL(0, BMA220_REG_ACCEL_X, X),
 	BMA220_ACCEL_CHANNEL(1, BMA220_REG_ACCEL_Y, Y),
@@ -508,6 +528,13 @@ int bma220_common_probe(struct device *dev, struct regmap *regmap, int irq)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->regmap = regmap;
 
 	ret = bma220_init(dev, data);

-- 
2.53.0


