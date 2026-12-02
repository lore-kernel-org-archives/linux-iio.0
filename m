Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195124;
	b=4O8M4Ci6CWNAAPOVjvV+TtSP/vwPMon3WqdOTfKdnaC4qWuw9p8aAFzD0HudWtRZmeAH
	 1erMB51xsxYifF/Lq7mQYOQHTIo3NLoSuf5Yqn/IzB6/8XyI6O/xLa8q5aDylrZdFeXi9
	 G2voa3/YQlQp+94R5gWPAd4/T/FI5mJbLZJj/l+Lvd5FhnAtUMnxKpk4Yxrc9KvMBb4i9
	 IUdvsd/N0M7gOETJRsgB7B4c+L/zlZkL7ctRyVIj642bjMk9wqkdyElTLnUP1ykF4PLzM
	 83nVLHixyg6aYXHL0KWN28Jl+lJ6tarkFljscDNupeXtb8PglbSap3QFps3n8gQgrng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195124;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=W5kaD7C+BX4SgYapoclOHaJnErz1RiQyHy90Pobazs0=;
	b=jJt3nYNpEl4CrQm2nXNEBJPfIJtv5O12uAWi9PNCMY5RXTT8LfR0ORf/5pRxkecY9x9h
	 EKQ6fSLgy2qVguz+vcE6zqJmdm8GiM5uTvYxEVVTmovochEyz5Ur5qXEvBYsKwPEsUCNP
	 Y2R+VFQatz/Z0rVPdUPzK3bXkBEtu1nV4J5xwp5Lj0ugl1wb4I6xAvSFs267Gz/9ZWU7n
	 PKUqJNLtnMXjtGTHJ6OCM2yOiCmd3Kupg5UCw6f7p9EeUbaZWgc8bYxMz6aAyVYYDqW/f
	 92QNlXcA6QdRtj3RKo10+DWmBz77KPt+h85xRPtvvo1jz58IHwVuLbiReYz9Q5TuP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=dqXiJJ+a;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C06606A329;
	Wed,  2 Dec 2026 07:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C06606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=dqXiJJ+a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195123; x=1827731123;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8TwE6tHKFkAkpxs1K+Tc9afcgRugC7VXhgjjf57uqtQ=;
  b=dqXiJJ+aDLb/hatI4xvadsBp3Mns5PqqtUuraPRnx/YmowBXvhZbCXpW
   Jwy/1H/q0fP/ELmhwZyXPfpGWxTHwrIPUOMWkp51ZxKvspHbgWX5iDjRJ
   foDYXPsK/NFz3uneGohBWE9h+T/t2CCxTZUCqHppYM+qKsDZehdEmgiCo
   iCYmXtcVItjk3DgSbxf/c/GY+JxtAhKcqA8+LJse19vYvrizIYAdeCKJP
   549x/6aTM53u+6q9AIyL7f44Na340WVLjvjVV/9vAdMgwZRiYH6HdP+M8
   jcjkeh+0dctlLjKg9BKhzMXIs479Pyh6jimCz7uDnTuN3z3seQOFNohv5
   Q==;
X-CSE-ConnectionGUID: EGt52F+MR2WGD5Dr9Dmogg==
X-CSE-MsgGUID: TQ5/zDKwThyS8cxtzsg1kQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="234356578"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:05:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:05:22 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:05:17 -0700
From: Varshini Rajendran <varshini.rajendran@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>, Srinivas Kandagatla
	<srini@kernel.org>, Claudiu Beznea <claudiu.beznea@tuxon.dev>
CC: Eugen Hristev <ehristev@kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Nicolas
 Ferre" <nicolas.ferre@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, <linux-iio@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <varshini.rajendran@microchip.com>
Subject: [PATCH v7 03/18] nvmem: add DEFINE_FREE for nvmem_cell_put cleanup
Date: Wed, 2 Dec 2026 12:34:41 +0530
Message-ID: <20261202070458.87970-4-varshini.rajendran@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202070458.87970-1-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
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

Add cleanup.h helper for nvmem_cell_put() to enable automatic resource
cleanup using __free(nvmem_cell_put) annotation.

Use IS_ERR_OR_NULL() since nvmem_cell_get() can return error pointers,
and passing an ERR_PTR to nvmem_cell_put() would cause issues.

Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
Acked-by: Srinivas Kandagatla <srini@kernel.org>
---
 include/linux/nvmem-consumer.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/nvmem-consumer.h b/include/linux/nvmem-consumer.h
index 34c0e58dfa26..5315bd862f5f 100644
--- a/include/linux/nvmem-consumer.h
+++ b/include/linux/nvmem-consumer.h
@@ -9,6 +9,7 @@
 #ifndef _LINUX_NVMEM_CONSUMER_H
 #define _LINUX_NVMEM_CONSUMER_H
 
+#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/notifier.h>
@@ -243,6 +244,8 @@ static inline struct nvmem_device *nvmem_device_find(void *data,
 
 #endif /* CONFIG_NVMEM */
 
+DEFINE_FREE(nvmem_cell_put, struct nvmem_cell *, if (!IS_ERR_OR_NULL(_T)) nvmem_cell_put(_T))
+
 #if IS_ENABLED(CONFIG_NVMEM) && IS_ENABLED(CONFIG_OF)
 struct nvmem_cell *of_nvmem_cell_get(struct device_node *np,
 				     const char *id);
-- 
2.43.0

