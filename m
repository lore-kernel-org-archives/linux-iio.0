Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998345;
	b=EyT1RA4agMJUD454HdtXaeGj2vKQwxbO463cKKp/zj+sCWOR64/hYFALMuOefO+AmtXd
	 AtstHnuhRMgE0xmQWSiriDMMscCH9MN8oL9iqOJNDPPrm7vheEKZTssFpxS7wfQsWCUaf
	 ogtNHxLj6WxQhR1VLTaazBF9NZhcdbGuROZgurCfz/66GJdzbrTpoyKGfiAYKrSQ6EEGV
	 2NFADRT9WrhYJb9vOYmEcW1t38epiZRYlgOVcqjIuaoThSWgYmPAJIaLwPFx/IukzGKQC
	 03/5xYZ/Y3Qzh9K0ox1sJYsBhVVYPKUGyi5iLyFEbGC4BZTWG3cT3/+IooSePdNZ6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998345;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=rrwlyClT4Hykf52ARMlcoD4VHHxBbdAOYaddXM1WFa4=;
	b=ftOYBwwprJi3FbMnwHSlkqnXgOAb+ii4vH9XC97fnzN8qeuzx//NedxpV6sxUj2VWbkp
	 qi8IQTRtmHtIpbn9RZtkSNtmHd/MmcXXGvB+GQ90TDNuXqqcoZgYqDygD9iWd1k6OvdUk
	 gCbgDW+t/P3L0i6ey4kIWLGihdQKh+2g4f0MTT+LxYgjf5sCgv+3+fCNSGU1uc2Zi70M/
	 9uU3PX93Rl1iICu590uVv8kl6qhcyqRn1oyfdju7GzsLjItZzE8FSDgzR71fJcCmOciHv
	 fWu+Xs0FUrr0mn3z7daVy/PQ9BGRVN+InEwMfnd9lLTy6frVeKYVOjfPyOdbXCkM4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="enw0TD/S";
	arc=none smtp.remote-ip=47.251.158.174
