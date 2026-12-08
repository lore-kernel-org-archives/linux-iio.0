Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796731531;
	b=JcRCmP4KX1atG6YWHCV3OP6QKMsLMH0QwDHnSeyua4ZFipH6PcFpRrJ00RQl0sALWfQo
	 4qXYO185afmF9ydMT9Fw8ScgAaM193lVhyZcGWHIzkoHfWuktMaGGAi1OJGUYJs3S1SVR
	 qSTndtGqRQLGYIM3bq41qNZvejV/ip6/4nqV0zhL9xFFNteEiBjy2+qco/HnhxBYZnq8I
	 WIvAZUKgr7AzeDOvTzJT6T3TXlgfG7z8yH3IWiurtDhMwgvgv1vEfdeuvcZkPtv9HpHXK
	 LqY22KGswgm5wZQJDJ0nDOwBwu1B0zxENq4MN2CSJ/CQ2EefEIHxG5guQrnkYaYsltQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKBgj/Kdjdxx/pZDU0axxLb1MqPU/slqQUCIVEFWrKk=;
	b=sFsWmUjP8f4uSe3KIsRXOQyMdIu97hrqxVtOsN0BxbMBpysdF8ZTlnolCBzeYfdM0GJR
	 pbhYKdDHsXUET5/Doj5xSb4XGhVxNaDCRAktmH8gMCiwWyhO0SAiTvONYo9ELIPcG7nhB
	 J+AUYPLvoC68rayMk66yCnDBB5GvSyzJljYMLcXX6kjLetqzj01BXgPN/RKWcnnDrM+X6
	 QZ7wUVHtiEmZbYM9PWTEHdiT3ECNGG5diBKq0Kx/WX/WctQ0TScmwRHBxrZAITROc1m6i
	 aU/yGB7zYHmt7cwjBKBdTUfD65PlxCQBOSXMa+lN8mXYXK0duXYcsIWGubhXlaNS9PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1NoF2Qg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2130D606A32F
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 12:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1NoF2Qg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796731531;
	b=aYZ2d8OEYHP89hFqQ02d25JFD644a6MHiRB2o8BwJwBixeGOmzoHrm7ADoJ8rcyfvax/
	 wAHUvWb20AIsmWEZCMDj/pchg6fg4TdFYmFhWGP3M4XWWAowdX7+BLtDe5BlsKhCjvs51
	 /Lpl8wTRrlmnU56Jfc07MVvGoqmSv03i9qqLd9KrUQTYNN7o0QzpIALK7SvPsNmwpcYck
	 u7+aRCk7U95LvGdXa7L9FIajEBgUuBVYjYK70xo9j5D+9uj/N6l8EFzIMTxVCiPfYC3cu
	 SrldNbvfUxlSVS55Q/JhfWGxfJv3kUTb90Lqznd6jAmSc/rtgZWSosBkjNStCj0IGBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKBgj/Kdjdxx/pZDU0axxLb1MqPU/slqQUCIVEFWrKk=;
	b=JMwmoMZikwm6p8puA6nfZOB1LxzP318t+oxKOyyogpbwCKsbHi0b+lVVSKAhN6D7Ct4s
	 pJVb44qZJfu/fzie9iPxwFhAUzchK8HXtUcYWvHrr/b19qFyiFgE1Bc5a0ZcFWr1aqBam
	 km1cc6uwY1uTGjWUbnr+U3GPvGXUsqY2rgxrweLGlrFV/MjNw7N3M4XU/ORi+v2ZYXT+w
	 PD9pj/YGX3SZ0vTau4Jbc0m9tm0KA3U5+8l18/Z9PVpGCslJ6FrHzBQ1AJhxGwiD4bE4B
	 EdIpmW5mmXeyEj1daIja9pt4kWIqPPL7uQ5d8TDvalwtZHe5cvNFzh3xBRfZUMlD3jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D4541F00936;
	Tue,  8 Dec 2026 12:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731530;
	bh=IKBgj/Kdjdxx/pZDU0axxLb1MqPU/slqQUCIVEFWrKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E1NoF2QgiTf9dkQ4MN3pZNk0/ujToxgSbIXrLIC9E1frU+Wq+OSLqstOnNlhabOzO
	 n8hkjBbPzpMhrqT+FgWyMKIHC82CoIoQ/DgGOn1WwmVmzYUKv4Oo8i3kHd974r4Wmj
	 ZGYkT3QdFhEyzQrhm7U9qiUjrsoQak9KFlneTktyhy2Q6bkXhDF5z1gFydOnnjrD66
	 w6BCvtZa5daXCt0MwriNKMGxPjSz6YZDMZtqSGI8bbbosvsI/9xY/9dicgoa6LsdUf
	 HInJaUcSoyQi2EW6dGzRfmCxQ1jTwaa62thLt5RSLUPPaO8YWw4yqctsQF+Si0tC/J
	 KOOXlzAJpBk6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB89751313;
	Tue,  8 Dec 2026 12:05:28 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Tue, 08 Dec 2026 14:05:20 +0200
