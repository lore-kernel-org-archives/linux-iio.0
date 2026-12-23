Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020078;
	b=MW+n7uu2ry/JVLXLGYpgV9lWZCaNb5xwVrZojhjwiLcLUh0MIFvGIHdKtyukW0h/y0EF
	 ioeemcCXUG7sqWu4wHgYFud8rJuFLj2DVq/ktJ6+cy6JUXl0UZmUrQ3ELgm3quMDLrXx1
	 Ak8Fb6Eo2DsXevaKYqDHk92XWXqmSurgRyFC7e6ujXLuszMTJ/yJFHrgARVumMK3itdRN
	 s+/Tlf8I5s+zhNvtjj40sm098AySouUlRedlKkq38IA+h2+STjmHJ2zESYXK6UrcFC8vd
	 xlgVVfnDXBJC41yMeUSRCKvpNwR0LiJu0wm6Jol42uZn9wLkY1DjHXoHDwDoIDLQYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020078;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=M8yynHj209nK3QqfJb46/348jsaz1NarDBPBUpKOXwg=;
	b=oUdy8KoAmUXnn/xw1oVpxaZdgaF79fk1Ql9GwKKO00PeeNyfW6qsH1WKe3+dK7XgZ7Fw
	 Wv5W0Vkj/7KZ2ghDVciDmXFq6stQ43iRqKDxaedej+HXPN9KrJdrf9ccDgAZ6RX+zSuL2
	 sxVd7g0KVBGWtUpmNPUV4DjNgvnC7GrGx80tLg5N1LfL7tNtzDbABpqJxoMTgLyFinX4T
	 VJ6fJZ3ACl0B9MeP56wOReFallkc0/Z84L3XwJm9C4jvbqu3by2mcSUVukCrMg4YP1Ugu
	 AZAO8Pp0/LZdznrCKMVxiIs2fc/q9ZAW5ZhG8rgo2uoU0NnMS9/q8iFVr0E8Nv3YeZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=eFdLS3IE;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF5E606A682;
	Wed, 23 Dec 2026 10:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF5E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=eFdLS3IE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798020074; x=1829556074;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E3EpvCRIPpNezLy5KWl2Dt0/GwFjTdxAxJ2J2FoWx3w=;
  b=eFdLS3IEhJyo3dsm5nThj1uI5N+p+8Qcnhv6GsD7V8x6FXJTtoPktB8P
   pKmgrYRpo8yP+v9/vAk42ysU/LV6BDHLVY7twCF7Qy5cvgTQwNcmp7S2y
   YJvkIF0gcb0vjHaIWWM8IcnNcwTqn4aNg8CNH6zuopyTHHvy/YG8UyFok
   q/ZBvwWtCtXZHmHQ5rZFVxXDpzf9CsRFuxSLljm54CisebEjoF3v/R2ku
   me3KE2Yk0aaF7guCngiBn36JhQh+qe7d3aav0vvYMF/D99rWie6Pfje8c
   u9qYswtUVTipnH02vqqK4ypwtJfMm/2GyYhfnt897gK3KsNwzqJchvkPG
   A==;
X-CSE-ConnectionGUID: 00R4glQoRCmFRE5esYMeEw==
X-CSE-MsgGUID: y0SMLeQcRwy+5YF4s1bWVA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="67271242"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 03:01:08 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 03:01:07 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 03:01:04 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<varshini.rajendran@microchip.com>
Subject: [PATCH v2 1/2] iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported devices
Date: Wed, 23 Dec 2026 15:30:51 +0530
Message-ID: <20261223100052.3089935-2-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
References: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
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
index 78081cbfde5e..0467fe25aad0 100644
--- a/drivers/iio/adc/at91-sama5d2_adc.c
+++ b/drivers/iio/adc/at91-sama5d2_adc.c
@@ -463,6 +463,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
  * @chan_realbits:	realbits for registered channels
  * @temp_chan:		temperature channel index
  * @temp_sensor:	temperature sensor supported
+ * @touch_supported:	the ADC has a resistive touchscreen interface
  */
 struct at91_adc_platform {
 	const struct at91_adc_reg_layout	*layout;
@@ -480,6 +481,7 @@ struct at91_adc_platform {
 	unsigned int				chan_realbits;
 	unsigned int				temp_chan;
 	bool					temp_sensor;
+	bool					touch_supported;
 };
 
 /**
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

