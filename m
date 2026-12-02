Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195113;
	b=CcHldG/SeT7KxQbjuukfboAkgQwO1d1Gw/G7whRWwaKD6GChN8mJfg67pi9lh/FG/IE3
	 1tB1Mj0aDAI9S6Gu8w426/+Gt6ryvIKYZRa72RZoAAhT5HBU2okIIkccnwGgcR2tUrLiJ
	 Eq15Hr1esujG0o6m2G5P92c9PS/xoLbL968Sx+sTXiQ0MXffOqFB0ONUOZT5yGXqoLKVZ
	 8xu6RjyAmeEKy6OLr1yc8Zvqm39pw9Gj16ApXsCOPZd/cjxRXTvo5saMc7rr+uBjWStjz
	 phlDPC8tvtdWEQyrF5Z1OBZLV0TtMFhX+m+79SSTyCt3Db05YTEdAgquuRwR5JMluGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195113;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=AwTVS/SH6b/54wozkryHokhHVqdXJ3i5quNm7hSCIWc=;
	b=biY3UHqUTnOSrToUxZR1I5BWoHQ+Ck4+Y49McugqwhNqT4cxrCuK0NjK3RlY5/vLN7iy
	 fkk75fdmtGJBunqbO0cfszqIKRK8mU3ziE0CtHjiVtESWEb1hj/3pdFk5k5Px6FXax3wc
	 WC0XUBsXtwgeL9eWI0uJYXs4sfXvenyEgFaCSBujPDj4dAWvKA4LeY89NBfNncrBY+dO4
	 0hG3GMGoAegUmhctJsalZjYtLuyE+0J7PqOyLfC0gjeefw4tvd97gnW+1I4A1N4yL4RUA
	 YZIo+blnwvbgxLwhOKXN80/J/NmxH19Bu81R5o3J97rmGTdwAXNgiT4aE2piN1d4ung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QHWSgI9V;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5549606A322;
	Wed,  2 Dec 2026 07:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5549606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QHWSgI9V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195112; x=1827731112;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Kh8F4Bnx3zsk4UU0WNfL0aaFSZD9bg6/DVKxplv1T1s=;
  b=QHWSgI9V1abMSLpnco0QfEfkHM+0MqUnbnYeNpy81DBn4pJbcD900+lt
   PqzHA5xTQArQ2wQs4GOmKx+yJ0zUrTsyG9BgMD2u+68ldOjTnmtImlUXq
   +JnmcquvtYle2+ZITjniHfTJOncXbph/smIvXw7wOGriUyn2XlagS5nRL
   iEwPi08PO3Gn3g1prv41JASERXISu8WRWO9AkWTht5k1DfmAXXfUJXQNi
   bCMvQafi3/gazxvCtbD8e5U57Aaa5p+VI0He94jzYoC+TgbVZxy6ss0BB
   Z8JSYeBbX+Opzt8i31qUJjrNVpVodViwyKFk77aH2FX93PZ4Puc8UGaWr
   A==;
X-CSE-ConnectionGUID: qrkSUqy4SFCQGxn9hRmq3g==
X-CSE-MsgGUID: 2NM+DBWsQ+i/3JCq/6dOYQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="67550360"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:05:11 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:05:11 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:05:06 -0700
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
	<linux-kernel@vger.kernel.org>, <varshini.rajendran@microchip.com>,
	"Krzysztof Kozlowski" <krzysztof.kozlowski@linaro.org>
Subject: [PATCH v7 01/18] dt-bindings: iio: adc: at91-sama5d2: document sama7d65
Date: Wed, 2 Dec 2026 12:34:39 +0530
Message-ID: <20261202070458.87970-2-varshini.rajendran@microchip.com>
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

Add dt-binding documentation for sama7d65 ADC.

sama7d65 requires an individual compatible to address the differences
from its predecessor sama7g5. The main difference is the temperature
calibration layout and its handling.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
---
 Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml b/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
index 4817b840977a..b1d2416013f4 100644
--- a/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/atmel,sama5d2-adc.yaml
@@ -14,6 +14,7 @@ properties:
     enum:
       - atmel,sama5d2-adc
       - microchip,sam9x60-adc
+      - microchip,sama7d65-adc
       - microchip,sama7g5-adc
 
   reg:
-- 
2.43.0

