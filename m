Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646653;
	b=rNE+UYs7mfygzYZ8aiSeJdIsDsLdPuUUyss2lVHy7xwZlFqYJvmb8XZ0Jd9UQhbcn1/1
	 prpieeon8wVu2y8G0JpZJj2tVx7lr8pdVCrLYarlt26rFvwPUvArgD6D2kEjitdqN093Q
	 2bDxcQYdeK0uXjTuAm/HFY78RHN2Y2xKTh37f23o/f1Jeycfs861YvLzHv3+gPgsKR3s5
	 I9LWepKvyG1R/tcPhL5oEjn8iCPkHoVEOBZtXwHgXdfkG5OG//rmu06dVgK3AP7XUrVSx
	 ZFtyrAGy6VV90t/kONmk6ENZgupuuDmD7QvKvKdQW6VGcBiseo1pVkmpYthn8N7bIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646653;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=5E3otHUdhI4Vj1BhqeAxskbAqqDDxJnvia5hYxbCOsk=;
	b=hE41qy+Yxe82U9a8sipmHHQodigtAOzv1paCm5Knn+vOCRRONCdylc59IEBTOWY+cJI8
	 /mECUiKZNCEE5IDQdIVfGFxhu72HZD/kxq3+tApwbjaPMc/wQtyWnjfpwXkG+pEoFlaZY
	 BJFR3dDiTR/oo+AR4kC4iEMxP7yFGE565yapenQkjr2NqN+aEz/qFwaw5qRtN4LHqSuW+
	 hv4IgYTw2yWD00IsfzBOGr5nJzFvluzXP70PDzsHUbYbaDQLonxKEvhhbk8GEFxTYq0VC
	 rqiOsHbT5FWYngJ3rYsukeUtC5bQDk1BYh0H9QXHGNyuyuBFm7LiV+BCsMdKFXEr8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EzQTyyBJ;
	arc=none smtp.remote-ip=103.209.128.128
