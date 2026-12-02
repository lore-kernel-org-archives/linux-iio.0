Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195202;
	b=YuicXAGc4cJtpK1h+qm7VoLFQsjg1P8MZkMu62y1M0tK3rINX4M+mYgftQZWbt79w5hI
	 gIB0rDDL9VWLWBQdTB2pMcAl/cE0zkjHyMwSY0pLZ2lNG2OAY+Z1uNQMWN4bmo96iID3O
	 ZQiKrOH6NsPILod3EEeWIXXXgHWmonSJzNI2oOv7H+KPZDlKe5InyGRKFO33ypnMst415
	 PKouMHRm7m8afywcAjPumftczBlWIHFV8dLqTxGJxGAuLYYlSImD5i6G+7YWVY6PYJ4/I
	 cVSOyaH9d83QI/oqSRXfr8szE2GjFv+QAcP37on8q+q3zPSzaQtAs55Hu9+NX4sy4Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195202;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=ht88OzG1v/JGEqXX1PlnC93cshR5y6kuTRkhFan8M/Y=;
	b=0iwT9wHwnvDCjQpcLaqenNRe/Aba+G4+yHS4KRVofPKIiEK5RBabchRZns8As/RVsZvJ
	 2E8k1uA+CMZVkxS6bJtP2mQyjCdsfRW2XynIfNuSPKEN0+bYXnx8msHS1f6EBUDgAuDjt
	 mHSjNL6IavlEi4kMrWixAZOsxme3PtEAGznJD6g7PI6lmDjaoAZ7xOJ1787fzEuT/MX7n
	 9M7uK1AGUiAwmr/1zwYkXK8apFQWjhwjqi/bl2RM9AC4/bjCVixkqqWBkjlkSK6GfZmUo
	 qZb/0s4Mdmc5JAs7xwy7SnWXPJPrHZXv2w6232R09hewqiSs9lJDxXpegmaERcFdj1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=dMEm3Ydo;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF08606A322;
	Wed,  2 Dec 2026 07:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=dMEm3Ydo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195202; x=1827731202;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QI2Qw7qDYQld09lldUGvNKnXR0x9FsX9ZhUfHCKwlFM=;
  b=dMEm3Ydoe4W3K+bU/yyRItssgsIc30RlO+QCwDVXS6qHalvMLDkRBqnx
   JVkp2LdiYSNZL0rS3qjRSWv1e6YnuexhoGoSfgINUspzvFZEISnsWrRaE
   YcCkDRBiC9pAXC4+Np3KoyqQmwQgWv/HQ36BWusOlQWapvfI003jtMK6p
   t58ZGGqcRO6OGVbrI+3yxEw3G8OMxeKyn8rjv/DIJbnVr1Mbz8VOToTZV
   RywdtURO3ee2o4g4/3GR3hHc6OjFLuoazphT1gNwigCestc07q1tgR1hM
   AngyIhaVjTatOAYsRXTY32QnBf1Y7r6pzZAcjzyAjwLjImdx/17H4Ao/f
   A==;
X-CSE-ConnectionGUID: G8cPtC/LQwWBbqwRX87+dA==
X-CSE-MsgGUID: XHNTc1ehSn+i9K8RbY6kCg==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="298746882"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:06:41 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 00:06:40 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:06:35 -0700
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
Subject: [PATCH v7 17/18] ARM: dts: microchip: sama7d65: add temperature sensor
Date: Wed, 2 Dec 2026 12:34:55 +0530
Message-ID: <20261202070458.87970-18-varshini.rajendran@microchip.com>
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

Add the generic-adc-thermal temperature sensor node for SAMA7D65.

Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
 arch/arm/boot/dts/microchip/sama7d65.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/microchip/sama7d65.dtsi b/arch/arm/boot/dts/microchip/sama7d65.dtsi
index f44b7df8be45..59eb66ca6f15 100644
--- a/arch/arm/boot/dts/microchip/sama7d65.dtsi
+++ b/arch/arm/boot/dts/microchip/sama7d65.dtsi
@@ -118,6 +118,13 @@ pmu {
 		interrupts = <GIC_SPI 107 IRQ_TYPE_LEVEL_HIGH>;
 	};
 
+	thermal_sensor: thermal-sensor {
+		compatible = "generic-adc-thermal";
+		#thermal-sensor-cells = <0>;
+		io-channels = <&adc AT91_SAMA7G5_ADC_TEMP_CHANNEL>;
+		io-channel-names = "sensor-channel";
+	};
+
 	soc {
 		compatible = "simple-bus";
 		ranges;
-- 
2.43.0

