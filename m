Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695688;
	b=4JdrEY+arvfaozpvdMOHvYsx3AAZ+LOj6xq6V1/68a0c8rVhcRu0o03v1B/EQ+xe40/x
	 EyzUgmZW7m5zAJZ5bMzi0AyRKGWdzfwI6HidRRhagfVL2NeU1wkUkkQFL7IwBPZgFwkFw
	 wTf+1J8LRZdvXbxw0kuEo07OYj1fNQuqpLh9VP1IsdaEu9GumLi4jOIUpR5upXWxwc5rT
	 mukDlL5bgtMCyJQ5CDeng1Fr63vXkWjBHtRfwfTuwqqYCVZuJ1d/K49bseh+5UBj8S+Ct
	 07IxA187Ry+SD88CCFfLupj0TEMbveFCvZBjvND8tyVECbPElZVPar/SYlFSJWn2KJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695688;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8aMW/5PgIRWvy8H8G9PIJV9+7gDOxDHH+X3snTXgVZY=;
	b=bohe4L2iWZQaXb6ZfMD/uwbbWwEG3s81vINqlweAzvgMfj3o/61nymlwpjLYo0jIi+F6
	 521+p9whanjCOW4gHw50hZeTu3qB0V2GjLVig0CYYXjl0STIQQg80AfkBxhYg5S57KKTO
	 xgyZ4iffNAQ3QUJx7V2eIMAafeEhQfsljWYXHza2t+AarWDuUNCP+pCLumrHOEG1Qa+Nk
	 a/UFWFQb07OJwzt5k/bpV+c0sfWMDDy0+27+kEc9s6uYvQ7GV3kTWUAq3jW1rvI7W3U6h
	 rRP6t0RWvcJNRnNcgcoJCWskTIqUBoU2HihBBuA7BrSHchNSUuePi7edIfraCH3uRDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQCXAURY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB318606A338;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQCXAURY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796695688;
	b=SOiEKdsDV1YrqQH4nzjcM9jNX/KW5lJxMv356G/ZyF6NNJSuGtNX4zXoOCoeqZNYNrpj
	 oKBZViuJhrl148K17X/oxeGbAq5w8qpkqkKgMK944YT4DFrJ9gJKIpVgPaA+bBF9bW1CU
	 cUzw+eiZxeCDXq02obO6yks1Wjf6Xog2FB2oj78BuRuk5CyXDlk36WNzCxVdZ9h6uwo8u
	 kcDqQb4MD7kpks7fhBJeqdlYjPhZ+0Xb0+jNhBbHbGTQr04ER0d+qE9zMzrj5JMteykBy
	 a9rKX5z1Krr9CfNw/hr76lespSYmVxhuE9eA8pfarwCbRK2DMFE1NwJmGjkRllKcYfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796695688;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8aMW/5PgIRWvy8H8G9PIJV9+7gDOxDHH+X3snTXgVZY=;
	b=1NHHvfOtfMeQCnoAlEwnRSE+QuHTBy0yvnJuKJvCDEL8ZgEAwid6RBkH/zfLjW5M50bM
	 J/sIA8Qle1X82nLA9ZDGTz+WE1Dh5yIoaKrjiY+vb1wZErDe0VXsgSGGENl7PTc3bBVcn
	 3Kh96FoWNG3+6GVbrN+zmx3wfsi/YcyYOvM7HfIZ8Ttb4P3j66JSPh3gDhmrV6si0qIan
	 geEpIGojhlOQbfUKwyL7C//5utEJoFmGapYlzwg/mKnjkYeawQ9zA3f3PvrFXXG3q3WIK
	 Yy7BAvpKQGzGj6oFUieVAOigeJmLyJhOW2U4oBp/Sfd9U4A+Z25/jPHa8GtAGEdPOZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96DA91F00A04;
	Tue,  8 Dec 2026 02:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695688;
	bh=8aMW/5PgIRWvy8H8G9PIJV9+7gDOxDHH+X3snTXgVZY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BQCXAURY/nNDXUwEbrI3HJMo/pEq3TVKcn3Xk0VKhATpjvwHRo12EdGeYZ/ib9FgL
	 fXrjbJ9s/A9KFIsHO/fAjQMeRdEI+PZinUmmpUjp7ENCdT8MAmxUGJTxOnjWWwS4Wk
	 299XfU0aN1j42rHpBMqVWA64Xd0A3bxR+u6gqT0F2VLJN0UQV6p725oMUejvyhSf5m
	 dS+VPEO+lv8YxlzPkZ+2nT/9ANQ0fNOAOnl6JF4wr2S+XfMDFE34+qGzTCG0eLbo7k
	 qYp5SDLclV89gOfBcGdfa3uVTESAp4vGBI3lXhnW006bOgEgqWHWZQ7YfLgmXNOmgv
	 rlQ5szxjpueSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22A5651083;
	Tue,  8 Dec 2026 02:08:07 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 07 Dec 2026 20:07:13 -0600
