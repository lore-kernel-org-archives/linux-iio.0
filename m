Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851445;
	b=ykM/fA2ldR2u8fAjki5wavarAaJQ2wAcqdN6zWzfmYxDzp5HpHjOL98gqXAEy8tNHuWZ
	 /l/uHW/m1njxlGGp3mN134FoStDdFxev1FPAe4GQizDEN7zReXZNPp1xGTR52UdaE0q94
	 NsvlW45VagE/oAanPRM/bEAs0ry5m27cGrmkoaUod8T+faIV1N/YXAVI6C8YWPP/ErQ/s
	 sqJO93i4e80AHgY8C24KHkXggIH6W9ULB7xJ9rH5+4YhSWImUGA9QdQ9ElpXDjZ3iWzEJ
	 yeTf1CoLyi6AqQY/84t5+GeDIntCaTGen2tqzeOXb1g7+Hoz6d5Sb418uOTGYQ0mGoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Ir4uUPSfYNsWiTui/2czRGA9++LI/DUMDGib6/Hvjno=;
	b=fBOhEpqGGEpezDXU/Nvajmm++zghBWbvbTaax+hK8DVGI1nDKu5/AA0wWQ7X6UgLUuSq
	 OQK/Sg7KaitBhIdyt82LLkI/bmeXyr81o0QYBcUzqVPlbaytinBF9bY8FWt4aRuPe9PmF
	 h1BuNtyM59OkmiMEUOv+IsNRYaePCJlj09gT20ow15DryS5wnL8e9WZcwGnz+2HA9/Pv+
	 VwDVa6Zpgq/jJl3AR5cFMmdzugdElwSc0JUHTEvESfwvO1RJqK89exHAEEipp0raOxKNs
	 ydLGDINgM4Pzfmd6nxqldVq2SV73MJMPiR0suZ5FTSezl67KbFU9cLwNfDXdIyfsKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mtnHj1pB;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A686B606A31A
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 21:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A686B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mtnHj1pB
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c180e6d00so851937eaf.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 13:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796851443; x=1797456243; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ir4uUPSfYNsWiTui/2czRGA9++LI/DUMDGib6/Hvjno=;
        b=mtnHj1pB8z7sBZJXgZ2FGwR4Lsegbdf4e0wCh+wiJ6vLwPJ+Apz/yUIzTXio16V74R
         T68LwDwiLRQtPlks18K+aubF0svttw6F8yjNPAP1W8hVu6xlUpCKeolgE830BHsWZlIW
         afvzWg0pENQ1pkzXL28CRnXA85iIanRMNUGAqINIeqS6ZyOTmY81fxrNemjdXQ9yWiTf
         rDMVn2ODuShBv1Js4hHH9IRvJtw11sOt99RFD7WuyRs9jqvh2o6Cnr1PEubm3Zl4js2H
         /w4Grf3dgf383mQam63Rk+O+OUGeva7ZdcBA9eYVUx0HVTkUfOrgaMz+P7DLs1iNqFoN
         yChw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851443; x=1797456243;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ir4uUPSfYNsWiTui/2czRGA9++LI/DUMDGib6/Hvjno=;
        b=R6XC5dbXAEvZWeQWuidUGlLWAy8nWHq7vKB1n4kKeLAzqjGzuo7AzPSmQgsQ4jxnr4
         f8pKz8571R5yjX1VaSaI64fI3Be6pvZnYK2whc7shSQHg9djYlv1OYn8NDjL9UW0brHG
         UA1V2kzulq6zZ1idrwTFpkyoMoIvWULYG/6yyI/5Lr12cCSVTr8TNQ6QOha7IXx+mI/G
         3anRdTZHsibSAAWsVmOuyguHZm7EWT99geyLdqGaqmgWu3TWk1ygBw8OQu2r5MuASPp3
         LTb2LiZ2qyZz3H/n+sHqnR4f+iQCIfwYYehj6C0OpBVfky2CPRYLzT1TSk7xt60WJx3B
         lwZw==
