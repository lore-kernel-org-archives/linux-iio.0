Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646664;
	b=c6KTlxVdY7Nw4Whr9ZWCeskVJa6jPatLMnV+1zh+VosRD10XDGHpDgNtX199sZ/n1f4M
	 /IkEy9Ez6OW9mBDK7tcPTvqbw7AE/CUn9K5WEOSS4gD9NhkWKcJg4f7Hh+CM0WngHghRt
	 gPW845czfiL4u9QEaE8/tIVw/Bz8UQBXYOWtw7bfZSraFnfjInjVamVfCH9HO6CbZ+F5S
	 G4RhDVh+Jwj6d85YAQXOTW5+v5yBrAoXZar1kQdtpeKDFScs3TdXmfnDAE/ElKc0LkvDE
	 Cn4gNgGl+1MbAUK1KLPPlEY42GCAOVAj6QDvTMr3C/90/A+odNO09RK/G9V/dcj/qhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646664;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=kUYR3Qu5EM0nhI1hshbt0RSTR0+FiTk3COq0Cei046k=;
	b=o9XH/tf46PdM+bU6JVrLJ5xR1xVqbmu0B5xHm8uMW3r0FSt6sBF0khdMZ3nhBSbfG1sp
	 APg4KHwCCTU53PFaCAVYeki4oKVJB8L/Z4ey7HpDcMBC1fI8UwoYBXZ/T9yh+AQiO1Mc8
	 +p6xKMiXXlGoekkXB7szlZGUvQJEM/M0S+2lOHThxsl6rt7u2pjPqRdYMT5BNIeIbwRg2
	 ql7sthhn5zzVe3cmBL/DojvjYl+fe9ReJGOhJVXwt9GDia6vgRwmA1sTjL5bdsKEnmGjy
	 iAl5L9CJVWUvlljwbk5L0shc0Yk0EKO59WXJvgL+4A+4orcqnFsPqTzQ5BOukDa5WXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=i5tdtADe;
	arc=none smtp.remote-ip=47.88.81.131
