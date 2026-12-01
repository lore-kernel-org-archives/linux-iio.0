Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098192;
	b=BE9syIwNb0FEeIV/nVJG84LxXgj2bXp07uO0cXID6W8dfFYhGzXskhOC8QYQCN/XkC2Z
	 /VEOuXbXGEqNSBqwekmPG3DQkRr1DExzaObGyo4QlXsU4qBAbfnMaeojXE61H3891ItPa
	 dO+1UMbJMVeON++3M797s3qLZU2PO/rPre4/L/C83zf4BbfmoG+UJw2dOI4pNyRuEP6ct
	 g+Xej9Sz9cCw737HUiBrfVKKiqrYGDnZDLy/GbIKtvVFTUkyfs6tlEuyGBYJ1EuGUX9PC
	 pWjRKOpmHXE8P/pCJKQOC2pL4SYF8hvjZaMqefqeDx53MVHK9/RmBlMAscjLK50uqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098192;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=urbpPoDcpM8HeoSDhaxrQ1z0aH4uvEpbgxsE5mZ5Xbk=;
	b=QWM+yeGLHMcLDA2VIA2HzTOQlp9EMkXwdqs5ouLAIZKUr5muearTWe9H3UH/OqoYqIF1
	 1dDA9rvpLHbUkR4XeZJb6Llll/oXhnybY9fb3ABEwdFEiMrZg0/o5HReN3U1MaLPM7Bcb
	 iP/kS3qzC3V3MvDSC17gYQ127rI+HKaCT4PF3QZAahdPzEOOIQgfSnsHqF8kDbMiWLcOZ
	 suD2oJrZzXjzrfNMJQb/CdRmAQt4iRs1nK4WT0NterSRrxnluEAkHTkC0R6QV1STMyk6+
	 EqrNm8RF+O+OXbbmj35eBR9CaFC4ddME+WOqrfyaouHzF3a0XUfET0t9Y2bjkcDEZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGDUJGjo;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EBC606A31A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 04:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGDUJGjo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ur
	bpPoDcpM8HeoSDhaxrQ1z0aH4uvEpbgxsE5mZ5Xbk=; b=aGDUJGjobfT5lMFjJu
	51fOOllGx9VTKzlAXb/ZFy2PGmG5FscoZLEq+xqqq2WEI4CgikJ4hkDNzmQgH5zI
	kKo+VJchViCR/gSY1EthsDtfKber0mlgfnJdrnuqhmbq8z+GQpBuJFDGEbA5H5r4
	J4sRWiF1pGp/fLzIyMq8h222w=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3n6xaSA5rCxLjJA--.61570S4;
	Tue, 01 Dec 2026 12:09:03 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	kees+treewide@kernel.org,
	o-takashi@sakamocchi.jp,
	bhelgaas@google.com,
	u.kleine-koenig@baylibre.com,
	giorgitchankvetadze1997@gmail.com,
	crofts@kernel.org
Cc: linux-iio@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v4 2/3] iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
Date: Tue,  1 Dec 2026 12:08:20 +0800
Message-Id: <20261201040821.3003891-3-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201040821.3003891-1-fuwh1120@163.com>
References: <20261201040821.3003891-1-fuwh1120@163.com>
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
X-CM-TRANSID:PygvCgD3n6xaSA5rCxLjJA--.61570S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyDZr4kGw1kZw4rZF17trb_yoW8ZF4DpF
	Z8Xa9IkrWUKFsIg3WUXF1DZF1jkFnakw40v3yxWa4S9a4UAr1YvF1rtF1IyF4rtFWUCr17
	X3yfCF45uF47Zr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRZvtiUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7R+HJ2sOSF9UawAA3f

Convert iio_device_register() to devm_iio_device_register().
This allows dropping the now-empty twl6030_gpadc_remove() and
the unused platform_set_drvdata() call.

Use devm_mutex_init() to manage the mutex lifetime as well,
and handle initialization errors.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Changes in v4:
- Use devm_mutex_init() and check its return value. Thanks, Joshua!

 drivers/iio/adc/twl6030-gpadc.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index 2477386adefc..a4b62a77edab 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -906,8 +906,10 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	gpadc->pdata = pdata;
 	gpadc->irq_mask = TWL6030_GPADC_RT_SW1_EOC_MASK;
 
-	platform_set_drvdata(pdev, indio_dev);
-	mutex_init(&gpadc->lock);
+	ret = devm_mutex_init(dev, &gpadc->lock);
+	if (ret)
+		return ret;
+
 	init_completion(&gpadc->irq_complete);
 
 	ret = pdata->calibrate(gpadc);
@@ -970,14 +972,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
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
@@ -1009,7 +1004,6 @@ static DEFINE_SIMPLE_DEV_PM_OPS(twl6030_gpadc_pm_ops, twl6030_gpadc_suspend,
 
 static struct platform_driver twl6030_gpadc_driver = {
 	.probe		= twl6030_gpadc_probe,
-	.remove		= twl6030_gpadc_remove,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm	= pm_sleep_ptr(&twl6030_gpadc_pm_ops),
-- 
2.25.1

