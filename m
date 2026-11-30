Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997649;
	b=o1zuIVw5nh+tkQHI8FuEpT09bbwXFcQ/X9PBqZHmb7VnWc++cizrPpnjr20YrYcwBGmI
	 Q5hJu/cyilSTmQCUHky2PkiuaC5ib5RAis1zsMJHaVF3KsgSS4BQGhF6DovhTp1EIIGHv
	 EYbm69nqVLFqGR9/Qz1+KC+eqOnm8gcv9DvsoA/PpphA5Hv+Fyq3V0UVuJ8fr0nGLISEy
	 MYqx0ycozvn5SSVKmqbq8E0G7/xfNB6+DuUCa85tPrCXrcU5bDZFGvWvwT0cRWCKAVbQz
	 f9exQhKUBsgNB7YBB3ZRA480FoLTDdSFJaKK7HKtXte7uruOZPSRz7t1/24IVmpOmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997649;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OtXuGaqDcTSGN/YE7JRqUuPtUOD+5mV+hpYeq8ZOIKs=;
	b=lLxmy4HAAiUL4S5zT75NXrpQCrmBocqJga6GDORBgliioweEU9d8gBw/2zancjSZpx1H
	 WmrYe/DI5XV63GDrUBRfyzWXmkSX09riCYPVh8oe89v1HyFhUV+Vwh1CWHDe8R9M2fe4O
	 60Vp+LwCTuMTlLsg0o3SUnefKeGr9457rS88fBKwvKitN/H77D9cOh72LlMFS5OwdF057
	 m2DxFfcOCffBwgCJ6yv+lTO9+nVlotyHoGdkY/j1bJredX1z+LxN+ad86OZxoKtNFBWRd
	 inMSWm36+qQ49nqkjaEXcedTkl++j2eAcf1SHagamyQRWnpTHw5IaEUJ0lOweZBKXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jwrv//ZD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F6D606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwrv//ZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3081F00924;
	Mon, 30 Nov 2026 00:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997648;
	bh=OtXuGaqDcTSGN/YE7JRqUuPtUOD+5mV+hpYeq8ZOIKs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jwrv//ZDt0pZC/b/YB5BhD0U4Cmzo4/886JTsvw26D8bEOyGm4uMNmy1+xyHq/S+7
	 kluNgP8MEcC35+tgyr6dFTVctWhZoapB8qWkRYsECnx6195vtc8qXfXNmX1G1HNvPy
	 BFNqnjMSmMuQAESNQDM6F29fy+9Zqfve2ng8rD27w5xt+8cX/pr2WSnL4ouP5qlLMy
	 m4waiIxM++lmZOGO9nIajg1yrxUxGTEaQodSPYb6HOrZMmuhPDhNi4vI2eqMxo1aSn
	 aIi6MU16LxW2T20tyzggb6c5RhtCKCJVlOF8iPdOFxraWb8w9zoWGPYfKto02Hw8SZ
	 K+p/3iemCUPcA==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:36 +0000
Subject: [PATCH 11/15] iio: adc: ad_sigma_delta: drop
 ad_sd_validate_trigger()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-messing-immutable3323-v1-11-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6813;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=mBZftqTPX7kqe/JFwmw3IzrShUHoSHBWK+cGn2KP6R8=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wQtC7ks7xB2JDQYX0mpho/wcHwp+kyeKEH
 fnRyHg+sbCJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiNmwD/4qY3vVBbkC3RA3QSNsYhWMBq0IRv6PGCm8kFnMgUvlw+E
 B9SxdrNNR/UeGfU2gxq+/H8rlmX6ssZgJSqigxNiHIDJ11WbmpeGtLojOwgQMDbyVomL1y8/TCd
 y6uCNSicVJsb3JxqMGEZ8C4C4ijmfpIlmT5rAyslq4IEaM/KW2KY+B81O5gf0HqH8BSfpEYZMon
 8DgOZZaWQQctHSCzCj0bJFXASj3NYfmKcVcAdwKAkxAyg6AtnzFBZxoNH8RyU9vlm1xIl9Wm+yX
 ZEiHHY+3bhfllAHDxj1Laby0Eta+8TcB0ECj+6k22LyMvdH84PU5cJ2ZI5NjZbWNPWW18Qn8WS3
 GIe1jNibppUB/SrzS9XgCcbzFW0BGXpph4RtVr4Z2hWR0UvzWBd8mvfbI8O8Zkn8/SdzCh/1k5U
 1JtdocVXk61SIcJpRW6AfSLCTrXEWEAzNQllYL2IlUeoAYTDqbd+samH8jBflYLpbxtNLeiKshI
 kyaAiTcyp1GkU/Enr5OgQz68gU6gRVoWu8+89YKGqo3LFeFCn5KF3z9sKiX8HxeZ/9U5CacC3Kr
 G7lC7Afk519VfcE2+ULp727uyK+g+GzUIG4jpWN4TG0yfzV6rJJq2HlQ56lOmSu0ZwcHJdhJDBi
 6p2rNKQU21zTG3hCeeB8OnoStCtJ0PC7PaUAL8Q==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The default trigger set up by devm_ad_sd_setup_buffer_and_trigger() is
