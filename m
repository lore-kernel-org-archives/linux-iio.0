Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422901;
	b=X0f4tUXtGizxv7G3nNiFlkTlMa7/S79WqtW3Cdbp3QZ7pi29Y8tk4uJHWhgzeYk10FVe
	 yAaO/4cIhtvj2hdujvzRYLj+Cv6Jo8zyP3BDIKkm9c5UTv1RLwnCBvRQYD9ZKTV1Dv+t3
	 AYYL+lyHEnXFa5kOGNfxFPd9wLtVqkmEa1q6KzPG+weoPNLZIf/4DzDdEKWAb2xORtKy6
	 z6PfEejllXsVROSAwQoDIWuhKlutytC4uq299zyRCbkdkKo/WH3KrVKC4ZL4YJc1I5tdA
	 vHlRK0RH2HJFDJxtNeRJ/ve3wOMUNlyw10aFl6020Sy1Z78Z1MuiFEICWjV0+/Iq43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422901;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=1BYufvAVoT8cahkcDHpXV83DD4YZyKG/4cf3Nx9n7Gk=;
	b=Q538BjlhRR7SUjLSBP+J1fVdO+aRkS4W/i6sHthJvIJXp7yCgDvUAsBzm3HC/Q8Lg8Bz
	 OdIJeOtjrKpSQdMSzzcqjXjqlnDiEM0TVQCuoKs++CgqYbSzYd/uUV1YjAgL9LXo0gW92
	 zCXJcz+GtVRuItAiNRjGrJkygPIGmpB3Gq2lqSdANfmUzjX9qTCWXLrCgFEnXTWMGdzc6
	 X0TJEvQnQ46VNJcGpk4epK5zwAUueFPHbz+4g+pMZ/SKSQQvx3pAzj3P6hDmRFMyWOs8o
	 9J6lxBzZiQ97lfxv1311N251Mcmf3oDlFF4YGRZEbkWJM/l8b+MhuTszMDBNtYhPFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=HnahzbI0;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E563B606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 12:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E563B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=HnahzbI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797422901; x=1828958901;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dnRXAdTR+RlpQyXKR7uc8BvgL0W0fEej+Sd2hxAmBc0=;
  b=HnahzbI0sEukzE9p/ZoQcX24WDhFqShMakZ4AK1jZTjcgE9cawU73TRw
   iF4fVq/dDmLiiH0AXGZ1xXA+XJFt7jKNBEZb4qa1CEbdWzsS1DDnw06MR
   OM0ZGBEefjJd6AB0wT76Hco0BaYB8OS0CEKPMmRp2CrZSWHtqPG33yEDz
   oGD3dYzQiiA2mYhzIefxXpAY++tUDCmvdy1jRpzwObQSb2leqiy3KHyY6
   tl6x9TzBlRuyA/tl+GZUUIBzxz/VGS2j0GScxJHmwULpJZewMiQQNGVyh
   rSsH6axm4s21wetvpoO1Q7qBP0BliEg1UjInlitIH7qwoa7t3MbQg8H8C
   w==;
X-CSE-ConnectionGUID: cZ4PLRasT1mmLAkQ0P4VfA==
X-CSE-MsgGUID: +Bp8s7FoSkKVbzEr4jk39g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="68194905"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:08:20 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 05:08:19 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 05:08:16 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Varshini Rajendran <varshini.rajendran@microchip.com>, Eugen Hristev
	<ehristev@kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 1/2] iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported devices
Date: Wed, 16 Dec 2026 17:38:05 +0530
Message-ID: <20261216120806.1636329-2-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
References: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain

The SAMA7G5 and SAMA7D65 ADCs have no resistive touchscreen interface
(no TSMR, XPOSR, YPOSR or PRESSR registers), so their platform data
leaves touch_chan_x/y/p at 0. Probe still sets those indices in
touch_st.channels_bitmask, which puts bit 0 there, and the driver then
treats buffered capture of channel 0 as touchscreen use:

- channel 0 alone: at91_adc_current_chan_is_touch() returns true, the
  buffer takes the touchscreen path and at91_adc_configure_touch() writes
  the touchscreen settings to layout->TSMR, which is not defined for these
  SoCs and so is offset 0x00, the control register CR. No data is
  delivered.
