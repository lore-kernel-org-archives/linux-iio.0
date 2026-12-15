Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=2lHBzLzmnqc0vKuZvUOlXcYXJZhYDayqtATTchDm0HseL0X7ovbT3RzbshhgQ/POX9Ui
	 96ZECuaB1RZh8h6xIaZYciXkrp5T/5DJJ7moX5pDdVFL4pgBazwOZOUdlLcG1zRoCzCdW
	 x3OU9cwbDc4nFau5+zTD8xhNxwRGdqxmdrqm52whLC6be0G9gzC9iMaY0PRATyiWiJal2
	 KuLvtd1iUq5cAnTup8CQP51uur9p6xBZtnvVBLFE2ppHAmxXlAldr73k5E86mtLhBPYlf
	 HrOX9nWDJkyAyZ2lbVE+lFsH8dxSnS4Pjw1gE36cvQSwU7GcI5ODcE7AKn/mVhpalZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
	b=Q30u0LZWBlSS+nPZPJAhOK8UyEMLtkyrEWAWO8NCeFeEP/q7krsI7ukaKOads6epXSkO
	 Fz1AZZ1U7lOqPtXUiWH+Cj8rWGL7x6LaYd03oKQs7aH4QWW4aZeMIOLqANyq7/r6Hsmv3
	 92VuOBandeFRQD0IxyU+zNtBWdZuv0V/1ZDV5+N1RCalp/ax9m6dZd1z5VEuTNL5Jm5zZ
	 RZX/UP3H/QA4djzDJkYhWswuePydywON3sM+1LzNtFzrVilXqp95Yj+H+uYiiteWBOZI7
	 67S4qMDAdiIuc8yjfbWDT/O3JEsideWQVFxYStaglT9cXDZtCJQRKmkqa+AbppQIQww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DDE606A33C
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DDE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso172054766b.3
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=V6YQFlf5Jg966upkSkiqGfcjGQ9AzkKVvbyYBU0LvFibGbWYua1/aCDZi3Rg1WkC7i
         SvVku30DlCjxtWSYtW471esMEfQ+RTaqaUfNnPWCvoIEMSzSj/FlclZTarAByUZw0c2K
         KE7gW4EuZc8iXKDfDsgwuAgUl+nAElvbjZ6bnlqLo7YkMmT2LdyiNnPMNaET2uyBOrz4
         xXRtH2Drs4yxeWR721D0ZOoHN1vyJ+IyIGSAcxOxngfGO4BxxXmhq6t2KDo5aPTZqbrB
         6iwbvubeC//0yB9xB52pVwpXCltkRF5MrELad867vMOt6pkZBHhrA6HXIqfGvZXUUYrY
         eGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=ji3FgPYLxa0ptSXQcYee4k6rW8Wkm9pXwZ0ESJn1uI81uZttT4XpqXDuN1zFG+yflW
         NZT2szGWjJw9ZnFyO3cxnJxQ6L2SN7/Pu0ee210Mz0oy4d8BNvInu0r0rFgifZ3tVD8C
         pdZluwznj4vLzMBObHBQRsGv4oPVGmKlfGG81x8DYU9X4meAfVUzxq9YyXFCVqNJYzNh
         Nv0u8JW/iMSkmYfWsDn5pjf2vbKIW5pzpOSTbZUjm+AAjfySZ7rs594+052C6wXNVxVc
         I+a8o9nwE1Jf0BzLgP27rUXTbU7fzjwRBi2kvc/AjLdPzJHxi27mBvSN4FDlDpg5vsk4
         h6TQ==
X-Forwarded-Encrypted: i=1; AL+hErEZmy5sJkKL2KKIuDbozzisQHF35l//4NghjI56i6DqCXb16jnzQ1FUOgOChgrz1F+YDblTMnSgsU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRpfMY5tBzO9b8bM0iIg8QZkoLtJf7iAHf5XsAojTwsITEPSyW
	NuA0KA2n2b5spmH/589Cdxrpr8W1BGVRV05iCAmpn+4NqIrvTTZBGZWe855HbB4zuDc=
X-Gm-Gg: AZFdTZcaN8aNoAywZEbUHrtwraCVUEyJNyvB12qxweJliWmS1n+bati9siEFa+t2kxc
	zFsAlroukF50/kiB94GJMf6Xs55CEBlpwtqCWHTvmks21pjzopP8BTCcjUV0dp4hwii6RhUE6yO
	JekzW3m6dkxhf0beUoM39USCXNC24PGW823nfCKMlJwfORrhJaI1pbRZxwJqiOghCENYeLe+5CK
	6NNVv5vJgs4zyfMoV4uTSqkAhmiAwkBEQjvNyR9qc9CVGrfRokR+sSYjIbC0Z1nYgPm2MXcE6vr
	iDj7A2dvADT0kvdSXp4quqKaEqZ8ODnoAmqvmgfgGjtEOevbnhQUVAilE69WcEcE4OUo0DxeEyi
	6EH13wZejSjAyHGUU9fyWvnhfwffQ2mjHGhGg7o+2H6e8UT/npK+reri+gxla8GBrYMRmo8EoPo
	KhFfMhBxNiAVKDF79TwB3kWzXCMJR3LTmDiXRYq0cMT0RNL0PG686A1lMXe9fuYfd9N0elSD7uU
	sBlwR7sFOpVYkznoftgfOcUWGLpaWwLhwhd2l0VFM2megur9sGfbxHLPQ8RfVhziaw5uJbDiunZ
	PNtRKITdnN6gmDorBPSCBfJJCZqVkFuyUsj32jW9zzSX9METtbSdnUJCY4ZiYrVuX/SfxHY32nJ
	6uUNkfK1NwhZ7AswOzuyHEUryaZHtlcc/i95zh1y7
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr693691966b.5.1797349467393;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:14 +0000
Subject: [PATCH 04/11] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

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
2.56.1.987.g2ec0ab4260-goog

