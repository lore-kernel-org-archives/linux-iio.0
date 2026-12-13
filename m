Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150903;
	b=XJJaLtW+4oypOy6Nfh0fubqqNPOavI+j/ksRMS3dpYPYmkST7f82H+rihqtZxB9GjKZ4
	 cwvaRe0hp40FIpArr7ar5Ejjd8sv36S4os2M5m/DQYP6nHGUv/CGNvR0OItrQtNni5PSe
	 92WfSPfnWjrqao2HEuHPQE1ykrLnyPGAhwQyQXmc5fQdKJQMpjzi/MrsytQNsvbZ+tP8m
	 3Bsa17LCh3NeK26/WA6IUbLtx1Dwy8rixSaUGt4FwNZqBzcuBQCglkJcwzKSITQEbkjLK
	 Yoc9u3oDX0W5vtgY5sB2Op2fnhE4g6zVMDvVKyzV+3gzDFqLujAXKdNnvt39QiZLMPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150903;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bhDljhgl2u3p9Lr0eOQLe+jgA2wNbJA7NfwvVlTp1G0=;
	b=GB1ATv5Qq1SqYMe/tL/8sTsb1ckRKJ8do02uNGUmSARiQzSD0TYGDmltcYpyWElqpk0o
	 78bR0JQiAk314zjcck0bTHW4p1LCOCka264tr3t2yeYzPctI2AxtnTR4wQ2tgi50lDl4g
	 LTr5nclmZkteLQY/43sGvyDsVL/CVwZWimjwnh1c4Akcrbds5uC5pn2in9itZ8QzOaEPj
	 3ld/9kA9pwqDk/NkkT/9S1rsl5IKluXLQ8q2p7JEJ2sY5iWilEMog9vmnuTgbg/66QtLE
	 X3qWvhlpGPoe29mc1yNG45Js55R7hp0MSoUQHO7hBtVi3sdQQzP53M6KLO1iCwDtt5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9ayFOKC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35890606B310;
	Sun, 13 Dec 2026 08:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9ayFOKC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150903;
	b=I6xY0Zg6WZRx0PaWEQMuO3hWLa7Wvk9wlhcxL2dRkR2VtKLfxfnfZZ8hsC5v2o9T1MIp
	 7plfdxs4BQz78acsJt/JL2Sd+pdBu9Nq76UUo7gRjbjFzHNAHDJBD31k+uFu7dI2w54j4
	 5zEISI0CmHLN9baaUyjUgpyADk0jjC7b+gClmL5/3WQg4bT9+bOYatzw/nXxD6HrJXpnW
	 f/YHb+33RqmK8ckORyfQcXHHRd+k4KnQGAV0ApXRJLnXa2ZrPnByS5qr7cIPcN6h/+d4j
	 f9/dtOMk5go3RY2yhZsretajyGizmq0qszR0UyCewhxJCjrKBc7nLseDfHOauWalzMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bhDljhgl2u3p9Lr0eOQLe+jgA2wNbJA7NfwvVlTp1G0=;
	b=fyB5vO1qkeEgq/Y9vY9XAtKmdUoy2t6bgSwdf1WrVuk2WEK+lFOsMTGV/9AEVA/vyPZk
	 Fye1XjM/V+jinvzr2aFpRYWeuL7U27Teh1dvXp0idNRFSVmVq7Ta5/d0dFMKDzI78u7JX
	 yjHXGvJNZtI2mEVVUJKnGsMxyabs8nArD/vaPISfBVsfixrFPyYw4AvYE3jqZ2f1q2jst
	 d680sXyRunptgXzSpC7i3tB0zCldvXWXVyB9FvfywK5UWFnKFlk1odakR9ye6pEl8jupQ
	 i+nRZJOp7dbQmKBEVsExGrNyOXEC0bHVBoyub4SgnrK+BY6g5i+MAKxcWREHNlsGGBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 630311F01571;
	Sun, 13 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150903;
	bh=bhDljhgl2u3p9Lr0eOQLe+jgA2wNbJA7NfwvVlTp1G0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C9ayFOKCSHJxNOSj/JK3wn9idY28fBho/PCpgRJrYytu1Wry/7EjXUXZ+lhN+qqDs
	 YbWvf+t1KVN/RwVsbJAW1CcbJp5dff4tcyLyBZir7JqP7qlOcL9pohW8+jFIghwxqe
	 ihDxG4aCH0RXltboT46eDqqQKOkI+pSmzkRetZO74I0siYkJ+P70a2Vq/x2poYO3wF
	 Rew0O0MZiSHo0lI886sGVFS8BBKfUeU6v73IMQI6DZFx+L5LSP4BIoxClNEDEED02e
	 F2z/y0Vms1M4YXZ0Xm/zlG9Vf1D7thvGZbSXXowVBzVVdu9TQ8eREZa7cRHVtKZTGb
	 w3/y3rl38EOiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E71C2533CF;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:57 +0530
