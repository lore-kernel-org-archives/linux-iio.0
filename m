Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005247;
	b=IkW9ENxsvVyrXErjv/dkxvR6ziBE1666s45+Qrt4Ro3Odxl8FzWQmfLPPgZSL7+pIEMN
	 mNeMdIziyKWAM5ouyWUByvIdjQ912ebShj5FJ7347QFGPJNLcQaVOh8wQcIXkykMotRwq
	 gRiNZc/Q0H3x3ApNmw3dU+e0OpG0sd0RiScOq2XaWkuS583upRpC9askzsgCd8vphMeo4
	 fxEn1N1jNApvJsWN3cyqoQUfexQtpSQEEHGQaoTfQYFjfqqmhoTUsQrXBIBXATIp1n7B7
	 2RjLTlTI/foEPc9Gb2H5NjO/s5c/y+2SW7oJH49Tlv7AhsekEWduxg9ptSp1fCEeDQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vrGI2jAV2Z0cFsrWrkXYwxeWDxsB7IwI/XR3AjUQ+d8=;
	b=L8baaTmQDhnExaOEQHWWhZ+E4Qjuu/PziASBsYUPrd3bnsRAXMuDe5wg2kLrvn5yyfjf
	 P715RViSbS9Y91XL3X+e8kGpTLzabSWuFTBIK6XxodIReUzCLKtVZOM8UTZUl6rIT9raJ
	 AU71509G+xIyLk80n/k5mKaTZeMIuy2Z4rWGVyiiY1+ZmtNh/kejr46ka0ebBbLFfUR17
	 qJN42MQS2ChXTMIvst010qh592bAKPFswP0nhaozaN0/i3zAJYTqAwVd9PKBce8BgOTbL
	 SHmkCGqlvM/mGtJblOGRPfHANa8TVQfGuqauGcLE2OCkR54f7AnBWDFjN9kSbPE+rhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7w7eUvK;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EE0606A333
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 05:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EE0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7w7eUvK
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f59f770a06so9403075ad.1
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 21:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005246; x=1798610046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrGI2jAV2Z0cFsrWrkXYwxeWDxsB7IwI/XR3AjUQ+d8=;
        b=Q7w7eUvKjg9FTh2ZUqSKfrpsc90pNOU5xzpwDSkpGy07ZvZyDEqYt0MBIhYegeSM/C
         3kpAIJi8OlKpab7myH88iMVJPiZCk9ZhGufHe7v/MK8NSvR3YDLfPsJ3qpen/XsFsqrp
         652OHBMXeyzhFBCrFChyA9YTO3GeYnHImWlR/UqDLwUZkVjjltO+rMhNaXyf0UaZwAwl
         0A9uUiwRnsQa82zVzLWn9PNXYsSA2cHDToxL4ivaSadzN0Ouhire1a6eKZNK0Fmfkdly
         60L6J7hIhNXZkuMwfWXH+5l05pRWbVIHeZcoiqnx8ZW5lho4NSBXej9hksKMjwWDf+H5
         r5Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005246; x=1798610046;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrGI2jAV2Z0cFsrWrkXYwxeWDxsB7IwI/XR3AjUQ+d8=;
        b=wG67bG39XQvez0+qng9dU3EZLYo0YS4H96+8QQ4GOdxNXO8fUio/A2hGDeg/QA2Kx+
         yP6qFrM6LgNuQQ07Z7Sg7t0WcclflWM3LROnr88rC1I2gN0joukMoopZp3hQmItIZ+Xg
         dvkiaFBzCic2gHpDpyWN5fRU8PY0fSPykRfHPDERK5MlGPylCDaHnqRZP7FYxXIEXNCs
         dJRdFVOvNqqzv/BUQTbvFu7nFKHEODRoqgyFWSUf6BzRYCEhSGmPTP8ywzAFMh/F0IA9
         1igw5PcBfzLoXk1QngaQHkV24Y4zTH+4RuXRehM8UBtC2w/Fwtsca8KvsWN5ADCq2CTw
         TNgw==
