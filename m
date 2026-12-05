Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481448;
	b=VHw3NktPtZ/3rqFBdxUNHX0wbUeY8DwkiNpVv/OiEsrE7bZumFr5vrBAhuEhTXQ6x3Vf
	 LtaTJ7U7gyooQbNJp1bVGsBrSiqSBnCogZ60ha8JkJfiTf8EPbLfEkPcAFicMKJpKQDPd
	 TWZt5Q/WesUCnccouX762BIMw+xC2QVN8z12NO8CU93CZN3mAZM7yztlHgorH8U0Tp04I
	 /PgxqH4FdiqWMeqMvEGvWSykdO4vUkhC+eQqI9SywFB5PR41vhNK/T+EhBvl2NSCoHJi3
	 Evz0DRd6M4ML4ZviEWDj4ZcOHu84maHi1MTmuyuwu6wt7YMol5jt1ow8tuCOtChuvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481448;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=xKZqvZEO0xpvC+m4lSu4EFUYm8QlbGif7O2HO7AY6I4=;
	b=ayBeGer+JVM9eK8A7MmigH7fsRgLVQglirG9vhovW+DL3ZnALWxBJjn083TsZnfTyW2G
	 JQcUOXHRAsykiaAGihwWcarWHL8gPSTijef73MvwlgnbCf2KJRE4o3RVw0ls9hhM4azTn
	 LERmTeXqWHXoMBs/hSX1tFhW4yeCqzUYKq6snVSQmLs6ysuhsU1wOJypCYO3J9SKITpso
	 hXmaM5HMdk8QjiJhUF2yMz4YERhYdvJfk1jPo2cHvtJ5CMC0Oo5UG32WitV/M4mfnROjd
	 UiQUQ6L1h63SKlj7EEQVZM4Tu9idJzCWuRs4EkdfnJw6/yovX3JwkjOow0piJxE0o8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YhLQgEyC;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031DA606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 14:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YhLQgEyC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=xK
	ZqvZEO0xpvC+m4lSu4EFUYm8QlbGif7O2HO7AY6I4=; b=YhLQgEyCbl2fuBg6it
	ad37KDEDLuSGkGRWhutv1UdoUHV2rYHQT+mHWDXkbTBy1qwpg/UmXUVqBv8S6+Ds
	tpo9GrfoUX/0KNSt79mp/PNwzBBPpEMZez0fb/R35gt0ziZDOgVlCQeWqPZXaJoN
	sQNpi+sWZr7YKnZpKBlz1N15c=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAnhi9vIRRrxmvAKA--.45164S4;
	Sat, 05 Dec 2026 22:36:38 +0800 (CST)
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
	Wanhui Fu <fuwh1120@163.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v6 2/3] iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
Date: Sat,  5 Dec 2026 22:36:22 +0800
Message-Id: <20261205143623.2692915-3-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205143623.2692915-1-fuwh1120@163.com>
References: <20261205143623.2692915-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgAnhi9vIRRrxmvAKA--.45164S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyDZr4kGw1kZw4rZF17trb_yoW8ur4rpF
	W3Xa98CrWUKwsIgF1UJF1DZF1jkFn7Kw40q3yxWa4S9a45Ar1YvF1rtF1IyF1rtFWUCF13
	X3yfCr4rCF47Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRNzVrUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hZF5GsUIXYOOAAA3H

Convert iio_device_register() to devm_iio_device_register().
This allows dropping the now-empty twl6030_gpadc_remove() and
the unused platform_set_drvdata() call.

Use devm_mutex_init() to manage the mutex lifetime as well,
and handle initialization errors.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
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

