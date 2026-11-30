Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020209;
	b=LjykSRyQ3Uy8cuF9fHarTXImroSwGydkycIUIjs9M9OQLnSpFwnVz/1wbbf1YlIdUiYB
	 1OlEVgORorECh9j8/qyC545HCEvvqi0hZ1+9elZ7qBDICenFrMcME2KZDPvwNg3XzgnRy
	 KF0XXA5QJXpcMp8dFSE3N0365EPHrBvPAIUfe8u88usWm/Rz8rxGrKsvazJR1mJawQ3BD
	 EwM4BgVPixb092iIs3RmIWELu+wxFemApVuwZstWhaj0DIkPa5nr4i9gLYaPNDwKdgIYt
	 Q70ykD+DX3yAqlsUKxMtjBV87NOwz8HmW7fwHMwmzkcXjMKh/i6AkS8bB7PHwYSlnVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020209;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZD3XhfGxo/PILHg8q/0FRQ2T4er66g3+w7wpo9MUJQg=;
	b=KuAY6WXHzbepUVCqN8cRsEDjP/U+2gq0YpgEDr/Pc4ObcKX9ezoZf4gmNGsrsNud5iOo
	 GyQFQfuJPQtC4NeWIl9Wxtcr/a1nYrXBahG1vxaAm7gnb49V4Pr38ZTrWiVB9wLsIdNVc
	 hOgdwMRklOsPE9o+0kY2nyshw/UCidP4zx2u4lcHjJq2uxjRj3YknPOtQdx7j4TuAuCaU
	 r0vd69HOAuTJrN1HBZ2DOcJZOLwHtqi9LDgTX0nkuT+w2UwP5l098NpDg/wjNHZEy/TpP
	 fSj8KkyuS/R0Eudk94nSgc9Wp9Wg1k0eQIfa0f4uDh7OYW+6LbtkyT+MmKo5pX/oLAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCqilg3r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DCB606A331
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCqilg3r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020208;
	b=gVOxA4bD8pOtuw1/9kdNv57hTX4fxGQ/ZtMH7ofqxF+dqWpNxKn/Nrfkug47iK3TXe/B
	 NCnfofIweGw2y08plinkVlWQJo2oxVOhLZM7l28OobdOAFhseuOUyxNrERG26fUlDjUAJ
	 7EGlvCB4O5LbtDrQJEpJtE6Jxfnk+dslT7NXi1uwY7n6zkdpq3+uGXGRXJIjg+JOXJ6gn
	 Qi8NOYDX7XMKegaih8mVM7minUydedOdmyVRcMAzoLR5ptkOV5ocvF08BTFdY0DAaTmbN
	 lOtV9VxJbycwnN5JAMRJ4VX3HZgPMAKCsH0kX7abaEdL0lJZukmRr1FwKa+2izfMx8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020208;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZD3XhfGxo/PILHg8q/0FRQ2T4er66g3+w7wpo9MUJQg=;
	b=WtP4oiXKKV7S6FhZC1TmjTCfFv8tI5psTQvrVm1RaoAxfVfZKamjMDPDsX5pWlVvCV8h
	 MlRLMJidQQU22WBHYOJnquTkKmJBMDKLBM1YOOKvrBAUhUSvhPqO9YmIXGS0peXUtmAUq
	 6y74Jc3SxPaWIQbJykXJVgtJHl43nbNHg0k1/UhccKPAvhgS6bT5MrRT2Ea47ccGgoqjZ
	 owr8MySxL4jZXBJ1mufexhFktKjM6KQFVLV1sbG/6yLhz57ewHX7F9S44ucGLDwDGdYZa
	 RlGt950Wnic57TFWlb7keIuXQfrmCON/FMxbB79fEW6BofohIKrbtsejhScul+H2/jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D3E4D1F0089F;
	Mon, 30 Nov 2026 06:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020208;
	bh=ZD3XhfGxo/PILHg8q/0FRQ2T4er66g3+w7wpo9MUJQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PCqilg3r9m7W8EKiqCe2YxUZAwSKl7Is6zN/h1Uvk2ibZlsmdTvsP5U04X1WBMqvb
	 Lx5JyXOCaAQrbhelauHHxiS1iFK1Cyx/ivtubNxkDTvHJ9jGItlgjA5ZpJx2hrFW2o
	 c8zCtDfIyizOVJYbqUQ6syite1KR1B6P0FClsVzmgOKS/6rk7vpihbzFBbg0Tn1ieO
	 STqD8bsqT2MXVQv0Ugmek5a53ccNsMazrV3Ob8igEN82+7+lXTbAv1SS/OcuTO6L8U
	 JCA86ClApmpt+SWROojDYepxjjP0IndEGVGrTn0QubOC6YF3iTvdmvJ5uH9AfNWE3b
	 OQntqFjkXw2mg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CEF84E6FA;
	Mon, 30 Nov 2026 06:29:55 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:33 +0800
Subject: [PATCH v2 04/18] iio: accel: adxl367: support mount matrix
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
Message-Id: <20261130-work-v2-4-9eccecc71702@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=1972;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=CgLC/SP5MMnNlmaYqKrJnqM8bsNSmK1N+Ve+0TE+Y4s=;
 b=KF6vcfONMJfxWl8ygN5HJ88vXxvYeGXjbWB7a9EUpMgrHaVT1kPXfJhkwSI0RGZsy60E5zEfb
 MzLBQTYoaA2BX3rsSEwt2JwIdIhhZzrXuE9ubWXWuhyRMk7rbwf4/X0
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
 drivers/iio/accel/adxl367.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/iio/accel/adxl367.c b/drivers/iio/accel/adxl367.c
index 026db73057..9a0eda5b01 100644
--- a/drivers/iio/accel/adxl367.c
+++ b/drivers/iio/accel/adxl367.c
@@ -180,6 +180,7 @@ struct adxl367_state {
 	unsigned int	fifo_set_size;
 	unsigned int	fifo_watermark;
 
+	struct iio_mount_matrix orientation;
 	__be16		fifo_buf[ADXL367_FIFO_SIZE] __aligned(IIO_DMA_MINALIGN);
 	__be16		sample_buf;
 	u8		act_threshold_buf[2];
@@ -1336,8 +1337,23 @@ static const struct iio_event_spec adxl367_events[] = {
 	},
 };
 
+static const struct iio_mount_matrix *
+adxl367_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct adxl367_state *st = iio_priv(indio_dev);
+
+	return &st->orientation;
+}
+
+static const struct iio_chan_spec_ext_info adxl367_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, adxl367_get_mount_matrix),
+	{ }
+};
+
 #define ADXL367_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = adxl367_ext_info,					\
 	.address = (reg),						\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -1477,6 +1493,11 @@ int adxl367_probe(struct device *dev, const struct adxl367_ops *ops,
 		return -ENOMEM;
 
 	st = iio_priv(indio_dev);
+
+	ret = iio_read_mount_matrix(dev, &st->orientation);
+	if (ret)
+		return ret;
+
 	st->dev = dev;
 	st->regmap = regmap;
 	st->context = context;

-- 
2.53.0