Received: from mail-m81131.netease.com (mail-m81131.netease.com [47.88.81.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217B4606A689;
	Mon,  7 Dec 2026 12:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217B4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=i5tdtADe
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002b690a;
	Mon, 7 Dec 2026 20:30:45 +0800 (GMT+08:00)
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
Subject: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
Date: Mon,  7 Dec 2026 20:30:25 +0800
Message-Id: <20261207123026.2491912-5-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2507c2d1203a8kunmc4eca8ca24fdf6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSEMdVktPHU1DSk0fHktKSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=i5tdtADencOlP4xMUkOTaB9vfRnc29su26x1Ga8lXr6p+nG66ML0IYqcnu3FcSXRCKiGxnxmwr5SuuYjn+loJtl7aIRKCxjJKfn/oP6r5IpHXOfTXUL8xmi91Hvm5tO9nWskA2pVBePVDNQGNJ/XpiEnNhWSgAvBsV1j57lelWQ=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=kUYR3Qu5EM0nhI1hshbt0RSTR0+FiTk3COq0Cei046k=;
	h=date:mime-version:subject:message-id:from;

From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

The PWMv4 capture function measures the duration of the high and low
levels of an input waveform in PWMv4 working clock cycles.

Add a counter driver exposing the captured HPC/LPC counts and state
change events to userspace. It binds to the capture function child and
uses the shared regmap, clocks and interrupt of the PWMv4 core device.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Bind to the "rockchip,rk3576-pwm-capture" function child instead of
  relying on the MFD core to create a platform device.
- Obtain the shared registers, clocks and interrupt from the PWMv4 core
  device.
- Use regmap_read()/regmap_write() instead of the removed
  readl()/writel() helpers.
- Keep the APB clock enabled while capture is running, as the capture
  interrupts require it.
- Enable the functional clock and take the rate lock before programming
  the capture registers, and release them after stopping capture.
- Model the PWM clock and PWM input as separate Signals, use a rising
  edge action for the clock and none for the input, and implement
  action_read().
- Drop the redundant double negation in the enable comparison.
---
 drivers/counter/Kconfig                |   7 +
 drivers/counter/Makefile               |   1 +
 drivers/counter/rockchip-pwm-capture.c | 398 +++++++++++++++++++++++++
 3 files changed, 406 insertions(+)
 create mode 100644 drivers/counter/rockchip-pwm-capture.c

diff --git a/drivers/counter/Kconfig b/drivers/counter/Kconfig
index d30d22dfe577..c070e5da3345 100644
--- a/drivers/counter/Kconfig
+++ b/drivers/counter/Kconfig
@@ -90,6 +90,13 @@ config MICROCHIP_TCB_CAPTURE
 	  To compile this driver as a module, choose M here: the
 	  module will be called microchip-tcb-capture.
 
+config ROCKCHIP_PWM_CAPTURE
+	tristate "Rockchip PWM Counter Capture driver"
+	depends on MFD_ROCKCHIP_PWM_V4
+	help
+	  Generic counter framework driver for the PWM capture functionality
+	  of Rockchip's PWMv4 controllers.
+
 config RZ_MTU3_CNT
 	tristate "Renesas RZ/G2L MTU3a counter driver"
 	depends on RZ_MTU3
diff --git a/drivers/counter/Makefile b/drivers/counter/Makefile
index fa3c1d08f706..2bfcfc2c584b 100644
--- a/drivers/counter/Makefile
+++ b/drivers/counter/Makefile
@@ -17,3 +17,4 @@ obj-$(CONFIG_FTM_QUADDEC)	+= ftm-quaddec.o
 obj-$(CONFIG_MICROCHIP_TCB_CAPTURE)	+= microchip-tcb-capture.o
 obj-$(CONFIG_INTEL_QEP)		+= intel-qep.o
 obj-$(CONFIG_TI_ECAP_CAPTURE)	+= ti-ecap-capture.o
+obj-$(CONFIG_ROCKCHIP_PWM_CAPTURE)	+= rockchip-pwm-capture.o
diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/rockchip-pwm-capture.c
new file mode 100644
index 000000000000..dc46cc16d05b
--- /dev/null
+++ b/drivers/counter/rockchip-pwm-capture.c
@@ -0,0 +1,398 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2025 Collabora Ltd.
+ * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
+ *
+ * A counter driver for the PWM capture function of Rockchip's PWMv4 hardware
+ * block. It allows for measuring the high and low cycles of a PWM signal
+ * through the generic counter framework.
+ *
+ * The shared registers, clocks and interrupt are owned by the PWMv4 core
+ * driver; this function driver obtains them from its parent device.
+ *
+ * Authors:
+ *     Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
+ *     Damon Ding <damon.ding@rock-chips.com>
+ */
+
+#include <linux/clk.h>
+#include <linux/counter.h>
+#include <linux/interrupt.h>
+#include <linux/mfd/rockchip-pwm-v4.h>
+#include <linux/mod_devicetable.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#define RKPWMC_INT_MASK			(PWMV4_INT_LPC | PWMV4_INT_HPC)
+
+struct rockchip_pwm_capture {
+	struct rockchip_pwm_v4 *v4;
+	struct counter_device *counter;
+	bool enabled;
+};
+
+enum rkpwmc_signal_id {
+	RKPWMC_SIGNAL_CLOCK = 0,
+	RKPWMC_SIGNAL_INPUT = 1,
+};
+
+static struct counter_signal rkpwmc_signals[] = {
+	{
+		.id = RKPWMC_SIGNAL_CLOCK,
+		.name = "PWM Clock"
+	},
+	{
+		.id = RKPWMC_SIGNAL_INPUT,
+		.name = "PWM Input"
+	},
+};
+
+static const enum counter_synapse_action rkpwmc_clock_actions[] = {
+	COUNTER_SYNAPSE_ACTION_RISING_EDGE,
+};
+
+static const enum counter_synapse_action rkpwmc_input_actions[] = {
+	COUNTER_SYNAPSE_ACTION_NONE,
+};
+
+static struct counter_synapse rkpwmc_pwm_synapses[] = {
+	{
+		.actions_list = rkpwmc_clock_actions,
+		.num_actions = ARRAY_SIZE(rkpwmc_clock_actions),
+		.signal = &rkpwmc_signals[RKPWMC_SIGNAL_CLOCK]
+	},
+	{
+		.actions_list = rkpwmc_input_actions,
+		.num_actions = ARRAY_SIZE(rkpwmc_input_actions),
+		.signal = &rkpwmc_signals[RKPWMC_SIGNAL_INPUT]
+	},
+};
+
+static const enum counter_function rkpwmc_functions[] = {
+	COUNTER_FUNCTION_INCREASE,
+};
+
+static int rkpwmc_hw_is_enabled(struct rockchip_pwm_capture *pc, bool *enabled)
+{
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	u32 ctrl;
+	u32 en;
+	int ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_ENABLE, &en);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(v4->map, PWMV4_REG_CTRL, &ctrl);
+	if (ret)
+		return ret;
+
+	*enabled = rockchip_pwm_v4_is_enabled(en) &&
+		   (ctrl & PWMV4_MODE_MASK) == PWMV4_MODE_CAPTURE;
+
+	return 0;
+}
+
+static int rkpwmc_enable_read(struct counter_device *counter,
+			      struct counter_count *count,
+			      u8 *enable)
+{
+	struct rockchip_pwm_capture *pc = counter_priv(counter);
+
+	*enable = pc->enabled;
+
+	return 0;
+}
+
+static int rkpwmc_enable_write(struct counter_device *counter,
+			       struct counter_count *count,
+			       u8 enable)
+{
+	struct rockchip_pwm_capture *pc = counter_priv(counter);
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	int ret;
+
+	if (enable == pc->enabled)
+		return 0;
+
+	if (enable) {
+		/*
+		 * Capture interrupts require the APB clock to stay enabled, so
+		 * keep a reference for as long as capture is running.
+		 */
+		ret = clk_enable(v4->pclk);
+		if (ret)
+			return ret;
+
+		ret = clk_enable(v4->core);
+		if (ret)
+			goto err_disable_pclk;
+
+		ret = clk_rate_exclusive_get(v4->core);
+		if (ret)
+			goto err_disable_core;
+
+		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false));
+		regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CAP_FLAGS);
+		regmap_write(v4->map, PWMV4_REG_INT_EN,
+			     PWMV4_INT_LPC_W(true) | PWMV4_INT_HPC_W(true));
+		regmap_write(v4->map, PWMV4_REG_ENABLE,
+			     PWMV4_EN(true) | PWMV4_CLK_EN(true));
+
+		pc->enabled = true;
+
+		return 0;
+	}
+
+	regmap_write(v4->map, PWMV4_REG_INT_EN,
+		     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(false));
+
+	clk_rate_exclusive_put(v4->core);
+	clk_disable(v4->core);
+	clk_disable(v4->pclk);
+	pc->enabled = false;
+
+	return 0;
+
+err_disable_core:
+	clk_disable(v4->core);
+err_disable_pclk:
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(false));
+	clk_disable(v4->pclk);
+
+	return ret;
+}
+
+static struct counter_comp rkpwmc_ext[] = {
+	COUNTER_COMP_ENABLE(rkpwmc_enable_read, rkpwmc_enable_write),
+};
+
+enum rkpwmc_count_id {
+	COUNT_LPC = 0,
+	COUNT_HPC = 1,
+};
+
+static struct counter_count rkpwmc_counts[] = {
+	{
+		.id = COUNT_LPC,
+		.name = "Low Polarity Capture",
+		.functions_list = rkpwmc_functions,
+		.num_functions = ARRAY_SIZE(rkpwmc_functions),
+		.synapses = rkpwmc_pwm_synapses,
+		.num_synapses = ARRAY_SIZE(rkpwmc_pwm_synapses),
+		.ext = rkpwmc_ext,
+		.num_ext = ARRAY_SIZE(rkpwmc_ext),
+	},
+	{
+		.id = COUNT_HPC,
+		.name = "High Polarity Capture",
+		.functions_list = rkpwmc_functions,
+		.num_functions = ARRAY_SIZE(rkpwmc_functions),
+		.synapses = rkpwmc_pwm_synapses,
+		.num_synapses = ARRAY_SIZE(rkpwmc_pwm_synapses),
+		.ext = rkpwmc_ext,
+		.num_ext = ARRAY_SIZE(rkpwmc_ext),
+	},
+};
+
+static int rkpwmc_count_read(struct counter_device *counter,
+			     struct counter_count *count, u64 *value)
+{
+	struct rockchip_pwm_capture *pc = counter_priv(counter);
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	u32 val;
+	int ret;
+
+	if (!pc->enabled) {
+		*value = 0;
+		return 0;
+	}
+
+	switch (count->id) {
+	case COUNT_LPC:
+		ret = regmap_read(v4->map, PWMV4_REG_LPC, &val);
+		break;
+	case COUNT_HPC:
+		ret = regmap_read(v4->map, PWMV4_REG_HPC, &val);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (ret)
+		return ret;
+
+	*value = val;
+
+	return 0;
+}
+
+static int rkpwmc_action_read(struct counter_device *counter, struct counter_count *count,
+			      struct counter_synapse *synapse, enum counter_synapse_action *action)
+{
+	if (synapse->signal->id == RKPWMC_SIGNAL_CLOCK)
+		*action = COUNTER_SYNAPSE_ACTION_RISING_EDGE;
+	else
+		*action = COUNTER_SYNAPSE_ACTION_NONE;
+
+	return 0;
+}
+
+static const struct counter_ops rkpwmc_ops = {
+	.action_read = rkpwmc_action_read,
+	.count_read = rkpwmc_count_read,
+};
+
+static irqreturn_t rkpwmc_irq_handler(int irq, void *data)
+{
+	struct rockchip_pwm_capture *pc = data;
+	u32 intsts;
+	u32 clr = 0;
+	int ret;
+
+	ret = regmap_read(pc->v4->map, PWMV4_REG_INTSTS, &intsts);
+	if (ret)
+		return IRQ_NONE;
+
+	if (!(intsts & RKPWMC_INT_MASK))
+		return IRQ_NONE;
+
+	if (intsts & PWMV4_INT_LPC) {
+		clr |= PWMV4_INT_LPC;
+		counter_push_event(pc->counter, COUNTER_EVENT_CHANGE_OF_STATE, 0);
+	}
+
+	if (intsts & PWMV4_INT_HPC) {
+		clr |= PWMV4_INT_HPC;
+		counter_push_event(pc->counter, COUNTER_EVENT_CHANGE_OF_STATE, 1);
+	}
+
+	if (clr)
+		regmap_write(pc->v4->map, PWMV4_REG_INTSTS, clr);
+
+	/* If other interrupt status bits are set, they're not for this driver */
+	if (intsts != clr)
+		return IRQ_NONE;
+
+	return IRQ_HANDLED;
+}
+
+static int rockchip_pwm_capture_probe(struct platform_device *pdev)
+{
+	struct rockchip_pwm_capture *pc;
+	struct rockchip_pwm_v4 *v4;
+	struct counter_device *counter;
+	struct device *dev = &pdev->dev;
+	bool running;
+	int ret;
+
+	counter = devm_counter_alloc(dev, sizeof(*pc));
+	if (!counter)
+		return -ENOMEM;
+
+	pc = counter_priv(counter);
+	pc->counter = counter;
+
+	v4 = rockchip_pwm_v4_from_dev(dev);
+	if (!v4)
+		return dev_err_probe(dev, -ENODEV, "missing parent PWMv4 core data\n");
+
+	pc->v4 = v4;
+
+	counter->name = pdev->name;
+	counter->signals = rkpwmc_signals;
+	counter->num_signals = ARRAY_SIZE(rkpwmc_signals);
+	counter->ops = &rkpwmc_ops;
+	counter->counts = rkpwmc_counts;
+	counter->num_counts = ARRAY_SIZE(rkpwmc_counts);
+
+	platform_set_drvdata(pdev, pc);
+
+	ret = rkpwmc_hw_is_enabled(pc, &running);
+	if (ret)
+		return ret;
+
+	if (running) {
+		ret = clk_enable(v4->pclk);
+		if (ret)
+			return ret;
+
+		ret = clk_enable(v4->core);
+		if (ret) {
+			clk_disable(v4->pclk);
+			return ret;
+		}
+
+		ret = clk_rate_exclusive_get(v4->core);
+		if (ret) {
+			clk_disable(v4->core);
+			clk_disable(v4->pclk);
+			return ret;
+		}
+
+		pc->enabled = true;
+	}
+
+	ret = devm_request_irq(dev, v4->irq, rkpwmc_irq_handler, IRQF_SHARED, pdev->name, pc);
+	if (ret)
+		goto err_release_clks;
+
+	ret = devm_counter_add(dev, counter);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "Failed to add counter\n");
+		goto err_release_clks;
+	}
+
+	return 0;
+
+err_release_clks:
+	if (pc->enabled) {
+		clk_rate_exclusive_put(v4->core);
+		clk_disable(v4->core);
+		clk_disable(v4->pclk);
+		pc->enabled = false;
+	}
+
+	return ret;
+}
+
+static void rockchip_pwm_capture_remove(struct platform_device *pdev)
+{
+	struct rockchip_pwm_capture *pc = platform_get_drvdata(pdev);
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+
+	if (pc->enabled) {
+		regmap_write(v4->map, PWMV4_REG_INT_EN,
+			     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
+		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(false));
+
+		clk_rate_exclusive_put(v4->core);
+		clk_disable(v4->core);
+		clk_disable(v4->pclk);
+		pc->enabled = false;
+	}
+}
+
+static const struct of_device_id rockchip_pwm_capture_of_match[] = {
+	{ .compatible = "rockchip,rk3576-pwm-capture" },
+	{ /* sentinel */ },
+};
+MODULE_DEVICE_TABLE(of, rockchip_pwm_capture_of_match);
+
+static struct platform_driver rockchip_pwm_capture_driver = {
+	.probe = rockchip_pwm_capture_probe,
+	.remove = rockchip_pwm_capture_remove,
+	.driver = {
+		.name = "rockchip-pwm-capture",
+		.of_match_table = rockchip_pwm_capture_of_match,
+	},
+};
+module_platform_driver(rockchip_pwm_capture_driver);
+
+MODULE_AUTHOR("Nicolas Frattaroli <nicolas.frattaroli@collabora.com>");
+MODULE_AUTHOR("Damon Ding <damon.ding@rock-chips.com>");
+MODULE_DESCRIPTION("Rockchip PWM Counter Capture Driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("COUNTER");
-- 
2.34.1

