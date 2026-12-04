Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404609;
	b=MCWlM7tBwMrdb3NixJnYEFsDy93HLX7DMeKNvuOucNkNH25wzHwplJSywWrje6dmfvPT
	 hMuoghxbcN8K66OModOgo8InuAU/h7ncHkoZuGGdO3eKySVYavBYfP8lB+L0sOVWzJHpD
	 D3jqH21QRqOqeew/E2rR8O/fI1aoKq0CVyaFLspaU2zFnzk+mcyv04miRCkc0oSycpJ8s
	 ofvSGYZf2IO4cqVSfOlZXDXpG8QrWEiwkomE7aDax1Ff2+/Y5yOsuijW7Bc+UtEEoK1Hq
	 vdGl4QGD6vQrigqCcKuuAZchQ9CWnPZ+f/jHlDo1mQ2mR5Gimg28jwq0HbAEjrCmP4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404609;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=uHeH1PtFR0eOG1bIDNRPTL7IQuWkZWxgJqJXnl0f7P0=;
	b=ffe7B14DFafhEEUTTk4KBS8YEVx5JloeqGN86+0UpzA6ZKkY9rNgZ1wynOCytXxsS37K
	 2rGmMrggsJNqtApeUsIQf74gqcuehX/zJOA3o0DNVOK97GIuC36bBwlk7R89eB9BJ9C/4
	 +KKsce+Jz7KyeEjguriyo0OW4GLTOtj3y+jpo8xKCqAatJQlJZBidgvpS3H/Lf86mo0ra
	 U0JpyA1mD23jpqF5mDZPGEB8pxuhsWJCi9nRcvvhegX+gDzH4HQMaV381aXDukMtbi6HK
	 ZsXBNapwzHPZdCWIY+2ZMgOFI0nG9jsH1ZzXBejD3y5GpbbGpRRXZSz6F+lAVtWGjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="aqF/XArT";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704B8606A32F
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aqF/XArT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=uH
	eH1PtFR0eOG1bIDNRPTL7IQuWkZWxgJqJXnl0f7P0=; b=aqF/XArTGDenSVuxb1
	aybbtODGwWkSRV9/M4VGdAzAEcaHpKTZES/wjFL5ptJFAgM6TbC2cDlfLzaxsct7
	3qYO9kJkoYmOHOgUzJRvSeERrxHomOGmFoeNWEOVSG+VzTcvNMqqUesAq0xaAN05
	pmdBLU0gHJRiFj7enxqVIeqAU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H1U+9RJrxwiLMA--.31009S3;
	Sat, 05 Dec 2026 01:15:44 +0800 (CST)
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
Subject: [PATCH v5 1/3] iio: adc: twl6030-gpadc: use devm_add_action_or_reset() to disable IRQ
Date: Sat,  5 Dec 2026 01:15:37 +0800
Message-Id: <20261204171539.2120579-2-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3H1U+9RJrxwiLMA--.31009S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr1fXFy7Wr4fCF43Wry3Arb_yoW5KFWUpF
	WUG3WqkrWUta1agF1xJ3WDAFyFkrnIkry0y34xKw1Sga4Fyr15W3WUtFyIyF45GrW5Gry7
	X3ySyF18Way7AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRahF3UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gDsjGsS9UDQHgAA3M

twl6030_gpadc_probe() unmasks the GPADC interrupt before completing
the remaining hardware setup and IIO device registration. If a later
step fails, probe returns without calling twl6030_gpadc_disable_irq(),
which could cause unnecessary interrupts and CPU wakeups.

Register twl6030_gpadc_disable_irq() with devm_add_action_or_reset()
after enabling the interrupt so that it is masked on subsequent probe
failures and driver detach, before the managed IRQ is freed. Remove
the manual call from twl6030_gpadc_remove().

Store the interrupt mask in struct twl6030_gpadc_data and pass the
private data to the cleanup action. Use the stored mask when enabling
and disabling the interrupt.

Fixes: 1696f36482e7 ("iio: twl6030-gpadc: TWL6030, TWL6032 GPADC driver")
---
Found by code inspection.

Changes in v5:
- Pass the GPADC private data to the interrupt cleanup action.
- Place irq_mask after pdata to avoid a hole between members.

Changes in v4:
- Store the interrupt mask in the private data. Thanks, Andy!

Changes in v3:
- Add details to the commit message. Thanks, Jonathan!

 drivers/iio/adc/twl6030-gpadc.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index e7fd371b3404..d35d22ae1a35 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -129,6 +129,7 @@ struct twl6030_gpadc_platform_data {
  * @twl6030_cal_tbl:	pointer to calibration data for each
  *			channel with gain error and offset
  * @pdata:		pointer to device specific data
+ * @irq_mask:		GPADC interrupt mask
  */
 struct twl6030_gpadc_data {
 	struct device	*dev;
@@ -136,6 +137,7 @@ struct twl6030_gpadc_data {
 	struct completion	irq_complete;
 	struct twl6030_chnl_calib	*twl6030_cal_tbl;
 	const struct twl6030_gpadc_platform_data *pdata;
+	u8	irq_mask;
 };
 
 /*
@@ -373,10 +375,12 @@ static int twl6030_gpadc_enable_irq(u8 mask)
 	return ret;
 }
 
-static void twl6030_gpadc_disable_irq(u8 mask)
+static void twl6030_gpadc_disable_irq(void *data)
 {
-	twl6030_interrupt_mask(mask, REG_INT_MSK_LINE_B);
-	twl6030_interrupt_mask(mask, REG_INT_MSK_STS_B);
+	struct twl6030_gpadc_data *gpadc = data;
+
+	twl6030_interrupt_mask(gpadc->irq_mask, REG_INT_MSK_LINE_B);
+	twl6030_interrupt_mask(gpadc->irq_mask, REG_INT_MSK_STS_B);
 }
 
 static irqreturn_t twl6030_gpadc_irq_handler(int irq, void *indio_dev)
@@ -900,6 +904,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 
 	gpadc->dev = dev;
 	gpadc->pdata = pdata;
+	gpadc->irq_mask = TWL6030_GPADC_RT_SW1_EOC_MASK;
 
 	platform_set_drvdata(pdev, indio_dev);
 	mutex_init(&gpadc->lock);
@@ -921,12 +926,16 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	ret = twl6030_gpadc_enable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
+	ret = twl6030_gpadc_enable_irq(gpadc->irq_mask);
 	if (ret < 0) {
 		dev_err(dev, "failed to enable GPADC interrupt\n");
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(dev, twl6030_gpadc_disable_irq, gpadc);
+	if (ret)
+		return ret;
+
 	ret = twl_i2c_write_u8(TWL6030_MODULE_ID1, TWL6030_GPADCS,
 					TWL6030_REG_TOGGLE1);
 	if (ret < 0) {
@@ -967,7 +976,6 @@ static void twl6030_gpadc_remove(struct platform_device *pdev)
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 
-	twl6030_gpadc_disable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
 	iio_device_unregister(indio_dev);
 }
 
-- 
2.25.1

