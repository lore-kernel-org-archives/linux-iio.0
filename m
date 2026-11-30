Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007908;
	b=q9P5JHH+JNV2xKaayigmVVh2PmxmMDUTvSxMU+gaCRGiwHoOIBJM/c6nKE4izDF35841
	 3QjLuiEpnEShC2ek7PDvVXvtzP81FK5UNWk+exWQSCa6Y+qLrzS3/ZGxD+wZ3an7yu1Ze
	 g4PYkrcnpNjJzH697Oo2amFkfSKLLrCSRRxHyfoEFD0JFmCXhHO90vPlVnjozCLL2w8xv
	 wAivgzBXQCXNKQdf+VsTHS3z1OLBq35jWD0WFvj4Dcftwf8K1nrpD7i4yPo1OtbZv4ewM
	 C4mO8Tywv94BSdPSMD+/LOV1lbZhKKKAQMOfrwxw9DDzXx/qFUOWmmt1TUVgJUheLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007908;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ZCCdezeAyN0rcDEr4JRHky12zUlsRDIWan/Mi8xo6lg=;
	b=Ol4ddW53AJNtF5jTls/kviGX4hl56vBbLmDlCw/A1S4KW5QsO8QbAPlF7HXRCSWDULMf
	 g7/JNYI/SvL/l6yBkuz7U0lv7FEIQ9TeOGpE/ecuXCQiO78lEQJBKP/aVb7HT373peq9M
	 mEd0nhO9YDsdI7/a1ZXmlmGNB/EPefPeySQEyv/e3aeenKpxtVHLSm541D6/UE/tIPSju
	 Z3yDgjEqau/KL9Iy1bFsUTRmmdGN+ej1hTAmf7abiBxiqKiwXe2ol3kXwfrsSdRZouMtH
	 t1w9Uz4zQ4yd89i4QUc2Sjz5o/XhmRBG+s0PBNdmLcDe+P9s9x7Vbs+ON4QXVlbwtkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="IoI6+og/";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2131A606A327
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 03:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2131A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IoI6+og/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ZC
	CdezeAyN0rcDEr4JRHky12zUlsRDIWan/Mi8xo6lg=; b=IoI6+og/ByhB5kHw/t
	v5t8ZsVktIEFQRuJ6T25CeM64IQ1Br75xtjv1bDX/oNumJ2jkDQlZkx0s0W9thkc
	/68DPT/eBnzUpOncy00DcrQAfFU55oYlEER4Mn1vOYyFKQZDsPdrH5tAe/IkRnRU
	GiWGu3i5D6YyE8bHdVDux1BaI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_6+z5wxrHZAJKw--.61027S4;
	Mon, 30 Nov 2026 11:04:30 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	bhelgaas@google.com,
	giorgitchankvetadze1997@gmail.com,
	o-takashi@sakamocchi.jp,
	kees+treewide@kernel.org,
	u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v3 2/3] iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
Date: Mon, 30 Nov 2026 11:03:58 +0800
Message-Id: <20261130030359.2144888-3-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130030359.2144888-1-fuwh1120@163.com>
References: <20261130030359.2144888-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3_6+z5wxrHZAJKw--.61027S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyDZr4Dur15GF45WrWxWFg_yoW8Ww1UpF
	yDXasakrWUKa13t3W8X3WDZFyjkFnakw10qrWxWw1S9as5Ar1Yvr1rtF1IyF1rJFWkCF17
	X3y3Cr4UuF47ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRZNVLUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h4HpmsM575yMQAA3s

Convert iio_device_register() to devm_iio_device_register().
This allows dropping the now-empty twl6030_gpadc_remove() and
the unused platform_set_drvdata() call.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/iio/adc/twl6030-gpadc.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index 786059cf7513..591c7b3322c7 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -904,7 +904,6 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	gpadc->dev = dev;
 	gpadc->pdata = pdata;
 
-	platform_set_drvdata(pdev, indio_dev);
 	mutex_init(&gpadc->lock);
 	init_completion(&gpadc->irq_complete);
 
@@ -967,14 +966,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	indio_dev->channels = pdata->iio_channels;
 	indio_dev->num_channels = pdata->nchannels;
 
-	return iio_device_register(indio_dev);
-}
-
-static void twl6030_gpadc_remove(struct platform_device *pdev)
-{
-	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
-
-	iio_device_unregister(indio_dev);
+	return devm_iio_device_register(dev, indio_dev);
 }
 
 static int twl6030_gpadc_suspend(struct device *pdev)
@@ -1006,7 +998,6 @@ static DEFINE_SIMPLE_DEV_PM_OPS(twl6030_gpadc_pm_ops, twl6030_gpadc_suspend,
 
 static struct platform_driver twl6030_gpadc_driver = {
 	.probe		= twl6030_gpadc_probe,
-	.remove		= twl6030_gpadc_remove,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm	= pm_sleep_ptr(&twl6030_gpadc_pm_ops),
-- 
2.25.1