Subject: [PATCH v2 3/6] iio: imu: adis16475: Use a kfifo buffer for the
 devices with a FIFO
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
Message-Id: <20261208-adis-fifo-v2-3-7641a629553d@analog.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
In-Reply-To: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796731526; l=10201;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=bjO9e80+0/taxR3Ntc2lvtJa1tdICEJohguZExgRfjM=;
 b=+21BHzDd3aPjdEM7eh+e9vpCAUGWmER9Rjm7UQeO7yaFELGxqLNi+Yv2Z5Nfn/j6SIVld1Gdy
 xdzWIvYDdNCC09sxczMO/5YEfk66BOPK8bmXDGROZTR3Ms/dKxcYBQ0
X-Developer-Key: i=radu.sabau@analog.com; a=ed25519;
 pk=XOZSO/Ut8qfYw7khL8lUF65Pgl+VLihISyS+Iy9jY8c=
X-Endpoint-Received: by B4 Relay for radu.sabau@analog.com/20261001 with
 auth_id=1094
X-Original-From: Radu Sabau <radu.sabau@analog.com>
Reply-To: radu.sabau@analog.com
Content-Transfer-Encoding: 7bit

From: Radu Sabau <radu.sabau@analog.com>

The ADIS1657x variants read their FIFO from a trigger handler, which runs
from iio_trigger_poll() called in the FIFO interrupt thread, and the
capture depends on the selected trigger.

Switch them to devm_adis_setup_kfifo_buffer(): the FIFO interrupt thread
now reads the FIFO and pushes the samples to a kfifo buffer. The interrupt
is requested disabled and is enabled once the device FIFO is running, and
disabled before it is stopped, from the buffer setup functions. This
replaces the trigger's set_trigger_state(), which did the same through
adis_enable_irq(). The interrupt is still masked on the host, as these
devices cannot mask the watermark pin themselves (unmasked_drdy), and it
is a level interrupt so nothing is lost while it is masked.

trigger/current_trigger is user visible on these devices, so keep it: the
trigger is still registered, now by the driver and only for these variants
through the ADIS16475_HAS_LEGACY_TRIGGER flag, so a device added later does
not get it. The buffer does not use the trigger any more, so writing it has
no effect and a buffer can now also be enabled without selecting one.

Signed-off-by: Radu Sabau <radu.sabau@analog.com>
---
 drivers/iio/imu/adis16475.c | 97 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 73 insertions(+), 24 deletions(-)

diff --git a/drivers/iio/imu/adis16475.c b/drivers/iio/imu/adis16475.c
index 6922ffb48516..1a06e1d168e4 100644
--- a/drivers/iio/imu/adis16475.c
+++ b/drivers/iio/imu/adis16475.c
@@ -15,6 +15,7 @@
 #include <linux/iio/iio.h>
 #include <linux/iio/imu/adis.h>
 #include <linux/iio/sysfs.h>
