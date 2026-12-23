Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998336;
	b=2SLzh+RIguPk3Au9XLtGyCGD+wsPrXY2T0MPsKWdXlzL31uqlUdeyWk/HVpTZWJnC4yh
	 uqbbi//52r1p9wKlz6RlA7yIoZhCWR+BbGVbF6Gk+12p+chcC8sqMoMcp4i8eu/pkZj6b
	 eDJAO1dmkCvT+4zY8DD7HVMSNQrO1IbIULT7Nviue4W1Co9kKuW90GNk418+Id/et85xj
	 U9F+OF5w45Cenbux2yTbpES5oxn40BU8K9vuSAMy0gBHfAFYuKPRe+Yx0c1FWVdSbl8RK
	 DlG+mdL9lmG+5QUe7AHy9koOtdgmbNUvDgDoDJ08UxhPQNe4PRVOakN3le4PgztOEGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998336;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ZJOI7zdtPX1EKLZWTWP0T7K3un3wEHrUDqdHqjR+JQg=;
	b=lixiohCEyyTzxn2TGRLP/aTRhovHvRSKd/djg4AmSni0WkHWMLc3Mwq8oC7TqaHdKP01
	 VhYHSsjeRMmOx99CiAxQec6yr6VxrhROg+53l0l5UBHwCsttaGQUFVObW/PszPPj+8m8T
	 IPT7tWzrCTwKJ58DGPENUEgNiU8gmBkK3QSwomHkTT1EZf1mNw+U9iM8B+m+oNb33CknE
	 yNEt5AcJl0DUemDUeq+2cBiCOiFJ6z4tGxRXDRRxxZFutOtxrfS+sWMcLG2+y1fjlGaEJ
	 LyUoTsDp0aRvc5gqFy0j5W/IfJ3VXgBFwhonD0m+/Kpt/6Z6CEEYljZRUcqfZdnix5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="Mu/rNUHh";
	arc=none smtp.remote-ip=160.236.53.23
