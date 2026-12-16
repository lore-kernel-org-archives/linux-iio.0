Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422905;
	b=vkBls4hmcV8farLsg2T+ZlFR7FrlURIanHwmCVKwApQSEjOVc7zztfWTHfeVesq7NtQX
	 y+EdjZ4D5L7jVtEsnVwDLiIyFglhMm7ciUyiFREfFDvJWLS7KZFsF17lyfjqRiyBevHnu
	 z5ZN240L1rofqNkCpxS9LmZKFOKmn9prhBVDtdl5kCE9F0pxFw/ZX5Oy2AHl65A4WiKZ7
	 fX2L9oq4Sm95XsLxPibAtCX0gV3/L63aqhY8zLHkwc0MGwROf0N7rmCYbmDAbI+lmgsyb
	 rk2SHafO+RGyeTaZUybQwTl6IaBwrCxPrAfoSCvc9gqZOUlVqby9YHT8laLZHrAPTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=59ZHbOEzEE6lj0P1hIL0Fm984NTin1DIMNTvzH8gCsg=;
	b=njOuqYP2GlrGbwu/EfOxaXdjBDxtOyIKfaLasHujVgko9PrL9O2UhRYzCVl+ZJNPBkjV
	 EHkjYT7rcu8xufr/Zf5zaSdIxtj3YcBlnJF9xF4R1rzP3bgdRVDVRW88GeLAiXzxOcS2y
	 yNYSweH8ox5nHMraf4lggCCLiCGcielbYSNngtDm2bhBoIi0pZq3iiHllJHfvYp9hNCSl
	 1MUJNVyKM540ld/AeUeT8rsQgulGDlwrGXm0HCzwcXTEFW0q2epQDgxYIagDlboJIfPFx
	 BdLi1CQokTHIm03+mxWh401iZo0XuOExsaKZyEI9e4tg9KVe3hQzS37EWh2e0flHxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=m7Za4Ltc;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B1A606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 12:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=m7Za4Ltc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797422904; x=1828958904;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hjIwsz3wgWD+WSykzOAjObybn85Zhcc6W6UiVpvoPCc=;
  b=m7Za4LtcASEjxlG+idScSdFoaeRURQfGeroFT5ZmuU5zUKeFJMPc3KTy
   lEO8ukmlSX7jR2MO2Yx6zvHJ9facXXniDGtZ6yONF+X11Zmj+ssSe/Iza
   0v7RFTMg3v5xXscGDk5nhkVYCdoRUTee6dAdatztkb2V5pTgqm07nGmj8
   UlHHgdwQ6kTDdVIHvSN7h8TJrP4RWIcQurbsByY1mYvRa0m28KvgNb3Bv
   attuATVuWI/bIIRyj684SMQ3fBToNL8rP2OnWSBwU7CRFQFgqIlh6+xHV
   4eMxXowZnjirb8DW1s8t0JHFsqdfrTwEEH+4O1DaN6kISw6d1sU6AdsTv
   A==;
X-CSE-ConnectionGUID: MSZRuPChTByEORBoX5tZkA==
X-CSE-MsgGUID: bvtg0CyNRVOBeFG3Q4FMAA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="79021111"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:08:23 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 05:08:23 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 05:08:20 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Varshini Rajendran <varshini.rajendran@microchip.com>, Eugen Hristev
	<ehristev@kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 2/2] iio: adc: at91-sama5d2_adc: do not expose the temperature channel to buffers
Date: Wed, 16 Dec 2026 17:38:06 +0530
Message-ID: <20261216120806.1636329-3-varshini.rajendran@microchip.com>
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
 drivers/iio/adc/at91-sama5d2_adc.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
index c4a99e008479..6dae901f2bc7 100644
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
@@ -773,6 +773,20 @@ at91_adc_chan_get(struct iio_dev *indio_dev, int chan)
 static inline int at91_adc_fwnode_xlate(struct iio_dev *indio_dev,
 					const struct fwnode_reference_args *iiospec)
 {
+	int i;
+
+	/*
+	 * The temperature channel cannot be captured in buffered mode, so it
+	 * has scan_index -1 and at91_adc_chan_xlate() cannot find it. Device
+	 * trees refer to it by its channel number (e.g. <&adc 31> for
+	 * AT91_SAMA7G5_ADC_TEMP_CHANNEL), so match it on that instead.
+	 */
+	for (i = 0; i < indio_dev->num_channels; i++) {
+		if (indio_dev->channels[i].type == IIO_TEMP &&
+		    indio_dev->channels[i].channel == iiospec->args[0])
+			return i;
+	}
+
 	return at91_adc_chan_xlate(indio_dev, iiospec->args[0]);
 }
 
-- 
2.43.0

