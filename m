Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797700875;
	b=NVwI2tjeWJ81BdZeWFByIukMmxvb1Oepjxpijd8YC/b32REO9VrdDI/Ij4LZFMUbHroX
	 G67d2TVUf2rjUM6HQTRsae7aiF27h9sh3iXyM1dl0rC13xI4bxs8y+q2ErjmhfXdJtB4D
	 BLPevesI4nLfKPep/vC+MuZe0apkc8VkV7CU466MdUUyAhXmUy1BHCZwQTkgJLjoN8vaA
	 uWX7Ha6auRI920GuH6UzrODlMi303iWpUUzy/ZWlDH8DK/0qZeg1X3d+QmLGuAcNEqGXk
	 Z//4O9uoivT9mYS+JTyQcMGzObD7lPahKAqUIH6UCsvKa1ZI8UOcDjBREMYmSNFKqmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700875;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=clCWSnWwhS2PngLQlA46wC96M8stFijjUwRx7nII2Ug=;
	b=V5lHF7OqOcMWAlGAhJnviyR+CZS3ubqroNMuhRNtz6U7SMrveRW0PJ182LcKc/2jhv+Z
	 3bMru+mCWBuv2CLo+D/9WFkDiSzv15MJXbxhxWQnj95R2tnbxhVJvy90fdCjhq2WmAsD2
	 3OTyRAfQVqh+fpfjmOa4gY6T5EjROO6y1HteUA2vv/N4C+6C0AtZmoSvZJbkku/Hxb9Qd
	 oq6rQzykz2EhuzwHeEP5G4yGBycMp5vw5+mB/mwK+t4DdI2p3RLi916CDwPJ8aN1UuxVA
	 3CxzSQFUBgkg7ICsISRqgG2fMIiMvdTtQeX1PSAYg0ZqdHz7axqeMlpeteNhrEGhCWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojqlu6NG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F8D606A32F;
	Sat, 19 Dec 2026 17:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojqlu6NG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797700874;
	b=aWIYvGRknKUwwPKs5ANMbwu4Ex+oevdec5roSlEp0o3S3z0q+V4dbF4L7nLHhBbYZqLV
	 t0svdVRL0dw/XdaGixQXbI+5rrd1QrdbCXXa3kFezsUDV8pIics9kEM1LV+Wbi38WF9sR
	 pu7xSXqP4jsut8eVMa5rRnYnwmmtzh0awt9wMZaHoMs0ciekb0V/SQJ6VY2TPdtsOfURg
	 ag7ZO71UtRbD3yk8VI8tDQd5KFipCNPa0i/PdrgZTZjKzfw47usbWun2/fjwTmWsiXcgo
	 E7wPEjXMFWVFbN6NEexzAcX7Xg5smdW+/RghCkckgVwwLnsTCQsXxfZM/kcV3eQa6Yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797700874;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=clCWSnWwhS2PngLQlA46wC96M8stFijjUwRx7nII2Ug=;
	b=u6Ufn8LWXxDSkIMsRUSivdeUmd1pDdGI2Cxah5Omy+GunDu5hNekHl2Ol8rlR7rl8lhP
	 +QbVwTTuiqRuDkyDz/C90UUhYiyTrom+4GXyp9QXtef3HVWglsnLW1KOW4Oh2UIzKMoo1
	 w0cLUw/SG6wZfgP4tuWicD/pSVgt4+xjXF5UzsZRrL4CUWnWE8fHhc84KT8DFKn/EfkpJ
	 XGyf96ZpfE/nJRWMD58t2gssiAkzfuIdhVnAbqEy5hwO9pBFmB6+mfWgbT1Eff+u3P7Qw
	 i6IBAoATGuyVGKrUS1AN6Op6t42DzNMutiHp8/97whXNQovaF78bpxBs873r6R1dLUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 309471F000DA;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700874;
	bh=clCWSnWwhS2PngLQlA46wC96M8stFijjUwRx7nII2Ug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ojqlu6NGusxudJ68p0MeoWi3cERTOiwLuATaxTADdrDaTJC0GKBtxW7bm84jEN4sb
	 KYQmH/+LhE80hwh8s585fZYB0Rh33Ybc6QBSUv0Hx3ieJEEWmGS00WWh634WtR7DKr
	 T+h3dBkDdAPu/Bbd1+ZbAK6/JqVMWLxMtKay9P9w6iewM/Wzdw6I38TckIJRJtYqZ1
	 8+QLSzRNJUgRRZhrHu9s+agOUY58u19BKFsXPbjbr0BBreXWA/DyrklPtbahOPjhNI
	 8djteNx77pjdeJnAAAjXeANhiLVuyacqSHSvk+Ke9ll/cwqu7nZvqmXz1kg/+T11yY
	 vjBkPNXwN8K7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3C2655969;
	Sat, 19 Dec 2026 17:21:13 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Sun, 20 Dec 2026 01:20:05 +0800
Subject: [PATCH v2 1/4] dt-bindings: iio: dac: adi,ad5758: add AD5413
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
Message-Id: <20261220-ad5413-upstream-v2-1-d4ec64d1431c@analog.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
In-Reply-To: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux@analog.com, 
 Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797700872; l=5696;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=rsv+3C0qjLydfufkMtLodWuluM060Ppf6Owe55XAhKw=;
 b=Zw6vaBzF4h8vYhpEMoeMmlY4Ow/rho5kNUlxQfUY6KY3t5/QclzF6bEvX4FXfFKvWQ+0oGwiy
 ClWwXvaxVw+Ap6/Iu/o4rSc8jNqIlRziT+fzs3b5wS5ok7LtbdTTscW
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
GPIO and an external reference on REFIN as a supply. The supplies are
named after the AVDD1, AVDD2, AVSS and VLOGIC pins; they are required
for the AD5413 and optional for the AD5758.

Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop [1]
Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 .../devicetree/bindings/iio/dac/adi,ad5758.yaml    | 104 ++++++++++++++++++++-
 1 file changed, 100 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
index a0f2649129e0..c4c7e5da4f97 100644
--- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
@@ -4,20 +4,61 @@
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
+  avdd1-supply:
+    description: Positive analog supply on the AVDD1 pin.
+
+  avdd2-supply:
+    description: Positive low voltage analog supply on the AVDD2 pin.
+
+  avss-supply:
+    description: Negative analog supply on the AVSS pin.
+
+  vlogic-supply:
+    description: Digital supply on the VLOGIC pin.
+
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
@@ -96,20 +137,49 @@ required:
   - compatible
   - reg
   - spi-cpha
-  - adi,dc-dc-mode
 
 allOf:
   - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: adi,ad5413
+    then:
+      properties:
+        adi,dc-dc-mode: false
+        adi,dc-dc-ilim-microamp: false
+        adi,range-microvolt: false
+        adi,range-microamp: false
+      required:
+        - avdd1-supply
+        - avdd2-supply
+        - avss-supply
+        - vlogic-supply
+        - adi,ch-func
+    else:
+      properties:
+        adi,ch-func: false
+      required:
+        - adi,dc-dc-mode
   - if:
       properties:
         adi,dc-dc-mode:
           enum: [1, 3]
+      required:
+        - adi,dc-dc-mode
     then:
       properties:
         adi,range-microvolt: false
       required:
         - adi,range-microamp
-    else:
+  - if:
+      properties:
+        adi,dc-dc-mode:
+          const: 2
+      required:
+        - adi,dc-dc-mode
+    then:
       properties:
         adi,range-microamp: false
       required:
@@ -137,4 +207,30 @@ examples:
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


