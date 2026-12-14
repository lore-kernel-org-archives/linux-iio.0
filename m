Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268724;
	b=TlkUbnQxhTHIMdI4dxd9OA3EMO5ndGtdjH4cBYkbC8d/7P7XgVgG8Pp2y6QPjFXpG0pE
	 fxiJ6r217U1+XvSNaSCQKH+BeeQG+qY2j2K77jFjUXlJCLjuZJ6LxgFXCJcjhDpPxK8l2
	 0srEPPex2oYYqMLzuBI7dbYn/Jp69q2F5DCZvzaSqRJoQnxiWWv9wm+ULPtqRQBZ3ZF8m
	 NqfrH9u033/Wn3+u6D1RZ59K37qhMYRFIeTB2OSK+5aw/3dzpa7uQ/zo7mUGY47quig9j
	 IkFuXbRz0/yWeLHhlxBlpJfQg2+tq8BBN+KpZ5s7KrncIpHPfCAd35G8TmviK5qnfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=IqqAepxaEhe2iuy2gkJF3ZkLGz2SZ6875TMG3P+Eks0=;
	b=yx78UH3CJUOlV4BHm9SVEJ4Wa23ey322Azsaj88FBDLW5GyBjt4Eel9539f0SDAXX7eo
	 RX3VAMFI8G5ljvy5wRUvAJ9HVEvKGL7iohhCVth4kKSmq5PXtrO9BnkGSdYQ60R5YYkCt
	 SP5O8voNJXHEZHqqwhi+oAJq4ItZ0SpupkJbmBw5W6CWDtq0gNiRMIHnsDU/tU+RV62o+
	 KUqVDqFwPIijl/04WW46m4C88HNjnegqJr/vQKsPAM/7C1WdNSpBH6/ri/lbnEaqZN1GH
	 EUxjHWE6wc1GA9ds0BA4BPS9YaAScwTjaSBD2LtAyDqVp4XmPWFHen0Ytb9zPUjCH+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BLyelBaC;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82402606A329
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 17:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82402606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BLyelBaC
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86288992de5so185249a34.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 09:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797268723; x=1797873523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqqAepxaEhe2iuy2gkJF3ZkLGz2SZ6875TMG3P+Eks0=;
        b=BLyelBaCMGUO5C+bA1kuDNlWg41DWmVjCM0Yqvq/eu4Fa7fgcLFsx1xvRVxx3PUnLd
         FcCaSiYW9EFbk7nzt62ncF3/onnRX91lN0Z3o2Ka0v1ObcfbtkRe3Qs+JMLd9G1V79DL
         4W5E+eqp6XZDGY9Yjtj3Az1CDKFvSRCh5id46NwwWgg/ZI87U9eegHgMSRKdW3FQtlfZ
         a279rNWuxjm0SnOifj8PNsKpFrzJzX1jgVAzDR4oKzZKi8sN49AuMob2BPgt5nqxC908
         En8IS8H6OksV6Waf7cfTrh0BNZ29Lhl3/eEMCAetXrTt5KMK5HWHZzxEdQx9obyLbL6l
         p8gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268723; x=1797873523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqqAepxaEhe2iuy2gkJF3ZkLGz2SZ6875TMG3P+Eks0=;
        b=wLuzIQSkGZjZIR9mGcgIgMlMJkWCvsKdWIIgg/UZJNHa9UQWXVyKnmSCaD2UmSxR/l
         Yza61+IAW75duJHDfYLYxOVlOka+JaUd8NJJUYBSr9LXYaKm737ukBkQ1wSfqj20WsiA
         5Pn8zUiBzCkCKG/fZ38CN2AcA4eVKTIURTZApV+RB6WKgbr0ZA98nV6xO+Jnn/VRJud3
         UAD1Oe/nVpvGgMmVZTVtEah4uVAekYGpQUwXBjfwWIow9SaQcyrFAMTLnbbUYKa/e/md
         r6SVT9jUTlV9PX9lFe4brQAFAVYSf2qP2csufCjPzdhK1PsFip2MFr+m89xfHhN35eKL
         XSHw==
