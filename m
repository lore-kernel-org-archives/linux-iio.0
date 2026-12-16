Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422897;
	b=rkxPOE5av6LdTPDPPWAEI8TvjcJshml0lYGfodQXTFXfqf4rfp6KkguOGpjVniR3VBqm
	 lD5LJoWaeoKQvKUxlVB2qV2MJpu2w3kw3iC0m5iakxQL4sSfPWVJkDyFbVdF23YZT/FAO
	 pCcvwlbZXNLYvo90vIJFV0OdR0afyAUTCIM+f3wzbthj2zM3Ff0B7yhLIaQtbDon2NoqJ
	 5GGqWfNvvvAcU/PF3DCPUhYmncsQDN4eyaD4sBqOZr9bwo+0hSKGs1L9aD6Tg4xOV0H3h
	 ZTuRVW55nzrQud0qsQrj9Sg+1dOtwKFGQ2tVZSEoAEZLITWYJypQBSWFx1Czuyv7JoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422897;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=XPF+7UKqaHUqEGiE+rSuYyQEckBQr774e5GXfOk8zHA=;
	b=S94h9tkCeBblq764jbwFaxaW7X65TM/2x1S2UqTESZ9aG3w5w/l1G+FMUBSJmdtxpAJL
	 GjL3Q98qbdQMj+rWP3sJE6pW1fuNgc3u7S4yhY6AjQLYhKPJjZpdEZV0YcBLVwWrz/8Mo
	 mxvkJIyPFsGW6bdvt2epyXYUPmeIPkzM7EfrKfzWPa/gkWhyO6EZnZjIKxPNSKDez+CGe
	 QkecnfzYT54RJLiy5If1cpudepB7xHiwPG/oRS3GeRJd1K8sBARZAntHZA/VwRq11fTkJ
	 eMaZPP7pMDq7rS9V29bKAxj8/5C01fmijyNI8dcRSpUirSpSuUKUB5M3GrrZS6IOnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QASuKNS7;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA97606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 12:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QASuKNS7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797422897; x=1828958897;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=KSUvaNv3SvNY2m5fwL6k7+ry3mXzA2gZlbga1MF1Ai8=;
  b=QASuKNS7f76zdsaiS85/OZLyiv/6nHJ0qp3GBXfAbB64hiWpa73zeTzK
   MxDEHRl3uFdnN14AmQtxyDWSiHo7P0w2Q5shFWcbFTQQBY6Rtuyu8SxUv
   HEbssLVahhaY2JX7uA95WJEi9eEa4/O1jF7fjhC0szFH6dj6HpT4saDdu
   puWmg9Q/3kDs1Z8dv1sxwn67MvXESmiLfP5c+Vj6CwnhAHT8tN85P/Hqq
   yjO+5OJG0UkRoxW01+xTFBBg9nloBDkOOT0W7OlvPifunx3BguHOfHSSA
   lRb57JZcXrxNPfBvRDUmB/9dhzaaTW02vnXcKm60ep3QrbcpsLh+aO0Eg
   g==;
X-CSE-ConnectionGUID: RviBLkgyTb+geK26e6Pn+A==
X-CSE-MsgGUID: SLT+w9eKQTe3HTtC54krEQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="299406535"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:08:16 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 05:08:15 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 05:08:12 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Varshini Rajendran <varshini.rajendran@microchip.com>, Eugen Hristev
	<ehristev@kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 0/2] iio: adc: at91-sama5d2_adc: buffer fixes for sama7 devices
Date: Wed, 16 Dec 2026 17:38:04 +0530
Message-ID: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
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

This series includes several fixes listed below for the IIO device -
AT91 ADC. This is a series generated as a follow up for the discussion
in the mail chain [1].

- Remove Touch mask activation for unsupported devices
- Remove temperature for buffer capture
- Fix the corresponding xlate to get channel number for temperature
  channel


[1] https://lore.kernel.org/lkml/b9f6771b-17ad-4e0c-b7bd-ea8d2d475932@microchip.com/


Varshini Rajendran (2):
  iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported
    devices
  iio: adc: at91-sama5d2_adc: do not expose the temperature channel to
    buffers

 drivers/iio/adc/at91-sama5d2_adc.c | 36 ++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 7 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.0

