Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020075;
	b=oE0m44k+4Q1IpBZNez16JNUhMEBwBf5zNI9Kp+QNK9OubsqBE4DABnLnvYhaepad3KbS
	 bM1SkjiM5WoNPs0wMhBYAq8/AO8X57mmYwDcp2SLqaL08hxHE3SRwB0sRiiXA4Tuy1yk/
	 n89rpO7x25DxYltYe5IjCvOt4F72yTMuheNUUhifuwYD31/xeu0/I6pn7YaJZlRZ+L6XH
	 nQXiQs7dCNp66igW1fi66Df/XQS/Q+kGOUqT5tkoe0u8tm1EYa5IV3mgIfYdQEpmZ77G8
	 RseBoZPQYcmLZ4ljvQqgkACeb6pbwm1FVi/dg0lpoOF6B33l8RAPz176VCRHJkIf8ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020075;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=v9SfVjsD3Ag/diGooMlu/pXxxBVz9ZWN8MillHWlxyA=;
	b=K23Xt2F8NV+VVDff1cAILrkSuQDpwbkpeOGcM1yZBTyGiafQpA+mHF94qSN5vOni4DzQ
	 yrdixMcmbfkQo698w9QvPDTGpRFvI01DlJLFwrQxOVb5SCCK26qoqVHN19vJbXHLQusFk
	 M0V/EWt7p2tOtInUL7SEY0NaaGS7gN7g0iRsmUmaD8FYrQJ/rIe3fuSH9TnOs/ncRwNhQ
	 z3l9kuxG8DNoT3ugYq6ZdAQRr/ka+8pqVwlLqZ8b7diR1jtahkbfvEfQ2aZhTkUMKJB86
	 RY9m293J9TFKoev8JimlZ+Buddp6vY4qPhG9DSaBrhk7PTi+b5kD7Wa2SsyXEyr2mZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QFiVI65N;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FD7606A699;
	Wed, 23 Dec 2026 10:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FD7606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QFiVI65N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798020074; x=1829556074;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bxhww/DR+82Cd9q9P/GSnBGljV1qh9bj/swdGzO1vls=;
  b=QFiVI65N9u3cazcfplKTTj2k/uGnkVsGks20ZbJbvUacZ63UTXZSnXm4
   eN2zXbgSmbjowOhb3PfdAI2Z579V533yPR+09ZkPu4KFU3SmwzgZ2E9cL
   gQnlj3DL2zR531rlIc7vZ/tNhoG+aPM/hEuD9DeU0mjiOAY12QaDufgLe
   RaEeQ6qomgMzISzwkEBhqZWmIuC1xfOJ2xcqaDoJzSlDS3N99EjHJJuKO
   p1/ZLLasVZQYzuwS6mbSTX8sbw7/ZhxNeBeeQzCIOni8MsFs6uxNiEny0
   v2OWbo+Pz1T0mZBl8Dg6o0uqFuyAV99zs+C7fv5lUDCr+WH4U0WtUvaxW
   w==;
X-CSE-ConnectionGUID: G8kyxfCBRGam6Xhobzh1CQ==
X-CSE-MsgGUID: fnlYpb7rRmqqGjTcvAhbmQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="299704006"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 03:01:13 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 03:01:12 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 03:01:08 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<varshini.rajendran@microchip.com>
Subject: [PATCH v2 2/2] iio: adc: at91-sama5d2_adc: do not expose the temperature channel to buffers
Date: Wed, 23 Dec 2026 15:30:52 +0530
Message-ID: <20261223100052.3089935-3-varshini.rajendran@microchip.com>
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

The temperature channel has scan_index 31, so it shows up in
scan_elements (in_temp_en) although it cannot be captured in buffered
mode: it has no scan_type, so with storagebits 0 a temp-only scan is
rejected by the IIO core, temp + voltage is rejected as well, and temp +
timestamp is accepted but delivers only the timestamp, since the trigger
handlers only walk active_scan_mask up to num_channels. It also places a
scan element after the timestamp (scan_index 24), while the timestamp
must be the last one.

Set scan_index to -1 for the temperature channel so it is not offered for
buffered capture.

at91_adc_fwnode_xlate() looks channels up by scan_index, and device trees
refer to the temperature channel as <&adc 31>. Add a special case there
and match it on its channel number instead.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
---
 drivers/iio/adc/at91-sama5d2_adc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
index 0467fe25aad0..cc0a4879bd99 100644
--- a/drivers/iio/adc/at91-sama5d2_adc.c
+++ b/drivers/iio/adc/at91-sama5d2_adc.c
@@ -427,7 +427,7 @@ static const struct at91_adc_reg_layout sama7g5_layout = {
 		.type = IIO_TEMP,					\
 		.channel = num,						\
 		.address =  addr,					\
-		.scan_index = num,					\
+		.scan_index = -1,					\
 		.info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED),	\
 		.info_mask_shared_by_all =				\
 				BIT(IIO_CHAN_INFO_PROCESSED) |		\
@@ -773,6 +773,18 @@ at91_adc_chan_get(struct iio_dev *indio_dev, int chan)
 static inline int at91_adc_fwnode_xlate(struct iio_dev *indio_dev,
 					const struct fwnode_reference_args *iiospec)
 {
+	/*
+	 * The temperature channel cannot be captured in buffered mode, so it
+	 * has scan_index -1 and at91_adc_chan_xlate() cannot find it. Device
+	 * trees refer to it by its channel number (e.g. <&adc 31> for
+	 * AT91_SAMA7G5_ADC_TEMP_CHANNEL), so match it on that instead.
+	 */
+	for (unsigned int i = 0; i < indio_dev->num_channels; i++) {
+		if (indio_dev->channels[i].type == IIO_TEMP &&
+		    indio_dev->channels[i].channel == iiospec->args[0])
+			return i;
+	}
+
 	return at91_adc_chan_xlate(indio_dev, iiospec->args[0]);
 }
 
-- 
2.43.0