Received: from mail-m128128.netease.com (mail-m128128.netease.com [103.209.128.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F19E606A31F;
	Mon,  7 Dec 2026 12:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F19E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EzQTyyBJ
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002b546e;
	Mon, 7 Dec 2026 20:30:42 +0800 (GMT+08:00)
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
Subject: [PATCH v6 2/5] mfd: Add Rockchip PWMv4 core driver
Date: Mon,  7 Dec 2026 20:30:23 +0800
Message-Id: <20261207123026.2491912-3-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2507c22b803a8kunmc4eca8ca24fdde
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTxhLVh9NSENITUsZHUMaQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=EzQTyyBJR+yIE8FYpHLe1XD5naisj3TLlHVFy7GGiwzUCl3TRFq61Hgj+OxQvpZNtJxZ4zBtZCsd5u5e7gmKPCxotHEl+ocu+4Y35Sg6Dg1n6ZPwcvs1ZLv7FuWAvYnpeorKqyQs7BKp9/pNUMsNdjwJrw0GfF8ipwFCyjAxT1c=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=5E3otHUdhI4Vj1BhqeAxskbAqqDDxJnvia5hYxbCOsk=;
	h=date:mime-version:subject:message-id:from;

From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

The Rockchip PWMv4 hardware exposes several functions (PWM generation,
capture, ...) that share the same register range, clocks and interrupt.
Their drivers live in different subsystems, so a small core driver is
needed to own the shared resources and to register the individual
function devices.

Only one function may be active per channel. The function is selected
statically in the device tree, and the core refuses to probe if more
than one function child is enabled.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Replace the runtime MFD cell based feature arbitration with a static
  device-tree selection: the core owns the shared resources and
  populates real function child devices.
- Select the working clock source statically from "rockchip,clk-src"
  property instead of allowing it to be switched at runtime.
- Provide a regmap to the function drivers and drop readl()/writel()
  wrappers.
- Register the clock mux with devm_clk_hw_register_mux_parent_hws() and
  obtain the consumer clock with devm_clk_hw_get_clk(), removing the
  manual unregister path.
- Use dev_err_probe() on the clock mux prepare failure, drop the
  redundant ioremap error message, and acquire the clocks in a loop.
- Rename the instance data to "ddata" and name the header and Kconfig
  symbol after PWMv4 (rockchip-pwm-v4.h, MFD_ROCKCHIP_PWM_V4).
- Condense the shared register header to short Rockchip-style
  definitions.
- Refuse to probe if more than one function child is enabled, since the
  hardware mode is shared between functions.
- Enable the bus clock around the clock mux registration, since the
  common clock core reads the current parent from the controller's
  CLK_CTRL register while registering the mux.
---
 drivers/mfd/Kconfig                 |  15 ++
 drivers/mfd/Makefile                |   1 +
 drivers/mfd/rockchip-pwm-v4.c       | 203 ++++++++++++++++++++++++++++
 include/linux/mfd/rockchip-pwm-v4.h | 142 +++++++++++++++++++
 4 files changed, 361 insertions(+)
 create mode 100644 drivers/mfd/rockchip-pwm-v4.c
 create mode 100644 include/linux/mfd/rockchip-pwm-v4.h

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..d577e15fd259 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1433,6 +1433,21 @@ config MFD_RN5T618
 	  additional drivers must be enabled in order to use the
 	  functionality of the device.
 
+config MFD_ROCKCHIP_PWM_V4
+	tristate "Rockchip PWMv4 multi-function core"
+	depends on ARCH_ROCKCHIP || COMPILE_TEST
+	depends on OF
+	depends on HAS_IOMEM
+	depends on COMMON_CLK
+	help
+	  Core driver for the multi-function PWMv4 hardware block. It owns
+	  the shared registers, clocks and interrupt, and registers the
+	  individual function devices whose drivers live in their respective
+	  subsystems.
+
+	  Only one function can be active per channel at a time; the function
+	  is selected statically in the device tree.
+
 config MFD_SEC_CORE
 	tristate
 	select MFD_CORE
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..a67f9ec9404b 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -235,6 +235,7 @@ obj-$(CONFIG_MFD_RK8XX)		+= rk8xx-core.o
 obj-$(CONFIG_MFD_RK8XX_I2C)	+= rk8xx-i2c.o
 obj-$(CONFIG_MFD_RK8XX_SPI)	+= rk8xx-spi.o
 obj-$(CONFIG_MFD_RN5T618)	+= rn5t618.o
+obj-$(CONFIG_MFD_ROCKCHIP_PWM_V4)	+= rockchip-pwm-v4.o
 sec-core-objs			:= sec-common.o sec-irq.o
 obj-$(CONFIG_MFD_SEC_CORE)	+= sec-core.o
 obj-$(CONFIG_MFD_SEC_ACPM)	+= sec-acpm.o
diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
new file mode 100644
index 000000000000..b861e67fb6b3
--- /dev/null
+++ b/drivers/mfd/rockchip-pwm-v4.c
@@ -0,0 +1,203 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2025 Collabora Ltd.
+ * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
+ *
+ * Core driver for Rockchip's PWMv4 hardware block.
+ *
+ * This hardware exposes several functions (PWM output, capture, ...) that
+ * share the same register range, clocks and interrupt. The core driver owns
+ * these shared resources and registers the individual function devices, whose
+ * drivers live in their respective subsystems.
+ *
+ * Only one function can be active on a channel at a time. The function is
+ * selected statically through the device tree: the core refuses to probe if
+ * more than one function child is enabled for the same channel.
+ *
+ * Authors:
+ *     Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
+ *     Damon Ding <damon.ding@rock-chips.com>
+ */
+
+#include <linux/array_size.h>
+#include <linux/clk.h>
+#include <linux/clk-provider.h>
+#include <linux/mfd/rockchip-pwm-v4.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/string.h>
+
+static const struct regmap_config rockchip_pwm_v4_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = PWMV4_REG_BLOCK_SIZE - 4,
+};
+
+static void rockchip_pwm_v4_clk_unprepare(void *data)
+{
+	clk_unprepare(data);
+}
+
+static int rockchip_pwm_v4_set_clk_src(struct rockchip_pwm_v4 *ddata)
+{
+	struct device *dev = ddata->dev;
+	const char *src;
+	struct clk *parent;
+	int ret;
+
+	if (device_property_read_string(dev, "rockchip,clk-src", &src))
+		src = "pwm";
+
+	if (!strcmp(src, "pwm"))
+		parent = ddata->pwm_clk;
+	else if (!strcmp(src, "osc"))
+		parent = ddata->osc_clk;
+	else if (!strcmp(src, "rc"))
+		parent = ddata->rc_clk;
+	else
+		return dev_err_probe(dev, -EINVAL, "invalid 'rockchip,clk-src' value '%s'\n", src);
+
+	/* The mux register lives in the controller, so enable its bus clock. */
+	ret = clk_enable(ddata->pclk);
+	if (ret)
+		return ret;
+
+	ret = clk_set_parent(ddata->core, parent);
+	clk_disable(ddata->pclk);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to select '%s' as clock source\n", src);
+
+	return 0;
+}
+
+static int rockchip_pwm_v4_probe(struct platform_device *pdev)
+{
+	static const char * const clk_names[] = { "pclk", "pwm", "osc", "rc" };
+	struct device *dev = &pdev->dev;
+	struct rockchip_pwm_v4 *ddata;
+	const struct clk_hw *parent_hws[3];
+	struct clk **clks[ARRAY_SIZE(clk_names)];
+	struct clk_hw *mux;
+	char *mux_name;
+	int i;
+	int ret;
+
+	ddata = devm_kzalloc(dev, sizeof(*ddata), GFP_KERNEL);
+	if (!ddata)
+		return -ENOMEM;
+
+	ddata->dev = dev;
+
+	ddata->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(ddata->base))
+		return PTR_ERR(ddata->base);
+
+	ddata->map = devm_regmap_init_mmio_clk(dev, "pclk", ddata->base,
+					       &rockchip_pwm_v4_regmap_config);
+	if (IS_ERR(ddata->map))
+		return dev_err_probe(dev, PTR_ERR(ddata->map), "failed to init regmap\n");
+
+	clks[0] = &ddata->pclk;
+	clks[1] = &ddata->pwm_clk;
+	clks[2] = &ddata->osc_clk;
+	clks[3] = &ddata->rc_clk;
+	for (i = 0; i < ARRAY_SIZE(clk_names); i++) {
+		*clks[i] = devm_clk_get_prepared(dev, clk_names[i]);
+		if (IS_ERR(*clks[i]))
+			return dev_err_probe(dev, PTR_ERR(*clks[i]),
+					     "couldn't get and prepare '%s' clock\n", clk_names[i]);
+	}
+
+	ddata->irq = platform_get_irq(pdev, 0);
+	if (ddata->irq < 0)
+		return dev_err_probe(dev, ddata->irq, "couldn't get irq\n");
+
+	mux_name = devm_kasprintf(dev, GFP_KERNEL, "%s_chosen", dev_name(dev));
+	if (!mux_name)
+		return -ENOMEM;
+
+	ret = clk_enable(ddata->pclk);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable APB clock\n");
+
+	parent_hws[0] = __clk_get_hw(ddata->pwm_clk);
+	parent_hws[1] = __clk_get_hw(ddata->osc_clk);
+	parent_hws[2] = __clk_get_hw(ddata->rc_clk);
+	mux = devm_clk_hw_register_mux_parent_hws(dev, mux_name, parent_hws,
+						  ARRAY_SIZE(parent_hws), CLK_SET_RATE_PARENT,
+						  ddata->base + PWMV4_REG_CLK_CTRL,
+						  PWMV4_CLK_SRC_SHIFT, PWMV4_CLK_SRC_WIDTH,
+						  CLK_MUX_HIWORD_MASK, NULL);
+
+	clk_disable(ddata->pclk);
+
+	if (IS_ERR(mux))
+		return dev_err_probe(dev, PTR_ERR(mux), "failed to register PWM clock mux\n");
+
+	ddata->core = devm_clk_hw_get_clk(dev, mux, "core");
+	if (IS_ERR(ddata->core))
+		return dev_err_probe(dev, PTR_ERR(ddata->core), "failed to get PWM clock mux\n");
+
+	ret = clk_prepare(ddata->core);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to prepare PWM clock mux\n");
+
+	ret = devm_add_action_or_reset(dev, rockchip_pwm_v4_clk_unprepare, ddata->core);
+	if (ret)
+		return ret;
+
+	ret = rockchip_pwm_v4_set_clk_src(ddata);
+	if (ret)
+		return ret;
+
+	/*
+	 * A channel can only run one function at a time. Refuse to probe if
+	 * the device tree enables more than one function child.
+	 */
+	if (of_get_available_child_count(dev->of_node) > 1) {
+		dev_err(dev, "only one function may be enabled per PWMv4 channel\n");
+		return -EINVAL;
+	}
+
+	platform_set_drvdata(pdev, ddata);
+
+	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to populate function devices\n");
+		of_platform_depopulate(dev);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void rockchip_pwm_v4_remove(struct platform_device *pdev)
+{
+	of_platform_depopulate(&pdev->dev);
+}
+
+static const struct of_device_id rockchip_pwm_v4_of_match[] = {
+	{ .compatible = "rockchip,rk3576-pwm" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, rockchip_pwm_v4_of_match);
+
+static struct platform_driver rockchip_pwm_v4_driver = {
+	.probe = rockchip_pwm_v4_probe,
+	.remove = rockchip_pwm_v4_remove,
+	.driver = {
+		.name = "rockchip-pwm-v4",
+		.of_match_table = rockchip_pwm_v4_of_match,
+	},
+};
+module_platform_driver(rockchip_pwm_v4_driver);
+
+MODULE_AUTHOR("Nicolas Frattaroli <nicolas.frattaroli@collabora.com>");
+MODULE_AUTHOR("Damon Ding <damon.ding@rock-chips.com>");
+MODULE_DESCRIPTION("Rockchip PWMv4 Core Driver");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/mfd/rockchip-pwm-v4.h b/include/linux/mfd/rockchip-pwm-v4.h
new file mode 100644
index 000000000000..408ebe6906c9
--- /dev/null
+++ b/include/linux/mfd/rockchip-pwm-v4.h
@@ -0,0 +1,142 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright (c) 2025 Collabora Ltd.
+ * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
+ *
+ * Definitions shared by the core driver and the function drivers of
+ * Rockchip's PWMv4 hardware block.
+ *
+ * Authors:
+ *     Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
+ *     Damon Ding <damon.ding@rock-chips.com>
+ */
+
+#ifndef __LINUX_MFD_ROCKCHIP_PWM_V4_H__
+#define __LINUX_MFD_ROCKCHIP_PWM_V4_H__
+
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/compiler.h>
+#include <linux/device.h>
+#include <linux/hw_bitfield.h>
+#include <linux/regmap.h>
+#include <linux/types.h>
+
+#define PWMV4_REG_BLOCK_SIZE		0x1000
+
+#define PWMV4_REG_VERSION		0x000
+#define PWMV4_REG_ENABLE		0x004
+#define PWMV4_REG_CLK_CTRL		0x008
+#define PWMV4_REG_CTRL			0x00c
+#define PWMV4_REG_PERIOD		0x010
+#define PWMV4_REG_DUTY			0x014
+#define PWMV4_REG_OFFSET		0x018
+#define PWMV4_REG_RPT			0x01c
+#define PWMV4_REG_FILTER_CTRL		0x020
+#define PWMV4_REG_CNT			0x024
+#define PWMV4_REG_ENABLE_DELAY		0x028
+#define PWMV4_REG_HPC			0x02c
+#define PWMV4_REG_LPC			0x030
+#define PWMV4_REG_BIPHASIC_CNT_CTRL0	0x040
+#define PWMV4_REG_BIPHASIC_CNT_CTRL1	0x044
+#define PWMV4_REG_BIPHASIC_CNT_TIMER	0x048
+#define PWMV4_REG_BIPHASIC_CNT_RES	0x04c
+#define PWMV4_REG_BIPHASIC_CNT_RES_S	0x050
+#define PWMV4_REG_INTSTS		0x070
+#define PWMV4_REG_INT_EN		0x074
+#define PWMV4_REG_INT_MASK		0x078
+
+/* ENABLE */
+#define PWMV4_CHN_CNT_RD_EN(v)		FIELD_PREP_WM16(BIT(5), (v))
+#define PWMV4_GLOBAL_CTRL_EN(v)		FIELD_PREP_WM16(BIT(4), (v))
+#define PWMV4_FORCE_CLK_EN(v)		FIELD_PREP_WM16(BIT(3), (v))
+#define PWMV4_CTRL_UPDATE_EN		FIELD_PREP_WM16_CONST(BIT(2), 1)
+#define PWMV4_EN_MASK			BIT(1)
+#define PWMV4_EN(v)			FIELD_PREP_WM16(PWMV4_EN_MASK, ((v) ? 1 : 0))
+#define PWMV4_CLK_EN_MASK		BIT(0)
+#define PWMV4_CLK_EN(v)			FIELD_PREP_WM16(PWMV4_CLK_EN_MASK, ((v) ? 1 : 0))
+#define PWMV4_EN_BOTH_MASK		(PWMV4_EN_MASK | PWMV4_CLK_EN_MASK)
+
+/* CLK_CTRL */
+#define PWMV4_CLK_GLOBAL(v)		FIELD_PREP_WM16(BIT(15), (v))
+#define PWMV4_CLK_SRC_PLL		0x0U
+#define PWMV4_CLK_SRC_CRYSTAL		0x1U
+#define PWMV4_CLK_SRC_RC		0x2U
+#define PWMV4_CLK_SRC_SHIFT		13
+#define PWMV4_CLK_SRC_WIDTH		2
+#define PWMV4_CLK_SCALE_F(v)		FIELD_PREP_WM16(GENMASK(12, 4), (v))
+#define PWMV4_CLK_PRESCALE_F(v)		FIELD_PREP_WM16(GENMASK(2, 0), (v))
+
+/* CTRL */
+#define PWMV4_CTRL_IN_SEL(v)		FIELD_PREP_WM16(GENMASK(8, 6), (v))
+#define PWMV4_CTRL_UNALIGNED(v)		FIELD_PREP_WM16(BIT(5), (v))
+#define PWMV4_LEFT_ALIGNED		0x0U
+#define PWMV4_CENTRE_ALIGNED		0x1U
+#define PWMV4_CTRL_OUT_MODE(v)		FIELD_PREP_WM16(BIT(4), (v))
+#define PWMV4_POLARITY_N		0x0U
+#define PWMV4_POLARITY_P		0x1U
+#define PWMV4_INACTIVE_POL(v)		FIELD_PREP_WM16(BIT(3), (v))
+#define PWMV4_DUTY_POL_SHIFT		2
+#define PWMV4_DUTY_POL_MASK		BIT(PWMV4_DUTY_POL_SHIFT)
+#define PWMV4_DUTY_POL(v)		FIELD_PREP_WM16(PWMV4_DUTY_POL_MASK, (v))
+#define PWMV4_MODE_ONESHOT		0x0U
+#define PWMV4_MODE_CONT			0x1U
+#define PWMV4_MODE_CAPTURE		0x2U
+#define PWMV4_MODE_MASK			GENMASK(1, 0)
+#define PWMV4_MODE(v)			FIELD_PREP_WM16(PWMV4_MODE_MASK, (v))
+#define PWMV4_CTRL_COM_FLAGS		(PWMV4_INACTIVE_POL(PWMV4_POLARITY_N) |	\
+					 PWMV4_DUTY_POL(PWMV4_POLARITY_P) |	\
+					 PWMV4_CTRL_OUT_MODE(PWMV4_LEFT_ALIGNED) | \
+					 PWMV4_CTRL_UNALIGNED(true))
+#define PWMV4_CTRL_CONT_FLAGS		(PWMV4_MODE(PWMV4_MODE_CONT) | PWMV4_CTRL_COM_FLAGS)
+#define PWMV4_CTRL_CAP_FLAGS		(PWMV4_MODE(PWMV4_MODE_CAPTURE) | PWMV4_CTRL_COM_FLAGS)
+
+/* INTSTS / INT_EN */
+#define PWMV4_INT_LPC			BIT(0)
+#define PWMV4_INT_HPC			BIT(1)
+#define PWMV4_INT_LPC_W(v)		FIELD_PREP_WM16(PWMV4_INT_LPC, ((v) ? 1 : 0))
+#define PWMV4_INT_HPC_W(v)		FIELD_PREP_WM16(PWMV4_INT_HPC, ((v) ? 1 : 0))
+
+/**
+ * struct rockchip_pwm_v4 - shared state of a single PWMv4 channel
+ * @dev: the core platform device
+ * @base: pointer to the MMIO registers
+ * @map: regmap for the function drivers to access the registers
+ * @pwm_clk: the PLL-derived clock a PWM signal may be derived from
+ * @osc_clk: the crystal oscillator clock a PWM signal may be derived from
+ * @rc_clk: the RC oscillator clock a PWM signal may be derived from
+ * @pclk: the APB bus clock needed for MMIO register access
+ * @core: clk mux selecting between @pwm_clk, @osc_clk and @rc_clk
+ * @irq: the shared interrupt of this channel
+ */
+struct rockchip_pwm_v4 {
+	struct device *dev;
+	void __iomem *base;
+	struct regmap *map;
+	struct clk *pwm_clk;
+	struct clk *osc_clk;
+	struct clk *rc_clk;
+	struct clk *pclk;
+	struct clk *core;
+	int irq;
+};
+
+static inline __pure bool rockchip_pwm_v4_is_enabled(unsigned int val)
+{
+	return (val & PWMV4_EN_BOTH_MASK);
+}
+
+/**
+ * rockchip_pwm_v4_from_dev - get the shared PWMv4 state for a function device
+ * @dev: the function device, a child of the PWMv4 core device
+ *
+ * Function drivers obtain their shared resources through this helper. Keeping
+ * the lookup centralized makes it possible to support layouts where a function
+ * no longer lives below a core device, as is expected for later IP revisions.
+ */
+static inline struct rockchip_pwm_v4 *rockchip_pwm_v4_from_dev(struct device *dev)
+{
+	return dev_get_drvdata(dev->parent);
+}
+
+#endif /* __LINUX_MFD_ROCKCHIP_PWM_V4_H__ */
-- 
2.34.1