Received: from mail-m1602365323.xmail.ntesmail.com (mail-m1602365323.xmail.ntesmail.com [160.236.53.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4218606A338;
	Wed, 23 Dec 2026 03:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4218606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Mu/rNUHh
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ecdf1da;
	Wed, 23 Dec 2026 11:58:43 +0800 (GMT+08:00)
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
Subject: [PATCH v11 2/6] mfd: rockchip-pwm-v4: Add Rockchip PWMv4 core driver
Date: Wed, 23 Dec 2026 11:58:28 +0800
Message-Id: <20261223035832.3903082-3-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2a10d258e03a8kunmfc93c332313413
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGB9IVkodSkpJHkNOQkMaS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Mu/rNUHhDlZ6XEBtCkE7cXxCAZfLGODWehtuUSfNsjTq4Wf6XIfU35+qowpiujAWj8VVfLN0S3IzbKkh6d5q3s+DOSZtpbWR7UtTo9sV9bMUFKaxAuAu+q4eZ+hZQK882oaX73s5lsecoXggy93olHsUUXE/rMgNwyhGOf+yMI4=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=ZJOI7zdtPX1EKLZWTWP0T7K3un3wEHrUDqdHqjR+JQg=;
	h=date:mime-version:subject:message-id:from;

The PWMv4 hardware exposes several functions (PWM generation, capture,
...) that share the same register range, clocks and interrupt, while
their drivers live in different subsystems. Add a core driver owning
these shared resources, which registers the function device selected
by the "rockchip,pwm-mode" property of the channel node.

The working clock source is selected statically from the
"rockchip,clk-src" property.

Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v10:
- Only get and prepare the APB clock and the selected working clock,
  and drop the unused clock pointers from the shared header. (Sashiko)

Changes in v9:
- Wrap .pm with pm_sleep_ptr(), so the empty struct dev_pm_ops no
  longer stays in .rodata when CONFIG_PM_SLEEP is disabled. (Sashiko)
- Drop the rockchip_pwm_v4_is_enabled() helper from the shared header,
  as each function driver decides differently whether its channel is
  enabled.

Changes in v8:
- Select MFD_CORE, as the probe registers the function device through
  the MFD cell helpers. (Sashiko)
- Save the clock source selector written at probe and restore it on
  resume. (Sashiko)
- Drop the redundant dev_err_probe() after platform_get_irq(), which
  already reports the error. (Sashiko)

Changes in v7:
- Bind to the "rockchip,pwm-mode" property of the channel node instead
  of populating function child devices, following the single-node
  binding rework; modes without a driver yet are rejected with
  -EOPNOTSUPP.
- Select REGMAP_MMIO, as the core uses the regmap MMIO API. (Sashiko)
- Require both enable bits in rockchip_pwm_v4_is_enabled(). (Sashiko)
- Program the clock source through the regmap instead of registering a
  regmap-unaware clock mux over the controller registers, and use the
  selected clock directly. (Sashiko)
- Drop the rockchip_pwm_v4_from_dev() helper; the function drivers use
  dev_get_drvdata() directly. (Sashiko)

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
 MAINTAINERS                         |   2 +
 drivers/mfd/Kconfig                 |  17 +++
 drivers/mfd/Makefile                |   1 +
 drivers/mfd/rockchip-pwm-v4.c       | 176 ++++++++++++++++++++++++++++
 include/linux/mfd/rockchip-pwm-v4.h | 120 +++++++++++++++++++
 5 files changed, 316 insertions(+)
 create mode 100644 drivers/mfd/rockchip-pwm-v4.c
 create mode 100644 include/linux/mfd/rockchip-pwm-v4.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 6de17b066071..1038fc4d4261 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24419,7 +24419,9 @@ L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/pwm/pwm-rockchip.yaml
 F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
+F:	drivers/mfd/rockchip-pwm-v4.c
 F:	drivers/pwm/pwm-rockchip.c
+F:	include/linux/mfd/rockchip-pwm-v4.h
 
 ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT
 M:	Daniel Golle <daniel@makrotopia.org>
diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..520562e7e763 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1433,6 +1433,23 @@ config MFD_RN5T618
 	  additional drivers must be enabled in order to use the
 	  functionality of the device.
 
+config MFD_ROCKCHIP_PWM_V4
+	tristate "Rockchip PWMv4 multi-function core"
+	depends on ARCH_ROCKCHIP || COMPILE_TEST
+	depends on OF
+	depends on HAS_IOMEM
+	depends on COMMON_CLK
+	select MFD_CORE
+	select REGMAP_MMIO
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
index 000000000000..82c80194a1ed
--- /dev/null
+++ b/drivers/mfd/rockchip-pwm-v4.c
@@ -0,0 +1,176 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2025 Collabora Ltd.
+ * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
+ *
+ * Core driver for Rockchip's PWMv4 hardware block.
+ *
+ * This hardware exposes several functions (PWM output, capture, ...) that
+ * share the same register range, clocks and interrupt. The core driver owns
+ * these shared resources and registers the function device selected by the
+ * device tree.
+ *
+ * Only one function can be active on a channel at a time; the function is
+ * selected statically through the "rockchip,pwm-mode" property, which
+ * defaults to PWM output.
+ *
+ * Authors:
+ *     Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
+ *     Damon Ding <damon.ding@rock-chips.com>
+ */
+
+#include <linux/array_size.h>
+#include <linux/clk.h>
+#include <linux/mfd/core.h>
+#include <linux/mfd/rockchip-pwm-v4.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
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
+static const struct mfd_cell rockchip_pwm_v4_output_cell =
+	MFD_CELL_NAME("rockchip-pwm-v4-output");
+
+static const struct mfd_cell rockchip_pwm_v4_capture_cell =
+	MFD_CELL_NAME("rockchip-pwm-v4-capture");
+
+static const struct {
+	const char *mode;
+	const struct mfd_cell *cell;
+} rockchip_pwm_v4_functions[] = {
+	{ "pwm", &rockchip_pwm_v4_output_cell },
+	{ "capture", &rockchip_pwm_v4_capture_cell },
+	{ "freq-meter", NULL },
+	{ "ab-counter", NULL },
+	{ "ir-tx", NULL },
+	{ "ir-rx", NULL },
+};
+
+static int rockchip_pwm_v4_set_clk_src(struct rockchip_pwm_v4 *ddata)
+{
+	struct device *dev = ddata->dev;
+	const char *src;
+
+	if (device_property_read_string(dev, "rockchip,clk-src", &src))
+		src = "pwm";
+
+	if (!strcmp(src, "pwm"))
+		ddata->clk_ctrl = PWMV4_CLK_SRC(PWMV4_CLK_SRC_PLL);
+	else if (!strcmp(src, "osc"))
+		ddata->clk_ctrl = PWMV4_CLK_SRC(PWMV4_CLK_SRC_CRYSTAL);
+	else if (!strcmp(src, "rc"))
+		ddata->clk_ctrl = PWMV4_CLK_SRC(PWMV4_CLK_SRC_RC);
+	else
+		return dev_err_probe(dev, -EINVAL, "invalid 'rockchip,clk-src' value '%s'\n", src);
+
+	ddata->core = devm_clk_get_prepared(dev, src);
+	if (IS_ERR(ddata->core))
+		return dev_err_probe(dev, PTR_ERR(ddata->core),
+				     "couldn't get and prepare '%s' clock\n", src);
+
+	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
+
+	return 0;
+}
+
+static int rockchip_pwm_v4_resume(struct device *dev)
+{
+	struct rockchip_pwm_v4 *ddata = dev_get_drvdata(dev);
+
+	regmap_write(ddata->map, PWMV4_REG_CLK_CTRL, ddata->clk_ctrl);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(rockchip_pwm_v4_pm_ops, NULL, rockchip_pwm_v4_resume);
+
+static int rockchip_pwm_v4_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct rockchip_pwm_v4 *ddata;
+	const struct mfd_cell *cell = NULL;
+	const char *mode;
+	int i;
+	int ret;
+
+	ddata = devm_kzalloc(dev, sizeof(*ddata), GFP_KERNEL);
+	if (!ddata)
+		return -ENOMEM;
+
+	ddata->dev = dev;
+
+	if (device_property_read_string(dev, "rockchip,pwm-mode", &mode))
+		mode = "pwm";
+
+	for (i = 0; i < ARRAY_SIZE(rockchip_pwm_v4_functions); i++) {
+		if (!strcmp(mode, rockchip_pwm_v4_functions[i].mode)) {
+			cell = rockchip_pwm_v4_functions[i].cell;
+			break;
+		}
+	}
+
+	if (i == ARRAY_SIZE(rockchip_pwm_v4_functions))
+		return dev_err_probe(dev, -EINVAL,
+				     "invalid 'rockchip,pwm-mode' value '%s'\n", mode);
+
+	if (!cell)
+		return dev_err_probe(dev, -EOPNOTSUPP,
+				     "function '%s' is not supported yet\n", mode);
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
+	ddata->pclk = devm_clk_get_prepared(dev, "pclk");
+	if (IS_ERR(ddata->pclk))
+		return dev_err_probe(dev, PTR_ERR(ddata->pclk),
+				     "couldn't get and prepare 'pclk' clock\n");
+
+	ddata->irq = platform_get_irq(pdev, 0);
+	if (ddata->irq < 0)
+		return ddata->irq;
+
+	ret = rockchip_pwm_v4_set_clk_src(ddata);
+	if (ret)
+		return ret;
+
+	platform_set_drvdata(pdev, ddata);
+
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, cell, 1, NULL, 0, NULL);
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
+	.driver = {
+		.name = "rockchip-pwm-v4",
+		.of_match_table = rockchip_pwm_v4_of_match,
+		.pm = pm_sleep_ptr(&rockchip_pwm_v4_pm_ops),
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
index 000000000000..85035b09a321
--- /dev/null
+++ b/include/linux/mfd/rockchip-pwm-v4.h
@@ -0,0 +1,120 @@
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
+#define PWMV4_CTRL_UPDATE_EN		FIELD_PREP_WM16(BIT(2), 1)
+#define PWMV4_EN_MASK			BIT(1)
+#define PWMV4_EN(v)			FIELD_PREP_WM16(PWMV4_EN_MASK, (v))
+#define PWMV4_CLK_EN_MASK		BIT(0)
+#define PWMV4_CLK_EN(v)			FIELD_PREP_WM16(PWMV4_CLK_EN_MASK, (v))
+#define PWMV4_EN_BOTH_MASK		(PWMV4_EN_MASK | PWMV4_CLK_EN_MASK)
+
+/* CLK_CTRL */
+#define PWMV4_CLK_GLOBAL(v)		FIELD_PREP_WM16(BIT(15), (v))
+#define PWMV4_CLK_SRC_PLL		0x0U
+#define PWMV4_CLK_SRC_CRYSTAL		0x1U
+#define PWMV4_CLK_SRC_RC		0x2U
+#define PWMV4_CLK_SRC(v)		FIELD_PREP_WM16(GENMASK(14, 13), (v))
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
+#define PWMV4_DUTY_POL(v)		FIELD_PREP_WM16(BIT(2), (v))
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
+#define PWMV4_CTRL_COM_MASK		GENMASK(5, 0)
+#define PWMV4_CTRL_CONT_CONF		(PWMV4_CTRL_CONT_FLAGS & PWMV4_CTRL_COM_MASK)
+#define PWMV4_CTRL_CAP_CONF		(PWMV4_CTRL_CAP_FLAGS & PWMV4_CTRL_COM_MASK)
+
+/* INTSTS / INT_EN */
+#define PWMV4_INT_LPC			BIT(0)
+#define PWMV4_INT_HPC			BIT(1)
+#define PWMV4_INT_LPC_W(v)		FIELD_PREP_WM16(PWMV4_INT_LPC, ((v) ? 1 : 0))
+#define PWMV4_INT_HPC_W(v)		FIELD_PREP_WM16(PWMV4_INT_HPC, ((v) ? 1 : 0))
+#define PWMV4_CAPTURE_INT_MASK		(PWMV4_INT_LPC | PWMV4_INT_HPC)
+
+/**
+ * struct rockchip_pwm_v4 - shared state of a single PWMv4 channel
+ * @dev: the core platform device
+ * @base: pointer to the MMIO registers
+ * @map: regmap for the function drivers to access the registers
+ * @pclk: the APB bus clock needed for MMIO register access
+ * @core: the working clock selected from "pwm", "osc" and "rc"
+ * @clk_ctrl: the CLK_CTRL value written at probe, restored after suspend
+ * @irq: the shared interrupt of this channel
+ */
+struct rockchip_pwm_v4 {
+	struct device *dev;
+	void __iomem *base;
+	struct regmap *map;
+	struct clk *pclk;
+	struct clk *core;
+	u32 clk_ctrl;
+	int irq;
+};
+
+#endif /* __LINUX_MFD_ROCKCHIP_PWM_V4_H__ */
-- 
2.34.1

