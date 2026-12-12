Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066854;
	b=xiklxkf+V+5/xKQ8jqlIsTZEZCO6qvnDU4Yvmc9PS3snySUb+GS5BBWaW0XKqCCXvaQ1
	 7OljEV67agll6cqyOOIPAculjYewy6rBHCV5K0x/2OQ5VzJVZnNdzbCKewZGuZ7BkR0Ou
	 f4sSiRVO1xZ1hll6ACwGzwlAWtuR8M2jLX5h4gSoH/fQd3ekBgjQ+Z1MjXImPbj5ZOni7
	 Bm2DePRLURwA7JOMHMLG1eqQdKq5AvJBMVooza5J4GFDP2VEXUHwUAlnVXsdp/Yo5ECx+
	 woVCKI6iwdnimBf5MwbxWCNinMWVpBjrKjg1fjuaJDcrGZ7uBhbyCZUylj5GVWEUHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066854;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=thO1aA/z9zg4tBErIStB5tG08OGNrpsX8YZn8kSm7z8=;
	b=UXqVSyllPTrQm/gE8Rx9PKStyI7cbAH6MgMno4yB31UrgELVgUfwr9nTiuxiAw73VXe0
	 rCDT3yT3GludmrhYzyKw/uy22lvgFhce+qsrzKDWXwTInEeveZfhvp1ty0dHU3t5z42zM
	 VxVStX+zadFtU3amt0yC6hNa+NE0AU4uCdpnp0dpe2sL8lcqDSELT26hQUzSBMeDYK39N
	 oMZ5iOdIr+1kc45R5XLkMrtnNvE2DWlM9nrbLeqtUm3qkcX32lhIdszjYDQ+OyX9+3OSk
	 5xSgNNu2xRngIGFwfMhcwaryYVxtZ3Wcn/CzifjQO4KBnWvmGjHsDIojcLmZnXuieoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MdiA69M5;
	arc=none smtp.remote-ip=160.236.52.178
