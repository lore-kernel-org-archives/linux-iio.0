Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546849;
	b=3uNNhPNqzhlnfecozxC0STQ7P0WkiI/oAVuDAuMVgop/J5IV69Il4hpMsuzR6q2LFPL6
	 BxbhpU3xTEgsfXL/RuKc4olIw0q5uazXmkrx3+ZpmSFwQYBDvX/tVNzoYRLWLw/vUM8Io
	 mtACjpEyRwcRuTR0DMwhUgT8YUt7wPfXel5tYcbx8OfbwshJi5i/L69nlojt8P05mzI/J
	 Hb15J1NpAsFEVuAJQ6fvLXIco4/u1to7BUC8zkP3vjR/sAPoGv3u1z1eKWWQ0bQSKEnyZ
	 Imd9CpaPAM78L0Z/+ilKQ+lCfUL/A15jqN0rKA3HMdO81ch8F5doY4miRsSumAiwGIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
	b=Ony6OaF0OoVl0FIPIrOuNMbR3xmMghBIXLl8eZ16B1GqXBDZBtL0lUHsp0NpAMBTfwZl
	 oDAE+UMHP/+TR89q12Qrwj27U86pJA3nbmuuegGxjsXJl2MaSiPScwa4qJxFhpllsxkSw
	 AqOFNKSt1XNg65A25urtuOFFRbWsG5ZIC8y5yg0/hLob6V9mMCycwMTBrAzMvccK/EDup
	 TkUfGf7V9VfmO13YuAaAedS1E4U1qTinJi6bWKBU+EGVkgSEkzKeWJOQYCP+QdOrv8pdh
	 hwcWe3WVT8AHwNCAGDgwz8ysQNMBQvSo2Xl+tfl3iujXi3qLsY4d69eehuh3FIdrs6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73391606A682
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73391606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56b64846dbso16849266b.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=BGeiJ8Mpqp1XEEl/OtC6jZAXvJW12yYKXDTQBCkQCRuk8BgEbWeG2d+9h+J/LjbSQ4
         36hHOfc+2PqwLMqYXrtISgAPBBe1DJ6WiScXYRa6ARuHypNds9CcWvjXOB5Q9UEgRISU
         BG9h1gbIY6TS1NR/iT6z9/H/AtkTqL2KmS2e/1TZXPK2RIfD37NEfP0hWRXbS8F8p7JX
         FGon+NtB4i3AbODy6b2jFr77SDjlcp/JxBAcV8hutE1dT09Ci1EA/s1Iz1DJmu23uiwZ
         FDNsoPzn+undTA2w4WEf5JWrn+nHO3SSpno6bD1p2pIFmJLSN9xXL/nJr6XVdxgcskPm
         Ig6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=uiNOuffFqDC+wfc/loR4OdRMn4m6YvMjMQGEMa4EGdxTY2udW4brX4SKsYFuI5Psxz
         ftBtO6ZIU/P0nynLyeaCC5CxvQj35HxdZmTFhAMwWMESH3Hc8Yqk0UgEa1lE0SNrQyqF
         42zhtYzAZKPVE797Dr2kUoCdsXovJmrDm7cjKpeCJDsNTfZ8Hhvs4MF3x7tgGn+WkkkW
         /BdUFniQVfs9vjGoTjHthtQ4ZuemFMVUnPRsJV9lfs8H5JJjkMOn4StUBYDHqMrE8zuz
         EIxxssaJrrNF/0FpmsHlWG+ZwkIU6img1rfHqwSl81gbNj/RwtnnRIXyDVtpDsngj5so
         DxKw==
X-Forwarded-Encrypted: i=1; AL+hErFTXsdlAwf4bSUPlU9cIwsSNWD7pKCiYyeKVOif2ivck7iVYhzQCDZaqZxyzzirPkqL8Fbk6n9KrJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVSJgNHsbFhJJvh2QDUrkC2AFEfduKcixikWaEvHp+yON19NBb
	Y6DhElnlKiuuzfbfPxhcDIbSUOvMU0qCbi8setsn6dBykIZEiP3E1uGSdXYwke5TaWA=
X-Gm-Gg: AZFdTZdA3HIZO+S4chgM/p/KDS5RZcClDDYlZ3KgQRmtyDLSKrGgjqOijl1g1vawX+a
	X11XZN50Q9hQhTZS0zL8DKMovKEd7Bex6GTJ0fmboTNEt53LmgRrJIToU38/lrWdLPysuVLIhEy
	UCe7lKW6TCIvvlGGFo5X3WXhglhNftswMSN1sq/JBRN1miuo14SAbgZ4auM+8kv12BUlUhKUNzi
	97Dd3KJkICHaf6TlsjNQAP+lm7y0+bDFdv8J/38siv0NSH8EA1sa+ElS3MhflnZrCiZ430PTHWk
	u3/0ENOrtxKDS/4F1qY4Y1LJAxori70ZmUtNsVb6TD9oOg3zDOzjjpuoyH3bEIFKtOl9JdkRwuk
	TEtKH9EjIbdY19hPMgdBRlxK0UffLvUK1PhsPj7TFvrmsKFHh5untR1wlolZP0v2FsQFgrRSyDW
	4sDojpun8brUEQ4CGN5hTKXNQKgRG4IovbFRn0hVs0GBSTnpMgNZ07lKF8q9bcMRGeP/YGAo8gs
	+1/ns+psVq3NL9Z7uEJ6LcF3d823qRMpcuFOzLdHdqu7ijLU7ywVPAwX0f2djORl1MCS5unv3ve
	gxCxb58hbyquA5au0i+m4gqszJoCPp6MG+dqWIHcUutnT2rQ4UwihTSm+EyIFb7wJCBviHzToD5
	FbkU9g7uMmCFX40HA602nJ1yi/6x9MKkRedO32t8=
X-Received: by 2002:a17:907:7291:b0:c55:a2bc:f847 with SMTP id a640c23a62f3a-c56a3071b53mr254688666b.0.1797546847989;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:03 +0000
Subject: [PATCH v2 02/18] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-2-662d53412758@linaro.org>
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

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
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
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