X-Forwarded-Encrypted: i=1; AL+hErF3zgvfQo/1rkcDH+VZ0QEWwAv8IqtuvuDHJkZUAg922r/eckFUNfIIP3+tvJOjbQ8/8x1yY/dOcVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXiXT5slxll5w4JHBvy3hoCIgPuWrIDZAYMWKWBExRrU6+6QjU
	BUcyqaVHBENS1FR5/ow7fDqGb0oElOfXI+PBZJQSADhspuMbbq+L/Q/W
X-Gm-Gg: AZFdTZcGx0RROL34lfsb5TPeNge6AKIJUJfuzqNnroHmmm1ftj02purzPXy4GGW5Lq0
	efj6/z9Lm/FIcqAuvYKFmOd8j3s/K+0IteNjavt3UYBiNYVa/Msm8gQqSemhN/06tuldjgLPi5z
	7nkMbWg/fyqVwD7hA4rFLanm8AydiA+ZY5vGkS6tszLfWfKTBYCDtHoQnHZ05J/rTj4r3cMyMw8
	CL+CySk6am87kXAkB79uXQefWXFry+sY8eJa4/hjUzdZfKKMlxpJyu33XA6iXCKRKBYKe0NIZov
	7Ev/VgWkaqbmr0D/gV3bvr++mFpe8Vzf8LdcDU3/c24Mq5Qx2gYr1DkC/a3lTm6bc+8Qu1JQLUr
	jp5iBHeW/DyVQnBcwhM043nnQJmqSy1VW73NBjQa8Sa5XZ9D4wWPqd+1W+wcCAiiaamwJFXHAV8
	mcOHl8L4pBfY8AQpCyK+90JeeElVGQVFN7oGGQsnmVKdJ9CiGWamVmqo6aZkQvBGspOTPmyif6+
	jdNQMnp4BBunc01M0qE7nngHhKN0AS7j0JtxGuZ95qEqRI4b/BimgeLYjxuG//rpaBZU+5cRCyX
	zJGVmqzGGaaZEiGLT3V/EgwWOuqc+P0nXnPvCZRxNyOGIWOdhiknk7ZY+PaORA==