X-Gm-Message-State: APuU4Z/hMOenp5p5Mp7KIyp5u+SMjqFYJ+mBitRC8EOL6JiswmXLcQ0L
	EOQ5kWOdvgH5R59lFpLryW4RhLOK2i7c2eJtEQfvbkXAK/c3EAGMYqoh7mD5R4O/4AY=
X-Gm-Gg: AZFdTZcSNc5zHl0GC0wm4aDtjIBDaNufpt8C4pBweH6GFAfpB6j3j3zlsQluf6fQ0zn
	iKfm2etDEF1GLrHQDjkjcMcXdO3pL6GsbFgH4/mQRHZvn+GuigD6V+CwYHCvDogrjZUaGv/shAV
	jP0BqlTD9ep+JxhcZ2fx0U+E49UVLZeOX8sQvhmhohaYkofMm/wnbnwvFTA6sU6USXjJS7Zd8O2
	bdX+wCwLAuLYhLh6GJ7HkL5NfU5k/fmr4vBj5Ngc0/RSlauGlByInKOtdrmco/4PF+5eV4bD+La
	bXV+plXi4I5XQYrsj3tytxjbc6QXSr6KWVdxrUKZ3VwT1bEb6JoW2bokVSjorKR0biexdLZKSNn
	c3SVvPdJr8Y3PeuepELM0oQGm+jhennwwelgT6tJhwzsig5qLOaNDysu3hFkRhYGuau2hGUHvyj
	89UOmN90Z5Kb3CDjLzZJXRg7B4c3ikHRwzzlJCA9JhDPEMbOEa49uxTCDGVhdhX8KYUGvbCogyV
	0pxIsflfgEOBGH4q87AleVmbGo2jJKqh80hdpnH4LkrR9T2GV7qB7kq4GR5m4D6MiVk2AL1nbjD
	VS34v3a1+QFQ+gdpwF/52R9sdKy1YYBmi0BgnX/ThorOXKr7Mk+FZm0=
X-Received: by 2002:a05:6830:3102:b0:864:4cf7:f4f2 with SMTP id 46e09a7af769-864ae803387mr432064a34.25.1797268723368;
        Mon, 14 Dec 2026 09:18:43 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67b79sm6348642a34.17.2026.12.14.09.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:42 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Mon, 14 Dec 2026 11:18:17 -0600
Subject: [PATCH v2 1/2] iio: adc: ti-ads1018: add a lock for chan_data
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
Message-Id: <20261214-ti-ads1018-attrs-while-buffering-v2-1-6be7052d51d9@baylibre.com>
References: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
In-Reply-To: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3981; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=VpY3Bbmm2ZXvTlG0pimAOth7XOmI91rKM7fVz/xrj6w=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrICTnysdNZYA4Oa/+RMYEQNFzd5UWRwoYY+41d
 0k8nl3kvuKJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayAk5wAKCRDCzCAB/wGP
 wLeQB/0Wpi+dOUYfCT6R7TRELNFUnComa5uBY+nAa8VwiU+7kbMTeJt1ySy1dO2zsxEg0im+V+9
 1kNSqZcNaoNC3IueG8Nhw6l4fXBzn1ZiAphx7GUYLd7vnfJLEwOhhAqBRe2+NwicnVrj9zkzmaJ
 ilKdsDgkAa7P2u8olmsEFRMxfElwYFXI7w04CIXXKMxS0JDywrA8qjuZ1mm1e7GKA04x7w2qYlO
 OR5J2YVjqG7h7wojjrnm+T6xV1F50JqBWRjWkTnoVofMq6XZT3VwyRkMm7Heox7RqvBaTxp+x6c
 KRciMu3beLX/Fu63imvonLt51X90i38QOthlrYEk3rlFgTFe
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Add a mutex to protect chan_data instead of relying on the lock taken
by iio_device_claim_direct().

This is in preparation for reading scale and sampling_frequency without
claiming direct mode.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index 8f2d03eee77b6..9b6ece25270bd 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -13,6 +13,7 @@
 #include <linux/interrupt.h>
 #include <linux/math.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/spi/spi.h>
 #include <linux/types.h>
 #include <linux/units.h>
