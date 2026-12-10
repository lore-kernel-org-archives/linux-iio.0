Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943571;
	b=5P2nIY+yhB7f3G33A71epWt+v0mSBNqyTfq2leAYIRSOxHgvXc1WxAUZciYEj0bt+2Fn
	 WXpvWVc5uo40iURYAQVcrPykJUIgIESbSw/NMAkMqzQAHnOV6t7kFzKlRlIwiUO3IG7n7
	 88s7wmIAYU2PFOWay9wiBdpBHdxgIRAepWXJspqDgMl/I+xtfzsvzncpBnqskeEKJSS13
	 1UJDlgYGDtl4uos6ISIwubNJ7pABBoh8aYy5BnlQ0rErmpf7ZRi0c8qRuOq7detFXHz/O
	 vhr/kKJI2+1ZG1M6qVkQWbHcqE7ieqFTlY29T/JiMigEFwKGj47vX70mHmmoik6Sogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tIYF0ijS1I0PHb+LYup3Xo7oa9q/PxuxDmTmdqs8mxM=;
	b=0f01ZZVkHujrfQ4yyc7/AXGW5ll2qph1rIfoQlQAEsVPy704LVQa9pUaYW37PkkyuFSM
	 ecnHwluieYsXf2Lfmy93vSXnqob0UQwz6w6F6ZtGyBp35nxUK0q007YKNBlX3uVK5pHl1
	 +epN3oBjotCgQQpg/SCkrAQaFq0lAy5k+DY3zBpvuzlU2xMKCbJFpQyAiULW3y6+yi1lm
	 mlULdHFPyxQEPzH+sxL77F9Jg1z9XofeTHYe12b7sn/QCkKv2oFN01xkEwNEohKpQjKxK
	 SgiTUvCMo4KAsWwc4cWWeeXCeV6JpjrKIu6FCu/Kv30lCREkbpLZBaGZXw5qTv9vIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OP02UOQR;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE01B606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE01B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OP02UOQR
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4d198f1a591so83659b6e.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796943570; x=1797548370; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tIYF0ijS1I0PHb+LYup3Xo7oa9q/PxuxDmTmdqs8mxM=;
        b=OP02UOQRDUDbDDwYVzMqaaRPJneaL345e0qVGKW/zKMh4/xRTu/xarxrJoa1u11Zb1
         gJHEMQRTDEml4xhuVxj9PXkOGKqRhcxQQUpO7HYVy/cMLEChEpYIOi0dxpVd/i95Vv8n
         mxQexoDp8iOAXbou+0xm9CjqaUKKae/2Jte/NuLqlBQ88V5Elh2HUZ10sbsaJ0BHL+FP
         wY/97lPuFPmzJ3T3Rf5hN9u3eDbV8NrGueEa5Y0do5SZqGwUxRH1yTrOG8af0yeJHORF
         Wc/L0c8tfGrr3SyN4LZyzoshMeCMx92u4Tvctq48IGPOrJiNKSSkTuLhi3nR9k++e2gl
         5ijA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943570; x=1797548370;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tIYF0ijS1I0PHb+LYup3Xo7oa9q/PxuxDmTmdqs8mxM=;
        b=FKRML8nppo1WpjsPppVrGkLnXRwSffojq46e6zjlN3/bgWPumVMXRfGM4RYa6Ua2Qv
         fu6Ujq6irruUKOd9h9C2w3jph0StwKYt155esidMvjjLq26Bj+JNFOrLolQApJSrs+me
         P8b54exF+OtdU9iPQtdXWR16CRqevvCXvFsRJlPFcwElK7Qo4F9gTS4m0oBRIMwBhsJ6
         zBfPOQzxOOWGyrX1DSPeckhpqepAFUNdxSpdkGhlxGEArvS8n5DqDaDDmZiRXh0rpuAH
         BfkPa8WffeiyE5q43jzmDWg8JxK/xO4zo0UPvyHmz6fEmSsPlH3w0IjPSLPcYyVq5jdJ
         3moA==