- channel 0 with any other channel: at91_adc_update_scan_mode() rejects
  the mix of "touch" and regular channels with -EINVAL.

The same happens whenever the lower max_index + 1 bits of the scan mask
are empty, e.g. for the temperature channel (scan index 31) with the
timestamp.

Add a touch_supported flag, set it for SAMA5D2, and disable for
unsupported devices - SAMA7G5 and SAMA7D65.

Fixes: 840bf6cb983f ("iio: adc: at91-sama5d2_adc: add support for sama7g5 device")
Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
---
 drivers/iio/adc/at91-sama5d2_adc.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
index 78081cbfde5e..c4a99e008479 100644
--- a/drivers/iio/adc/at91-sama5d2_adc.c
+++ b/drivers/iio/adc/at91-sama5d2_adc.c
@@ -453,6 +453,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
  * @touch_chan_x:	index of the touchscreen X channel
  * @touch_chan_y:	index of the touchscreen Y channel
  * @touch_chan_p:	index of the touchscreen P channel
+ * @touch_supported:	the ADC has a resistive touchscreen interface
  * @max_channels:	number of total channels
  * @max_index:		highest channel index (highest index may be higher
  *			than the total channel number)
@@ -471,6 +472,7 @@ struct at91_adc_platform {
 	unsigned int				touch_chan_x;
 	unsigned int				touch_chan_y;
 	unsigned int				touch_chan_p;
+	bool					touch_supported;
 	unsigned int				max_channels;
 	unsigned int				max_index;
 	unsigned int				hw_trig_cnt;
@@ -711,6 +713,7 @@ static const struct at91_adc_platform sama5d2_platform = {
 	.touch_chan_y = AT91_SAMA5D2_TOUCH_Y_CHAN_IDX,
 #define AT91_SAMA5D2_TOUCH_P_CHAN_IDX	(AT91_SAMA5D2_TOUCH_Y_CHAN_IDX + 1)
 	.touch_chan_p = AT91_SAMA5D2_TOUCH_P_CHAN_IDX,
+	.touch_supported = true,
 #define AT91_SAMA5D2_MAX_CHAN_IDX	AT91_SAMA5D2_TOUCH_P_CHAN_IDX
 	.max_channels = ARRAY_SIZE(at91_sama5d2_adc_channels),
 	.max_index = AT91_SAMA5D2_MAX_CHAN_IDX,
@@ -1280,6 +1283,9 @@ static bool at91_adc_current_chan_is_touch(struct iio_dev *indio_dev)
 {
 	struct at91_adc_state *st = iio_priv(indio_dev);
 
+	if (!st->soc_info.platform->touch_supported)
+		return false;
+
 	return !!bitmap_subset(indio_dev->active_scan_mask,
 			       &st->touch_st.channels_bitmask,
 			       st->soc_info.platform->max_index + 1);
@@ -2327,12 +2333,14 @@ static int at91_adc_probe(struct platform_device *pdev)
 	indio_dev->channels = *st->soc_info.platform->adc_channels;
 	indio_dev->num_channels = num_channels;
 
-	bitmap_set(&st->touch_st.channels_bitmask,
-		   st->soc_info.platform->touch_chan_x, 1);
-	bitmap_set(&st->touch_st.channels_bitmask,
-		   st->soc_info.platform->touch_chan_y, 1);
-	bitmap_set(&st->touch_st.channels_bitmask,
-		   st->soc_info.platform->touch_chan_p, 1);
+	if (st->soc_info.platform->touch_supported) {
+		bitmap_set(&st->touch_st.channels_bitmask,
+			   st->soc_info.platform->touch_chan_x, 1);
+		bitmap_set(&st->touch_st.channels_bitmask,
+			   st->soc_info.platform->touch_chan_y, 1);
+		bitmap_set(&st->touch_st.channels_bitmask,
+			   st->soc_info.platform->touch_chan_p, 1);
+	}
 
 	st->oversampling_ratio = 1;
 
-- 
2.43.0

