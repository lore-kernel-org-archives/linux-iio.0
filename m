Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336781;
	b=CgXqiV9ejiRxes/pqeZqaNCXlA0r39fkeAyIXFbOSCLyKra0uXkG9Sqh5jSJNHoeMJjW
	 XutU2UbtrYJFpq4H6Y2za7eRWtkOFt4kZkYUvbiYUKw7ar2JXQ2Wvx0FUYb5eoWYwJWzA
	 jDmUzLUGPXozzBXxJre2m1wkSqsQVK9U8OWODWjyj3Q20lnqL7gqh78JTMLeVeu3+3QTO
	 3GiBwDXp8TridCad9n9SzObPlh3SHwynX8gKX8JSH+6HUPrucw8eDycb5ww6EWXqLM7i9
	 BJgXVgw/ifhYXXZHMMMzoqPz8ea5XmGABQhxcqPGKO3229oqbmblXrX8JhtL48baRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336781;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/9Xq78tuTEvFx+WgWKWdtx9otVKfSpOA40SE+eQ7dPs=;
	b=aPXhUw9Kg4LjMOUJEHpgqyXStqw/FhjMzW/3lIvFoiDil30qkG+2qkEA+cEW0W/mY/N/
	 y/iaKiCrc4uO8zPy4EsL6IuczqWaaezfttcce8JVoqJJX/o9FjLm4Qx+hwMDSIDG7tLIQ
	 goY7ZgYuTJ4Qmv+yMB+oTz9USbWWuKlY5W5dNokTWyapuEqwxqQmFxR5r4+c3bVMIkoEQ
	 ccSKdOERY3826wg5FrwW0caXNwwincCUjJXR+JfIX+jNgx/4xwpwCbneZ3DhnElZ46bcr
	 /2LAv8IhtUp+VFn4i7URXvh4Ol4tKe8anQdwaGmcSUU2MnWQ7UfBeRYIKIZHm1lAl0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=PEsPeqJq;
	arc=none smtp.remote-ip=160.236.53.172
