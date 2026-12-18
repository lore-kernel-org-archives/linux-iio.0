Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605625;
	b=rtSqzGEWAkMpGw3JU1PAOMWgtcw0WxY+THx1FzVysJ4TvtUsupF9UL3Zoh1Z+++9Ebs/
	 nNpgcLQRGJ7TnnB4zqsmGdsKNqJOLeVxk94NvlGZ9TxtUTMq4g7WcQ5pWUE1DVhP6SBxw
	 jriNYlTWVNlKvz5EZoobv25LQAZRVvTanw1w6lNqg8tvf/rkcP73ln9wDXCXU37v4x1OI
	 CAmE0Tz5P0C73FB4oSYi702/ryioJ4j9j4b/ztIgqmG15HPxt7gnv5ebn8UyUvjdqtjhD
	 Fij7atjROT/9u8hiqhLiOiFOkgCFuirewwRs3bQ96NvHLkPxmEIpk/X5/X4DXlyjVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605625;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=vA5tqCDYQ48UVhETZ2f9e2yvSnPDvnwhAK640F4fnhI=;
	b=hMFQcwAxyJunh1CiBKrhpFMa6QjzWffZvoyawi1bTrgAsCxbfMsQCfP6L6nNFDHM6Rcl
	 ohYMbDl8t5F+3IomVyk0N+YPGLGN9v7Vh6xIP1iU+ePVdW0zjY2mJct0nyJrftIMV02Ys
	 L9nWA3kxKodIAGIjhdBKTS4UYp6Ht3JZgKcKL1jL8/OC+w6Nm9bMx7J1ZHcnz/pNIFC0m
	 09l/nUHBRG3U1sEr69cueSd+eo6Z6eVDnNQxuhwRKnVHWJZ+UUkVYc/WIwmO3sdZbp+em
	 2xrm3i+vsb2CKsHMl7DThbK5n3wguVG7KyS4EN5dEioB5LHYcqtD1tjxk1vVGTzB4iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nQ+pd7yG;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E68606A680
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 14:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E68606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nQ+pd7yG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4DA13C072BD;
	Fri, 18 Dec 2026 14:54:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4A9376044E;
	Fri, 18 Dec 2026 14:53:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 89E3E103C1017;
	Fri, 18 Dec 2026 15:53:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797605621; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vA5tqCDYQ48UVhETZ2f9e2yvSnPDvnwhAK640F4fnhI=;
	b=nQ+pd7yGtREHYl2ou3mdEnTYHT4c1ER7VhO5WEBjyarDcHJRi5/dHUwzTbfarv8O2M6CMJ
	YtGBSz/ZX0G46m8xVMSe5K4Txe95OurTYxyzewYRuLvzQAbgjoAgtWuS7h/d/d3QZ7tWUQ
	ZzI3CJrEiyh0hK5owNJ2iXfNY7AZ+TCaRxKceiYiJ1WAB4lR27Iwp857CE6ROC9vBcm8YY
	QHRHG+deVrPUwv4ronlfI2mq3fopYoENfwO9CjWyYO20OMlkqob25Y30kaBjD4KMFZbk6P
	kqOmgjju41iVwfQcYWLWeYWKDAmVmQf8cxjgQaD0+ivjdi2+sUMY9YUZyUW84A==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Fri, 18 Dec 2026 15:53:32 +0100
Subject: [PATCH v2 1/2] dt-bindings: iio: ti,tmp117: describe interrupts
 for TMP117
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-add-tmp117-notif-v2-1-7e817047dd35@bootlin.com>
References: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
In-Reply-To: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
To: Puranjay Mohan <puranjay@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1485;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=rdr43O6uOe7mqW1JWoDiP12qeKhRWXVRtYgySIr2J+0=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWSreryLZXh/9F9s8qmCs1MdClcft9bTtjc6si6W/7TjX
 pXF3ncdOkpZGMS4GGTFFFku+KeWCCw+YZySHjYRZg4rE8gQBi5OAZhIymqGf3r3jCfEaUS1RqU0
 /5q2Lt3oak+c4gyr/S/rlGv65x+dupqRYV+Syylnx6avrma9yVtqmStfaLB0mYc51VZl3F1n6pj
 DAgA=
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3

The TMP117 can send alerts when the temperature crosses a low or high
limit. This triggers an interrupt on the ALERT pin.

Add the optional interrupts property.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 Documentation/devicetree/bindings/iio/temperature/ti,tmp117.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/temperature/ti,tmp117.yaml b/Documentation/devicetree/bindings/iio/temperature/ti,tmp117.yaml
index 7fb3e68207919..f68c79ce6f92b 100644
--- a/Documentation/devicetree/bindings/iio/temperature/ti,tmp117.yaml
+++ b/Documentation/devicetree/bindings/iio/temperature/ti,tmp117.yaml
@@ -30,6 +30,10 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    description: Interrupt line connected to the ALERT output of the sensor.
+    maxItems: 1
+
   vcc-supply:
     description: provide VCC power to the sensor.
 
@@ -45,6 +49,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
     i2c {
         #address-cells = <1>;
         #size-cells = <0>;
@@ -52,6 +58,8 @@ examples:
         tmp117@48 {
             compatible = "ti,tmp117";
             reg = <0x48>;
+            interrupt-parent = <&gpio0>;
+            interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
             vcc-supply = <&pmic_reg_3v3>;
         };
     };

-- 
2.56.1