X-Gm-Message-State: APuU4Z+bx8TBuYajIm9JGolJNuR3snBn8jEjLLPs0QMg6zfaB0ixKFUE
	3LYEgv8Ts+w4CHs0Pd/NiTKEyCfiC6CfXxdRBCzCdOcfOZoR3pbRngWFHu8Uzi40S9s=
X-Gm-Gg: AZFdTZe9dWqJEzEA3Y0NOmoEAQNIxTlEgjYjdn/5Z9gtpqRs6pg5IvDayFTqoZNRti3
	PHa54Ll/vzlhZgd2eJ43BajIeub3LZ+cVdMkLQW3w+1rJ7McFUFNrmg2xpcpz5ITBHyWpTfjgnx
	PTuCbt1CTrVj3J+EAIOLOBF4EDTPJkLjf6LUEft2CmWzfWEHHcAhvvJOPO95srL2ateko/udhFr
	Z/U9ho2jt1rDR1uBzP1pyhfCiLx5Rr69Ndj0u1/Q1+ub+TfZ54CwXLrlVeV5lgYjgL6+foNGIhI
	V4eoMZLYXgmWdv5mvxm+dH5rBYtoF8C0B3ruv+qs1FEswZA9bDVJPZM8b3l2kbtnsqOCw6TyDer
	TNYNa4jeUjoLhsiuJPp570uQiO+Jk8uvK8SdnfCGchRyUcuagRhSEMzCDOgH87SfoTiwettoll0
	zJaOuHtGtEsZ5VWeQA9h6Fk2aVMVBljHdVaUYOizEeDigsgQ2+aihPtZLq/xGdn084KRgwTz/ya
	TdRL2aBNqgHZ7EDdS9Qwt3ORXNjrVPjEtwmvytryG2J5QJ69YcwfDcPD72N7Ee+yp5X0et6weQG
	qXKfEvr7w7kM1kb3tZChz0hFm2/wEJ/xow==
X-Received: by 2002:a05:6808:1782:b0:55c:928:69d1 with SMTP id 5614622812f47-57fc62f3f20mr959510b6e.56.1796943569909;
        Thu, 10 Dec 2026 14:59:29 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc91b2740sm263546b6e.1.2026.12.10.14.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:59:29 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 16:59:18 -0600
Subject: [PATCH] iio: adc: ti-ads1018: fix data-ready trigger setup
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
Message-Id: <20261210-ti-ads1018-drdy-setup-v1-1-02c64639ca73@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAyA4VchPdtknUSmr2I84FqgHJCsw2gI7
 87Q43f4/xVMkorBrVohyVtNX1MBnSqIQzv1gsrF4J2/kCeHWbFlI0cBOfEXTfIyozs3dc2BYxe
 uUNo5Saef3/f++NuW5ygxHzPYth0YeUeueQAAAA==
X-Change-ID: 20261210-ti-ads1018-drdy-setup-03744d8dcf89
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, Jonathan Cameron <jic23@kernel.org>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3643; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=aeUf0mh9I+bFZp7Ol4U6ZVNzVXUqqW/RcRD2ve/RR+0=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGy7JuTiroS2sCMChquDJX89584s+YgABzWvMO
 Eyfr/sHFluJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxsuyQAKCRDCzCAB/wGP
 wPRzB/4gAcGb3iaNcjKhSKg0SIOSakAvO5q9BHkJclJ/yOIc5FAxdHZzewX3j8JM20JEWZkOZOZ
 MC53/9oOIIbtgGLGqkOS8RrMUv4wMH0wj3RxIaYUEnEioC4MLSlssrLduEu8Ru3TKcRUzC7A8yd
 qLc7VS/lfaUROh+w+954VpiDgHtCo60SNw1nTR4VbgsuLQIgpTUv33nNjbVmgYckxzs6Z1BF5bc
 CoYGYe54wMFm/7+qNKsV2TWLP80iqXCZfvCvz6RNQtKzLxbEaPRArujmMG2eKi/FdSB382pw6jE
 rWsgqJXJICY1NRLG/iXPC20lSp+k0un+uRiWfEN//ogjTyok
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Fix the data-ready trigger for devicetrees that give only one of
interrupts and drdy-gpios.