@@ -89,6 +90,8 @@ struct ads1018 {
 	struct gpio_desc *drdy_gpiod;
 	int drdy_irq;
 
+	/* Protects chan_data */
+	struct mutex lock;
 	struct ads1018_chan_data chan_data[ADS1018_CHANNELS_MAX];
 	const struct ads1018_chip_info *chip_info;
 
@@ -249,7 +252,6 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 {
 	u8 max_drate_mode = ads1018->chip_info->num_data_rate_mode_to_hz - 1;
 	u32 drate = ads1018->chip_info->data_rate_mode_to_hz[max_drate_mode];
-	u8 pga_mode = ads1018->chan_data[chan->scan_index].pga_mode;
 	struct spi_transfer xfer[2] = {
 		{
 			.tx_buf = ads1018->tx_buf,
@@ -265,9 +267,14 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 			.len = sizeof(ads1018->rx_buf[0]),
 		},
 	};
+	u8 pga_mode;
 	u16 cfg;
 	int ret;
 
+	mutex_lock(&ads1018->lock);
+	pga_mode = ads1018->chan_data[chan->scan_index].pga_mode;
+	mutex_unlock(&ads1018->lock);
+
 	cfg = ADS1018_CFG_VALID | ADS1018_CFG_OS_TRIG;
 	cfg |= FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
@@ -313,7 +320,9 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SCALE:
 		switch (chan->type) {
 		case IIO_VOLTAGE:
+			mutex_lock(&ads1018->lock);
 			pga_mode = ads1018->chan_data[addr].pga_mode;
+			mutex_unlock(&ads1018->lock);
 			*val = chip_info->pga_mode_to_gain[pga_mode][0];
 			*val2 = chip_info->pga_mode_to_gain[pga_mode][1];
 			return IIO_VAL_INT_PLUS_NANO;
@@ -328,7 +337,9 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
 		}
 
 	case IIO_CHAN_INFO_SAMP_FREQ:
+		mutex_lock(&ads1018->lock);
 		drate_mode = ads1018->chan_data[addr].data_rate_mode;
+		mutex_unlock(&ads1018->lock);
 		*val = chip_info->data_rate_mode_to_hz[drate_mode];
 		return IIO_VAL_INT;
 
@@ -394,7 +405,9 @@ ads1018_write_raw_direct_mode(struct iio_dev *indio_dev,
 		if (i == ADS1018_NUM_PGA_MODES)
 			return -EINVAL;
 
+		mutex_lock(&ads1018->lock);
 		ads1018->chan_data[chan->scan_index].pga_mode = i;
+		mutex_unlock(&ads1018->lock);
 		return 0;
 
 	case IIO_CHAN_INFO_SAMP_FREQ:
@@ -405,7 +418,9 @@ ads1018_write_raw_direct_mode(struct iio_dev *indio_dev,
 		if (i == info->num_data_rate_mode_to_hz)
 			return -EINVAL;
 
+		mutex_lock(&ads1018->lock);
 		ads1018->chan_data[chan->scan_index].data_rate_mode = i;
+		mutex_unlock(&ads1018->lock);
 		return 0;
 
 	default:
@@ -491,8 +506,10 @@ static int ads1018_buffer_preenable(struct iio_dev *indio_dev)
 
 	addr = find_first_bit(indio_dev->active_scan_mask,
 			      iio_get_masklength(indio_dev));
+	mutex_lock(&ads1018->lock);
 	pga = ads1018->chan_data[addr].pga_mode;
 	drate = ads1018->chan_data[addr].data_rate_mode;
+	mutex_unlock(&ads1018->lock);
 
 	cfg = ADS1018_CFG_VALID;
 	cfg |= FIELD_PREP(ADS1018_CFG_MUX_MASK, addr);
@@ -642,6 +659,10 @@ static int ads1018_spi_probe(struct spi_device *spi)
 	ads1018->spi = spi;
 	ads1018->chip_info = info;
 
+	ret = devm_mutex_init(dev, &ads1018->lock);
+	if (ret)
+		return ret;
+
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->name = info->name;
 	indio_dev->info = &ads1018_iio_info;

-- 
2.53.0

