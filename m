Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195196;
	b=zYnvyWfX4G9fbEBY03Wuj6FlhSvu+dUM2ZkEwEYXHlrF+cyvUXsCyVmNXGwY6ZYvyI7n
	 PQwlUhH6VP0sYMShZjoeUKt99hjFdvcuyKUDkHJVJ3baBIGua1mAPAZL4RO6wadsVzoXc
	 ChA5ahuhcG4XpAi4bCceSS6JoQ8u+E31fJzK2fEqfeiDsUb6V3uN76FDm+siZba8lpg/p
	 CwTGuVpTIJB5OUAve6QP0ISWia1uiLT/5pvwzUgmjPRTUAPtBv2VvNnwXaaEw6R7WqM4K
	 BvSlFzjz2y6eZLwX2h/gn8mvURoRx0wq1+8/cAbGfYYYeLQOVHgTfRnzcVXzzpFQaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=O4B6Yb7BEA38u8kl4vJVLSWSmWpfs36F51EaHB/EYYs=;
	b=ieexPfJg8X9wrcds+oEQ2gkL/qTRz5Jqlulf79pVm7yWvaX3nhP7Z5XRmVRCbdaXnKUp
	 XBb3CB3BWKUIJaukiW9WTqZdw9RBQECXJS00r097LZPS+ZccY69YzjpkaQUabg52k9qah
	 +eIbDX63iedMzun5Ilp7zYYtNYEwjNSUCs5CWV9fKdUtiMn0wCmOA5Qwpqe9i0JQawd9X
	 UGxUBWFz3NaBRCLt7zHBpzvUIXWJ5GM1srpS7JrZGyS2TxgcEd1Q9ybwstmj2N0WuaXzM
	 jZ+BRrMZ72YCYHM6ChWg+TdzB7xFIiDGRDPguGC5QUnm1AEYWddZ2P0sQLeOTe/UmUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=rrwkpAku;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205C7606A322;
	Wed,  2 Dec 2026 07:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=rrwkpAku
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195196; x=1827731196;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CN0HZDL15YlppnGs4NX97ZGYrlu4KWT0L3vKvTxDzcA=;
  b=rrwkpAku70z3zxI0YihHyE6mPBcWUOShSPWGVD9L6mUNXT0TYddDokKA
   h1oS9r/SBhGwMglh4/IGYALTLs89cxpXKnMgM9zPXJLPoBGK09PT816LJ
   66Qm+eBqR3K1ShNjlJ3egv2RJrBfgrYKyWZVO93jwYgb7yKkGz7AIu2tv
   DbSBS9FQE0iy+vmj4fqpm+n7SvOdslJfadZPWibaiGsjpxYbh1QQ4XaxD
   2yfwy/MG7qdYeq1XYDZm8809f6sA6froo5m2CXkYlzebV4O5Wv7shqHev
   lEjGtRhuP/28DVqacIeo0lw/FxniHsaptdYI2ppEN6amEu1WWIO6JduTk
   g==;
X-CSE-ConnectionGUID: g6YSPMC+RFGdUB8Yy61n/g==
X-CSE-MsgGUID: 0VzeNdjYQcqpLW/j8GwAsA==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="66350672"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:06:35 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 00:06:34 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:06:29 -0700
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
Subject: [PATCH v7 16/18] ARM: dts: microchip: sama7d65: add cells for temperature calibration
Date: Wed, 2 Dec 2026 12:34:54 +0530
Message-ID: <20261202070458.87970-17-varshini.rajendran@microchip.com>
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

Add nvmem-cells for temperature calibration data to the ADC node.
The calibration data is read from the OTPC.

Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
 arch/arm/boot/dts/microchip/sama7d65.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/boot/dts/microchip/sama7d65.dtsi b/arch/arm/boot/dts/microchip/sama7d65.dtsi
index 6996b694d3f4..f44b7df8be45 100644
--- a/arch/arm/boot/dts/microchip/sama7d65.dtsi
+++ b/arch/arm/boot/dts/microchip/sama7d65.dtsi
@@ -317,6 +317,8 @@ adc: adc@e1000000 {
 			dmas = <&dma0 AT91_XDMAC_DT_PERID(0)>;
 			dma-names = "rx";
 			#io-channel-cells = <1>;
+			nvmem-cells = <&temperature_calib>;
+			nvmem-cell-names = "temperature_calib";
 			atmel,min-sample-rate-hz = <200000>;
 			atmel,max-sample-rate-hz = <20000000>;
 			atmel,trigger-edge-type = <IRQ_TYPE_EDGE_RISING>;
-- 
2.43.0