The interrupt handler reads drdy-gpios to tell a real data-ready signal
from edges caused by SPI data on the shared DOUT/DRDY line. With only
interrupts, gpiod_get_value() returns 0, so the handler ignored every
interrupt and the trigger was registered but never fired. Only set up
the trigger when drdy-gpios is present.

With only drdy-gpios, the IRQ comes from gpiod_to_irq() and nothing set
its trigger type. Request it on the edge where drdy-gpios becomes active
(falling edge for the usual active-low DOUT/DRDY). And if the GPIO has
no IRQ, skip the trigger instead of failing probe, since direct reads
still work.

Fixes: bf0bba486b5b ("iio: adc: Add ti-ads1018 driver")
Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 36 ++++++++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index 8f2d03eee77b6..3bc4af9ae83a1 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -577,28 +577,44 @@ static irqreturn_t ads1018_trigger_handler(int irq, void *p)
 static int ads1018_trigger_setup(struct iio_dev *indio_dev)
 {
 	struct ads1018 *ads1018 = iio_priv(indio_dev);
+	unsigned long irq_flags = IRQF_NO_AUTOEN;
 	struct spi_device *spi = ads1018->spi;
 	struct device *dev = &spi->dev;
 	const char *con_id = "drdy";
-	int ret;
+	int irq, ret;
 
 	ads1018->drdy_gpiod = devm_gpiod_get_optional(dev, con_id, GPIOD_IN);
 	if (IS_ERR(ads1018->drdy_gpiod))
 		return dev_err_probe(dev, PTR_ERR(ads1018->drdy_gpiod),
 				     "Failed to get %s GPIO.\n", con_id);
 
+	if (!ads1018->drdy_gpiod) {
+		if (spi->irq > 0)
+			dev_warn(dev,
+				 "Ignoring interrupt without %s-gpios, data-ready trigger disabled\n",
+				 con_id);
+		return 0;
+	}
+
 	/* First try to get IRQ from SPI core, then from GPIO */
-	if (spi->irq > 0)
-		ads1018->drdy_irq = spi->irq;
-	else if (ads1018->drdy_gpiod)
-		ads1018->drdy_irq = gpiod_to_irq(ads1018->drdy_gpiod);
-	if (ads1018->drdy_irq < 0)
-		return dev_err_probe(dev, ads1018->drdy_irq,
-				     "Failed to get IRQ from %s GPIO.\n", con_id);
+	if (spi->irq > 0) {
+		irq = spi->irq;
+	} else {
+		irq = gpiod_to_irq(ads1018->drdy_gpiod);
+		irq_flags |= gpiod_is_active_low(ads1018->drdy_gpiod) ?
+			     IRQF_TRIGGER_FALLING : IRQF_TRIGGER_RISING;
+	}
 
 	/* An IRQ line is only an optional requirement for the IIO trigger */
-	if (ads1018->drdy_irq == 0)
+	if (irq == 0 || irq == -ENXIO) {
+		dev_warn(dev, "No IRQ for %s GPIO, data-ready trigger disabled\n",
+			 con_id);
 		return 0;
+	}
+	if (irq < 0)
+		return dev_err_probe(dev, irq, "Failed to get %s IRQ\n", con_id);
+
+	ads1018->drdy_irq = irq;
 
 	ads1018->indio_trig = devm_iio_trigger_alloc(dev, "%s-dev%d-%s",
 						     indio_dev->name,
@@ -619,7 +635,7 @@ static int ads1018_trigger_setup(struct iio_dev *indio_dev)
 	 * to keep it disabled until we actually request data.
 	 */
 	return devm_request_irq(dev, ads1018->drdy_irq, ads1018_irq_handler,
-				IRQF_NO_AUTOEN, ads1018->chip_info->name, ads1018);
+				irq_flags, ads1018->chip_info->name, ads1018);
 }
 
 static int ads1018_spi_probe(struct spi_device *spi)

---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-drdy-setup-03744d8dcf89

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

