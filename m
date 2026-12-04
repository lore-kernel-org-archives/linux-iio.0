Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382842;
	b=v6Y/cPISVlMgxPVNNh8x/zIm+HBHI/fT4nxAjimpkWT0GPAv4EehkAtiPTpvLqE3VUJp
	 efs9fiL8zRENyUH7+CDzgawVbu6tp2+uNVrfs0kJL/H7kO72GHxG3rpEH/a6yPpQQfrCa
	 MM0DQ2ahDPVipxI0tgK3Cepa2/kBUDe2ESx4/XstF/rjjv9Wt0dYs4SEwKvVSBpIvcKIk
	 X+bXKBc3/ynjySKse7gOz7X/9mxNj6bg9jYP96xMe2HAR7GIwAnYsd7d7W63PpNeG0K1D
	 gzuQflxvxur63GFyzmFXCyjCalbtQHoHGsFyyNzdvwazRrOggkxQZF7hf90C1qUvpBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lb3hdTH0Y1+wOP25IiRmmHaCc7mYziCgVJjJdQyNWw8=;
	b=anQu+OvldkxZ5MAK0x/U1IqySDsstLhSKTYnCgfnqDK8mqO4ZgjmjpAtZ5oCeXM4ym81
	 vFYfXDoYGx/F+C5EmXG1AssqBeEX8hHtR8NcZCxw21M+KSrxWgty8RsoEz1wTID6Tj5L1
	 KXrYKEfO4mdYTpKsmtM5/icAhUVGJi9epqRMGziLoWQ2HdYcCoMm5lbC614y6IlVmIbCl
	 hAg/wwPuAIHHRvfO01vHa67Eo+gZHOMFOLudEUaOnTaTLDo5moS1xFIPtVpQg9z6epgBG
	 ayvjvJtpN2eGRlZOSrKpYhhAGS3F0JlVUbZ3ZUSf/DE5aRubiItgnTKCxNu9tydOZdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meniLNJu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D5B606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meniLNJu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382841;
	b=FjfdQmsKomQ4t6pfAqpqbpvO3FXN97aQVB184DpmqpeM6yPv+PAj3Vuc194eKkFRdgQz
	 P0jmTnHoqK/fOHd3AMMUMpBxGraSlY8CkeEFYz40yQgxhslDGIlSfPzF71I+ppidqwQa6
	 jZW7KyknX2MG4K+QUdCitOm+HsPmY3FcGVoG9TRvuSiTUw7bOoZ2pLO9Ev7E7na0rbgUM
	 +t46uWy1E7CmnCdzVc2IKv9FOBIqKy1l3dPVFEQjOeP/w8DZRf6ZPqDZaTlOAevSOAPCZ
	 N1x5H+b1Fisa+4hzuh0Yji4Wt3MyzKftEKzWPQrO9EwlTNO2Z3yr+KIK+D30TJOcgeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lb3hdTH0Y1+wOP25IiRmmHaCc7mYziCgVJjJdQyNWw8=;
	b=jSDAfccnTsJDJmbpebTvP1FrxPA3g/RshsabMaFVoIgnctYLEhW2QPbe1pCZ2eNKVXWk
	 4+4ZyBXK/i8UFn8HzM/CPXZ8CsUPAh3Qu2LfM6WMbb4SwlQpUI+8UR/I7ufFRbOFPpW5O
	 nN3law8o5WM3ZNUfoXjZMvosRdHgptWSKrA4E3v0Qf9L+Tu5guK5GjQLjK79ONUPxhEKR
	 gGrau0jhdBrf5Ma87quhRGIbdzCk5tatuP/zRZEQeVzqLOSpE5QvZowrlw5cTCMA96IyU
	 8/48IJS1JlPLeuNAquQ+o6OY89wDIrn8uczfL1POQN+BoSNvAoOxcLRHhmsbW27My5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C82D1F00936;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382841;
	bh=lb3hdTH0Y1+wOP25IiRmmHaCc7mYziCgVJjJdQyNWw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=meniLNJuD5TJI145DgRMoogs85arbRMqXSx2uEHgqY6WiWszGF152J7AlZuzub7vv
	 BwhS/qkbX/AywjLqisfT61KLAuIgpQyqxaEo6xI6KZ5vzS3AR8YCzHt3P8rVDKmpgk
	 114A+L27SKekHbgoLKpN0yaIgzu1Qwrplt49SdmAV8TU84v+24gL4N4BKarVI1gCZb
	 i6rDWevXTU7kebwgtNrxQyPAg82Wj88h7l0Np9OkMWxRH1hYhZQO9+LcnpyT1WIo6d
	 qW7icYgC40MkdSeALiAlZ5wYG8ofJNglQGuybpFyrqERJt85COXG0uMKeelcJg7RSa
	 o0bfcDdGxHzKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B12D44DA5F;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:55 +0800
Subject: [PATCH v3 04/18] iio: accel: adxl367: support mount matrix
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
Message-Id: <20261204-work-v3-4-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2051;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=sIss6Vj3EPnUoUP6vK48YyNlZvMvARhHaEDJBtbssNU=;
 b=2IWn6q0y68IhzBYso9GTEsR9W97+uWk4B0nCteCkZlOWjPLrx0W92htzPWr1nMh+BC03LbC0Q
 3rxmPHdkCErAxwG//kt49XiRtAk0L5ceIdeJCBcwvNemCjtDieEdjaV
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
 drivers/iio/accel/adxl367.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/adxl367.c b/drivers/iio/accel/adxl367.c
index 026db73057..1f11f09a44 100644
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
@@ -1477,6 +1493,13 @@ int adxl367_probe(struct device *dev, const struct adxl367_ops *ops,
 		return -ENOMEM;
 
 	st = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &st->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &st->orientation);
+		if (ret)
+			return ret;
+	}
+
 	st->dev = dev;
 	st->regmap = regmap;
 	st->context = context;

-- 
2.53.0


