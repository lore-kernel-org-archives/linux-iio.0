Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546850;
	b=XxqU82HPglClKH7qJukYjpvb5CBN77xSpQtQMtI0BOrPqpjoYRiz+MLnQH4yVIadBzBI
	 Z+p5O2j2Tw7s/Eegt9rtcQwDbLO4fnx2la0r3+PDhh7LegkpVMwWXZqLZgfiVCabib7pd
	 tUtkCIZDFQHU3f7Dk/jMXiO4pZwQ/CKp+7BvITHJeguyf3YKrMpp1qUPhdWD58xsRwHV3
	 yHVN070sShxEIt5OiaeZRKn2ThhBXi+WkPukK+rJSOji/AHYqyWABlKwK9fEVcY7w6leZ
	 ZZ1AdwNjlx05aZDnZ6j2iZUJVVNy1oA4BWeazlGGxLXbCHqmjNSAbOqAEwVhPKlxmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
	b=KTPlYbbcWNTXw/o3dzjgyWq7CsALPcy5RGlafEj/Zckz77ccxtPZx2/TT62IfRykV3XK
	 Q23HrZtx6dAyO2iUyIF0wTcMn12oxk2TuK65A6W1SmMFQUkASay7/qCuacUnukwPQ32nm
	 hUvpMr5nXDQQ51ijdmUI0UScWR/w7GpYU1kx8co155ofXs7pH5TXREQKfLQv4XzB55g3t
	 e5bD1zlLiuz8LZAQFJcp3PO1bLVhr7LYB56fXBh1gcGzlgv8uPR9TVu9z3X56RndlFAvc
	 ViiV+hbL3h1V8zTc9ufsPdERD0nfLI2veAxAyQH4RG25BZkC1ZQJUEi0ntKAhQhE4xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D404B606A33D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D404B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c526cd606f0so206966766b.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=nzCKYlnt6fmOVk56GrTeJMWvkYhzvfj1GZdT7FFDHRhxUe8dJs+fFKb+VFnG2q1cSY
         dI2yVD5Zkcx3ulMbd2n4TCXVio1iqobUbZVbmRt2AiKbF6gxO9lFYpdkGcuT7nzX3M3X
         5V6693fCDJ5wMYjYeLLX+WY4r04IJsFo3Igcuz+xIwK4MyqBsH8vAFoJK1t+o1DMnqk1
         yrEmGrF7my6qYChfFc226NIy+4BJd0uNY+87TVnJwuBGhYKSRSi+4hIYK3fzD6QLSkny
         hRi4nAJVI2Z/i93Y0iFxAlyCa4KvHYVtn876Q2og6lReJ0x0J4YfhWEasF7U8nA6QyTC
         d50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=wV1IZZ/PWVZVogm8sCJZX5n1TgiN86bZZShwwsX8UwHGel0SPUTfRKUIxVwLUZZTvl
         4MmEj5Z5iinejM41AwO3nl0oOS9CaAHvX+l3ib8yTJS30DR0xdkySCxeTFkEHCTkRQW8
         wieAMQuHo5C642p/DVfGmClVXAcBWkCSkhgQtWRKrGf/4RwpVe98Vru/OViCxvs5OVyl
         eEq8cUDYm87MeVZxdzevq8ZEcp/KBphMfsk3/mbNqxQ3ImF66mtLav+U/tVuR05zONx6
         lWr4FxDHiZLkrC0WdeWX65WYzC85bOX1v7/9KLCqdvXupWL3HL10DYSqDr2lJiQjwc0f
         tP7g==
X-Forwarded-Encrypted: i=1; AL+hErH32sXQe56Iv/ciW34gaulexnwIrtSduB071GGYTEU3Opton79KkuW9Gi7bSLA6xAjGJ4G+AvoTnTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN1PS0f32KLXJXDKs9lb/asKIUQ5X6Z96M+3MWZ+zMhLQ39RYR
	AywX1c4JlQvUqSjZFErN0QdaQbxrjDZNiGIUYExHj+gbZMXgvEJ01OmX29vnqMy8KhQ=
X-Gm-Gg: AZFdTZdM+avQ85w4bokCGTnDVlk3cpvFcVCx5blqp2f8SmLxqxEiqvW7TM5Z8nwcvt8
	fDy6t+/b1Oe8ainTG0NPnyozdJ7TZZF8XuG/z83QPNyJQHNC/Uo4W2K3rEL3WT0jrrGk183aj46
	aqHitaQf07B88Dfa0a7oZ4DkEFYsUmEj+6fo5wgiNyVIM2Mhhuc1odAbVtYak9vomdoan91GsCB
	ohNGpTqVjdUOO9fUaKxwaY8a68SD6dL8EaP0cCNCWtaHRKO43LkrkW5AP9nH728NwHTchtFEd1Q
	m/hnBYrK2FPSfuSaD7SfEV1sau/8TTdMQlxoJ2Zb6AyRCo6//Ex4w51yztu6Gs4v2+stobAeUMb
	GbEoHI/gUwX/4kGs8B+vQXuJ0W4HT4E/KYnlnkHeecKTg0gg0liy6hbtdKyIR0flz9SkCaCZERL
	t49ULL80EhjrDWgeXB/g/SQMaBLaRdKvLbA127zVMF0PdqOpqpJv5pQ09gotQx1RsEvQDKyTLuI
	KCqsI9wAFj56e4EznDKYsp1cqivCdfz5rpGaibrMaWNAQphQppLMTPQuptZ8NNow4GCQFw1aPQf
	9bhDeGBmUGrr5oSe+wLdmLJhM6SkCZlclREKTD3Vrysj3MoFjzT+Sl+JrS/tkZ7pm+Dm4Uc+l3o
	Jfh0BkcNCYc+NserJi+OuFNRad2Sv5rOOmzPF7Qs=
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id a640c23a62f3a-c56a3789da0mr227986066b.49.1797546848454;
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:04 +0000
Subject: [PATCH v2 03/18] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-3-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
index 62cedbbd9d8c..625b01ceaa9f 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
@@ -25,6 +25,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg11-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg11-regulator.yaml
@@ -64,6 +74,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -77,6 +88,24 @@ examples:
         vinl1s-supply = <&buck8m>;
         vinl2s-supply = <&buck6s>;
 
+        power-monitor {
+            compatible = "samsung,s2mpg11-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@1 {
+                reg = <S2MPG10_METER_EXT1>;
+                label = "vsys_pwr_display";
+                shunt-resistor-micro-ohms = <10000>;
+            };
+
+            channel@10 {
+                reg = <S2MPG10_METER_BUCKBOOST>;
+                label = "buckboost";
+            };
+        };
+
         regulators {
             buckd {
                 regulator-name = "vcc_ufs";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

