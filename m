Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728356;
	b=DvemzoDoapJJ4lva/iFCZ6KbiBLY6frZEAtVisNisoYTmIhKWc6H66Y6qJMflQ9R/O3j
	 WlvUKCmPpWn3Gzcz5149iR0LiscB+9MwWaBBrkJjOX3sEEkYA8incPBvl6wd5IepK5J6X
	 CI8ToEZM612AsRlWRvO8PedAc91ReL4bYZ2ZkgDEkM96EKnve1qWnKw2/voKLBBYcySDH
	 J4PvsNAUPRvsP3hGy+TrOjzqGWO2s//QQyuPA8o/IvdTkVUxIK5EB7cDuc5FZLpnJekzJ
	 WanWcrTmbEn4wmok1774c+NavSdlZSRPpqzJsSkM6qPQfZJ9CUZv94tZhhlRdp6vvcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e56VeLoVPLkyM/9f5T2BqH48Z0e9wA25krzexWIxQBs=;
	b=KrE/5uIQ54QfaDWdcjpmnuTG+T8zPZG4/mZVRdTU/BgknEVMBV2UnJBFM6sgrRVr+Fr6
	 WIxyZzcq+RorYyqlamj2+BY8cWuIGAOIyOSjlap0uhy+EptDX2tYE0gAkGp6rps/kKMVf
	 ZLUBf3fvrUyWGRgeJAhdlSUgoCV4ngF6KsJCpWwDboWkf6IX+GBzY1IPUnmm3xOU6BWxD
	 yy75Odr6ydf8wh4YZzMxv3Alu97BgcRTkP3aIy9XJ7iLP2w9yRD9Ncn3cLb5ClPJIBzHo
	 Ie69O19nufDGPz0b08fd+cRoC6hy1FsOuYLAsXBgxicE2Micjax62l6Eg8gTsWGeOeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFsjesbS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9195606A68C;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFsjesbS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728356;
	b=Zy2mmvR2u7y+O9+twMyxjOTPi2BMYpaOqbL+0h4lttyV/B1IW8mAiHO2AkXvWSQUINHI
	 YEdzj7eGM6w4j2esRl0MZBYlSlionACBCVYicaJK8Clz3LhkgI0lmG0VwTx5/nYmuNpOH
	 HIS8ww9QMcp4loVV2r9v/fhgkFX7tW1SkMVKdDtLqLyt/NTarz0bEtYlQHGh1W5KGmxin
	 dQRhOcs7yphY1zOFrBhpAcNKLDUogUVCV0shoggMwix/2n4QJRLLq1Sn/d3oRVj8hoat2
	 op/LS1rCK5yLloUyF4W5udxhimQPEwaK89bHJv2hOhR4SuAQKMfXI9hZJ3sv+m4fNRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e56VeLoVPLkyM/9f5T2BqH48Z0e9wA25krzexWIxQBs=;
	b=0GkMsM32Wqp75lYmRBUJM3jZoq3VdzhUr4vwEeM4KMLj4Bvt84w+rECpoHlhPN0sUsnS
	 BIaMBU8TT4yXZL+f+NI83ghu09Iiadg5QN6JpHUitFN6OPPPEN2i56nX00pG85b90uyZZ
	 IUJNS14JcdPPsN1LESycJa/z859m/d2vOLKCswzYhcCxzwuUfUWhkudpqaga6GUrlGHAK
	 5vuuMwDX4DG3WNmSpA0HbjfJW83W3sUUG0U+OK0/wTA5Mc6p+2XXLfQGRMK9yXZJiwGYm
	 ejN0NwMX5AZkWHYagDTC8XEBP/QoxMgw2G57YLnz1GdcFzvOycblFmCgnc5eLkeZnEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 832451F000DC;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728356;
	bh=e56VeLoVPLkyM/9f5T2BqH48Z0e9wA25krzexWIxQBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mFsjesbSO4/u6hT65Mk0eA908YTXr6tm+rRNWNJM7081kyGKSo0KN/g98IcIH8k52
	 PdUdkN0sk7qL4h6kgeIkCrFo+RjU9mKU6OVTSV507ixGSQc7krNaACOHa+m8qILUsD
	 cE2mBNIs+ZNV8gnzFVjVhieD0ueIULtIREHDEdYdpGYm2pOp/Xt7oJR6BxR/aTTHsn
	 3nbX0EzupccbpTVQzH3sBhGSJ5YsG0Hqa8hnTNhxkUs2sh02FCw6XKmtqeQ1+HxGR5
	 Pvl5qIKpUWpd2y4m0mSjSNtVrl3GZHx46ATeynqjPYvMWDM3hhdf2Tlavwth2kSkGd
	 p9YXnZnWtlF2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AD7858ED3;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:38 +0800