now immutable, so the IIO core rejects any attempt to change it before
validate_trigger() would be called. Drop the callback from all users and
remove it from the library.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/adc/ad7124.c               |  1 -
 drivers/iio/adc/ad7173.c               |  1 -
 drivers/iio/adc/ad7191.c               |  1 -
 drivers/iio/adc/ad7192.c               |  3 ---
 drivers/iio/adc/ad7791.c               |  2 --
 drivers/iio/adc/ad7793.c               |  2 --
 drivers/iio/adc/ad_sigma_delta.c       | 19 -------------------
 drivers/iio/adc/max11205.c             |  1 -
 include/linux/iio/adc/ad_sigma_delta.h |  2 --
 9 files changed, 32 deletions(-)

diff --git a/drivers/iio/adc/ad7124.c b/drivers/iio/adc/ad7124.c
index c2c1662bd10d..e0b6e79d9927 100644
--- a/drivers/iio/adc/ad7124.c
+++ b/drivers/iio/adc/ad7124.c
@@ -936,7 +936,6 @@ static const struct iio_info ad7124_info = {
 	.read_raw = ad7124_read_raw,
 	.write_raw = ad7124_write_raw,
 	.debugfs_reg_access = &ad7124_reg_access,
-	.validate_trigger = ad_sd_validate_trigger,
 	.update_scan_mode = ad7124_update_scan_mode,
 };
 