X-Gm-Message-State: APuU4Z/0R400k4bpVUKdJM+Bb/gwQ7R+43OEbgPdOw+xqXf3lBZ8mwJY
	qNDotdlRkH2MN2/utnY2vlJ3NSe7WXmEKFnYfkAX1YkgMZUmFWVf9Hkvz0fE/OMxhZU=
X-Gm-Gg: AZFdTZdMaR1O79+pUP0cQI4MxhiKqBmOArQXQdcPDLIqNJTvIGVK2OMVX/wxxkpYqAs
	Z2dkqnC2FcDViK4hh77HhOt1We4VhAY6dVesLyAocQAAKIpl8D6ou/s8RqQhtnSSnZQ5gUgXR+v
	S8JP82zTT21hGQDE19NOH0oA9e83i0gioQprUstDn/ZmQvthcLJ8rKyNBQHIM//vHgk3Gnw9CZ3
	UZJw2+voG8BPeKYcOY7r03yqNlSp2QT1KCOzc4wMxLtED7zeqxJAgGZIoyu/h+1l+LZr0e7SSCF
	jBe72qeBXagT8yAP96vPZwUN0KUu0M6DT6BUhLUcC5raeeQIrAmdZA79JRgucSItR6Prn2JM8+r
	+5OoPtAuAxh3/6qZFeJ6S1sZ3hoYMJzgYBmEfJstEOLx4KhF/A4FIQ/Hh1OSYg8oUzq2yRQGnQU
	dG9uc0/bsMnAe7rTuZ9xWn8IRVkxE11axgJeSSlTi+cuVFBWOY0nPwLBwzegZ6uP6K1pnA3z6ry
	9U2Q82ULxc5AUCT1QGKP9koq/ZRmd+YTXZg4zXkPEMeT8glid7hDjpq+T9szIHc3DFSwokkrrFg
	m2d07j6lRvEe69j5Vbb7sDjuZhc4WVA=
X-Received: by 2002:a05:6820:810a:b0:71a:fa32:62b4 with SMTP id 006d021491bc7-71c29c645d9mr3136927eaf.90.1796851443524;
        Wed, 09 Dec 2026 13:24:03 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:da8:53d:8309:1726])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm3203167a34.3.2026.12.09.13.24.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:24:02 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Wed, 09 Dec 2026 15:23:55 -0600
Subject: [PATCH] iio: adc: ti-ads1018: use sampling_frequency for direct
 reads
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
Message-Id: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQ6CMAyA4VchPdtkXRTBVzEeKnRQowPWaUwI7
 +7U43f5/xVMkorBqVohyUtNp1hAuwq6keMgqH0xeOdr8q7FrMi9kaMGTeNwF7Rxymj8mDEkWbB
 lagLvj4eaA5TMnCTo+7c4X/625/UmXf52Yds+2pSLOoQAAAA=
X-Change-ID: 20261209-ti-ads1018-single-shot-samp-freq-9a18fa4756af
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3991; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=+IHUdW59F22gKjGlEcRQ8lpKA+RjbGVK3AIrCdYvnOw=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGcbtCmHRDMl+nVTgCgsX4oVbnz47w2e6VPuap
 y5gh9d5Z2OJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxnG7QAKCRDCzCAB/wGP
 wBh5B/wJSc6CHdjoB8Pk8uoBrYXrJ3fUzvQ76ImhaUsl3gqocg5xU9REoZIbEq6wwrPz3YjEA8n
 nbqVZsZTjmbqEfy+XOmAyEQyzAXFRtsPCc6jF+yAg3aBgzSILxNUQQVOlKHwBXF8KExCXVhPuXU
 bFeDg9hBeI3z6mRCFzK6mZF148X5FTQ7TD1rXQ4fKe/yjYegInUvHQAbI9yS19Uow3JxBxFfITJ
 bfIqHyW5PhqAaRj9eQywcYTRup0LrCdic0VXcWGWcQPEOsz2YhWsmUx6nOxEmszrm+xhIEE9PAL
 X9ZJGB+F6RjrXF48X0IEZb3SnuskbLizZHhVAJttYTq7iaWW
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Use the data rate of the channel for single-shot conversions.