Subject: [PATCH v3 2/9] dt-bindings: iio: dac: adi,ad5758: add AD5413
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
Message-Id: <20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
In-Reply-To: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=6796;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=QxCSA+VTGawPVzjU8qZ5Yuib4o3ObY1WO/n0heuOSsI=;
 b=L8amdfM+xcjdDOCRu9T13amuhvBMt8VREvkQ7WNNdqCeXQwNJyl+jxyCJt7BPOb6ditCDUMIW
 +54bsiNram2AgqSd7XTaABApV2KLOab3FAnMMdo+20UKa6VZNzIJcFO
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

The AD5413 is a single-channel, 14-bit current and voltage output DAC.
It shares the register map and the SPI protocol of the AD5758, but has
no dc-to-dc converter, offers a single range per output function
(+/-10.5 V or 0 mA to 24 mA) and has the SPI CRC enabled after reset.
Document it in the AD5758 binding instead of in a binding of its own.

As adi,dc-dc-mode and the range properties do not apply to the AD5413,
its output function is selected with adi,ch-func. The property is used
at the top level, as adi,ad74115 does for its single channel, with the
CH_FUNC_VOLTAGE_OUTPUT and CH_FUNC_CURRENT_OUTPUT values that
adi,ad5710r and adi,max22007 use per channel. This follows the
discussion of v1 [1]; comments from the devicetree maintainers on this
choice are welcome.

Also describe the pins the binding did not cover so far and that both
devices have: the FAULT output as an interrupt, the LDAC input as a
GPIO and an external reference on REFIN as a supply.

The AD5413 needs a negative AVSS for the voltage output; with AVSS tied
to AGND only the current output is supported. Require avss-supply for
the voltage output.

Document the polarity expected for reset-gpios, as the examples differ:
the AD5758 keeps the convention of its driver, with a logical high
level releasing reset, while for the AD5413 the GPIO flag describes the
asserted state.

Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop [1]
Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 .../devicetree/bindings/iio/dac/adi,ad5758.yaml    | 113 +++++++++++++++++++--
 1 file changed, 105 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
index a9b040ac3dee..dbf08e393958 100644
--- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
@@ -4,20 +4,36 @@
 $id: http://devicetree.org/schemas/iio/dac/adi,ad5758.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Analog Devices AD5758 DAC
+title: Analog Devices AD5758 and AD5413 DACs
 
 maintainers:
   - Michael Hennerich <Michael.Hennerich@analog.com>
 
+description:
+  Single-channel current and voltage output DACs with an SPI interface. The
+  AD5758 is a 16-bit device with an integrated dc-to-dc converter. The AD5413
+  is a 14-bit device without the dc-to-dc converter; its output function is
+  selected with adi,ch-func.
+
 properties:
   compatible:
-    const: adi,ad5758
+    enum:
+      - adi,ad5413
+      - adi,ad5758
 
   reg:
     maxItems: 1
 
   spi-cpha: true
 
+  interrupts:
+    description: FAULT pin, active low.
+    maxItems: 1
+
+  ldac-gpios:
+    description: GPIO connected to the LDAC pin, active low.
+    maxItems: 1
+
   avdd1-supply:
     description: Positive analog supply on the AVDD1 pin.
 
