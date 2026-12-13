Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150100;
	b=JQUGq9ZAQRX48F7xux3Nyu2uUJwTqPhLWkrO2bpBue0lZ4tQayU9Af9vCj2K4R5iTXOf
	 G/G+EPeJNOFDNG7vnXSZV7SBDcHZ+JvenSv3ALTyEtD6xrF/VVRTxkKw4Skx40d3MIVo7
	 24WcGCGJC1TNqBNaHKg7rPJFKMWFKIo4SwLofsZK0QMOuTDYVXVcX7KfwhFpukmrzKgvm
	 eP9Lt82/dOE6LhoaNyGHgTkblnO4jIzIAUvsxgoOJa66iOFhxc63YAbO4q3xKq52XPlja
	 sjtnbOZPjl779wBLgrG7V0U4MdVDYN9vBD5W+OELd+XKT7T/jOuGX6XOlrJ3jUhWJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150100;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=HvENfCjxnAAwefZBF4sPTFkzH6LFa6I1Es0cqjjsQeM=;
	b=dLCd8OuplJDb9LFrlCdsBTl/uVebDNpG+5GlIdALLR3RXZV+ZxTLREjRq1NFGVWqgYFh
	 giLva9CkIotLD0KkNSAzc4+AoPFfxGu368HuyrEWKxswO0n4pRSEOfiw2qSviBF+hzddX
	 Zkhn3cyRiSjQ3xEd3Aii3mFDJ+RHuGWwANQgswgUkpZawJI18QtRpONDVIhYhpND8Q3q4
	 R3H+5ERvmun68Vt+ZWbUAp7RXPAmoRX9138gThIp7qXUrG9ChQasGIKvESXXq4XNzUJrR
	 GbFgXU04BLLfxAutkU82dowTlrK1KN46hczRiiIhQR1lCYJ6LXM/t2VHsyNijyeiOlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KzCkOjCx;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB31606A686;
	Sun, 13 Dec 2026 08:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB31606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KzCkOjCx
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b84063a;
	Sun, 13 Dec 2026 16:21:35 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:36 +0800
Subject: [PATCH v3] iio: adc: vf610: fix completion initialization and
 calibration race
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAI9VHmsC/2WOQQqDMBBFryJZN8GZBJt01XuULqKONRS0JCYo4
 t0bXQilMJv3+f8xKwvkHQV2K1bmKbngxiGDvBSs6e3wIu7azAxLrAABeQ1a84S8sbaSqpS2M8B
 y++Opc/Nhejwz9y5Mo18OcYI9PR2lVEaiQK2VAuDAl2iHLs6O7mGK4vOOgtoomoHtooQ/4/OBf
 MCNbC1UVzK6ln/jbdu+ZDvUdOAAAAA=
To: Haibo Chen <haibo.chen@nxp.com>, Jonathan Cameron <jic23@kernel.org>, 
 linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e385a03a1kunm7b7da2d414b00f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0pJVhhMHU1PHkMaHUsdSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KzCkOjCxTv5YN5Mot2o9EusuLKoPqIktVaN4xV09TwVojrizPZJHIkCJe8IHj5rblD0cXuSz6/G/4gZIUy2oCJE1RT5HSTuWeV6fw+jpCpJmhFQqki3HfGxhDB6l3xpPa0bMPXDFbT1YtJmYHLKcYsHUgV6Sf8kfEC0f0GEv+/o=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=HvENfCjxnAAwefZBF4sPTFkzH6LFa6I1Es0cqjjsQeM=;
	h=date:mime-version:subject:message-id:from;

vf610_adc_probe() requests the interrupt before init_completion(), and
vf610_adc_calibration() reinitializes the completion without quiescing
the interrupt, so a stale interrupt can complete the calibration wait
early.  Initialize the completion before request_irq(), and disable the
interrupt, clear pending status and synchronize_irq() before
reinitializing it.

Fixes: a775427632fd ("iio:adc:imx: add Freescale Vybrid vf610 adc driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Initialize the completion before request_irq() and quiesce the interrupt before reinitializing it for calibration.
---
 drivers/iio/adc/vf610_adc.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
index bcbeb482e714..1249a8ecc1ed 100644
--- a/drivers/iio/adc/vf610_adc.c
+++ b/drivers/iio/adc/vf610_adc.c
@@ -153,6 +153,7 @@ struct vf610_adc {
 	struct device *dev;
 	void __iomem *regs;
 	struct clk *clk;
+	int irq;
 
 	/* lock to protect against multiple access to the device */
 	struct mutex lock;
@@ -302,6 +303,16 @@ static void vf610_adc_calibration(struct vf610_adc *info)
 	if (!info->adc_feature.calibration)
 		return;
 
+	/*
+	 * Disable the interrupt and clear any pending conversion before
+	 * reinitializing the completion, so a stale interrupt cannot
+	 * complete the calibration wait early.
+	 */
+	writel(VF610_ADC_CONV_DISABLE, info->regs + VF610_REG_ADC_HC0);
+	readl(info->regs + VF610_REG_ADC_HS);
+	synchronize_irq(info->irq);
+	reinit_completion(&info->completion);
+
 	/* enable calibration interrupt */
 	hc_cfg = VF610_ADC_AIEN | VF610_ADC_CONV_DISABLE;
 	writel(hc_cfg, info->regs + VF610_REG_ADC_HC0);
@@ -846,6 +857,9 @@ static int vf610_adc_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	info->irq = irq;
+	init_completion(&info->completion);
+
 	ret = devm_request_irq(info->dev, irq,
 				vf610_adc_isr, 0,
 				dev_name(&pdev->dev), indio_dev);
@@ -877,8 +891,6 @@ static int vf610_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, indio_dev);
 
-	init_completion(&info->completion);
-
 	indio_dev->name = dev_name(&pdev->dev);
 	indio_dev->info = &vf610_adc_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b188-v2-caa63403af91

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

