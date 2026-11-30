Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020209;
	b=qefDBEccvPBTOkE4Mv0RrPaqIM/iiW7t8X0r4wNpWffwtlm5VhatHP0g35mJpRZNwVjk
	 RjwllYF5P2u5/5PNq3rDWPJmNVxdK3VzgY/JxhcsLgM43ZgDkBm9OR9X5Vq2j/ysTm0hr
	 2LnJnwd7jPJGU9HC0AqWijPRzHYZ1DqUO9Px4U5zBjkUvuwNezYfBwpdNMWLLQlAOrg6z
	 TMrZA8Q5j3RjFJa1E1mMOMmvZGjQ0stiZA1AHmahNrYA+dRaI8ee4FF5okarh3k4BBRYR
	 BmDZTtTycFPxzmqRKewyn9GqJNKu4E3q8RM5kGSqC8UlfzgyTpr1hh1EWQ5JbmvQmqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020209;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EJUA+4DN2YyYmP9apYiXWyMBUu9jJtNPibfJbSUfZPo=;
	b=X9gNMAORRSWVm/hsTHysYhPQ2PW3pV8+eEG8gEDJSgZMWzQSC0xKDbtMxu8dEaVbai7V
	 qTFZ/Fclomrj4+L8fX5XrHqD3GPPfGHAOW6IgtqsvUCmyIyTcY+F3owXKGWVINTFnkmkv
	 MytkNQdcFKmzIPsEsjypl5K2q/Kxct3R4B9iVM7rAfO8GBGFYCyVglXHTZa95m+6pcOCM
	 zgBbRopQLKSLh0jhecmY1U4jCWcrMaGcDf4Tp1GSwcE91htFaRE8WIa4GZgsQn/wXeVht
	 U3parmlG14WtIa97U+0gnube/+lT4Wsb19/g5+zRSlSTMq0099qSPsvWPB8mdrWyqXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWhzSI3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881B2606A32E
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWhzSI3k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020209;
	b=F6X5UECPvtGstERFabEonGWsEjtBfqG11yUnIjJwXHraCduWVq0F4RTauaEyBiGXKF2f
	 JQJqznJXsmCm1PuHzp87VYHCy2uyhKADBE2nthw/788fEYvnWN8kqpqNE71AxjfTG9cZS
	 t6J3+6pXYKePZ8vxXUc5DNjKbYSB5ICuBbM1FrU4ZjgygHStdOF+UWgl4TXcI1jqVWRAU
	 pctSMmwhBsUmBDSVQT7cHGppnKnCTB6KA9ZeI0FTi83jySwq0lyQpiSuKtYnGIh1IfnV/
	 eg8SPIcIjs7R6m2XpwMVzeCeWWBcNP6+bhdyrZ6XCkABUWgeRDrHN4Hl5BG9uIk1emQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020209;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EJUA+4DN2YyYmP9apYiXWyMBUu9jJtNPibfJbSUfZPo=;
	b=zPi+VgJ6sFG6cAhu9a8mTfJbEDhauVTAHr8zq/jHzyKhMoK6dDcIffu9PKBnfH4sO66S
	 xd/LGmW786hQ/zZb0dJSNG7MVbndEdYlR1beacjfh3fW47W9HyBRucw5dMCvVkbQLM3z9
	 iXtp/+Y3AUn8iEEFJQCmopVfWm+rSLtR/pHt05WSebUwwKhdpldJnP/Eq77brJw9cpLIi
	 S3KcJOV8jWj4HXld6jGzoPdJOrLfv0+xc3Fn7R2/cLKM+oRLL/5L2yGtwoKWP5y6XhBsy
	 2ghuIzqyBXtiBt2LyuTnwr3hNDxFCPnYXBPnjlSZOBcrBZilJ5mbybRMRqwyhv1g1+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE4D11F000C1;
	Mon, 30 Nov 2026 06:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020209;
	bh=EJUA+4DN2YyYmP9apYiXWyMBUu9jJtNPibfJbSUfZPo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jWhzSI3kbb3NNVVo1uwI4pFCvhj9FtkFdHgJtBAGdGHGNRGbVm4dJYuiKXW1P/lg6
	 44mJVH/FLKpYUzgh9Vf6pJoxKw5OT3i9vtgo67pC5h68nkjC1lOLgk1Gw4E6WB3wkp
	 mIo2vneiU/P8m5Ytvhw2nUo9LQOx0kjccuDx6VQfhgsphySHPaDhXmz3+KHC583cB/
	 eQnzMBWHb8nUR+659Zd59uRxHCYViRPd47Znnl+RvKBtlzNs52tabA9RuqWHwrM85R
	 iXedmtDCzrtRB5Aq8qvOkzkIb7N357JcOd8XRmmx+XM/7BLL37POFIYYQcp5XP+PHl
	 6+tZkHfN3Kh/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 370FF4E6F6;
	Mon, 30 Nov 2026 06:29:55 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:32 +0800
Subject: [PATCH v2 03/18] iio: accel: adxl355_core: support mount matrix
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
Message-Id: <20261130-work-v2-3-9eccecc71702@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=2007;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=8TaDVBfbNRSE/rKMN1tFiJicac5kHWB86Vxvp4Jrd/U=;
 b=X9/VjkRiIJI/9TlC6wPY5FZ4H7O0xbPRhGOpnZzdmxTtOW/JlUO3tDmnri/RxRdVG/lr9sIud
 GDIdjmObJlrBVA9aIhpsaM0p5xUIz4fAMNHZTnAlDjZHsRe5GxjjEFr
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
 drivers/iio/accel/adxl355_core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/iio/accel/adxl355_core.c b/drivers/iio/accel/adxl355_core.c
index 080c9f6f9a..1e66238222 100644
--- a/drivers/iio/accel/adxl355_core.c
+++ b/drivers/iio/accel/adxl355_core.c
@@ -228,6 +228,7 @@ struct adxl355_data {
 	int calibbias[3];
 	int adxl355_hpf_3db_table[7][2];
 	struct iio_trigger *dready_trig;
+	struct iio_mount_matrix orientation;
 	union {
 		u8 transf_buf[3];
 		struct {
@@ -707,8 +708,23 @@ static irqreturn_t adxl355_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
+static const struct iio_mount_matrix *
+adxl355_core_get_mount_matrix(const struct iio_dev *indio_dev,
+			      const struct iio_chan_spec *chan)
+{
+	struct adxl355_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info adxl355_core_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, adxl355_core_get_mount_matrix),
+	{ }
+};
+
 #define ADXL355_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = adxl355_core_ext_info,				\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -792,6 +808,11 @@ int adxl355_core_probe(struct device *dev, struct regmap *regmap,
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	ret = iio_read_mount_matrix(dev, &data->orientation);
+	if (ret)
+		return ret;
+
 	data->regmap = regmap;
 	data->dev = dev;
 	data->op_mode = ADXL355_STANDBY;

-- 
2.53.0


