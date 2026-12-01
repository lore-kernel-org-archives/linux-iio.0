Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098183;
	b=Kql2bVk1vmPhb/4AM+h0SC4PnfZYMckqPrwbigNLOZ4HcWQwEG4eNhFvENX+Yatb4bUw
	 75k//HWXDH+tVW13pM0yZc4zJIr/iAd+p1BzP/OGw0cFr30znypud2Ns1hgKQ5zXQk/Km
	 9xyKDp5wE/T9CumvCct594+nqKK9jsGinrvv9JT2LaoOFFvYUj8+1zJBdanITISvaN8GC
	 JMobuelF0f0A+WFK5U/Fk2PyRA43H2jGjmBpu24EueWK7ElQ6+EEO+byuBUnxqih80lxl
	 VVsGzYOJsaI8shqlW1v9fDxi1ZLWnWZQxuPurTh5QxC4hCpSy59eB87hQL2Bh4ezMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098183;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=SNjaUytHFt9l506m65uf2PnirD32eAQ5m/CX6/2pBzI=;
	b=UZ/Hc0bXj+PBX2HBPS66xAF5tYFyitLbbeDP7RUofm3SguUGssbkw7I2l0YFrvNOY3qy
	 cTk3OeQmuoG0EjVIXXW2ESDTv5LR+vV1mHqPvF5xPt0nJjKUYpm09MXSHnIBE+1Fo8+nX
	 r1CuEZzWwPDlA1y6MVBXJTomSRaGMeFlZ/PzWOyhJkjGjKuah1sdXEsZ7XsZPmR9Sbe84
	 CZRaRWqwNUXECh4Gou58JvDOPFCB3niYq2cJOmbKo6Gw+TzpnMpzdTxBLFGFrkhD/ppvs
	 yMapIxDSwn9E21gZEXFljvZpX7//OJ5jhcl/2LGPqNHVbE1pERF/3eTXqrQFl2oGP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g4jnYZiN;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71646606A31A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 04:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71646606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g4jnYZiN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=SN
	jaUytHFt9l506m65uf2PnirD32eAQ5m/CX6/2pBzI=; b=g4jnYZiNq2Jq9Ia2Dn
	4iIQt7hbWUwrk79FdtcaqWXRYAEAkCizSXKALobzQdxETx1JuyhyAaOEQdCaVMLY
	r+oFtYwUTluF+HFnaQK88mK8O0dHei9B1s3PDkuQnaAMLJOhxYiHFkr6EfBroxuE
	zgYw+Pi5KHKlNg/08G091sdXE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3n6xaSA5rCxLjJA--.61570S3;
	Tue, 01 Dec 2026 12:09:01 +0800 (CST)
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
Subject: [PATCH v4 1/3] iio: adc: twl6030-gpadc: use devm_add_action_or_reset() to disable IRQ
Date: Tue,  1 Dec 2026 12:08:19 +0800
Message-Id: <20261201040821.3003891-2-fuwh1120@163.com>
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
X-CM-TRANSID:PygvCgD3n6xaSA5rCxLjJA--.61570S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr1fXFy7Wr4fCF43Wry3Arb_yoW5KF1DpF
	WUJ3WqkrWjqa1SgF1xJ3WDAFyFkrnIkry0vw1xG34S9a4Fyrn8W3WUKFyIyF45GrZ5Gry7
	X3ySyF1UWay7AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRJDGwUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h2HJ2sOSF1ScgAA3D

twl6030_gpadc_probe() unmasks the GPADC interrupt before completing
the remaining hardware setup and IIO device registration. If a later
step fails, probe returns without calling twl6030_gpadc_disable_irq(),
which could cause unnecessary interrupts and CPU wakeups.

Register twl6030_gpadc_disable_irq() with devm_add_action_or_reset()
after enabling the interrupt so that it is masked on subsequent probe
failures and driver detach, before the managed IRQ is freed. Remove
the manual call from twl6030_gpadc_remove().

Store the interrupt mask in struct twl6030_gpadc_data and pass its
address to the cleanup action. Use the same stored value when enabling
the interrupt so that the mask only needs to be assigned in one place.

Fixes: 1696f36482e7 ("iio: twl6030-gpadc: TWL6030, TWL6032 GPADC driver")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Found by code inspection.

Changes in v4:
- Store the interrupt mask in the private data. Thanks, Andy!

Changes in v3:
- Add details to the commit message. Thanks, Jonathan!

 drivers/iio/adc/twl6030-gpadc.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index e7fd371b3404..2477386adefc 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -128,6 +128,7 @@ struct twl6030_gpadc_platform_data {
  * @irq_complete:	completion to signal end of conversion
  * @twl6030_cal_tbl:	pointer to calibration data for each
  *			channel with gain error and offset
+ * @irq_mask:		GPADC interrupt mask
  * @pdata:		pointer to device specific data
  */
 struct twl6030_gpadc_data {
@@ -135,6 +136,7 @@ struct twl6030_gpadc_data {
 	struct mutex	lock;
 	struct completion	irq_complete;
 	struct twl6030_chnl_calib	*twl6030_cal_tbl;
+	u8 irq_mask;
 	const struct twl6030_gpadc_platform_data *pdata;
 };
 
@@ -373,10 +375,12 @@ static int twl6030_gpadc_enable_irq(u8 mask)
 	return ret;
 }
 
-static void twl6030_gpadc_disable_irq(u8 mask)
+static void twl6030_gpadc_disable_irq(void *data)
 {
-	twl6030_interrupt_mask(mask, REG_INT_MSK_LINE_B);
-	twl6030_interrupt_mask(mask, REG_INT_MSK_STS_B);
+	const u8 *mask = data;
+
+	twl6030_interrupt_mask(*mask, REG_INT_MSK_LINE_B);
+	twl6030_interrupt_mask(*mask, REG_INT_MSK_STS_B);
 }
 
 static irqreturn_t twl6030_gpadc_irq_handler(int irq, void *indio_dev)
@@ -900,6 +904,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 
 	gpadc->dev = dev;
 	gpadc->pdata = pdata;
+	gpadc->irq_mask = TWL6030_GPADC_RT_SW1_EOC_MASK;
 
 	platform_set_drvdata(pdev, indio_dev);
 	mutex_init(&gpadc->lock);
@@ -921,12 +926,17 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	ret = twl6030_gpadc_enable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
+	ret = twl6030_gpadc_enable_irq(gpadc->irq_mask);
 	if (ret < 0) {
 		dev_err(dev, "failed to enable GPADC interrupt\n");
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(dev, twl6030_gpadc_disable_irq,
+				       &gpadc->irq_mask);
+	if (ret)
+		return ret;
+
 	ret = twl_i2c_write_u8(TWL6030_MODULE_ID1, TWL6030_GPADCS,
 					TWL6030_REG_TOGGLE1);
 	if (ret < 0) {
@@ -967,7 +977,6 @@ static void twl6030_gpadc_remove(struct platform_device *pdev)
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 
-	twl6030_gpadc_disable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
 	iio_device_unregister(indio_dev);
 }
 
-- 
2.25.1

