Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020074;
	b=3BSRl+sY6H2/9NaZGERKo+KbDVtT6ueCht/5dZzFTZE7wYtTuGFOw59reuTd1pDHqMlQ
	 Fs0k8FF+IPDNIwTuSvh0ie+lHVVs/q152D9FS05a8zG9FIHoaa2w4AXelzHqBzd918Nts
	 VlQWLyfFxzjHrxnUoR6jq8liAhkziF0Yt8OwybH2Js/jw7xBZI0Nlkeld/iX3ORg3SJwN
	 kdeEWAPpNMtLpm/f52yDAFXlf3lgxLo+BDZuLzVkrye8wR04QqX0PvKn2uUV9LzBZOK4y
	 bwyZkl8dHPho3NLQVxhEwEq7hKkmmi21nTkI9dTqbXJOXmHCyhLnAHTs+sGZSbGT6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020074;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=kktl5l9squgoRxSYpYNr0W1UncgYgaDkBhBK0u3q9+A=;
	b=IDKlz2E0JDVhf3VFtG7qdHhjOHyq78eDxzlNvSTmiT9F8hrBzSmTRKa8XISJZjeusx8m
	 dR+Sdl+ZfvdQf9es/aVYLjcf7GrRCgFpCL/juAFDE4eAXXnPF3yoDE0TfPk46ili7hIQj
	 md+C3e0UnMXdPRCn0+SMMTEamV0DGr0pStZSoFDK489TqqNyily8CIb5gEHKqf7NE7js/
	 Z0CrF6kO6R13vmsevoRiI/VpmXFHMBH7cCocsYwf+PDNjFV+j/7RWGs9G+VBlRKmv74Bv
	 iHH+3gwqkfRS/owKb+PRvOYYnrzonJ2QwgFzBokQI+dkxQWJXm5h9r9pfCtIVhNZvcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=uUmiojOe;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3643B606A31A;
	Wed, 23 Dec 2026 10:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3643B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=uUmiojOe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798020072; x=1829556072;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=mQ7BKqeK5Qh0W0gJndUnfT/m3kFBRg5WHcxBf5T8eAc=;
  b=uUmiojOe58GUcRyUTCZzOcuAc9zPzfedydrXfZjiuUsy3cXAOwwsrMA5
   rXLSI4NyLiHNVcLa99Rob5Xx8ZhU/3bgcBBGBOJNBulmjXb3EcNNZ+SLG
   CSNwOtWkx5QpeGeZ0WmpaYKp3HaXmbOqkdNSsem8KnDyoeQnHkdYc5yfO
   1Ef+nm2iaBdF4K0IFR7yL/+EeoFRf/0QlTolSSSxhMQ4o9FImG2W/tNKk
   DKE1sWlf/d+qUHiiTfIB2FtfA7JSVIk+4i8cfSjPreJWtd35kltvFPqrW
   Cl+AWC+xxIpppYEhKdNT7wDkNl2/b3jT9CIuuqF5NjuSe54u+Cl24m3MU
   w==;
X-CSE-ConnectionGUID: 5IUQo61fQvmgbWTeQ5oGIw==
X-CSE-MsgGUID: rEleMMmeQlm3sXi5HOu5yA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="68291187"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 03:01:05 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 03:01:03 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 03:00:59 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Andy Shevchenko <andy@kernel.org>, Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<varshini.rajendran@microchip.com>
Subject: [PATCH v2 0/2] iio: adc: at91-sama5d2_adc: buffer fixes for sama7 devices
Date: Wed, 23 Dec 2026 15:30:50 +0530
Message-ID: <20261223100052.3089935-1-varshini.rajendran@microchip.com>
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

Changes in v2:

	- Adjusted layout of at91_adc_platform structure to avoid holes
	- Moved the scope of loop variable to local and made it unsigned
	  while at it

Link to v1: https://lore.kernel.org/linux-arm-kernel/20261216120806.1636329-1-varshini.rajendran@microchip.com/


Varshini Rajendran (2):
  iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported
    devices
  iio: adc: at91-sama5d2_adc: do not expose the temperature channel to
    buffers

 drivers/iio/adc/at91-sama5d2_adc.c | 34 ++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 7 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.0

