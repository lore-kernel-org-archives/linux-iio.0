Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646653;
	b=WE57I2uz+Q40dXxqnw27M9AdOvAXIN9VEhw1OlE9VBlXPSDN3PxNiFJUnY7gz5z6UE7p
	 b3uAC7NxZIS+MJTJ8AInpr7dt4iGSE5MB4xh8jnjmw1RzqVxR2KYwk14YnQ7Gzv7IZXcx
	 bDeBBmubufnmthh8aJrtY/Zb4TGeSL2YFlMG4G4eXNhhQglVK8J+QeK7WvcvWYP99xHlU
	 scrBtAYkEhpE1Dd8/0Vm28QwYkWlHv8hykyK+XKRwsUF7MnfyuZG+pCaAJ7dlLyTdo+pe
	 /4nhZZqxMX8dcijj3A7cdbAd1Fyoy/m3SNnS5UyjPZCuFdjR5l1uYMRPz1SQcez5RAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646653;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=lmBiO/86scUTtx5Fzhf5RRKoRG/AmVidTLHUNuP5j+w=;
	b=P3TfMsxskdNlBuKqIFda+q2kutT9QSKVwufXHbAcTKpZbNON0sqrsnn627u03mxKAUE/
	 mjaE0RSTT0dTh3+EKG0IUqS9oiH7K7UjkMsI/LuZmr0g8X+nSHuMFwlDWdhyN3E4Y5mzx
	 uzsVsQZu8+VuKzft9EQVMZaF4oQDhpsCJBrQYsfCJlp5v91Bg+knNGK+GWEoJLKRcyvkY
	 rL/SZlWQo9jciFiICBsKQm0Suz8A2xIoaYP7NACKox8k98JPEwpixmxuBtJeiE9miwaGG
	 fydg6Oun2Ta0U5kkQkECIsIv+wxnNoXVFABuHTx+OKN4rAy8Kbc5fpdYDwlTdRAcNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Ra+BWuZF;
	arc=none smtp.remote-ip=103.209.128.9
Received: from mail-m1289.netease.com (mail-m1289.netease.com [103.209.128.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0269606A322;
	Mon,  7 Dec 2026 12:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0269606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Ra+BWuZF
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002b542a;
	Mon, 7 Dec 2026 20:30:41 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Amin Gattout <amin.gattout@gmail.com>,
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
Subject: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for rockchip,rk3576-pwm
Date: Mon,  7 Dec 2026 20:30:22 +0800
Message-Id: <20261207123026.2491912-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207123026.2491912-1-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2507c1e2b03a8kunmc4eca8ca24fdd8
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRlIVkMdQkoZSB8dQk9OSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Ra+BWuZFxA5S/6n5LmqLPkoJb6WtAdRvS/lRR2M0ss26saytlriwYbL1dVeXhNsp/Pju/BIsEP/xtUceZ0WNr9ueVLfZd/XQ6KUiFSVZ4rOpTDacCNepe9CAYsN+lfx0GGfy8JI55U13GjBDjxQoJUz9Y+kNYTwbBZwdLVSDhto=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=lmBiO/86scUTtx5Fzhf5RRKoRG/AmVidTLHUNuP5j+w=;
	h=date:mime-version:subject:message-id:from;

From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

The Rockchip RK3576 SoC has a newer PWM controller IP revision than
previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
several new features, and consequently differs in its bindings.

Instead of expanding the ever-growing rockchip-pwm binding that already
has an if-condition, add an entirely new binding to handle this.

The PWMv4 hardware is a multi-function block: PWM generation, capture
and other functions share the same register range, clocks and
interrupt. Model the shared resources in the controller node and
describe the individual functions as child nodes, whose drivers live in
their respective subsystems. Only one function may be enabled per
channel at a time, so the function is selected statically by enabling
the matching child node.

The controller can use the "pwm", "osc" or "rc" clock as its working
clock. And the interrupt is used to signal events of the individual
functions, such as the end of a capture.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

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
 .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++++++++++++++
 MAINTAINERS                                   |  13 ++
 2 files changed, 153 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml

diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
new file mode 100644
index 000000000000..b9ab894c9485
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
@@ -0,0 +1,140 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip PWMv4 controller
+
+maintainers:
+  - Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
+  - Damon Ding <damon.ding@rock-chips.com>
+
+description: |
+  The Rockchip PWMv4 controller is a multi-function hardware block found on
+  several Rockchip SoCs, such as the RK3576. It supports generating PWM
+  signals, capturing PWM signals and several other functions that share the
+  same register range, clocks and interrupt.
+
+  The node describes the shared resources of a single channel. The individual
+  functions are described by child nodes, whose drivers live in their
+  respective subsystems. Only one function may be enabled per channel at a
+  time, as they share the mode bits in the control register; the function is
+  selected statically by enabling the matching child node.
+
+  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
+  And the interrupt is used to signal events of the individual functions, such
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
+  rockchip,clk-src:
+    description: |
+      Select the clock source of the PWM controller. The "pwm" clock comes
+      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
+      RC oscillator.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [pwm, osc, rc]
+    default: pwm
+
+  interrupts:
+    maxItems: 1
+    description: Used by the individual functions to signal events.
+
+  "#address-cells":
+    const: 0
+
+  "#size-cells":
+    const: 0
+
+  pwm:
+    type: object
+    allOf:
+      - $ref: /schemas/pwm/pwm.yaml#
+    additionalProperties: false
+    description: PWM generation function.
+
+    properties:
+      compatible:
+        const: rockchip,rk3576-pwm-output
+
+      "#pwm-cells":
+        const: 3
+
+    required:
+      - compatible
+      - "#pwm-cells"
+
+  capture:
+    type: object
+    additionalProperties: false
+    description: PWM capture function, exposed through the counter framework.
+
+    properties:
+      compatible:
+        const: rockchip,rk3576-pwm-capture
+
+    required:
+      - compatible
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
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
+            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
+                     <&cru CLK_RC_PWM1>;
+            clock-names = "pwm", "pclk", "osc", "rc";
+            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
+            #address-cells = <0>;
+            #size-cells = <0>;
+
+            pwm {
+                compatible = "rockchip,rk3576-pwm-output";
+                #pwm-cells = <3>;
+            };
+
+            capture {
+                compatible = "rockchip,rk3576-pwm-capture";
+                status = "disabled";
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..e98092b8eafe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24349,6 +24349,19 @@ F:	Documentation/userspace-api/media/v4l/metafmt-rkisp1.rst
 F:	drivers/media/platform/rockchip/rkisp1
 F:	include/uapi/linux/rkisp1-config.h
 
+ROCKCHIP PWM
+M:	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
+M:	Damon Ding <damon.ding@rock-chips.com>
+L:	linux-rockchip@lists.infradead.org
+L:	linux-pwm@vger.kernel.org
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
+F:	drivers/counter/rockchip-pwm-capture.c
+F:	drivers/mfd/rockchip-pwm-v4.c
+F:	drivers/pwm/pwm-rockchip.c
+F:	include/linux/mfd/rockchip-pwm-v4.h
+
 ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT
 M:	Daniel Golle <daniel@makrotopia.org>
 M:	Aurelien Jarno <aurelien@aurel32.net>
-- 
2.34.1

