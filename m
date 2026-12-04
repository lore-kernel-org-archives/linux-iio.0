Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404609;
	b=0JC5z4Uwp3imX0T6xFCRU2GqSqN6iqZ74hy9KX4BlnWXQH/76niojVjAy3ofO8tDMHrK
	 YHPNvEaKX9+QuBE/NtAB7qEI9nNvF8B3XJzwxUHR3FN40nCUf6O4bSizFK3n+QWvpQO1a
	 b/rdD5gY/3rcT+ek1m0k8xshBvcnd+fYr5W66I07u0GR1UlbclDLIFhAcwA2ZZwXuTT79
	 n4Gwl69FYQ+H5BZYlDC+uCY/iz+wMwsulcVJe/7GEJpcf6odMfELdZ99B6omAjwb5eWZY
	 N0O71pe1uoaUZbSRESM3tiZJGkD4bx6ZfrcKZ+p2BKXIWAQCXiv1hWrVRsjdshJkThw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404609;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=mH5mBrUgq0qj8T3gUVVH/zoLPNQ5FGUImHkRbcRJu+A=;
	b=IqYDC+fHXK3YhTSRun4WcVdnVYvDqMeAxJ8DyN38yEb0jNbT6FlG2K4lh+Y5FFibLt86
	 1ox6v46djrrLHWdKJsgL+Cv/pQPK3+RUo95PkIMNl+s536mbHhAR7d7tYY6ssY0KzZfE8
	 /YmcaUIA0N9rJWLUOMXsTJybK+tzG8VG4vVndz3ajudTxCPh3tFXcwgrrls2/tZdF/azi
	 jkJl61qTgOTgXhMxgEymMzem4Y7ek6nxlg0CwdUCmA8ZW3Og36LT9JPp3BK9RYyPQ45Xv
	 VDmX9S5SvmjbXzaPbtXE3UU3abMRdDWlFstpea25SDta2U5Sr0f3du/aAav21WgRSGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fmL5CeXf;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83229606A686
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83229606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fmL5CeXf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mH
	5mBrUgq0qj8T3gUVVH/zoLPNQ5FGUImHkRbcRJu+A=; b=fmL5CeXfN3MRLfz+yT
	CcoN62xLlBsj1yZagZy70BBp4eYX/HtGtBYJFndjbrk8Hd96ne2ur+7udFZAUsrB
	q760Pb9l4Zpx5Rjw3iVMN7C9UGsdHbuRgz4uwfk6NYQm+ojsALEEIf1u6PiqDoQw
	S9ZJM2HlyhVOzzbOTMhZXN+7c=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H1U+9RJrxwiLMA--.31009S4;
	Sat, 05 Dec 2026 01:15:45 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	giorgitchankvetadze1997@gmail.com,
	dakr@kernel.org,
	u.kleine-koenig@baylibre.com,
	kees+treewide@kernel.org,
	gg@slimlogic.co.uk,
	balajitk@ti.com,
	oleksandr.kozaruk@ti.com
Cc: linux-iio@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v5 2/3] iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
Date: Sat,  5 Dec 2026 01:15:38 +0800
Message-Id: <20261204171539.2120579-3-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204171539.2120579-1-fuwh1120@163.com>
References: <20261204171539.2120579-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3H1U+9RJrxwiLMA--.31009S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyDZr4kGw1kZw4rZF17trb_yoW8ZF4DpF
	ZxXa98CrWUKwsIg3WUJF1DZF1jkFn2kw40v3yxWa4S9a45Ar1Y9F1rtF1IyF1rtFWUCF47
	X3yfur4rCF47ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRZvtiUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QHsjGsS9UHFGQAA3d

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
index d35d22ae1a35..4dcce641c53d 100644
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
@@ -969,14 +971,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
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
@@ -1008,7 +1003,6 @@ static DEFINE_SIMPLE_DEV_PM_OPS(twl6030_gpadc_pm_ops, twl6030_gpadc_suspend,
 
 static struct platform_driver twl6030_gpadc_driver = {
 	.probe		= twl6030_gpadc_probe,
-	.remove		= twl6030_gpadc_remove,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm	= pm_sleep_ptr(&twl6030_gpadc_pm_ops),
-- 
2.25.1

