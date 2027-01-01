Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790154;
	b=jt3WMagprqy4hqn7qzo2i8rip1x4Gut4NgJLb+TV3svCuKcKNvPflor0rexfZkkzrylp
	 rNkmlj2A8/hjFUbMaHeWJQKzRx5Iz3VhPtnYbfosu3sOSp2o7/r9SnLfEB+DtUKRlRoJY
	 /rXaL91lrfmllJOR0iI0SvCHtIQtxUydg4gGaoVc6sWgdUwtcUCL6f1T1NjvinmvWDdp5
	 luFMySYVi1aqkzpcHeCd2PswRT2CS1uTDvMMf3gqmKSzqXJL0mF04ekn7JoiRotqt7VQw
	 OLLrwjNQ7aOoGcOP5AgoQ49owa30r3i0JbwM+lnOCjYAmnN1vCQM5bQDWqlLRvtJjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
	b=Atn1rvV3F0yq/pt461F5sT2nTPBShkP1J08ywhRx0FVXe+Be9guYKSzUQSkp3y07EogH
	 cwNYJqAXukac0NTTvpkgn1unaQNPYSuLWtpz5npUus7VWpGYS8ytgbV/6C+r8M8Ps6JBT
	 XOnvJ7QNgc3fBrB80SecT98JjW+0DfeQ1N92wcYU8R/aPFEmNgXcxUh5hvbh6oJIuTFrx
	 1HxBcxjyGpgwsQoSv76/63kOUD4KLc7MKDGjgRgbfBROadj3ioTyJoZqt3LrNwQdkPDxd
	 lUtwTg9VRGQZEUPYJb6MB1fjby86A8bE/tobunjio/+lOdmgF4mdKce1inmH1rxEOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+Q5egKi;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7606D606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 07:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7606D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+Q5egKi
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3bec6810a57so77642471fa.0
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 23:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790152; x=1799394952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
        b=u+Q5egKis5fKVgBETPq8yO2nH1bD264PLk8R+YB23AaD2LIduQy0C5VCEyjjpv00Lf
         sKxh+5ODxEw+49MloazQO+XiKVAcrAKWjppjobmXbzqHb4aIObOmm83zLLlKt7wU9c8F
         sCAEY/pFcoEqXSautpmPlNruH7HLBLp+dAsuvt1LmIuuQciAOHQ5Xt8QxZ3U84uZobwz
         VVagN0VzflY6mqewr1JZ8+4jzt5a6hUmxPmKjPdOzPnQ5ifJCguLfTmBHpQs5oQj6nFp
         o9qRKH9aaVzxUoRV5KbSdidgy2Y4ySHSqY7+p77l/Qv+8Y5lFP5WFs3WUf2onO+be0hu
         6AjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790152; x=1799394952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
        b=cP3RPJv+NrRuuyWfhh/3bduRSmvqEwialwdvN9i+m22eU6+KNV1JuI7tUyFAQBSUtC
         j2M55TAtzKSjt/g9W6jQUSyoraGtWODX1QMK7S9J1kZ2TzEqx6uasGZDTYaU9MxMgwqu
         CNb/sUcK5B1+yO/RHwoHsyCctOPitsYRakhQmnSE/JAPHfmatocFTxcBqrxIfW71FxO5
         nevNYwbFgFRr/dUi15TG42CkaeEOAYkzIyBhY1GD5hedoGioYeRlCSNo6vJSZ+j2JrnG
         bZhuJ088ZoNFpZBO3oh0+ApNozfc46xtleSELXHAmvyFoUQys1PMgnpR5p6l3ICL+8zQ
         99rw==
X-Forwarded-Encrypted: i=1; AL+hErEzuUL14Rnrnaq4EV4nuzty5latgJ3vE2KgXxzr+FfHVF04P1whhcNkj174pVIioCkv7dhGRLPTwNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF250y59+3RrA2/aNcKYpIb5d38TzWr522xdNzwP+GESiSY/vDc
	SK3tbRfYZ4HwtdXsxJIx/X3zQwLOomSiqEYut37wqumMLUAFcQ30GIcu
X-Gm-Gg: AZFdTZeFc88ZkwjW6o5eEVeZkxAaw9E82gtz/C07UxjL75RQLM8lYGPo884nZaZtHj1
	do0R/pD3TX1hlrWf4zNO7LYsYsLWTQDOI/EDzA4b7zCcezhnvZcY9YIIEEh9xHmQBvl3V7+MekB
	wtaoX+mBXBU2Sa6heVHGhARTRvzfWsuYqOfIJOPjqXkjaMndUzLhWy7Yzl2xX35X53Agc2PEtOc
	mpUn673SvuWRiz4ewDY6RaPZn1vOmpD3xWHBl+PrqdDNfCZQFw0dcFvOre0D6fpmdLlcwm2A/A8
	oHOOQMuhQtqg4Tg2+LDRZueIIFH6hL35eJLG12/oBKrX/D2sA9suXQOzYB5BOybAeqDhPRcTlDi
	oTBMc93PCb9dRC2JKI/VkszTkXoSsZNJXIS229jcCFlcWQn/53Bl9775lV+rMDluGlGcGztFGDz
	bJcdr5RtrtDl4q6kVw58ZRqN74QjChT5D8h6/sQ5nycDtUcVUmRaQ7haDJnOuieZ4mnSbqnHVL9
	0F4fhUFB1Gmk2eizeWD9KMCN3+htIq4WeYI4e0RVZrr4KzEhibDphWwu7DON/LH5pfVKOiHSF+t
	3kFHOjfHWqzwkoIUmXcH7MjmFJ7oD7tAe/CG3wgpEBdedAzjuU8=