Received: from mail-m16023652178.xmail.ntesmail.com (mail-m16023652178.xmail.ntesmail.com [160.236.52.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234BE606A685;
	Sat, 12 Dec 2026 09:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234BE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MdiA69M5
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad694fa;
	Sat, 12 Dec 2026 17:13:54 +0800 (GMT+08:00)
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
Subject: [PATCH v8 4/5] counter: Add rockchip-pwm-capture driver
Date: Sat, 12 Dec 2026 17:13:31 +0800
Message-Id: <20261212091332.2885891-5-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212091332.2885891-1-damon.ding@rock-chips.com>
References: <20261212091332.2885891-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa26987c37003a8kunm3354a2ce2596b0
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0xCVktDGUkaT0NOGUkaGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MdiA69M5JHRZM4pDnC697NcbT+sEKyU3jNyJ3W3UjNlfnF6TXZbMLbjQCZ3OnrXc5qgNLkbEdUttl9Md5Ln8Z4q5brq9ZHOAT5hpLaRmeSFO7n2ZEQ/Y+crBlUa34ThbaHL3afH7MVS2OQLPck5MJ4mpXhOEjgineZwI1ceglwE=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=thO1aA/z9zg4tBErIStB5tG08OGNrpsX8YZn8kSm7z8=;
	h=date:mime-version:subject:message-id:from;

From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

The PWMv4 capture function measures the duration of the high and low
levels of an input waveform in PWMv4 working clock cycles.

Add a counter driver exposing the captured HPC/LPC counts and capture
events to userspace. It binds to the capture MFD cell of the PWMv4
core device and uses the shared regmap, clocks and interrupt. Only one
function can be active per channel, so capture is selected by setting
"rockchip,pwm-mode" to "capture" in the channel node.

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

Changes in v7:
- Bind to the PWMv4 core's "rockchip-pwm-v4-capture" MFD cell device
  instead of an OF compatible, following the single-node binding
  rework. (Conor)
- Serialize the enable/disable transitions with a mutex, and clear
  stale interrupt status and set the enabled flag before unmasking the
  capture interrupts. (Sashiko)
- Register the counter with counter_add() and free the interrupt
  before counter_unregister() in remove, so that sysfs, the interrupt
  handler and the counter core are torn down in a safe order. (Sashiko)
- Return IRQ_HANDLED once the capture interrupts have been handled;
  other status bits belong to other functions of the channel. (Sashiko)
- Set the counter parent device, add a function_read callback, and add
  a watch_validate callback rejecting unsupported watches. (Sashiko)
- Push COUNTER_EVENT_CAPTURE instead of COUNTER_EVENT_CHANGE_OF_STATE.
- Drop the adoption of a capture left running by firmware.

Changes in v8:
- Quiesce capture before requesting the shared IRQ, and only handle
  interrupts that are actually enabled, so stale firmware state cannot
  raise spurious events. (Sashiko)
- Publish the enabled state before unmasking interrupts, stop the
  channel before clearing the status, synchronize with the handler when
  disabling, and use READ_ONCE()/WRITE_ONCE() for the enabled flag
  accesses that are not covered by the mutex. (Sashiko)
- Deassert the shared interrupt line before freeing the IRQ in
  remove(), and unregister the counter before releasing the clocks.
  (Sashiko)
- Avoid mixing guard() based locking with goto based unwinding.
  (Sashiko)
- Add a platform MODULE_ALIAS so the counter driver can be autoloaded.
  (Sashiko)
---
 MAINTAINERS                            |   1 +
 drivers/counter/Kconfig                |   7 +
 drivers/counter/Makefile               |   1 +
 drivers/counter/rockchip-pwm-capture.c | 379 +++++++++++++++++++++++++
 4 files changed, 388 insertions(+)
 create mode 100644 drivers/counter/rockchip-pwm-capture.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 4fb199892c6f..d18be46108a3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24357,6 +24357,7 @@ L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/pwm/pwm-rockchip.yaml
 F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
+F:	drivers/counter/rockchip-pwm-capture.c
 F:	drivers/mfd/rockchip-pwm-v4.c
 F:	drivers/pwm/pwm-rockchip.c
 F:	include/linux/mfd/rockchip-pwm-v4.h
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
index 000000000000..7ef6ce062fd2
--- /dev/null
+++ b/drivers/counter/rockchip-pwm-capture.c
@@ -0,0 +1,379 @@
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
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/counter.h>
+#include <linux/interrupt.h>
+#include <linux/mfd/rockchip-pwm-v4.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+struct rockchip_pwm_capture {
+	struct rockchip_pwm_v4 *v4;
+	struct counter_device *counter;
+	struct mutex lock;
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
+static int rkpwmc_enable_read(struct counter_device *counter,
+			      struct counter_count *count,
+			      u8 *enable)
+{
+	struct rockchip_pwm_capture *pc = counter_priv(counter);
+
+	guard(mutex)(&pc->lock);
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
+	guard(mutex)(&pc->lock);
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
+		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false));
+		regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CAP_FLAGS);
+		regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
+
+		WRITE_ONCE(pc->enabled, true);
+
+		regmap_write(v4->map, PWMV4_REG_INT_EN,
+			     PWMV4_INT_LPC_W(true) | PWMV4_INT_HPC_W(true));
+		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(true) | PWMV4_CLK_EN(true));
+
+		return 0;
+	}
+
+	WRITE_ONCE(pc->enabled, false);
+
+	regmap_write(v4->map, PWMV4_REG_INT_EN, PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(false));
+
+	synchronize_irq(v4->irq);
+	regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
+
+	clk_rate_exclusive_put(v4->core);
+	clk_disable(v4->core);
+	clk_disable(v4->pclk);
+
+	return 0;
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
+	if (!READ_ONCE(pc->enabled)) {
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
+static int rkpwmc_function_read(struct counter_device *counter,
+				struct counter_count *count,
+				enum counter_function *function)
+{
+	*function = COUNTER_FUNCTION_INCREASE;
+
+	return 0;
+}
+
+static int rkpwmc_watch_validate(struct counter_device *counter, const struct counter_watch *watch)
+{
+	if (watch->event != COUNTER_EVENT_CAPTURE)
+		return -EINVAL;
+
+	if (watch->channel >= ARRAY_SIZE(rkpwmc_counts))
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct counter_ops rkpwmc_ops = {
+	.function_read = rkpwmc_function_read,
+	.action_read = rkpwmc_action_read,
+	.count_read = rkpwmc_count_read,
+	.watch_validate = rkpwmc_watch_validate,
+};
+
+static irqreturn_t rkpwmc_irq_handler(int irq, void *data)
+{
+	struct rockchip_pwm_capture *pc = data;
+	u32 intsts;
+	u32 inten;
+	u32 clr = 0;
+	int ret;
+
+	ret = regmap_read(pc->v4->map, PWMV4_REG_INTSTS, &intsts);
+	if (ret)
+		return IRQ_NONE;
+
+	ret = regmap_read(pc->v4->map, PWMV4_REG_INT_EN, &inten);
+	if (ret)
+		return IRQ_NONE;
+
+	intsts &= inten & PWMV4_CAPTURE_INT_MASK;
+	if (!intsts)
+		return IRQ_NONE;
+
+	if (intsts & PWMV4_INT_LPC) {
+		clr |= PWMV4_INT_LPC;
+		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 0);
+	}
+
+	if (intsts & PWMV4_INT_HPC) {
+		clr |= PWMV4_INT_HPC;
+		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 1);
+	}
+
+	if (clr)
+		regmap_write(pc->v4->map, PWMV4_REG_INTSTS, clr);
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
+	int ret;
+
+	counter = devm_counter_alloc(dev, sizeof(*pc));
+	if (!counter)
+		return -ENOMEM;
+
+	pc = counter_priv(counter);
+	pc->counter = counter;
+	mutex_init(&pc->lock);
+
+	v4 = dev_get_drvdata(dev->parent);
+	if (!v4)
+		return dev_err_probe(dev, -ENODEV, "missing parent PWMv4 core data\n");
+
+	pc->v4 = v4;
+
+	counter->parent = dev;
+	counter->name = pdev->name;
+	counter->signals = rkpwmc_signals;
+	counter->num_signals = ARRAY_SIZE(rkpwmc_signals);
+	counter->ops = &rkpwmc_ops;
+	counter->counts = rkpwmc_counts;
+	counter->num_counts = ARRAY_SIZE(rkpwmc_counts);
+
+	platform_set_drvdata(pdev, pc);
+
+	regmap_write(v4->map, PWMV4_REG_INT_EN, PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(false));
+	regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
+
+	ret = devm_request_irq(dev, v4->irq, rkpwmc_irq_handler, IRQF_SHARED, pdev->name, pc);
+	if (ret)
+		return ret;
+
+	ret = counter_add(counter);
+	if (ret) {
+		dev_err_probe(dev, ret, "Failed to add counter\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+static void rockchip_pwm_capture_remove(struct platform_device *pdev)
+{
+	struct rockchip_pwm_capture *pc = platform_get_drvdata(pdev);
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	bool was_enabled;
+
+	mutex_lock(&pc->lock);
+
+	was_enabled = pc->enabled;
+	WRITE_ONCE(pc->enabled, false);
+
+	/* Deassert the shared interrupt line before freeing the IRQ. */
+	regmap_write(v4->map, PWMV4_REG_INT_EN, PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(false));
+	regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
+
+	mutex_unlock(&pc->lock);
+
+	devm_free_irq(&pdev->dev, v4->irq, pc);
+	counter_unregister(pc->counter);
+
+	if (was_enabled) {
+		clk_rate_exclusive_put(v4->core);
+		clk_disable(v4->core);
+		clk_disable(v4->pclk);
+	}
+}
+
+static struct platform_driver rockchip_pwm_capture_driver = {
+	.probe = rockchip_pwm_capture_probe,
+	.remove = rockchip_pwm_capture_remove,
+	.driver = {
+		.name = "rockchip-pwm-v4-capture",
+	},
+};
+module_platform_driver(rockchip_pwm_capture_driver);
+MODULE_ALIAS("platform:rockchip-pwm-v4-capture");
+
+MODULE_AUTHOR("Nicolas Frattaroli <nicolas.frattaroli@collabora.com>");
+MODULE_AUTHOR("Damon Ding <damon.ding@rock-chips.com>");
+MODULE_DESCRIPTION("Rockchip PWM Counter Capture Driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("COUNTER");
-- 
2.34.1

