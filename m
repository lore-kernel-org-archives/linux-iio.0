Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546850;
	b=ysKbdFcGS6LhKi24M1ambO3TL3+96CZQRI6GS4deN4FKRenmWPH2LIaHXp3syua+mvcA
	 Yu5ZtxTc2UTJROlmfrAdX6seX8WTtgmR2ZWkg9AMYO9tRO2tXS6wpw8Vtt5+eSXy/5cRc
	 cKIl3jCJVnvV8l7ufrk67x49t2NhaGJEQ0qBxLwD/PY1xyz7xXLHuEP9Uz1u86/vV0iG8
	 Zpw0DwU1pGPa2Oq6j4eRlihPKBVaEy+l7aNwghn4hi3CEO5f02c8T0dErCaU3N2TytiUw
	 BXLa7/jRLlvydxuJOrJJtDcqncCVryeOBdBbGpCxKF+n2/DEuieeWohXotrf7T7CIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
	b=FjRLEtoYztyMITCkBVT9uPfYVukEg3Uhhx0HrfEvT0tQWLy8uZqWUqwG7bczl4w4n1de
	 ePRsnIX03cUlCmEUPD1Uoklrd5DMkNLVp9jmJNEaucLC0siFqfW50CS+dvCqm3MVXkNt9
	 qltNor+28AbvkXmAaThlMSaLKGpzpQC6+5yxLHCR4rvxoYe0R5lIYNT875/JdtIZdQgbq
	 2JylWLslChnI4xwmXtSQ0b53YECGfLfuZvG/u4clUjAaeWZ8nC4ee80sczihLo4AAhw5v
	 MBzx4uq8m1ETODpslAeDTFU8JLhryju1gJ4s043ih2yysLV5TPZtorl71LE9Sw/fWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFNSTml8;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19822606A33C
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19822606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFNSTml8
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566eb60272so225598866b.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546847; x=1798151647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
        b=iFNSTml8GxuyvuwRwrhtx2GqQOfV6JSF9WHlE4TsGoWgNJ7f6GrpfoP72B1JbUgm5Y
         d3EhMBfYAxJ6VjrUwd28AUJRFRxob1CXkTHef0R7K1W3g6Hbygodjbr58EayRsMv3BhN
         p3JhUwBo8PlGRcRjXDx6NphUonpNctrkQm0I3mVIOfHPeLVjWyIehSg9FWkwi3AwL275
         Yh16xHPyuTHp/LzZHAPHWXGD+xU8LoGACYTVxE48g7dbZC1Acc+7/xlevidUYwEvbqdx
         aJUY9DpR3gQJcCW1lJ5/5cJtSx/h1D4Z0UEiAJu8W4Kxf2pBgzjVzSXiQTBPTKXQ5Vcw
         O4SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546847; x=1798151647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
        b=MJ9BdUVO5DT0nkc+r99aZKAC6oPxXS5L/irgdf68K+Ed8KjpRA50OHz7JApUvnoZdD
         GI1bUE+RnvvPIdx/0ktI46OZAxgVoUYTrArPeWWibLo5oSNp+H2vL9RAfGDtTha7EQ/i
         tXRHjHdQNq3DI0e1+du+ZeeuSSqF6MhERZJs/dM07bV6ZqjD4rmmcQGxCzglwlxLriZW
         sx00Qe5ULgWAbEyyVtIy2yqWhObs89WfNgZo7Wwqf7qEOC5yB8M3QJW6aXWPnI32I92E
         dyKV3J6B+8iFewiFcheqZ9RfqnIt3hJ7UJhWRSIR+8symdt4yohkbHFGb09fjtNWwYA3
         0iNw==
X-Forwarded-Encrypted: i=1; AL+hErHRI7QpU8A/Z7CT2cynVCMrmXxPBejXdLu0UrdwyA9dLzA9+3irderv29qIqRcojjS/R0MPJkEUoE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLdkGhvvDf4hUKeTGdyQTOqTFMWZ0pwO9LENwpTAMwBQVaylRv
	xDHOtP8pFn1N8pbq+f7IaWE4WUjWL6kJ4K9Iv8dTOi04d7fe7Q2+LQc+/Jp1Q242pkA=
