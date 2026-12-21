Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848170;
	b=d/roVzamcEkrT12ozEqARbynbpISBXgqEamMRZKZMoXEUuhYw+7wZUpjvhmEwQpXoi0T
	 aVBAI6B0Jaf1iG3wZj/u7YaeA0xCPUFQ5YM5F0JX+QrQTxvp4iDF1jztOCKebMHxCJgVU
	 AdT9x9Q3I5GKOcN24XhIUyDRBJ95Wn1NaXGSu8Z/DWecMjytatXDIwq84Al3nsB2ifJ7H
	 YQxPp9hy9AIP/iviAJH10TL++367mzcpZ2rlSItMHK3wPv80pmyBKlSQWHQLbAZCUlc5e
	 ik+AywlRBnMZgIectrknK1s02ggd51Ab2542AMKaVVvxHFbb/qq4CEGtrBp5LxAvp+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848170;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laNVquqeRLZQOtJ0jwdd5UpBhINbF5paZvQ+nAZWUKI=;
	b=C1oXSEhLRvbWFtCwuxTTAsBKVG2DZjtUA+0iRF+pXJuZnb9GoF/QRAQiRzkEIpzt2oy0
	 28YR3EVjGzKM+9q/Ha0sRwBtK7yf7R/zB6qjjO4F0jqzl3S/Rx6Y4HCBUJ4h8qKFdBY7C
	 P1SgHe38xposW1HPmhnf233LM7qbN+bWi0ZgfiImZaMcNnWcakOuRLUQXz44AFKmzUdy9
	 +pjKLMxs3s/HHLuoB3uwNCkFr30itZYhI0FnGo1sWZuo1iQ79Q468521g5Y780xxIy8sK
	 gMj8tDaLfchehVW8gAIv33zMiO/JxuBWbyFECXLppQ1QmvkWuUiXGG57pJfi54s88RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyDN+weh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AD4606A339;
	Mon, 21 Dec 2026 10:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyDN+weh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848169;
	b=rwzQOBRUe4pywe7ivHQN1ZboIz2OeXdUithL2tiw6kEKywZaakDg4rrzsN6gS7w1VA25
	 +U3UiSp2zdrTZO6w7sbPW1MeoKqWWt/CLqdho3bvnbOAm2KltN09Si/BpG5E9QYdbFGR9
	 pw3pbt61Q1tZuSTnvK4Mthma78MZnFvW83fISOYbn7STJy53Lsxr8STqfMta7uJesF2/o
	 sYbpsZdTeQ3fjc5LsFgJ5g8x4/7NbAA1VGLloH8LbmnNVOSPpWd6UCrU85nJG7M8utngZ
	 QzWlv+qqkSsa/V+zr2lwK4gAZc0HLTWo3DnEnlvccDBxt20wy5vnDx8AFQZrHJEub9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848169;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laNVquqeRLZQOtJ0jwdd5UpBhINbF5paZvQ+nAZWUKI=;
	b=2xd4W+twUSkqaClPwDu3B4kVYfDVhhX7zYlLrSfVt3TGyaAS0DQNo6P1bEWBZiSITRyF
	 TnH6rZ9qwAUIp4K5XTioDNERZRI8g8SkInwQxeC8sP6bUJWd6E6sgGhlJOGAhBCzs5Kce
	 BK4tQ/LRNDAex3Ue4tnxZKpQP1Fz143eb/VYe5TuuPN2sIXhnYEd4QTnzaEYA9GZHEJDd
	 6md2hL85/QaSY71f8Q15BraX28Q4UUDMqie74tfmMQiQco8SBF09Wrh6xeJfac2kBrf3B
	 7HoLqZaSI/eHJueP6NJ1ATle4uQP0POfE10kY/LRUUTnV+X2aR+gUgwBbC51ruifJpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF9C61F000DA;
	Mon, 21 Dec 2026 10:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848169;
	bh=laNVquqeRLZQOtJ0jwdd5UpBhINbF5paZvQ+nAZWUKI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cyDN+weh7vWGjQ7TABY9tfXTk2ofDY7PTHFN1fqnbswyTkJfWPPtBVc1QAGlLKWwW
	 MrCE8Hx3KsOwknBmsMzNjRbZilYCYvxwtsQT3dZB/m5DwQTKVu9x6BHXcnFQ/3gRGg
	 nqr4/K3rvy24zcUNMTWKmvyRT3bpsiSjOVOGtsxHlCa4X5slMmRDtWH73X+SP5zuLl
	 2CPaKi0AUSpp77KBSvqJpTRS8HT1VF9jUO3oroZiy0to09Ky4Hygpw11xzqNk0RcZ6
	 1B6ZVnTwamue0gDmTzwzYVzf07CY/RPJ3X4XQGzerN/WpPQ4B8nSko9NIxMBypD86d
	 3sgATDG7j+1pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4767E5615D;
	Mon, 21 Dec 2026 10:16:08 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 21 Dec 2026 10:15:56 +0000
Subject: [PATCH v2 01/11] dt-bindings: iio: frequency: add adi,admv1355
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
Message-Id: <20261221-admv1355-driver-v2-1-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
In-Reply-To: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848167; l=7331;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=1Ykg+Vbg1uq3ZqK2cK/IBPPHduUyEJM34GEExDNjfZE=;
 b=1VSD48i/LGdb65zUBwD/Xp7mE/U42Bcp0ikbyLq500pvr1EXcAECntaw56Io2F1Mdw8PRQb4H
 tQ9iB5k5lPkAaU03bJ6pHvvza1pf0k7tpfJBFSLYwAESwM5PqI7UxJO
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

The LO input can be described as a clock. The clock is optional, as the
LO source is not always a clock provider: it can be a synthesizer
modeled by another subsystem, an external instrument, or external
hardware that hops the LO frequency and selects the matching filter
settings through the ADD_F balls. The device needs six supplies, and has
optional reset and chip enable GPIOs. Up to four devices can share a
chip select, selected by the CHIP_ADD0 and CHIP_ADD1 balls, which is
described by the standard spi-device-addr property.

The mixer input in use depends on how the board is wired, so it is
selected by the required adi,input-mode property. The baseband
common-mode voltage property only applies to the baseband input.

Co-developed-by: George Mois <george.mois@analog.com>
Signed-off-by: George Mois <george.mois@analog.com>
Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 .../bindings/iio/frequency/adi,admv1355.yaml       | 162 +++++++++++++++++++++
 MAINTAINERS                                        |   6 +
 2 files changed, 168 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
new file mode 100644
index 000000000000..f30f1ee6974a
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
@@ -0,0 +1,162 @@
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
+  spi-3wire: true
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
+      LO input clock. When absent, the LO input is driven by a source that is
+      not described as a clock, such as a synthesizer controlled by another
+      driver, or a test instrument. In frequency hopping systems, external
+      hardware, such as an FPGA, switches the LO frequency and selects the
+      matching filter settings through the ADD_F balls.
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
index db097828036f..4990c4430bc8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1893,6 +1893,12 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1014.yaml
 F:	drivers/iio/frequency/admv1014.c
 
+ANALOG DEVICES INC ADMV1355 DRIVER
+M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
+S:	Supported
+W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
+
 ANALOG DEVICES INC ADMV8818 DRIVER
 M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
 S:	Supported

-- 
2.43.0


