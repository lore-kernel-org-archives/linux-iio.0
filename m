Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646663;
	b=SKwLiMyGvaQuuwq+cC8R3JArAWirtlszxDWAPo8N+920jSYPgTtTLT+q+DY8odhiRgSZ
	 oDp39HNbWJVPTlbOcxXzt2Gd4TpF86m64qKWdjl3Gu8ic7RrWFC8xAq8fLvT1x0a8uNwO
	 yWvvtqmikJuFLltUVyHcbbIwRkc3AWKtGJgCiUvDfyG8cQv9Ko1r40da7eU6ynFGp2OVH
	 GRg5jkNiS+qFW+A3/5iVM7O2dqHncqRU81N6TEFFfy2QbO0z2wK2v/DRdU33ycDN7Nn9J
	 fG9xFofferjXG3l0RGI+AqQiOgL3xcSCGnNySmf4Xq22ScISNy9dpgvbcOD+VtI+RBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646663;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=xY6DFccX4FNA2MZDY1VnCQTrbmPMkqx/s2WCVTk9uWw=;
	b=vD77zPdte6pZzsKcSs7c/1f74pIQhBzYXP+Mv3oN6vTuWzy7SsQcdwZi/r8xRHbhGPKG
	 kWYkmpUNodOfSnr5bfMcevtqgDmPFcE0htSjIh/4a9sWvGzoH3ZKH3X83i2+u2g39Mpyq
	 lIpNB9vURtnB83Y2+IJSEwZJJOo5SNVI5qT7vE52LuLXkkYprKf6u/CHFKGB3f/PI0EGZ
	 BzcEOZGf/zgLPidcpGz+GUr7OqV5hjcpY+B9et8abTdNN/LOEkFIfIQu6q6LI9tcKwKSu
	 LlLaSO2HbdEbIXwHiYR5c94sCfC/wLapor/olBLFv22Pm0NeT5RM1JOQ6gFuSUNIy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=NuIL5I5E;
	arc=none smtp.remote-ip=154.81.10.98
Received: from mail-m1098.netease.com (mail-m1098.netease.com [154.81.10.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CD9606A326;
	Mon,  7 Dec 2026 12:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CD9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=NuIL5I5E
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002b623d;
	Mon, 7 Dec 2026 20:30:46 +0800 (GMT+08:00)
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
Subject: [PATCH v6 5/5] arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi
Date: Mon,  7 Dec 2026 20:30:26 +0800
Message-Id: <20261207123026.2491912-6-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2507c31d403a8kunmc4eca8ca24fe00
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ08aVhoYT04eThhMHhpLS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=NuIL5I5EbfRyTeJGltcf202BZKxjvUGtr3eH+4cVl7rG0qwPFi1xBEJqRzVQYmLtCCINPPaJ4Dv1RGDRUwX2UrW0K0OmKLBSiCoZwEdZlbw6UbGzOIM7qyewXribkuIQ0A/mxYDCxs+jqKoJkJK6NGKKW3rge6wOTUUuZaBORmc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=xY6DFccX4FNA2MZDY1VnCQTrbmPMkqx/s2WCVTk9uWw=;
	h=date:mime-version:subject:message-id:from;

From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

The RK3576 SoC features three distinct PWM controllers, with variable
numbers of channels. Add each channel as a separate node to the SoC's
device tree.

Each channel is modelled as a multi-function controller node carrying
the shared resources. Its function children use a suffix:
"<channel>_output" for PWM generation and "<channel>_capture" for
capture.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Model each channel as a PWMv4 controller node with function child nodes.
- Add a PWM generation child and a capture child per channel.
---
 arch/arm64/boot/dts/rockchip/rk3576.dtsi | 400 +++++++++++++++++++++++
 1 file changed, 400 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
index 9d9e9d7868a0..5a87511ef667 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
@@ -1047,6 +1047,56 @@ uart1: serial@27310000 {
 			status = "disabled";
 		};
 
+		pwm0_2ch_0: pwm@27330000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x27330000 0x0 0x1000>;
+			clocks = <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
+				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm0_2ch_0_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm0m0_ch0>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm0_2ch_0_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm0_2ch_1: pwm@27331000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x27331000 0x0 0x1000>;
+			clocks = <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
+				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm0_2ch_1_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm0m0_ch1>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm0_2ch_1_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
 		pmu: power-management@27380000 {
 			compatible = "rockchip,rk3576-pmu", "syscon", "simple-mfd";
 			reg = <0x0 0x27380000 0x0 0x800>;
@@ -2809,6 +2859,356 @@ uart9: serial@2adc0000 {
 			status = "disabled";
 		};
 
+		pwm1_6ch_0: pwm@2add0000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add0000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_0_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch0>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_0_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_1: pwm@2add1000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add1000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 103 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_1_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch1>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_1_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_2: pwm@2add2000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add2000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 104 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_2_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch2>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_2_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_3: pwm@2add3000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add3000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 105 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_3_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch3>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_3_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_4: pwm@2add4000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add4000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_4_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch4>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_4_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm1_6ch_5: pwm@2add5000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2add5000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>,
+				 <&cru CLK_OSC_PWM1>, <&cru CLK_RC_PWM1>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 107 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm1_6ch_5_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm1m0_ch5>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm1_6ch_5_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_0: pwm@2ade0000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade0000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 108 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_0_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch0>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_0_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_1: pwm@2ade1000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade1000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_1_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch1>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_1_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_2: pwm@2ade2000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade2000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 110 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_2_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch2>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_2_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_3: pwm@2ade3000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade3000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_3_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch3>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_3_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_4: pwm@2ade4000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade4000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 112 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_4_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch4>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_4_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_5: pwm@2ade5000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade5000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_5_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch5>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_5_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_6: pwm@2ade6000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade6000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_6_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch6>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_6_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
+		pwm2_8ch_7: pwm@2ade7000 {
+			compatible = "rockchip,rk3576-pwm";
+			reg = <0x0 0x2ade7000 0x0 0x1000>;
+			clocks = <&cru CLK_PWM2>, <&cru PCLK_PWM2>,
+				 <&cru CLK_OSC_PWM2>, <&cru CLK_RC_PWM2>;
+			clock-names = "pwm", "pclk", "osc", "rc";
+			interrupts = <GIC_SPI 115 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <0>;
+			#size-cells = <0>;
+			status = "disabled";
+
+			pwm2_8ch_7_output: pwm {
+				compatible = "rockchip,rk3576-pwm-output";
+				pinctrl-names = "default";
+				pinctrl-0 = <&pwm2m0_ch7>;
+				#pwm-cells = <3>;
+				status = "disabled";
+			};
+
+			pwm2_8ch_7_capture: capture {
+				compatible = "rockchip,rk3576-pwm-capture";
+				status = "disabled";
+			};
+		};
+
 		saradc: adc@2ae00000 {
 			compatible = "rockchip,rk3576-saradc", "rockchip,rk3588-saradc";
 			reg = <0x0 0x2ae00000 0x0 0x10000>;
-- 
2.34.1