X-Gm-Gg: AZFdTZeHn6gi7MzkpytYETE5cb/ze5AsD25J7AUXayPrC9YPdPhjrwsSZM45fR1eFqt
	McSXv7G9j4SrqmzowvIis5vRto69WeexClZeMSAKWKDvbgbi0w5Z5aqvXl+F/vv7ZwtHni7CPPZ
	PPFS7tBGufS2wMyttbp2oZTDTxcjSOqy0kz3QLDRMNBIJRWivv+rPmLBakyYudWbvxdtNg+MVVz
	3Pnwnjp1JtjfDwXGpuCS/BEviK5ysnUwMCgVLokv4DBAs058OZoMmR8h9uRk+8vT9PQXok4nINk
	rBzG4BTon10v9RK4VA+VAWTH+XasP8qbNRb4z09Smbjzc8mYnwDsriHhC5FZ7hCtIVh+M3q5woz
	en2rpgIwT6iSmcjiGck/vgXikJCueirzyGKEKftpWbQl08LTWFo6hlJpsyOZVtlnpcK8iQ5bBhu
	Bi8WAC02/qnOSntSt+unkdNC4iieteH52+UwWrUmqTto9CV2OsZhF36mEjhaPL4UC/B4YqAcv7Q
	macR6cQJ5HPZSFsHczFKiV0FHhrxTKPbwoYzy6PonENeK2I2Z84G9KGgJoG22/TjKppCaIik/Ih
	rQ9TcVw9kjwgU+kCjCgecwtEJHsAfq5daRzukG+cdm4qtFkPFwg3IBuexWcJ+6w6e9AdEdGect3
	K/kNs1PbX9yy+53cqo13ZBJDVJRTFZVfZjNba5Ec=
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c56a379be25mr253688966b.49.1797546847494;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:06 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:02 +0000
Subject: [PATCH v2 01/18] dt-bindings: iio: adc: add samsung,s2mpg10-meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-1-662d53412758@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
measures current and power using a multiplexed 12-bit ADC. Its inputs
are the outputs of the PMIC's buck converters and LDOs, and three
external rails per PMIC, each sensed across a shunt resistor. The power
meter also measures the voltage on the VSEN_P pin of each external rail
and the battery voltage. Up to eight inputs can be measured at a time.

Add a binding and specifier header for the power meter covering optional
channel labels, shunt resistors on external sense inputs, and consumer
references. All outputs of the PMIC's regulators can be measured
without further description. A channel node gives an internal rail a
label, or describes an external rail's label and the value of its
shunt resistor. Consumers refer to a measurement of an input using two
cells.

samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
compatible because S2MPG11 has a shifted meter register map (an extra
control register shifts BUCKEN, MUXSEL and LPF registers, and moves
LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
with different current and power scales, and lacks S2MPG10's DSM offset
trim registers.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 124 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 ++++++++++++
 3 files changed, 200 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
new file mode 100644
index 000000000000..3c0dd444bc75
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/samsung,s2mpg10-meter.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S2MPG10 and S2MPG11 PMIC Power Meter
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+description:
+  This is part of the device tree bindings for the S2MPG10 and S2MPG11 Power
+  Management ICs (PMIC).
+
+  The power meter measures current and power using a multiplexed 12-bit ADC.
+  Its inputs are the outputs of the PMIC's buck converters and LDOs, and three
+  external rails per PMIC. An external rail is sensed across a shunt resistor
+  connected between a pair of VSEN_P and VSEN_N pins. The power meter also
+  measures the voltage at each VSEN_P pin and the battery voltage. Up to eight
+  inputs can be measured at a time.
+
+  The outputs of the PMIC's buck converters and LDOs can always be measured.
+  A channel node for one of them is only needed to give it a label. An
+  external rail can only be measured if it has a channel node.
+
+  See also Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml and
+  Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml for
+  additional information and examples.
+
+properties:
+  compatible:
+    enum:
+      - samsung,s2mpg10-meter
+      - samsung,s2mpg11-meter
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  "#io-channel-cells":
+    const: 2
+    description: |
+      The first cell is the measurement (defined in
+      dt-bindings/iio/adc/samsung,s2mpg10-meter.h):
+        - 0: power
+        - 1: current
+        - 2: energy
+        - 3: voltage
+      The second cell is the meter input (S2MPG10_METER_* in the same header),
+      matching the reg property of the channel nodes. For voltage,
+      S2MPG10_METER_VBAT (0x0) selects VBAT and S2MPG10_METER_EXT1 ..
+      S2MPG10_METER_EXT3 (0x1 .. 0x3) select the VSEN_P voltage of that
+      external rail.
+
+patternProperties:
+  "^channel@[1-3]$":
+    type: object
+    $ref: adc.yaml
+    description: An external rail.
+
+    properties:
+      reg:
+        description: |
+          The external meter input (S2MPG10_METER_EXT1 .. S2MPG10_METER_EXT3):
+            0x1 .. 0x3 - VSEN_P1 / VSEN_N1 .. VSEN_P3 / VSEN_N3 (S2MPG10)
+                         VSEN_P4 / VSEN_N4 .. VSEN_P6 / VSEN_N6 (S2MPG11)
+        minimum: 0x1
+        maximum: 0x3
+
+      shunt-resistor-micro-ohms:
+        description:
+          Value of the shunt resistor connected between the VSEN_P and VSEN_N
+          pins of this input.
+        minimum: 1
+
+    required:
+      - reg
+      - label
+      - shunt-resistor-micro-ohms
+
+    unevaluatedProperties: false
+
+  "^channel@([4-9a-f]|1[0-9a-f]|2[0-9a-f])$":
+    type: object
+    $ref: adc.yaml
+    description: An output of one of the PMIC's buck converters or LDOs.
+
+    properties:
+      reg:
+        description: |
+          The regulator meter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
+            0x4 .. 0xd   - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
+            0xe .. 0x10  - buckd, bucka, buckboost (S2MPG11 only)
+            0x11 .. 0x1f - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
+            0x20 .. 0x2f - ldo16m .. ldo31m (S2MPG10 only)
+        minimum: 0x4
+        maximum: 0x2f
+
+    required:
+      - reg
+      - label
+
+    unevaluatedProperties: false
+
+required:
+  - compatible
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,s2mpg10-meter
+    then:
+      patternProperties:
+        "^channel@(e|f|10)$": false
+    else:
+      patternProperties:
+        "^channel@2[0-9a-f]$": false
+
+additionalProperties: false
diff --git a/MAINTAINERS b/MAINTAINERS
index 3166920e959c..4bd92938e87e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25493,6 +25493,7 @@ L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
 B:	mailto:linux-samsung-soc@vger.kernel.org
 F:	Documentation/devicetree/bindings/clock/samsung,s2mps11.yaml
+F:	Documentation/devicetree/bindings/iio/adc/samsung,s2mpg*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s2*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s5m*.yaml
 F:	Documentation/devicetree/bindings/regulator/samsung,s2m*.yaml
@@ -25502,6 +25503,7 @@ F:	drivers/mfd/sec*.[ch]
 F:	drivers/regulator/s2*.c
 F:	drivers/regulator/s5m*.c
 F:	drivers/rtc/rtc-s5m.c
+F:	include/dt-bindings/iio/adc/samsung,s2mpg*.h
 F:	include/dt-bindings/regulator/samsung,s2m*.h
 F:	include/linux/mfd/samsung/
 
diff --git a/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
new file mode 100644
index 000000000000..9a2c377c0647
--- /dev/null
+++ b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
@@ -0,0 +1,74 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * Copyright 2026 Linaro Ltd.
+ * Author: André Draszik <andre.draszik@linaro.org>
+ *
+ * Device Tree binding constants for the Samsung S2MPG10 and S2MPG11 PMIC
+ * power meters
+ */
+
+#ifndef _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
+#define _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
+
+/* Measurement: first cell of the io-channels specifier */
+#define S2MPG10_METER_POWER		0
+#define S2MPG10_METER_CURRENT		1
+#define S2MPG10_METER_ENERGY		2
+#define S2MPG10_METER_VOLTAGE		3
+
+/* Meter input: channel reg and second cell of the io-channels specifier */
+#define S2MPG10_METER_VBAT		0x0
+
+#define S2MPG10_METER_EXT1		0x1
+#define S2MPG10_METER_EXT2		0x2
+#define S2MPG10_METER_EXT3		0x3
+
+#define S2MPG10_METER_BUCK1		0x4
+#define S2MPG10_METER_BUCK2		0x5
+#define S2MPG10_METER_BUCK3		0x6
+#define S2MPG10_METER_BUCK4		0x7
+#define S2MPG10_METER_BUCK5		0x8
+#define S2MPG10_METER_BUCK6		0x9
+#define S2MPG10_METER_BUCK7		0xa
+#define S2MPG10_METER_BUCK8		0xb
+#define S2MPG10_METER_BUCK9		0xc
+#define S2MPG10_METER_BUCK10		0xd
+/* S2MPG11 only */
+#define S2MPG10_METER_BUCKD		0xe
+#define S2MPG10_METER_BUCKA		0xf
+#define S2MPG10_METER_BUCKBOOST		0x10
+
+#define S2MPG10_METER_LDO1		0x11
+#define S2MPG10_METER_LDO2		0x12
+#define S2MPG10_METER_LDO3		0x13
+#define S2MPG10_METER_LDO4		0x14
+#define S2MPG10_METER_LDO5		0x15
+#define S2MPG10_METER_LDO6		0x16
+#define S2MPG10_METER_LDO7		0x17
+#define S2MPG10_METER_LDO8		0x18
+#define S2MPG10_METER_LDO9		0x19
+#define S2MPG10_METER_LDO10		0x1a
+#define S2MPG10_METER_LDO11		0x1b
+#define S2MPG10_METER_LDO12		0x1c
+#define S2MPG10_METER_LDO13		0x1d
+#define S2MPG10_METER_LDO14		0x1e
+#define S2MPG10_METER_LDO15		0x1f
+/* S2MPG10 only */
+#define S2MPG10_METER_LDO16		0x20
+#define S2MPG10_METER_LDO17		0x21
+#define S2MPG10_METER_LDO18		0x22
+#define S2MPG10_METER_LDO19		0x23
+#define S2MPG10_METER_LDO20		0x24
+#define S2MPG10_METER_LDO21		0x25
+#define S2MPG10_METER_LDO22		0x26
+#define S2MPG10_METER_LDO23		0x27
+#define S2MPG10_METER_LDO24		0x28
+#define S2MPG10_METER_LDO25		0x29
+#define S2MPG10_METER_LDO26		0x2a
+#define S2MPG10_METER_LDO27		0x2b
+#define S2MPG10_METER_LDO28		0x2c
+#define S2MPG10_METER_LDO29		0x2d
+#define S2MPG10_METER_LDO30		0x2e
+#define S2MPG10_METER_LDO31		0x2f
+
+#endif

-- 
2.98.0.rc1.299.g237ac43ce3-goog