Subject: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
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
Message-Id: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
In-Reply-To: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <Jjian.Zhou@mediatek.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=6888;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=wuzPtesZ1MXXn+Wg4WokHCt3HLYzq7FoT8sx7H+nBRM=;
 b=4puuNeHSUbSZCG9l4fwkyk4LTsbF9vNWmlv1ORZNE0VfBDfNUP+H2/h1GjHvWrle/KUGRWX8d
 R7MejGBdxEvDxFvob3sKtpXGyRNO7TY4NC/qnkI/FaJFpgtMLlhyQ0W
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The firmware of the CPU power management microcontroller (MCUPM) of the
MT6983 (Dimensity 9000) uses a reference of the kernel timer to
initialize CPU idle support and synchronize its timestamps.

Publish the reference in the shared SRAM before the PSCI CPU idle
initcall.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 MAINTAINERS                               |  10 +++
 drivers/soc/mediatek/Kconfig              |   9 ++
 drivers/soc/mediatek/Makefile             |   1 +
 drivers/soc/mediatek/mtk-mcupm-timesync.c | 132 ++++++++++++++++++++++++++++++
 4 files changed, 152 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..66693527f57c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17488,6 +17488,16 @@ L:	netdev@vger.kernel.org
 S:	Supported
 F:	drivers/net/wwan/t7xx/
 
+MEDIATEK TINYSYS SCP DRIVER
+M:	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+L:	linux-mediatek@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-mcupm-timesync.yaml
+F:	Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml
+F:	drivers/soc/mediatek/mtk-mcupm-timesync.c
+F:	drivers/soc/mediatek/mtk-tinysys-scp.c
+F:	include/linux/soc/mediatek/mtk-tinysys-scp.h
+
 MEDIATEK USB3 DRD IP DRIVER
 M:	Chunfeng Yun <chunfeng.yun@mediatek.com>
 L:	linux-usb@vger.kernel.org
diff --git a/drivers/soc/mediatek/Kconfig b/drivers/soc/mediatek/Kconfig
index 152f2fb65b8d..645c1e66bd49 100644
--- a/drivers/soc/mediatek/Kconfig
+++ b/drivers/soc/mediatek/Kconfig
@@ -56,6 +56,15 @@ config MTK_INFRACFG
 	  INFRACFG controller contains various infrastructure registers not
 	  directly associated to any device.
 
+config MTK_MCUPM_TIMESYNC
+	bool "MediaTek MCUPM timer synchronization"
+	depends on ARM64 && ARM_ARCH_TIMER
+	help
+	  Publish the kernel timer reference to the CPU power management
+	  microcontroller (MCUPM) on MT6983. Its firmware uses the reference
+	  to initialize CPU idle support and synchronize its timestamps, and
+	  needs it before the PSCI CPU idle states are used.
+
 config MTK_PMIC_WRAP
 	tristate "MediaTek PMIC Wrapper Support"
 	depends on RESET_CONTROLLER
diff --git a/drivers/soc/mediatek/Makefile b/drivers/soc/mediatek/Makefile
index a4d9ca5ad897..13d41042836a 100644
--- a/drivers/soc/mediatek/Makefile
+++ b/drivers/soc/mediatek/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_MTK_TINYSYS_SCP) += mtk-tinysys-scp.o
 obj-$(CONFIG_MTK_DEVAPC) += mtk-devapc.o
 obj-$(CONFIG_MTK_DVFSRC) += mtk-dvfsrc.o
 obj-$(CONFIG_MTK_INFRACFG) += mtk-infracfg.o
+obj-$(CONFIG_MTK_MCUPM_TIMESYNC) += mtk-mcupm-timesync.o
 obj-$(CONFIG_MTK_PMIC_WRAP) += mtk-pmic-wrap.o
 obj-$(CONFIG_MTK_REGULATOR_COUPLER) += mtk-regulator-coupler.o
 obj-$(CONFIG_MTK_MMSYS) += mtk-mmsys.o