X-Received: by 2002:a2e:be05:0:b0:3b0:2d2f:19bf with SMTP id 38308e7fff4ca-3c254333274mr67765421fa.21.1798790151499;
        Thu, 31 Dec 2026 23:55:51 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:50 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	Cai Huoqing <cai.huoqing@linux.dev>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] iio: adc: imx8qxp: handle runtime resume errors
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.110-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.110-1-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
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

An SCU clock error can make i.MX8QXP ADC runtime resume fail.
Raw and debugfs reads still access registers, while remove accesses
them and tears down resources after the failed resume.

Return resume errors before register access, and avoid a second
powered-resource teardown in remove. Enable runtime PM before IIO
registration; clear the active-child state if registration fails
after shutdown.

AI helped review and draft the changes. QEMU exercised read, debugfs,
probe and remove faults without an ADC.

Fixes: 1e23dcaa1a9f ("iio: imx8qxp-adc: Add driver support for NXP IMX8QXP ADC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
index d7cc9774359e..ef4920abff46 100644
--- a/drivers/iio/adc/imx8qxp-adc.c
+++ b/drivers/iio/adc/imx8qxp-adc.c
@@ -209,7 +209,9 @@ static int imx8qxp_adc_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-		pm_runtime_get_sync(dev);
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			return ret;
 
 		mutex_lock(&adc->lock);
 		reinit_completion(&adc->completion);
@@ -285,11 +287,14 @@ static int imx8qxp_adc_reg_access(struct iio_dev *indio_dev, unsigned int reg,
 {
 	struct imx8qxp_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
 	if (!readval || reg % 4 || reg > IMX8QXP_ADR_ADC_TST)
 		return -EINVAL;
 
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
 
 	*readval = readl(adc->regs + reg);
 
@@ -308,6 +313,7 @@ static int imx8qxp_adc_probe(struct platform_device *pdev)
 	struct imx8qxp_adc *adc;
 	struct iio_dev *indio_dev;
 	struct device *dev = &pdev->dev;
+	bool pm_enabled = false;
 	int irq;
 	int ret;
 
@@ -375,26 +381,34 @@ static int imx8qxp_adc_probe(struct platform_device *pdev)
 
 	imx8qxp_adc_reset(adc);
 
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto error_adc_disable;
+	pm_runtime_set_autosuspend_delay(dev, 50);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_enable(dev);
+	pm_enabled = true;
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
-		imx8qxp_adc_disable(adc);
 		dev_err(dev, "Couldn't register the device.\n");
-		goto error_ipg_clk_disable;
+		goto error_pm_disable;
 	}
 
-	pm_runtime_set_active(dev);
-	pm_runtime_set_autosuspend_delay(dev, 50);
-	pm_runtime_use_autosuspend(dev);
-	pm_runtime_enable(dev);
-
 	return 0;
 
+error_pm_disable:
+	pm_runtime_disable(dev);
+error_adc_disable:
+	imx8qxp_adc_disable(adc);
 error_ipg_clk_disable:
 	clk_disable_unprepare(adc->ipg_clk);
 error_adc_clk_disable:
 	clk_disable_unprepare(adc->clk);
 error_regulator_disable:
 	regulator_disable(adc->vref);
+	if (pm_enabled)
+		pm_runtime_set_suspended(dev);
 
 	return ret;
 }
@@ -404,19 +418,25 @@ static void imx8qxp_adc_remove(struct platform_device *pdev)
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 	struct imx8qxp_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
 
 	iio_device_unregister(indio_dev);
 
-	imx8qxp_adc_disable(adc);
+	if (ret >= 0) {
+		imx8qxp_adc_disable(adc);
 
-	clk_disable_unprepare(adc->clk);
-	clk_disable_unprepare(adc->ipg_clk);
-	regulator_disable(adc->vref);
+		clk_disable_unprepare(adc->clk);
+		clk_disable_unprepare(adc->ipg_clk);
+		regulator_disable(adc->vref);
+	}
 
 	pm_runtime_disable(dev);
-	pm_runtime_put_noidle(dev);
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
 }
 
 static int imx8qxp_adc_runtime_suspend(struct device *dev)

