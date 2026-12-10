Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907090;
	b=KYkxIsmq0QTp9cPAFWuFh3yX5WL/PXwjQDD/hhbGT48fS2oyD6SzBP4FnES9f4pBBYiz
	 mzQ46McFYjRGxpBsUwjaBp99/GJL4JyEefJSR3RVmtWI0yaeYVpXObvvymCZuokhj9lkS
	 zRczC5mSzinLzp4yayRZQGcnLnUaybdFCgicH6PNkqHN0sK5NRyipx8tJGaSHwrOHI+Jo
	 KpfQwTWYn+1XVOugCcDVRIfVQP+0JMuY/fod/ogyOzNobnMwYhEYkECJoTaaB2UvzzWL5
	 rb+hmLZtGYiUOV8x7rblTFq1Csu1r+cQstP4YzxhfVWSO3JpyLREwg7DNBLr3nRJJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907090;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Y7qhWsQovEbUe6yULUc47MoFDqIe2VxeWnAYyl8ahCE=;
	b=K/Q9wuCRDkSjNNfNiNafu4PAakL+o4zZtFHF/iFndqk7nPPOae4NDP+Zsiw5MQAaX9Xz
	 3PHRMLtEvyU/cKdLJLHAiUGK3Sg/yyGqj3XhWrdBOVQmu3wEa/bB/C8tV4Vod1KKezhqL
	 OUEBIntoYAtqaYZxbQfvloQbWwMRkcGZlCUviMaSJfKuh5pMAk+56YijTKWptONZEfqPO
	 KL5+nqJgKZ1DpCQ9VKrNmh2KFWVT1uKPAy0qlCVdjH2jy2uBhk9fZoNK/GqPThpzkL1MI
	 RPiiqeQtlrymdDxTeDgaroI3eSLT5CLZxmBZbgG0rD+Bgslp5fya1xBPRsaM69v/pVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NwxJHWHc;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F39606A31A;
	Thu, 10 Dec 2026 12:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NwxJHWHc
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076c317b;
	Thu, 10 Dec 2026 20:51:26 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: palmas_gpadc: calibrate before registering the device
Date: Thu, 10 Dec 2026 20:51:23 +0800
Message-ID: <20261210125124.984107-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2600230d103a1kunmed705723938fa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSEpPVhhMQk5JSUwaQkwdTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=NwxJHWHczto6eEkEuZRgaX1OABiRHCc9/8bHpgTE4OC5JPFq0XCsdwewcz5bzE1AnRYXO5hg5FUs60IgoJmGrUQHlUdShka/HVZBzvP86qMOQ3zpaDsLhdNOfLO6CluvYwF6VDV//iC9pVgPtN2EBZJpaOqt8twLgfdp9alyy2E=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Y7qhWsQovEbUe6yULUc47MoFDqIe2VxeWnAYyl8ahCE=;
	h=date:mime-version:subject:message-id:from;

palmas_gpadc_probe() publishes the IIO device with
devm_iio_device_register() and only afterwards runs the calibration
loop that fills adc_info[].gain_error and .gain via
palmas_gpadc_calibrate().  Before that loop runs, these fields still
hold the PALMAS_TO_BE_CALCULATED (0) initialisers from the static
palmas_gpadc_info[] table.

Once the device is registered, the in_voltageX_input sysfs attribute
is immediately readable, and palmas_gpadc_read_raw() ->
palmas_gpadc_get_calibrated_code() divides by the per-channel
gain_error field.  A read that lands between the registration and
the calibration loop divides by zero and takes an x86 #DE (kernel
oops in palmas_gpadc_read_raw()).  The threshold
paths (palmas_gpadc_get_high_threshold_raw() /
palmas_gpadc_get_low_threshold_raw()) divide by .gain and are exposed
the same way.

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 PID: 90 Comm: cat Tainted: G  O  7.3.0 #2
  RIP: 0010:palmas_gpadc_read_raw+0x541/0x620 [palmas_gpadc]
  Call Trace:
   <TASK>
   iio_read_channel_info+0x19c/0x1c0 [industrialio]
   dev_attr_show+0x3b/0x90
   sysfs_kf_seq_show+0x115/0x1b0
   seq_read_iter+0x29d/0x790
   </TASK>

Move the calibration loop ahead of devm_iio_device_register() so the
gain/offset values are valid before the attributes become visible.
palmas_gpadc_calibrate() only touches adc_info[] and the regmap, both
of which are already set up at that point, so no other ordering
dependency is affected and no failure-path unwind changes are needed.

Fixes: e08e19c331fb ("iio:adc: add iio driver for Palmas (twl6035/7) gpadc")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the v7.3 forensic kernel (x86_64 QEMU, KASAN + lockdep) and on a
v7.4-rc6 forensic kernel built from unmodified driver sources: reading
in_voltage0_input while probe is between device registration and the
calibration loop raises "divide error: 0000" in palmas_gpadc_read_raw()
(3/3 runs on each kernel).  With only this patch applied, the same read
returns the calibrated value and no oops is seen.  To make the race
deterministic the test harness delays the return of
devm_iio_device_register() with a kretprobe; the driver code itself is
unmodified in the failing runs.  The driver builds with W=1 with zero
new warnings before and after the patch.  On master (b83b037f934e)
the patch was applied with git am and checkpatch --strict reports
0 errors, 0 warnings.

A reproducer is available privately on request.

 drivers/iio/adc/palmas_gpadc.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/palmas_gpadc.c b/drivers/iio/adc/palmas_gpadc.c
index 0b1ada5696af..1b8944ce341e 100644
--- a/drivers/iio/adc/palmas_gpadc.c
+++ b/drivers/iio/adc/palmas_gpadc.c
@@ -970,16 +970,17 @@ static int palmas_gpadc_probe(struct platform_device *pdev)
 	indio_dev->channels = palmas_gpadc_iio_channel;
 	indio_dev->num_channels = ARRAY_SIZE(palmas_gpadc_iio_channel);
 
+	for (i = 0; i < PALMAS_ADC_CH_MAX; i++) {
+		if (!(adc->adc_info[i].is_uncalibrated))
+			palmas_gpadc_calibrate(adc, i);
+	}
+
 	ret = devm_iio_device_register(&pdev->dev, indio_dev);
 	if (ret < 0)
 		return dev_err_probe(adc->dev, ret,
 				     "iio_device_register() failed\n");
 
 	device_set_wakeup_capable(&pdev->dev, 1);
-	for (i = 0; i < PALMAS_ADC_CH_MAX; i++) {
-		if (!(adc->adc_info[i].is_uncalibrated))
-			palmas_gpadc_calibrate(adc, i);
-	}
 
 	ret = devm_add_action(&pdev->dev, palmas_gpadc_reset, adc);
 	if (ret)
-- 
2.43.0