Received: from mail-m158174.netease.com (mail-m158174.netease.com [47.251.158.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AA8606A680;
	Wed, 23 Dec 2026 03:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AA8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=enw0TD/S
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ecdf24d;
	Wed, 23 Dec 2026 11:58:46 +0800 (GMT+08:00)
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
Subject: [PATCH v11 5/6] counter: Add rockchip-pwm-capture driver
Date: Wed, 23 Dec 2026 11:58:31 +0800
Message-Id: <20261223035832.3903082-6-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223035832.3903082-1-damon.ding@rock-chips.com>
References: <20261223035832.3903082-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2a10d326803a8kunmfc93c332313437
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGh5KVk1CQh0ZGR5KGktITFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=enw0TD/SqM4JoSKRZTwa6tb+Wnoge6ZMrp6ru/UQsfBFjpxGjAQoh7zuu8nIZymcnsh4s9Cn0DGINcevyCs/HkKU9neqbaE3yW0eUQ0TbvFzO5H1tJqKTfd1hPrqg3YzryeJNr8am9m7nglSYkuQgx+Wq039CeZbAqxTRBfnR2Q=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=rrwlyClT4Hykf52ARMlcoD4VHHxBbdAOYaddXM1WFa4=;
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

Changes in v11:
- Serialize the interrupt enable mask updates of events_configure(),
  remove() and resume() with a spinlock. (Sashiko)

Changes in v10:
- Clear the capture status before delivering events in the IRQ handler,
  so an edge completing during delivery re-asserts the status instead
  of being cleared away. (Sashiko)
- Restore the event mask after re-enabling the hardware on resume and
  initialize it to the disabled state in probe. (Sashiko)
- Reject event configuration with -ENODEV once removal started, so a
  late ENABLE_EVENTS ioctl cannot unmask the capture interrupts.
  (Sashiko)

Changes in v9:
- Read the enable state from the ENABLE and CTRL registers instead of
  caching it, matching PWMV4_CTRL_CAP_FLAGS, so enable_read() works in
  hardirq context without a mutex and count_read() always returns the
  latched hardware values.
- Pulse PWMV4_CTRL_UPDATE_EN when enabling capture, so the capture mode
  written to PWM_CTRL is latched. (Sashiko)
- Implement .events_configure() to unmask the capture interrupts only
  for watched channels, clearing stale capture status first. (Sashiko)
- Reject enable writes with -ENODEV once removal started, so a
  concurrent sysfs write cannot re-enable the channel after remove()
  quiesced it. (Sashiko)
- Add suspend/resume callbacks that stop capture before the PWMv4 state
  is lost and reprogram the channel on resume. (Sashiko)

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
 MAINTAINERS                            |   1 +
 drivers/counter/Kconfig                |   7 +
 drivers/counter/Makefile               |   1 +
 drivers/counter/rockchip-pwm-capture.c | 527 +++++++++++++++++++++++++
 4 files changed, 536 insertions(+)
 create mode 100644 drivers/counter/rockchip-pwm-capture.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 1038fc4d4261..75467bfd463c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24419,6 +24419,7 @@ L:	linux-iio@vger.kernel.org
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
index 000000000000..d3b546fdd8c9
--- /dev/null
+++ b/drivers/counter/rockchip-pwm-capture.c
@@ -0,0 +1,527 @@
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
+#include <linux/list.h>
+#include <linux/mfd/rockchip-pwm-v4.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/regmap.h>
+#include <linux/spinlock.h>
+
+struct rockchip_pwm_capture {
+	struct rockchip_pwm_v4 *v4;
+	struct counter_device *counter;
+	struct mutex lock;
+	spinlock_t int_lock;
+	u32 int_en;
+	bool enabled;	/* capture state saved across suspend */
+	bool removing;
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
+static int rkpwmc_hw_get_clocks(struct rockchip_pwm_capture *pc)
+{
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	int ret;
+
+	/*
+	 * Capture interrupts require the APB clock to stay enabled, so keep a
+	 * reference for as long as capture is running.
+	 */
+	ret = clk_enable(v4->pclk);
+	if (ret)
+		return ret;
+
+	ret = clk_enable(v4->core);
+	if (ret)
+		goto err_pclk;
+
+	ret = clk_rate_exclusive_get(v4->core);
+	if (ret)
+		goto err_core;
+
+	return 0;
+
+err_core:
+	clk_disable(v4->core);
+err_pclk:
+	clk_disable(v4->pclk);
+
+	return ret;
+}
+
+static void rkpwmc_hw_put_clocks(struct rockchip_pwm_capture *pc)
+{
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+
+	clk_rate_exclusive_put(v4->core);
+	clk_disable(v4->core);
+	clk_disable(v4->pclk);
+}
+
+static int rkpwmc_hw_enable(struct rockchip_pwm_capture *pc)
+{
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+	int ret;
+
+	ret = rkpwmc_hw_get_clocks(pc);
+	if (ret)
+		return ret;
+
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false));
+	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CAP_FLAGS);
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
+	regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(true) | PWMV4_CLK_EN(true));
+
+	return 0;
+}
+
+static void rkpwmc_hw_disable(struct rockchip_pwm_capture *pc)
+{
+	struct rockchip_pwm_v4 *v4 = pc->v4;
+
+	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN(false));
+
+	synchronize_irq(v4->irq);
+	regmap_write(v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
+}
+
+static int rkpwmc_hw_is_enabled(struct rockchip_pwm_capture *pc, bool *enabled)
+{
+	u32 val;
+	u32 ctrl;
+	int ret;
+
+	ret = regmap_read(pc->v4->map, PWMV4_REG_ENABLE, &val);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(pc->v4->map, PWMV4_REG_CTRL, &ctrl);
+	if (ret)
+		return ret;
+
+	*enabled = (val & PWMV4_EN_BOTH_MASK) == PWMV4_EN_BOTH_MASK &&
+		   (ctrl & PWMV4_CTRL_COM_MASK) == PWMV4_CTRL_CAP_CONF;
+
+	return 0;
+}
+
+static int rkpwmc_enable_read(struct counter_device *counter,
+			      struct counter_count *count,
+			      u8 *enable)
+{
+	struct rockchip_pwm_capture *pc = counter_priv(counter);
+	bool enabled;
+	int ret;
+
+	ret = rkpwmc_hw_is_enabled(pc, &enabled);
+	if (ret)
+		return ret;
+
+	*enable = enabled;
+
+	return 0;
+}
+
+static int rkpwmc_enable_write(struct counter_device *counter,
+			       struct counter_count *count,
+			       u8 enable)
+{
+	struct rockchip_pwm_capture *pc = counter_priv(counter);
+	bool enabled;
+	int ret;
+
+	guard(mutex)(&pc->lock);
+
+	if (pc->removing)
+		return -ENODEV;
+
+	ret = rkpwmc_hw_is_enabled(pc, &enabled);
+	if (ret)
+		return ret;
+
+	if (enable == enabled)
+		return 0;
+
+	if (enable)
+		return rkpwmc_hw_enable(pc);
+
+	rkpwmc_hw_disable(pc);
+	rkpwmc_hw_put_clocks(pc);
+
+	return 0;
+}
+
+static struct counter_comp rkpwmc_ext[] = {
+	COUNTER_COMP_ENABLE(rkpwmc_enable_read, rkpwmc_enable_write),
+};
+
+enum rkpwmc_count_id {
+	RKPWMC_COUNT_LPC = 0,
+	RKPWMC_COUNT_HPC = 1,
+};
+
+static struct counter_count rkpwmc_counts[] = {
+	{
+		.id = RKPWMC_COUNT_LPC,
+		.name = "Low Polarity Capture",
+		.functions_list = rkpwmc_functions,
+		.num_functions = ARRAY_SIZE(rkpwmc_functions),
+		.synapses = rkpwmc_pwm_synapses,
+		.num_synapses = ARRAY_SIZE(rkpwmc_pwm_synapses),
+		.ext = rkpwmc_ext,
+		.num_ext = ARRAY_SIZE(rkpwmc_ext),
+	},
+	{
+		.id = RKPWMC_COUNT_HPC,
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
+	switch (count->id) {
+	case RKPWMC_COUNT_LPC:
+		ret = regmap_read(v4->map, PWMV4_REG_LPC, &val);
+		break;
+	case RKPWMC_COUNT_HPC:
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
+static int rkpwmc_events_configure(struct counter_device *counter)
+{
+	struct rockchip_pwm_capture *pc = counter_priv(counter);
+	struct counter_event_node *event_node;
+	u32 int_en = PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false);
+	unsigned long flags;
+	bool requested = false;
+
+	list_for_each_entry(event_node, &counter->events_list, l) {
+		if (event_node->event != COUNTER_EVENT_CAPTURE)
+			return -EINVAL;
+
+		switch (event_node->channel) {
+		case RKPWMC_COUNT_LPC:
+			int_en |= PWMV4_INT_LPC_W(true);
+			requested = true;
+			break;
+		case RKPWMC_COUNT_HPC:
+			int_en |= PWMV4_INT_HPC_W(true);
+			requested = true;
+			break;
+		default:
+			return -EINVAL;
+		}
+	}
+
+	spin_lock_irqsave(&pc->int_lock, flags);
+	if (READ_ONCE(pc->removing)) {
+		spin_unlock_irqrestore(&pc->int_lock, flags);
+		return -ENODEV;
+	}
+
+	WRITE_ONCE(pc->int_en, int_en);
+	if (requested)
+		regmap_write(pc->v4->map, PWMV4_REG_INTSTS, PWMV4_CAPTURE_INT_MASK);
+
+	regmap_write(pc->v4->map, PWMV4_REG_INT_EN, int_en);
+	spin_unlock_irqrestore(&pc->int_lock, flags);
+
+	return 0;
+}
+
+static const struct counter_ops rkpwmc_ops = {
+	.function_read = rkpwmc_function_read,
+	.action_read = rkpwmc_action_read,
+	.count_read = rkpwmc_count_read,
+	.events_configure = rkpwmc_events_configure,
+	.watch_validate = rkpwmc_watch_validate,
+};
+
+static irqreturn_t rkpwmc_irq_handler(int irq, void *data)
+{
+	struct rockchip_pwm_capture *pc = data;
+	u32 intsts;
+	u32 inten;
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
+	regmap_write(pc->v4->map, PWMV4_REG_INTSTS, intsts);
+
+	if (intsts & PWMV4_INT_LPC)
+		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 0);
+
+	if (intsts & PWMV4_INT_HPC)
+		counter_push_event(pc->counter, COUNTER_EVENT_CAPTURE, 1);
+
+	return IRQ_HANDLED;
+}
+
+static int rkpwmc_suspend(struct device *dev)
+{
+	struct rockchip_pwm_capture *pc = dev_get_drvdata(dev);
+	bool enabled;
+	int ret;
+
+	guard(mutex)(&pc->lock);
+
+	ret = rkpwmc_hw_is_enabled(pc, &enabled);
+	if (ret)
+		return ret;
+
+	pc->enabled = enabled;
+
+	if (!enabled)
+		return 0;
+
+	rkpwmc_hw_disable(pc);
+	rkpwmc_hw_put_clocks(pc);
+
+	return 0;
+}
+
+static int rkpwmc_resume(struct device *dev)
+{
+	struct rockchip_pwm_capture *pc = dev_get_drvdata(dev);
+	unsigned long flags;
+
+	guard(mutex)(&pc->lock);
+
+	if (pc->enabled) {
+		int ret = rkpwmc_hw_enable(pc);
+
+		if (ret)
+			return ret;
+	}
+
+	spin_lock_irqsave(&pc->int_lock, flags);
+	regmap_write(pc->v4->map, PWMV4_REG_INT_EN, READ_ONCE(pc->int_en));
+	spin_unlock_irqrestore(&pc->int_lock, flags);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(rkpwmc_pm_ops, rkpwmc_suspend, rkpwmc_resume);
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
+	spin_lock_init(&pc->int_lock);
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
+	pc->int_en = PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false);
+	regmap_write(v4->map, PWMV4_REG_INT_EN, pc->int_en);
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
+	unsigned long flags;
+	bool was_enabled = false;
+
+	mutex_lock(&pc->lock);
+
+	/* Deassert the shared interrupt line before freeing the IRQ. */
+	spin_lock_irqsave(&pc->int_lock, flags);
+	pc->removing = true;
+	regmap_write(v4->map, PWMV4_REG_INT_EN,
+		     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
+	spin_unlock_irqrestore(&pc->int_lock, flags);
+
+	if (rkpwmc_hw_is_enabled(pc, &was_enabled))
+		dev_warn(&pdev->dev, "failed to read enable state\n");
+
+	rkpwmc_hw_disable(pc);
+
+	mutex_unlock(&pc->lock);
+
+	devm_free_irq(&pdev->dev, v4->irq, pc);
+	counter_unregister(pc->counter);
+
+	if (was_enabled)
+		rkpwmc_hw_put_clocks(pc);
+}
+
+static struct platform_driver rockchip_pwm_capture_driver = {
+	.probe = rockchip_pwm_capture_probe,
+	.remove = rockchip_pwm_capture_remove,
+	.driver = {
+		.name = "rockchip-pwm-v4-capture",
+		.pm = pm_sleep_ptr(&rkpwmc_pm_ops),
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