Subject: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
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
Message-Id: <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
In-Reply-To: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
To: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
 linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695686; l=7298;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=vtzpw8yWbQ9JsRx/AoiAQSxpKGJQl01ffQb+DYaKQZc=;
 b=lkfp2usRYkO3fJm9smKw2LuzJo/qRKjgeLs0yI6Y+c6bPvaj+wAo5OrZbEc6oMeXqY8ryKi/R
 ForKWHbWKpGCa274rc5y2FX0T9K6+BElbhHw1aJhsmdYFrpb+bXOwx/
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com
Content-Transfer-Encoding: 7bit

From: Rodrigo Alencar <rodrigo.alencar@analog.com>

Add the devicetree binding for the Analog Devices ADMV1355, a 17.7 GHz
to 55 GHz wideband microwave upconverter. It integrates an LO chain with
a x2 multiplier (8.85 GHz to 27.5 GHz LO input), an I/Q mixer fed by
baseband, complex IF or IF hybrid inputs, and two switchable RF output
chains. It is configured over a 3-wire or 4-wire SPI.

The LO input can be described as a clock, whose rate must be the
frequency at the LO pin. The clock is optional, as the LO source is not
always a clock provider: it can be a synthesizer modeled by another
subsystem, or an external instrument. The device needs six supplies, and
has optional reset and chip enable GPIOs. Up to four devices can share a
chip select, selected by the CHIP_ADD0 and CHIP_ADD1 balls, which is
described by the standard spi-device-addr property.

The mixer input in use depends on how the board is wired, so it is
selected by the required adi,input-mode property. The baseband
common-mode voltage property only applies to the baseband input.

Co-developed-by: George Mois <george.mois@analog.com>
Signed-off-by: George Mois <george.mois@analog.com>
Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 .../bindings/iio/frequency/adi,admv1355.yaml       | 160 +++++++++++++++++++++
 MAINTAINERS                                        |   7 +
 2 files changed, 167 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
