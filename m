Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195191;
	b=l3SPt/es3FfciGxgtr8yKvvFFteygutQKjKTjzMOYVZNS2C57F5VtWm4KNIBTW0vRrCN
	 5bKnAcf3vEM/ToQ0SKAsy3uVpgdDv0lJltMkNLNeoBksMQiQWlSN16Iacnu+p9NYMji8F
	 iHwAJHEOJz+yOTCd8pvpd4zBvtP9InPVj8/fE/tIwQBsdNvE3KX0OTwBxMM8O/rWBXeiQ
	 zfpuuBiZaivIamOyfznD4qrY7+8JCVdeFWXj/Z240nAUgneytFnc/uXmd0VGlYx6qwNlw
	 WmNYIIkKz7vfYmU/Y3QT3s1uQx/50z2BTbDHsc6BAGZaw7R/voTiM2t+zuK9ColKueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195191;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=FjvWn1QCtJ/1jUG02U/y0LEloN4PJaA3aFB1ozLFyPc=;
	b=ATPQDXKCG5ntkbW7DtaScuWny2A3+2EMmxKNxMlpI+F6082wRt1sR+ZKfD9E8vA11sOV
	 xb8rf2fc0WcFWlx1x0iDYIMRliXS0w2seBz8uqDtKbRgllgud1/04LwDZrs74NnQGlEfi
	 2PzEVRBYyX3+S12WXkgHVZHreZulnQDodNr9I4b0Iz92tc8gMrdF9V3yOc3KOGRbVy1NM
	 F4b2XuWpK2h8rGGcOJckxTZY41VqFy9u+MhdoGXF3sTzXqpZ+Odj0sednL6K0odTVo06G
	 qniH3uVLuU3+hxBluXSobfKvHy6FD7M/nAt20fro8Mfz0SwCRykdE07NOM8vurQT5pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Nb3Qa1qQ;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94506606A31A;
	Wed,  2 Dec 2026 07:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94506606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Nb3Qa1qQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195190; x=1827731190;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7X1k3MhpWtHPdHA4HGbNHVCAY96HaqY9gJ+glJpImtI=;
  b=Nb3Qa1qQoMVoJgIC5DwaTtSlByCrcbq4Uix96GaG9t46Edy7621NqttV
   +HDXdzNCeTWsI/2Br4BPmFQlJ+p+WBz7H2OyIv7gwCMTMlUaT/tm5C5bf
   qX7W5He/PmcidQ48uhxpWZIcaHao2qomzsYIMfYZWWLVBBsBhz1bnkG0i
   rb3KyWsGlEDQDc0AeSXCwK8muygHNXHm8CNa/Uoq/YuhSn2V+eOCzDa5s
   mdp8gR2ptXjB7E0G2cnCAIi+2ph4+HaD+SzIQaGAQQZ63EQeXuw3CJUCT
   1cZ9vut1KkJND7OKzZytnnN7jgah3h2cEyHp+V2haU1H9SMIahA7cnmX9
   w==;
X-CSE-ConnectionGUID: qDy2yGieQw+lX1StStT09Q==
X-CSE-MsgGUID: sNJC8nzlSoe7DGB/KGOBcg==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="67550471"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:06:29 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:06:29 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:06:24 -0700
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
Subject: [PATCH v7 15/18] ARM: dts: microchip: sama7d65: add otpc node
Date: Wed, 2 Dec 2026 12:34:53 +0530
Message-ID: <20261202070458.87970-16-varshini.rajendran@microchip.com>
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

Add OTPC node along with temperature calibration cell.

Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
 arch/arm/boot/dts/microchip/sama7d65.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm/boot/dts/microchip/sama7d65.dtsi b/arch/arm/boot/dts/microchip/sama7d65.dtsi
index c35f27615bc4..6996b694d3f4 100644
--- a/arch/arm/boot/dts/microchip/sama7d65.dtsi
+++ b/arch/arm/boot/dts/microchip/sama7d65.dtsi
@@ -1111,6 +1111,22 @@ ddr3phy: ddr3phy@e3804000 {
 			reg = <0xe3804000 0x1000>;
 		};
 
+		otpc: efuse@e8c00000 {
+			compatible = "microchip,sama7d65-otpc", "microchip,sama7g5-otpc", "syscon";
+			reg = <0xe8c00000 0x100>;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				/* Temperature calibration data packet TAG */
+				temperature_calib: calib@41435354 {
+					reg = <0x41435354 0x2c>;
+				};
+			};
+		};
+
 		gic: interrupt-controller@e8c11000 {
 			compatible = "arm,cortex-a7-gic";
 			reg = <0xe8c11000 0x1000>,
-- 
2.43.0