X-Received: by 2002:a17:903:2284:b0:2f7:12b2:59fa with SMTP id d9443c01a7336-2f77210dda1mr35683275ad.18.1798005246084;
        Tue, 22 Dec 2026 21:54:06 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([188.241.6.34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm84947735ad.19.2026.12.22.21.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:54:05 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] iio: adc: ingenic: request IRQ after setup and guard buffer state
Date: Wed, 23 Dec 2026 13:53:57 +0800
Message-ID: <20261223055357.2121652-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ingenic_adc_probe() calls devm_request_irq() before mapping MMIO
registers or putting the hardware into a known passive state. An
interrupt arriving early during probe can access an unmapped adc->base,
and a spurious or late interrupt outside active buffered capture can
dereference a NULL iio_dev->active_scan_mask or read registers while
adc->clk is gated.

Request the IRQ only after hardware initialization and IIO device setup
complete, return IRQ_NONE in ingenic_adc_irq() when
!iio_buffer_enabled(), and call synchronize_irq() in
ingenic_adc_buffer_disable() after masking the interrupt source and
before disabling adc->clk.

Fixes: b96952f498db ("IIO: Ingenic JZ47xx: Add touchscreen mode.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Drop IRQF_NO_AUTOEN and enable_irq()/disable_irq() in favor of
  checking iio_buffer_enabled() in ingenic_adc_irq(), as the hardware
  interrupt source is already masked in JZ_ADC_REG_CTRL (Jonathan
  Cameron).
- Add synchronize_irq() in ingenic_adc_buffer_disable() after masking
  and clearing the interrupt registers and before clk_disable(adc->clk),
  since adc->clk gates the SADC peripheral clock in CPM CLKGR on JZ47xx
  SoCs (Jonathan Cameron).
- Simplify devm_request_irq() error handling to `if (ret) return ret;`
  and keep a blank line after the platform_get_irq() check (Andy
  Shevchenko, Joshua Crofts).
- Drop Joshua Crofts's v1 Reviewed-by tag due to the reworked IRQ
  handling.
- Drop the trimmed synthetic KASAN snippet from the commit message and
  describe the NULL pointer / unmapped MMIO failure modes directly in
  prose.
- v1: https://lore.kernel.org/r/20261221161034.557248-1-0xbeac@gmail.com

Testing:
Found by code inspection; not tested on physical Ingenic JZ47xx
hardware. Compile-tested with W=1 and verified in an x86_64 KASAN QEMU
guest using a synthetic OF overlay and IRQ injection module (reproducing
the NULL active_scan_mask dereference in ingenic_adc_irq() before this
patch, and passing 10/10 probe and post-probe IRQ iterations cleanly
with v2 applied).

 drivers/iio/adc/ingenic-adc.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/ingenic-adc.c b/drivers/iio/adc/ingenic-adc.c
--- a/drivers/iio/adc/ingenic-adc.c
+++ b/drivers/iio/adc/ingenic-adc.c
@@ -109,6 +109,7 @@ struct ingenic_adc {
 	struct mutex lock;
 	struct mutex aux_lock;
 	const struct ingenic_adc_soc_data *soc_data;
+	int irq;
 	bool low_vref_mode;
 };
 
@@ -784,6 +785,7 @@ static int ingenic_adc_buffer_disable(st
 
 	writeb(0xff, adc->base + JZ_ADC_REG_CTRL);
 	writeb(0xff, adc->base + JZ_ADC_REG_STATUS);
+	synchronize_irq(adc->irq);
 	ingenic_adc_set_config(adc, JZ_ADC_REG_CFG_TOUCH_OPS_MASK, 0);
 	writew(0, adc->base + JZ_ADC_REG_ADSAME);
 	writew(0, adc->base + JZ_ADC_REG_ADWAIT);
@@ -801,10 +803,15 @@ static irqreturn_t ingenic_adc_irq(int i
 {
 	struct iio_dev *iio_dev = data;
 	struct ingenic_adc *adc = iio_priv(iio_dev);
-	unsigned long mask = iio_dev->active_scan_mask[0];
+	unsigned long mask;
 	unsigned int i;
 	u32 tdat[3];
 
+	if (!iio_buffer_enabled(iio_dev))
+		return IRQ_NONE;
+
+	mask = iio_dev->active_scan_mask[0];
+
 	for (i = 0; i < ARRAY_SIZE(tdat); mask >>= 2, i++) {
 		if (mask & 0x3)
 			tdat[i] = readl(adc->base + JZ_ADC_REG_ADTCH);
@@ -843,12 +850,7 @@ static int ingenic_adc_probe(struct plat
 	if (irq < 0)
 		return irq;
 
-	ret = devm_request_irq(dev, irq, ingenic_adc_irq, 0,
-			       dev_name(dev), iio_dev);
-	if (ret < 0) {
-		dev_err(dev, "Failed to request irq: %d\n", ret);
-		return ret;
-	}
+	adc->irq = irq;
 
 	adc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(adc->base))
@@ -896,6 +898,11 @@ static int ingenic_adc_probe(struct plat
 	iio_dev->num_channels = soc_data->num_channels;
 	iio_dev->info = &ingenic_adc_info;
 
+	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, 0,
+			       dev_name(dev), iio_dev);
+	if (ret)
+		return ret;
+
 	ret = devm_iio_device_register(dev, iio_dev);
 	if (ret)
 		dev_err(dev, "Unable to register IIO device\n");
-- 
2.47.3