new file mode 100644
index 000000000000..a37fd0d181dc
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
@@ -0,0 +1,160 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright 2026 Analog Devices Inc.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/frequency/adi,admv1355.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Analog Devices ADMV1355 Microwave Upconverter
+
+maintainers:
+  - George Mois <george.mois@analog.com>
+  - Rodrigo Alencar <rodrigo.alencar@analog.com>
+
+description: |
+  The ADMV1355 is a highly integrated microwave upconverter optimized for
+  wideband radio designs operating in the 17.7 GHz to 55 GHz RF range.
+
+  The integrated local oscillator (LO) signal chain accepts LO input
+  signals in the 8.85 GHz to 27.5 GHz range with an internal 2x frequency
+  multiplier, programmable harmonic-reject filter, and I/Q phase-adjust
+  circuitry.
+
+  Three frequency translation mixer modes are supported: baseband I/Q
+  differential input (DC to 12 GHz), complex IF input (1 GHz to 12 GHz),
+  and IF hybrid input (8 GHz to 12 GHz).
+
+  Datasheet:
+    https://www.analog.com/en/products/admv1355.html
+
+properties:
+  compatible:
+    const: adi,admv1355
+
+  reg:
+    maxItems: 1
+
+  spi-max-frequency:
+    maximum: 50000000
+
+  spi-device-addr:
+    maxItems: 1
+    items:
+      enum: [0, 1, 2, 3]
+    default: 0
+    description:
+      Chip address selected by the CHIP_ADD0 and CHIP_ADD1 balls, allowing up
+      to four devices to share a single SPI chip select. A ball left floating
+      reads as 1 due to its internal pull-up.
+
+  clocks:
+    description:
+      LO input clock. The clock rate must represent the actual frequency at
+      the LO input pin. If the clock source is divided before reaching the
+      device, the divider should be modeled with a fixed-factor-clock node.
+      When absent, the LO input is driven by a source that is not described
+      as a clock, and its frequency is provided by other means.
+    maxItems: 1
+
+  clock-names:
+    items:
+      - const: lo-input
+
+  dvdd-supply:
+    description: Digital supply (1.8 V).
+
+  vdd-bg-supply:
+    description: Bandgap reference supply (1.8 V).
+
+  vdd-lo-supply:
+    description: LO signal chain supply (1.8 V).
+
+  vdd-mix-supply:
+    description: Mixer supply (1.8 V).
+
+  vdd-vga-supply:
+    description: VGA supply (1.8 V).
+
+  vdd-drv-supply:
+    description: RF driver amplifier supply (3 V).
+
+  adi,input-mode:
+    description: |
+      Mixer input driven by the signal source, as wired on the board.
+      baseband - baseband I/Q differential inputs (DC to 12 GHz).
+      if-complex - complex IF I/Q inputs (1 GHz to 12 GHz).
+      if-hybrid - IF hybrid single-ended input, IF_HYB (8 GHz to 12 GHz).
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [baseband, if-complex, if-hybrid]
+
+  adi,baseband-vicm-microvolt:
+    description:
+      Common-mode voltage of the baseband I/Q inputs (BB_IP, BB_IN, BB_QP and
+      BB_QN), as set by the source driving them. At 0.5 V or less, the mixer
+      gate bias must be set manually for the given voltage. When absent, the
+      mixer gate bias is set automatically.
+    minimum: 0
+    maximum: 1550000
+
+  reset-gpios:
+    description: GPIO connected to the active-low RST pin.
+    maxItems: 1
+
+  enable-gpios:
+    description:
+      GPIO connected to the active-high CEN (chip enable) pin. CEN must be
+      held low until all supply voltages are stable and RST is deasserted.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - dvdd-supply
+  - vdd-bg-supply
+  - vdd-lo-supply
+  - vdd-mix-supply
+  - vdd-vga-supply
+  - vdd-drv-supply
+  - adi,input-mode
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - if:
+      not:
+        properties:
+          adi,input-mode:
+            const: baseband
+    then:
+      properties:
+        adi,baseband-vicm-microvolt: false
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        mixer@0 {
+            compatible = "adi,admv1355";
+            reg = <0>;
+            spi-max-frequency = <1000000>;
+            spi-device-addr = <0>;
+            clocks = <&lo_input_clk>;
+            clock-names = "lo-input";
+            dvdd-supply = <&vdd_1v8>;
+            vdd-bg-supply = <&vdd_1v8>;
+            vdd-lo-supply = <&vdd_1v8>;
+            vdd-mix-supply = <&vdd_1v8>;
+            vdd-vga-supply = <&vdd_1v8>;
+            vdd-drv-supply = <&vdd_3v0>;
+            reset-gpios = <&gpio0 88 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&gpio0 89 GPIO_ACTIVE_HIGH>;
+            adi,input-mode = "baseband";
+            adi,baseband-vicm-microvolt = <250000>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index d748974b429f..f3b41fd3ec0b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1926,6 +1926,13 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1014.yaml
 F:	drivers/iio/frequency/admv1014.c
 
+ANALOG DEVICES INC ADMV1355 DRIVER
+M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
+L:	linux-iio@vger.kernel.org
+S:	Supported
+W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
+
 ANALOG DEVICES INC ADMV8818 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
 L:	linux-iio@vger.kernel.org

-- 
2.43.0