diff --git a/drivers/iio/adc/ad7173.c b/drivers/iio/adc/ad7173.c
index ece526def7a3..3051446e9f5d 100644
--- a/drivers/iio/adc/ad7173.c
+++ b/drivers/iio/adc/ad7173.c
@@ -1541,7 +1541,6 @@ static const struct iio_info ad7173_info = {
 	.read_raw = &ad7173_read_raw,
 	.write_raw = &ad7173_write_raw,
 	.debugfs_reg_access = &ad7173_debug_reg_access,
-	.validate_trigger = ad_sd_validate_trigger,
 	.update_scan_mode = ad7173_update_scan_mode,
 	.write_event_config = ad7173_write_event_config,
 	.read_event_config = ad7173_read_event_config,
diff --git a/drivers/iio/adc/ad7191.c b/drivers/iio/adc/ad7191.c
index 071d26191b3c..31234e0b7189 100644
--- a/drivers/iio/adc/ad7191.c
+++ b/drivers/iio/adc/ad7191.c
@@ -426,7 +426,6 @@ static const struct iio_info ad7191_info = {
 	.write_raw = ad7191_write_raw,
 	.write_raw_get_fmt = ad7191_write_raw_get_fmt,
 	.read_avail = ad7191_read_avail,
-	.validate_trigger = ad_sd_validate_trigger,
 };
 
 static const struct iio_chan_spec ad7191_channels[] = {
diff --git a/drivers/iio/adc/ad7192.c b/drivers/iio/adc/ad7192.c
index 5aa540c10b5f..aaa2653d7746 100644
--- a/drivers/iio/adc/ad7192.c
+++ b/drivers/iio/adc/ad7192.c
@@ -1111,7 +1111,6 @@ static const struct iio_info ad7192_info = {
 	.write_raw_get_fmt = ad7192_write_raw_get_fmt,
 	.read_avail = ad7192_read_avail,
 	.attrs = &ad7192_attribute_group,
-	.validate_trigger = ad_sd_validate_trigger,
 	.update_scan_mode = ad7192_update_scan_mode,
 };
 
@@ -1120,7 +1119,6 @@ static const struct iio_info ad7194_info = {
 	.write_raw = ad7192_write_raw,
 	.write_raw_get_fmt = ad7192_write_raw_get_fmt,
 	.read_avail = ad7192_read_avail,
-	.validate_trigger = ad_sd_validate_trigger,
 };
 
 static const struct iio_info ad7195_info = {
@@ -1129,7 +1127,6 @@ static const struct iio_info ad7195_info = {
 	.write_raw_get_fmt = ad7192_write_raw_get_fmt,
 	.read_avail = ad7192_read_avail,
 	.attrs = &ad7195_attribute_group,
-	.validate_trigger = ad_sd_validate_trigger,
 	.update_scan_mode = ad7192_update_scan_mode,
 };
 
diff --git a/drivers/iio/adc/ad7791.c b/drivers/iio/adc/ad7791.c
index 10aa40ca35e7..b9a9da5e2e86 100644
--- a/drivers/iio/adc/ad7791.c
+++ b/drivers/iio/adc/ad7791.c
@@ -367,13 +367,11 @@ static const struct iio_info ad7791_info = {
 	.read_raw = &ad7791_read_raw,
 	.write_raw = &ad7791_write_raw,
 	.attrs = &ad7791_attribute_group,
-	.validate_trigger = ad_sd_validate_trigger,
 };
 
 static const struct iio_info ad7791_no_filter_info = {
 	.read_raw = &ad7791_read_raw,
 	.write_raw = &ad7791_write_raw,
-	.validate_trigger = ad_sd_validate_trigger,
 };
 
 static int ad7791_setup(struct ad7791_state *st,
diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 937c8b09ad45..d2d6620dd909 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -543,7 +543,6 @@ static const struct iio_info ad7793_info = {
 	.write_raw_get_fmt = &ad7793_write_raw_get_fmt,
 	.read_avail = ad7793_read_avail,
 	.attrs = &ad7793_attribute_group,
-	.validate_trigger = ad_sd_validate_trigger,
 };
 
 static const struct iio_info ad7797_info = {
@@ -551,7 +550,6 @@ static const struct iio_info ad7797_info = {
 	.write_raw = &ad7793_write_raw,
 	.write_raw_get_fmt = &ad7793_write_raw_get_fmt,
 	.attrs = &ad7797_attribute_group,
-	.validate_trigger = ad_sd_validate_trigger,
 };
 
 #define __AD7793_CHANNEL(_si, _channel1, _channel2, _address, _bits, \
diff --git a/drivers/iio/adc/ad_sigma_delta.c b/drivers/iio/adc/ad_sigma_delta.c
index 6a5af8ffa281..4b0de90b3170 100644
--- a/drivers/iio/adc/ad_sigma_delta.c
+++ b/drivers/iio/adc/ad_sigma_delta.c
@@ -728,25 +728,6 @@ static irqreturn_t ad_sd_data_rdy_trig_poll(int irq, void *private)
 	return IRQ_NONE;
 }
 
-/**
- * ad_sd_validate_trigger() - validate_trigger callback for ad_sigma_delta devices
- * @indio_dev: The IIO device
- * @trig: The new trigger
- *
- * Returns: 0 if the 'trig' matches the trigger registered by the ad_sigma_delta
- * device, -EINVAL otherwise.
- */
-int ad_sd_validate_trigger(struct iio_dev *indio_dev, struct iio_trigger *trig)
-{
-	struct ad_sigma_delta *sigma_delta = iio_device_get_drvdata(indio_dev);
-
-	if (sigma_delta->trig != trig)
-		return -EINVAL;
-
-	return 0;
-}
-EXPORT_SYMBOL_NS_GPL(ad_sd_validate_trigger, "IIO_AD_SIGMA_DELTA");
-
 static int devm_ad_sd_probe_trigger(struct device *dev, struct iio_dev *indio_dev)
 {
 	struct ad_sigma_delta *sigma_delta = iio_device_get_drvdata(indio_dev);
diff --git a/drivers/iio/adc/max11205.c b/drivers/iio/adc/max11205.c
index e46e90400bdc..7accce27a62a 100644
--- a/drivers/iio/adc/max11205.c
+++ b/drivers/iio/adc/max11205.c
@@ -67,7 +67,6 @@ static int max11205_read_raw(struct iio_dev *indio_dev,
 
 static const struct iio_info max11205_iio_info = {
 	.read_raw = max11205_read_raw,
-	.validate_trigger = ad_sd_validate_trigger,
 };
 
 static const struct iio_chan_spec max11205_channels[] = {
diff --git a/include/linux/iio/adc/ad_sigma_delta.h b/include/linux/iio/adc/ad_sigma_delta.h
index 6e70a412e218..282e7b32c11e 100644
--- a/include/linux/iio/adc/ad_sigma_delta.h
+++ b/include/linux/iio/adc/ad_sigma_delta.h
@@ -213,6 +213,4 @@ int ad_sd_init(struct ad_sigma_delta *sigma_delta, struct iio_dev *indio_dev,
 
 int devm_ad_sd_setup_buffer_and_trigger(struct device *dev, struct iio_dev *indio_dev);
 
-int ad_sd_validate_trigger(struct iio_dev *indio_dev, struct iio_trigger *trig);
-
 #endif

-- 
2.56.1

