Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195158;
	b=ihvxyblABxpp+aYU2dauIUIjj0RL0lpwCdEMmzQ8lHEVE4tX3rNoDCG8+zx4aKFqPYMb
	 rS1NETzovOgK+3IBCjXWHQDTN4tIZbjF2T9WdtSv0IyoeaCz3dBnR9HYXH8d1gs5KanYT
	 92AN6dk/H5rM0Qc4zX9Nw7iGJ3XLDl53/bPK/RVc5fEOWqg9AoLWB/GWEWbrNhwORTzXY
	 FuWOJI5k3LlEGjwTPnu99tE2WNivbhpuoNcXHYZ91q7lzzEDvI9LJ7YFr9DkUgvgMafwV
	 MLT71SrRqoyNL82n3TzBz+5CjU14goaiS8IH7be5Ng5YSJ9mzOQURQ7XAWQW04I6F7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=GMLkPm0hWgZNCzymdPbZka6BaMwXwCjvSt5yPt5EoPg=;
	b=bQmREYsbLqQJ11Gu67s8LxlIpv+p8UAOVe6iOtnZHUDsGh9WwrC5ejS8SdEV+A2JlI0m
	 2OTaHHMqWUJ0NFnrZmONnFjC5rkfVJ4JqSFc/Y7ZwnddyuW3+oX6CcsaF1xvAUkhUKbCW
	 DK+pHZ60CeWy3CcIWjIM8zBlNxJZt69ndzqHUvlntSSCD9xyqu3C8AchOOxhmTXtSd28p
	 gM8ZMjZ/29bqWXjH1NopouygCTRAyg7x+yOAgUsbATThPLo75R+2qibUgUAZ8maR71QEr
	 Kggwsrf/AyVxnIY91fh+Nkq2AkjGkRY222jxxS/F7N+Ms6BGnS3k0+DbwGQlbXy40Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=tWk6Dg0W;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1518606A323;
	Wed,  2 Dec 2026 07:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1518606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=tWk6Dg0W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195157; x=1827731157;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KeXxo8YZl3kDY2h/GaVL1WYpizlXwu8GT34wNJtLAJo=;
  b=tWk6Dg0WObmzmn3zlNF8y3eollxaDdW41L2DRX7XJQjPFfuVR7Hh4osg
   T7k61UTYEmoFJK04hg15ItuCoQY5FBFoCjehnvh2W3/evduThgZFbzd7w
   7sLAScsyQWR4ZMLbCB9hCWZT9UeAcRrI3G9hSQNw1nTFYYd0N8Lubmagk
   McximM0vHGWt/JOBW4I8+hjpa3Pr5t52iV58e6KMd9SdyJuW+PkRGqKXe
   nhIy69SwQryW+73BpFhJXXJP1QBuMyaZtlmuPgFtOAzwdcYIqikc7U1JC
   yO5Mv1dUAR2MTxq8avl8Xza6W6tyXZ4JlyP/i5ueJ5jvfLYRAgp2Bn7ee
   Q==;
X-CSE-ConnectionGUID: yG3vE8p1QrGM8EHbNS8Cww==
X-CSE-MsgGUID: RT3SIPAhTcOYrHcKc+Pb/w==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="66350599"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:05:56 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 00:05:56 -0700
Received: from che-ll-i67070a.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 2 Dec 2026 00:05:51 -0700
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
	<linux-kernel@vger.kernel.org>, <varshini.rajendran@microchip.com>, "Conor
 Dooley" <conor.dooley@microchip.com>
Subject: [PATCH v7 09/18] dt-bindings: nvmem: microchip,sama7g5-otpc: add sama7d65 and dt node example
Date: Wed, 2 Dec 2026 12:34:47 +0530
Message-ID: <20261202070458.87970-10-varshini.rajendran@microchip.com>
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

Add support for sama7d65 and a dt node example that shows tag can be used
to reference a packet stored in the OTP memory.

Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
 .../nvmem/microchip,sama7g5-otpc.yaml         | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml b/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml
index cc25f2927682..04b44660554e 100644
--- a/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml
+++ b/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml
@@ -20,9 +20,15 @@ allOf:
 
 properties:
   compatible:
-    items:
-      - const: microchip,sama7g5-otpc
-      - const: syscon
+    oneOf:
+      - items:
+          - const: microchip,sama7g5-otpc
+          - const: syscon
+      - items:
+          - enum:
+              - microchip,sama7d65-otpc
+          - const: microchip,sama7g5-otpc
+          - const: syscon
 
   reg:
     maxItems: 1
@@ -48,4 +54,20 @@ examples:
         };
     };
 
+  - |
+    efuse@e8c00000 {
+        compatible = "microchip,sama7d65-otpc", "microchip,sama7g5-otpc", "syscon";
+        reg = <0xe8c00000 0x100>;
+
+        nvmem-layout {
+            compatible = "fixed-layout";
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            calib@41435354 {
+                reg = <0x41435354 0x2c>;    /* Temp calib data packet TAG */
+            };
+        };
+    };
+
 ...
-- 
2.43.0