+#include <linux/iio/trigger.h>
 #include <linux/iio/trigger_consumer.h>
 #include <linux/irq.h>
 #include <linux/lcm.h>
@@ -116,6 +117,7 @@ struct adis16475_chip_info {
 #define ADIS16475_HAS_BURST_DELTA_DATA	BIT(1)
 #define ADIS16475_HAS_TIMESTAMP32	BIT(2)
 #define ADIS16475_NEEDS_BURST_REQUEST	BIT(3)
+#define ADIS16475_HAS_LEGACY_TRIGGER	BIT(4)
 	const long flags;
 	u32 num_channels;
 	u32 gyro_max_val;
@@ -517,9 +519,26 @@ static int adis16475_buffer_postenable(struct iio_dev *indio_dev)
 {
 	struct adis16475 *st = iio_priv(indio_dev);
 	struct adis *adis = &st->adis;
+	int ret;
+
+	ret = adis_update_bits(adis, ADIS16475_REG_FIFO_CTRL,
+			       ADIS16575_FIFO_EN_MASK, (u16)ADIS16575_FIFO_EN(1));
+	if (ret)
+		return ret;
+
+	enable_irq(adis->spi->irq);
+
+	return 0;
+}
 
-	return adis_update_bits(adis, ADIS16475_REG_FIFO_CTRL,
-				ADIS16575_FIFO_EN_MASK, (u16)ADIS16575_FIFO_EN(1));
+static int adis16475_buffer_predisable(struct iio_dev *indio_dev)
+{
+	struct adis16475 *st = iio_priv(indio_dev);
+
+	/* Not under the adis lock: this waits for the IRQ thread, which takes it */
+	disable_irq(st->adis.spi->irq);
+
+	return 0;
 }
 
 static int adis16475_buffer_postdisable(struct iio_dev *indio_dev)
@@ -541,6 +560,7 @@ static int adis16475_buffer_postdisable(struct iio_dev *indio_dev)
 
 static const struct iio_buffer_setup_ops adis16475_buffer_ops = {
 	.postenable = adis16475_buffer_postenable,
+	.predisable = adis16475_buffer_predisable,
 	.postdisable = adis16475_buffer_postdisable,
 };
 
@@ -1336,7 +1356,8 @@ static const struct adis16475_chip_info adis16475_chip_info[] = {
 		.flags = ADIS16475_HAS_BURST32 |
 			 ADIS16475_HAS_BURST_DELTA_DATA |
 			 ADIS16475_NEEDS_BURST_REQUEST |
-			 ADIS16475_HAS_TIMESTAMP32,
+			 ADIS16475_HAS_TIMESTAMP32 |
+			 ADIS16475_HAS_LEGACY_TRIGGER,
 		.adis_data = ADIS16475_DATA(16575, &adis1657x_timeouts,
 					    ADIS16575_BURST32_DATA_TS32,
 					    ADIS16575_BURST_MAX_SPEED, true),
@@ -1359,7 +1380,8 @@ static const struct adis16475_chip_info adis16475_chip_info[] = {
 		.flags = ADIS16475_HAS_BURST32 |
 			 ADIS16475_HAS_BURST_DELTA_DATA |
 			 ADIS16475_NEEDS_BURST_REQUEST |
-			 ADIS16475_HAS_TIMESTAMP32,
+			 ADIS16475_HAS_TIMESTAMP32 |
+			 ADIS16475_HAS_LEGACY_TRIGGER,
 		.adis_data = ADIS16475_DATA(16575, &adis1657x_timeouts,
 					    ADIS16575_BURST32_DATA_TS32,
 					    ADIS16575_BURST_MAX_SPEED, true),
@@ -1382,7 +1404,8 @@ static const struct adis16475_chip_info adis16475_chip_info[] = {
 		.flags = ADIS16475_HAS_BURST32 |
 			 ADIS16475_HAS_BURST_DELTA_DATA |
 			 ADIS16475_NEEDS_BURST_REQUEST |
-			 ADIS16475_HAS_TIMESTAMP32,
+			 ADIS16475_HAS_TIMESTAMP32 |
+			 ADIS16475_HAS_LEGACY_TRIGGER,
 		.adis_data = ADIS16475_DATA(16576, &adis1657x_timeouts,
 					    ADIS16575_BURST32_DATA_TS32,
 					    ADIS16575_BURST_MAX_SPEED, true),
@@ -1405,7 +1428,8 @@ static const struct adis16475_chip_info adis16475_chip_info[] = {
 		.flags = ADIS16475_HAS_BURST32 |
 			 ADIS16475_HAS_BURST_DELTA_DATA |
 			 ADIS16475_NEEDS_BURST_REQUEST |
-			 ADIS16475_HAS_TIMESTAMP32,
+			 ADIS16475_HAS_TIMESTAMP32 |
+			 ADIS16475_HAS_LEGACY_TRIGGER,
 		.adis_data = ADIS16475_DATA(16576, &adis1657x_timeouts,
 					    ADIS16575_BURST32_DATA_TS32,
 					    ADIS16575_BURST_MAX_SPEED, true),
@@ -1428,7 +1452,8 @@ static const struct adis16475_chip_info adis16475_chip_info[] = {
 		.flags = ADIS16475_HAS_BURST32 |
 			 ADIS16475_HAS_BURST_DELTA_DATA |
 			 ADIS16475_NEEDS_BURST_REQUEST |
-			 ADIS16475_HAS_TIMESTAMP32,
+			 ADIS16475_HAS_TIMESTAMP32 |
+			 ADIS16475_HAS_LEGACY_TRIGGER,
 		.adis_data = ADIS16475_DATA(16577, &adis1657x_timeouts,
 					    ADIS16575_BURST32_DATA_TS32,
 					    ADIS16575_BURST_MAX_SPEED, true),
@@ -1451,7 +1476,8 @@ static const struct adis16475_chip_info adis16475_chip_info[] = {
 		.flags = ADIS16475_HAS_BURST32 |
 			 ADIS16475_HAS_BURST_DELTA_DATA |
 			 ADIS16475_NEEDS_BURST_REQUEST |
-			 ADIS16475_HAS_TIMESTAMP32,
+			 ADIS16475_HAS_TIMESTAMP32 |
+			 ADIS16475_HAS_LEGACY_TRIGGER,
 		.adis_data = ADIS16475_DATA(16577, &adis1657x_timeouts,
 					    ADIS16575_BURST32_DATA_TS32,
 					    ADIS16575_BURST_MAX_SPEED, true),
@@ -1708,7 +1734,7 @@ static int adis16575_custom_burst_read(struct iio_dev *indio_dev, u8 burst_req,
 }
 
 /*
- * This handler is meant to be used for devices which support burst readings
+ * This IRQ thread is meant to be used for devices which support burst readings
  * from FIFO (namely devices from adis1657x family).
  * In order to pop the FIFO the 0x68 0x00 FIFO pop burst request has to be sent.
  * If the previous device command was not a FIFO pop burst request, the FIFO pop
@@ -1721,12 +1747,12 @@ static int adis16575_custom_burst_read(struct iio_dev *indio_dev, u8 burst_req,
  * different from a 0x68 0x00 or a 0x00 0x00 burst request, the FIFO data popped
  * previously will be lost.
  */
-static irqreturn_t adis16475_trigger_handler_with_fifo(int irq, void *p)
+static irqreturn_t adis16475_fifo_irq_thread(int irq, void *p)
 {
-	struct iio_poll_func *pf = p;
-	struct iio_dev *indio_dev = pf->indio_dev;
+	struct iio_dev *indio_dev = p;
 	struct adis16475 *st = iio_priv(indio_dev);
 	struct adis *adis = &st->adis;
+	s64 timestamp = iio_get_time_ns(indio_dev);
 	int ret;
 	u16 fifo_cnt, i;
 
@@ -1736,10 +1762,7 @@ static irqreturn_t adis16475_trigger_handler_with_fifo(int irq, void *p)
 	if (ret)
 		goto unlock;
 
-	/*
-	 * If no sample is available, nothing can be read. This can happen if
-	 * a the used trigger has a higher frequency than the selected sample rate.
-	 */
+	/* If no sample is available, nothing can be read. */
 	if (!fifo_cnt)
 		goto unlock;
 
@@ -1748,18 +1771,18 @@ static irqreturn_t adis16475_trigger_handler_with_fifo(int irq, void *p)
 	 * next burst request.
 	 */
 	ret = adis16575_custom_burst_read(indio_dev, adis->data->burst_reg_cmd,
-					  pf->timestamp);
+					  timestamp);
 	if (ret)
 		goto unlock;
 
 	for (i = 0; i < fifo_cnt - 1; i++) {
-		ret = adis16475_push_single_sample(indio_dev, pf->timestamp);
+		ret = adis16475_push_single_sample(indio_dev, timestamp);
 		if (ret)
 			goto unlock;
 	}
 
 	/* FIFO read without popping */
-	ret = adis16575_custom_burst_read(indio_dev, 0, pf->timestamp);
+	ret = adis16575_custom_burst_read(indio_dev, 0, timestamp);
 
 unlock:
 	/*
@@ -1767,7 +1790,6 @@ static irqreturn_t adis16475_trigger_handler_with_fifo(int irq, void *p)
 	 * reading data from registers will impact the FIFO reading.
 	 */
 	adis16475_burst32_check(st);
-	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;
 }
@@ -1935,6 +1957,27 @@ static int adis16475_config_irq_pin(struct adis16475 *st)
 	return 0;
 }
 
+/*
+ * The devices which had a FIFO before they got a kfifo buffer registered a
+ * trigger, and trigger/current_trigger is user visible. Keep it for them. The
+ * trigger is never used to push samples, so writing it is accepted but has no
+ * effect. Devices added later do not get it.
+ */
+static int adis16475_register_legacy_trigger(struct adis16475 *st,
+					     struct iio_dev *indio_dev)
+{
+	struct device *dev = &st->adis.spi->dev;
+
+	st->adis.trig = devm_iio_trigger_alloc(dev, "%s-dev%d", indio_dev->name,
+					       iio_device_id(indio_dev));
+	if (!st->adis.trig)
+		return -ENOMEM;
+
+	indio_dev->modes |= INDIO_HARDWARE_TRIGGERED;
+
+	return devm_iio_trigger_register(dev, st->adis.trig);
+}
+
 static int adis16475_probe(struct spi_device *spi)
 {
 	struct iio_dev *indio_dev;
@@ -1978,13 +2021,19 @@ static int adis16475_probe(struct spi_device *spi)
 		return ret;
 
 	if (st->adis.data->has_fifo) {
-		ret = devm_adis_setup_buffer_and_trigger_with_attrs(&st->adis, indio_dev,
-								    adis16475_trigger_handler_with_fifo,
-								    &adis16475_buffer_ops,
-								    adis16475_fifo_attributes);
+		ret = devm_adis_setup_kfifo_buffer(&st->adis, indio_dev,
+						   adis16475_fifo_irq_thread,
+						   &adis16475_buffer_ops,
+						   adis16475_fifo_attributes);
 		if (ret)
 			return ret;
 
+		if (st->info->flags & ADIS16475_HAS_LEGACY_TRIGGER) {
+			ret = adis16475_register_legacy_trigger(st, indio_dev);
+			if (ret)
+				return ret;
+		}
+
 		/* Update overflow behavior to always overwrite the oldest sample. */
 		val = ADIS16575_OVERWRITE_OLDEST;
 		ret = adis_update_bits(&st->adis, ADIS16475_REG_FIFO_CTRL,

-- 
2.43.0