Previously, direct reads of in_*_raw always converted at the fastest data
rate of the chip and ignored the per-channel sampling_frequency attribute,
which only took effect for buffered reads.

On these delta-sigma ADCs the data rate sets how much the modulator output
is averaged, so ignoring it makes direct reads noisier than requested. On
an ADS1118 using the +/-0.256 V range with both inputs tied to GND and
sampling_frequency at the default 128 SPS, direct reads had 24.0 uVrms of
noise. With this change, they have 3.9 uVrms, the same as a buffered
capture at 128 SPS.

The conversion delay was the delay of the first SPI transfer, in
microseconds. At 8 and 16 SPS the delay is 142858 and 71429 us, which
does not fit in the u16 value field of struct spi_delay and would wrap to
a much shorter delay. This could be made to work by chaining several
delays, but that would make the code more complex. Instead, split the
operation into a config write and a data read with fsleep() in between.

On ADS1118, direct reads at the default 128 SPS now take about 9 ms
instead of about 1.3 ms. Setting sampling_frequency to the maximum
restores the old speed.

Fixes: bf0bba486b5b ("iio: adc: Add ti-ads1018 driver")
Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index 8f2d03eee77b6..be99565a82847 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -8,6 +8,7 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
+#include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
@@ -247,24 +248,9 @@ static int ads1018_spi_read_exclusive(struct ads1018 *ads1018, __be16 *cnv,
 static int ads1018_single_shot(struct ads1018 *ads1018,
 			       struct iio_chan_spec const *chan, u16 *cnv)
 {
-	u8 max_drate_mode = ads1018->chip_info->num_data_rate_mode_to_hz - 1;
-	u32 drate = ads1018->chip_info->data_rate_mode_to_hz[max_drate_mode];
+	u8 drate_mode = ads1018->chan_data[chan->scan_index].data_rate_mode;
+	u32 drate = ads1018->chip_info->data_rate_mode_to_hz[drate_mode];
 	u8 pga_mode = ads1018->chan_data[chan->scan_index].pga_mode;
-	struct spi_transfer xfer[2] = {
-		{
-			.tx_buf = ads1018->tx_buf,
-			.len = sizeof(ads1018->tx_buf[0]),
-			.delay = {
-				.value = ads1018_calc_delay(drate),
-				.unit = SPI_DELAY_UNIT_USECS,
-			},
-			.cs_change = 1, /* 16-bit mode requires CS de-assert */
-		},
-		{
-			.rx_buf = ads1018->rx_buf,
-			.len = sizeof(ads1018->rx_buf[0]),
-		},
-	};
 	u16 cfg;
 	int ret;
 
@@ -272,13 +258,21 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 	cfg |= FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
-	cfg |= FIELD_PREP(ADS1018_CFG_DRATE_MASK, max_drate_mode);
+	cfg |= FIELD_PREP(ADS1018_CFG_DRATE_MASK, drate_mode);
 
 	if (chan->type == IIO_TEMP)
 		cfg |= ADS1018_CFG_TS_MODE_EN;
 
 	ads1018->tx_buf[0] = cpu_to_be16(cfg);
-	ret = spi_sync_transfer(ads1018->spi, xfer, ARRAY_SIZE(xfer));
+	ret = spi_write(ads1018->spi, ads1018->tx_buf,
+			sizeof(ads1018->tx_buf[0]));
+	if (ret)
+		return ret;
+
+	fsleep(ads1018_calc_delay(drate));
+
+	ret = spi_read(ads1018->spi, ads1018->rx_buf,
+		       sizeof(ads1018->rx_buf[0]));
 	if (ret)
 		return ret;
 

---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261209-ti-ads1018-single-shot-samp-freq-9a18fa4756af

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