diff --git a/drivers/soc/mediatek/mtk-mcupm-timesync.c b/drivers/soc/mediatek/mtk-mcupm-timesync.c
new file mode 100644
index 000000000000..b019aeb13c59
--- /dev/null
+++ b/drivers/soc/mediatek/mtk-mcupm-timesync.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <clocksource/arm_arch_timer.h>
+#include <linux/bitfield.h>
+#include <linux/devm-helpers.h>
+#include <linux/io.h>
+#include <linux/mod_devicetable.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/sched/clock.h>
+#include <linux/slab.h>
+
+#define MCUPM_TICK_HI		0x00
+#define MCUPM_TICK_LO		0x04
+#define MCUPM_NS_HI		0x08
+#define MCUPM_NS_LO		0x0c
+#define MCUPM_TIME_FROZEN	BIT(31)
+#define MCUPM_TIME_VERSION	GENMASK(30, 28)
+#define MCUPM_TIME_HIGH_WORD	GENMASK(27, 0)
+
+#define MCUPM_REFRESH_INTERVAL	(30 * 60 * HZ)
+
+struct mtk_mcupm_timesync {
+	void __iomem *base;
+	struct delayed_work work;
+	u32 version;
+};
+
+static void mtk_mcupm_publish_time(struct mtk_mcupm_timesync *sync, bool frozen)
+{
+	unsigned long flags;
+	u64 tick, ns;
+	u32 header;
+
+	local_irq_save(flags);
+	tick = arch_timer_read_counter();
+	ns = sched_clock();
+	local_irq_restore(flags);
+
+	sync->version = (sync->version + 1) & FIELD_MAX(MCUPM_TIME_VERSION);
+	header = FIELD_PREP(MCUPM_TIME_VERSION, sync->version);
+	if (frozen)
+		header |= MCUPM_TIME_FROZEN;
+
+	/* Firmware reads the pair when the headers in both high words match. */
+	writel((upper_32_bits(tick) & MCUPM_TIME_HIGH_WORD) | header,
+	       sync->base + MCUPM_TICK_HI);
+	writel(lower_32_bits(tick), sync->base + MCUPM_TICK_LO);
+	writel(lower_32_bits(ns), sync->base + MCUPM_NS_LO);
+	writel((upper_32_bits(ns) & MCUPM_TIME_HIGH_WORD) | header,
+	       sync->base + MCUPM_NS_HI);
+}
+
+static void mtk_mcupm_refresh(struct mtk_mcupm_timesync *sync)
+{
+	mtk_mcupm_publish_time(sync, false);
+	queue_delayed_work(system_freezable_wq, &sync->work, MCUPM_REFRESH_INTERVAL);
+}
+
+static void mtk_mcupm_sync_work(struct work_struct *work)
+{
+	struct mtk_mcupm_timesync *sync =
+		container_of(to_delayed_work(work), struct mtk_mcupm_timesync, work);
+
+	mtk_mcupm_refresh(sync);
+}
+
+static int mtk_mcupm_timesync_suspend(struct device *dev)
+{
+	struct mtk_mcupm_timesync *sync = dev_get_drvdata(dev);
+
+	cancel_delayed_work_sync(&sync->work);
+	mtk_mcupm_publish_time(sync, true);
+
+	return 0;
+}
+
+static int mtk_mcupm_timesync_resume(struct device *dev)
+{
+	mtk_mcupm_refresh(dev_get_drvdata(dev));
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(mtk_mcupm_timesync_pm_ops,
+				mtk_mcupm_timesync_suspend, mtk_mcupm_timesync_resume);
+
+static int mtk_mcupm_timesync_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct mtk_mcupm_timesync *sync;
+	int ret;
+
+	sync = devm_kzalloc_obj(dev, *sync);
+	if (!sync)
+		return -ENOMEM;
+
+	sync->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(sync->base))
+		return PTR_ERR(sync->base);
+
+	ret = devm_delayed_work_autocancel(dev, &sync->work, mtk_mcupm_sync_work);
+	if (ret)
+		return ret;
+
+	platform_set_drvdata(pdev, sync);
+	sync->version = FIELD_GET(MCUPM_TIME_VERSION, readl(sync->base + MCUPM_NS_HI));
+	mtk_mcupm_refresh(sync);
+
+	return 0;
+}
+
+static const struct of_device_id mtk_mcupm_timesync_of_match[] = {
+	{ .compatible = "mediatek,mt6983-mcupm-timesync" },
+	{ }
+};
+
+static struct platform_driver mtk_mcupm_timesync_driver = {
+	.probe = mtk_mcupm_timesync_probe,
+	.driver = {
+		.name = "mtk-mcupm-timesync",
+		.of_match_table = mtk_mcupm_timesync_of_match,
+		.pm = pm_sleep_ptr(&mtk_mcupm_timesync_pm_ops),
+	},
+};
+
+static int __init mtk_mcupm_timesync_init(void)
+{
+	return platform_driver_register(&mtk_mcupm_timesync_driver);
+}
+
+/* The firmware needs a timer reference before the PSCI cpuidle initcall. */
+arch_initcall(mtk_mcupm_timesync_init);

-- 
2.56.1


