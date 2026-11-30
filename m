Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007906;
	b=Ls5c+sCD/b1mravAuxv9RErjZENoEIeHdLA+ZcbK0ciI484rIslHDdF/pVcpIc12UzoU
	 ICqA3OLGQAey8b8mLtUQ4mMB8tOela1AwKdlgxRB/txkfW8dwFs+BOQxhpihnk9lg4v5H
	 SfKRcJ3O39vLaC+7duLrhiGt+DAqHdqP2vJCfm6yWPLLzH1/WGSvh1LbZUoafLle4Jo2g
	 qNc0MDCoXAwAnBI5t4Xajr767UpbqQSC15CfGM5E8evvsjKGaSxKgScJz2MdfS851f7QZ
	 XEXuRCjNQnrw6Q3rIdaIp9Sl2q/EDJtARvPwqvRjoN4JDSErmDCV+/mQ4XIhau9pNYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007906;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=y7ez+YrB7LHa/vs0L4NxJOk0N3GHjeVNcqi+/cHNYU8=;
	b=swlKbl9cWeKE/u+YrmED+tW7gkSoOl4ith6x2Q6gYoij0PFnKJCozkfrSPoKfyqY3+PL
	 Nf85M0iAylY3thXRjNEaEREQ4wqw39w+iZdMJxte3EQS/8C/7xSzXurymmk5MQuXgb4SJ
	 L0nQbaW1+N7ppdgnpTgxiDxx7+i3suwANVjDzJjOGH6lVWBzT9YhCBC3lFr1Ix/hwT0cC
	 0EFToONOmV1Bt+2lKnJuNDIvRyYDPOHgeEHh0cqtw9ueidK/ApP3AyYDCYzCqkST5F3P/
	 U06G1fGJswNh7lCVUM1jFBDHjVP/IwSbshOjlZbJI4caYSfe73sipHb5pudwHEjBxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qOrRSw+d;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D27606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 03:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D27606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qOrRSw+d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=y7
	ez+YrB7LHa/vs0L4NxJOk0N3GHjeVNcqi+/cHNYU8=; b=qOrRSw+dqEvgPvutOf
	MuN/IIAt+6+DIFn+h7F9/hyN3nFcONXVvujMDF2RouNYIaiEPPI7KOJiTccC6r+/
	5Lxh/iArdcLVkKEp1zLoWeI1CVKAAUPkyDRYWyE12uaxLdCoBsHF7H9oSP8Bi7eb
	GcUFeTR360OaO9c2vb5egrFWk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_6+z5wxrHZAJKw--.61027S3;
	Mon, 30 Nov 2026 11:04:27 +0800 (CST)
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
Subject: [PATCH v3 1/3] iio: adc: twl6030-gpadc: use devm_add_action_or_reset() to disable IRQ
Date: Mon, 30 Nov 2026 11:03:57 +0800
Message-Id: <20261130030359.2144888-2-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3_6+z5wxrHZAJKw--.61027S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr1fXFy7WryrJw4kWryDJrb_yoW5XFy5pF
	4UGayqkrWjqa1S9F18J3ZrAFy8ArsrGrZ293yxG34Sva45Arn8Wr1kJFyIvF4UJrZ5GrW7
	XaySyFn8Ww47AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRJDGwUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RwHpmsM57xt6QAA3o

twl6030_gpadc_probe() unmasks the GPADC interrupt before completing
the remaining hardware setup and IIO device registration. If a later
step fails, probe returns without calling twl6030_gpadc_disable_irq(),
which could cause unnecessary interrupts and CPU wakeups.

Register twl6030_gpadc_disable_irq() with devm_add_action_or_reset()
after enabling the interrupt so that it is masked on subsequent
probe failures and driver detach, before the managed IRQ is freed.
Remove the manual call from twl6030_gpadc_remove().

Drop the mask argument from the enable and disable helpers, since
the mask is always TWL6030_GPADC_RT_SW1_EOC_MASK.

Fixes: 1696f36482e7 ("iio: twl6030-gpadc: TWL6030, TWL6032 GPADC driver")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Found by code inspection.

Changes in v3:
 - Add some details in commit message. Thanks, Jonathan!
---
 drivers/iio/adc/twl6030-gpadc.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index e7fd371b3404..786059cf7513 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -360,8 +360,9 @@ static inline int twl6030_gpadc_read(u8 reg, u8 *val)
 	return twl_i2c_read(TWL6030_MODULE_GPADC, val, reg, 2);
 }
 
-static int twl6030_gpadc_enable_irq(u8 mask)
+static int twl6030_gpadc_enable_irq(void)
 {
+	u8 mask = TWL6030_GPADC_RT_SW1_EOC_MASK;
 	int ret;
 
 	ret = twl6030_interrupt_unmask(mask, REG_INT_MSK_LINE_B);
@@ -373,8 +374,10 @@ static int twl6030_gpadc_enable_irq(u8 mask)
 	return ret;
 }
 
-static void twl6030_gpadc_disable_irq(u8 mask)
+static void twl6030_gpadc_disable_irq(void *data)
 {
+	u8 mask = TWL6030_GPADC_RT_SW1_EOC_MASK;
+
 	twl6030_interrupt_mask(mask, REG_INT_MSK_LINE_B);
 	twl6030_interrupt_mask(mask, REG_INT_MSK_STS_B);
 }
@@ -921,12 +924,16 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	ret = twl6030_gpadc_enable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
+	ret = twl6030_gpadc_enable_irq();
 	if (ret < 0) {
 		dev_err(dev, "failed to enable GPADC interrupt\n");
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(dev, twl6030_gpadc_disable_irq, NULL);
+	if (ret)
+		return ret;
+
 	ret = twl_i2c_write_u8(TWL6030_MODULE_ID1, TWL6030_GPADCS,
 					TWL6030_REG_TOGGLE1);
 	if (ret < 0) {
@@ -967,7 +974,6 @@ static void twl6030_gpadc_remove(struct platform_device *pdev)
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 
-	twl6030_gpadc_disable_irq(TWL6030_GPADC_RT_SW1_EOC_MASK);
 	iio_device_unregister(indio_dev);
 }
 
-- 
2.25.1