Received: from mail-m16023653172.xmail.ntesmail.com (mail-m16023653172.xmail.ntesmail.com [160.236.53.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F042606A322;
	Tue, 15 Dec 2026 12:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F042606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=PEsPeqJq
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71031eb5f;
	Tue, 15 Dec 2026 20:12:49 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v9 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller
Date: Tue, 15 Dec 2026 20:12:31 +0800
Message-Id: <20261215121235.3176738-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215121235.3176738-1-damon.ding@rock-chips.com>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2799ea2dd03a8kunm1405f894429a47
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGhhJVh1ITkJMTU9OTUodSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=PEsPeqJqP7ld+p+GSlEYIfHFnHKOXQCtHbwiZdCd6Glrvacyd9HmtzbFb6lUc8D0jbJ+IjC2A+JpXP/n93ZQpyjxPhufPh+UmaIZwgis49hoqJ6QbrAWrnwz9z1B3/6iAxFYyyrF3gLn+PBr6B5YgFMlSYqYlpmT+62Zltozx2A=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=/9Xq78tuTEvFx+WgWKWdtx9otVKfSpOA40SE+eQ7dPs=;
	h=date:mime-version:subject:message-id:from;

The Rockchip RK3576 SoC has a newer PWM controller IP revision than
previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
several new features, and consequently differs in its bindings.

The PWMv4 hardware is a multi-function block: PWM generation, capture
and other functions share the same register range, clocks and
interrupt. Model the shared resources in the controller node; only one
function may be active per channel at a time, selected by the
"rockchip,pwm-mode" property.

The controller can use the "pwm", "osc" or "rc" clock as its working
clock. And the interrupt is used to signal events of the individual
functions, such as the end of a capture.

Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
takes over maintainership of the existing pwm-rockchip driver and its
binding.

Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v9:
- Align the "#pwm-cells" description with the schema: the property is
  required for the PWM function but not forbidden for the other modes.
  (Sashiko)

Changes in v8:
- Simplify the "#pwm-cells" constraint to require it only when the
  "rockchip,pwm-mode" property is absent or "pwm", instead of
  forbidding it for the other modes. (Rob)
- Put pinctrl-0 before pinctrl-names to satisfy dt-check-style.
  (Sashiko)

Changes in v7:
- Drop the function child nodes and add "rockchip,pwm-mode" to select
  the channel function out of the six hardware functions (default PWM
  generation). "#pwm-cells" is tied to the PWM mode in the schema.
- Drop the now unnecessary #address-cells and #size-cells properties.
  (Sashiko)
- Describe the hardware only and reference pinctrl-consumer.yaml, as
  the channel node carries the pinctrl of the active function.
  (Sashiko)
- Move rockchip,clk-src after the standard properties. (Sashiko)
- Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
  remaining files to it together with the patches introducing them.
  (Sashiko)
- Drop Nicolas from the maintainers of the new binding and the
  MAINTAINERS entry; he is welcome to be added back if he wants to
  continue maintaining Rockchip PWM.

Changes in v6:
- Model the PWMv4 block as a multi-function controller node with
  function child nodes instead of a single PWM controller node.
- Add child bindings for the PWM generation and capture functions.
- Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
  "ROCKCHIP PWM".
- Describe the clocks as controller working clocks, and select the
  source statically via "rockchip,clk-src".
- Drop the Reviewed-by tags, as the binding was substantially reworked.
---
 .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 121 ++++++++++++++++++
 MAINTAINERS                                   |  10 ++
 2 files changed, 131 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml

diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
new file mode 100644
index 000000000000..559cedbd884e
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
@@ -0,0 +1,121 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip PWMv4 controller
+
+maintainers:
+  - Damon Ding <damon.ding@rock-chips.com>
+
+description: |
+  The Rockchip PWMv4 controller is a multi-function hardware block found on
+  several Rockchip SoCs, such as the RK3576. It supports generating PWM
+  signals, capturing PWM signals and several other functions that share the
+  same register range, clocks and interrupt.
+
+  The node describes the shared resources of a single channel. Only one
+  function may be enabled per channel at a time. The function is selected
+  with the "rockchip,pwm-mode" property, which defaults to PWM generation.
+
+  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
+  The interrupt is used to signal events of the individual functions, such
+  as the end of a capture.
+
+properties:
+  compatible:
+    const: rockchip,rk3576-pwm
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Working clock of the controller, from a configurable PLL.
+      - description: APB bus clock used for register accesses.
+      - description: 24 MHz crystal oscillator clock, fixed alternative source.
+      - description: 400 kHz RC oscillator clock, fixed alternative source.
+
+  clock-names:
+    items:
+      - const: pwm
+      - const: pclk
+      - const: osc
+      - const: rc
+
+  interrupts:
+    maxItems: 1
+    description: Used by the individual functions to signal events.
+
+  "#pwm-cells":
+    const: 3
+    description:
+      Makes the channel a PWM provider for consumers to reference. It is
+      required when the channel generates PWM output, which is the default
+      function.
+
+  rockchip,clk-src:
+    description: |
+      Select the clock source of the PWM controller. The "pwm" clock comes
+      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
+      RC oscillator.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [pwm, osc, rc]
+    default: pwm
+
+  rockchip,pwm-mode:
+    description: |
+      Select the function of the channel:
+      - "pwm": PWM signal generation (default)
+      - "capture": measure the durations of high/low levels of an input signal
+      - "freq-meter": measure the frequency of an input signal
+      - "ab-counter": count edges of A/B phase signals
+      - "ir-tx": infrared transmit
+      - "ir-rx": infrared receive
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [pwm, capture, freq-meter, ab-counter, ir-tx, ir-rx]
+    default: pwm
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+
+allOf:
+  - $ref: /schemas/pinctrl/pinctrl-consumer.yaml#
+  - if:
+      properties:
+        rockchip,pwm-mode:
+          const: pwm
+    then:
+      required:
+        - "#pwm-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pwm@2add0000 {
+            compatible = "rockchip,rk3576-pwm";
+            reg = <0x0 0x2add0000 0x0 0x1000>;
+            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+                     <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+            clock-names = "pwm", "pclk", "osc", "rc";
+            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
+            #pwm-cells = <3>;
+            pinctrl-0 = <&pwm1m0_ch0>;
+            pinctrl-names = "default";
+        };
+    };
+
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..48c06a37069a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24349,6 +24349,16 @@ F:	Documentation/userspace-api/media/v4l/metafmt-rkisp1.rst
 F:	drivers/media/platform/rockchip/rkisp1
 F:	include/uapi/linux/rkisp1-config.h
 
+ROCKCHIP PWM
+M:	Damon Ding <damon.ding@rock-chips.com>
+L:	linux-rockchip@lists.infradead.org
+L:	linux-pwm@vger.kernel.org
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/pwm/pwm-rockchip.yaml
+F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
+F:	drivers/pwm/pwm-rockchip.c
+
 ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT
 M:	Daniel Golle <daniel@makrotopia.org>
 M:	Aurelien Jarno <aurelien@aurel32.net>
-- 
2.34.1