@@ -32,6 +48,19 @@ properties:
   vlogic-supply:
     description: Digital supply on the VLOGIC pin.
 
+  refin-supply:
+    description:
+      External 2.5 V reference connected to the REFIN pin. If not present, the
+      internal reference is used, with REFOUT connected to REFIN.
+
+  adi,ch-func:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [1, 2]
+    description:
+      Channel output function. The values are defined in
+      <dt-bindings/iio/addac/adi,ad74413r.h>. Use CH_FUNC_VOLTAGE_OUTPUT (1)
+      for voltage output or CH_FUNC_CURRENT_OUTPUT (2) for current output.
+
   adi,dc-dc-mode:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [1, 2, 3]
@@ -93,6 +122,10 @@ properties:
           - const: 22000
 
   reset-gpios:
+    description: |
+      Reset GPIO. For adi,ad5758 this property uses the legacy driver
+      convention, with a logical high level releasing reset. For adi,ad5413
+      the GPIO polarity describes the asserted reset state.
     maxItems: 1
 
   adi,dc-dc-ilim-microamp:
@@ -110,7 +143,6 @@ required:
   - compatible
   - reg
   - spi-cpha
-  - adi,dc-dc-mode
   - avdd1-supply
   - avdd2-supply
   - vlogic-supply
@@ -119,19 +151,36 @@ allOf:
   - $ref: /schemas/spi/spi-peripheral-props.yaml#
   - if:
       properties:
-        adi,dc-dc-mode:
-          enum: [1, 3]
+        compatible:
+          contains:
+            const: adi,ad5413
     then:
       properties:
+        adi,dc-dc-mode: false
+        adi,dc-dc-ilim-microamp: false
         adi,range-microvolt: false
+        adi,range-microamp: false
       required:
-        - adi,range-microamp
+        - adi,ch-func
     else:
       properties:
-        adi,range-microamp: false
+        adi,ch-func: false
       required:
-        - adi,range-microvolt
+        - adi,dc-dc-mode
+  - if:
+      properties:
+        adi,ch-func:
+          const: 1
+      required:
+        - adi,ch-func
+    then:
+      required:
+        - avss-supply
   - if:
+      properties:
+        compatible:
+          contains:
+            const: adi,ad5758
       anyOf:
         - properties:
             adi,dc-dc-mode:
@@ -149,6 +198,28 @@ allOf:
     then:
       required:
         - avss-supply
+  - if:
+      properties:
+        adi,dc-dc-mode:
+          enum: [1, 3]
+      required:
+        - adi,dc-dc-mode
+    then:
+      properties:
+        adi,range-microvolt: false
+      required:
+        - adi,range-microamp
+  - if:
+      properties:
+        adi,dc-dc-mode:
+          const: 2
+      required:
+        - adi,dc-dc-mode
+    then:
+      properties:
+        adi,range-microamp: false
+      required:
+        - adi,range-microvolt
 
 unevaluatedProperties: false
 
@@ -176,4 +247,30 @@ examples:
             adi,slew-time-us = <125000>;
         };
     };
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/addac/adi,ad74413r.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        dac@0 {
+            compatible = "adi,ad5413";
+            reg = <0>;
+            avdd1-supply = <&avdd1>;
+            avdd2-supply = <&avdd2>;
+            avss-supply = <&avss>;
+            vlogic-supply = <&vlogic>;
+            interrupt-parent = <&gpio>;
+            interrupts = <23 IRQ_TYPE_LEVEL_LOW>;
+            ldac-gpios = <&gpio 24 GPIO_ACTIVE_LOW>;
+            reset-gpios = <&gpio 22 GPIO_ACTIVE_LOW>;
+            spi-cpha;
+            spi-max-frequency = <1000000>;
+            adi,ch-func = <CH_FUNC_VOLTAGE_OUTPUT>;
+            adi,slew-time-us = <125000>;
+        };
+    };
 ...

-- 
2.53.0


