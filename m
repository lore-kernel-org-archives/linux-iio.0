Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404603;
	b=SJe8rUhGG0+ysSYRkBpXLm+9tKsjw2jZRcj7Y89WLzY/NpO4+cbUBgNqFy/Fz6S4eVNG
	 8tx6izSkWhWdM3qcReaCpB6IhSco7UcRf2+ccUfc7jwir+C4lTzoYNTe+o801BZTK0QJv
	 5eLtPbD9aHkJ88SIOyzjrL5369JoNRsRXcSfHyvdHxOMhJsg522P2PIIvAP7vcZryDpBt
	 CRdWze03LeqDMFuwZxygdduZp5uU+/JrAFhP3TFM6RHKmYv1+Pe5XlvjB8mtKnjkcvoIB
	 WmshaBJgb8gPKdDEjBAmVKbl0xrd7T2Fxn2u5rFZ1MslW5aG0A883bWw2B0BDHk1JDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404603;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=o8L+G+fz4UVCTCnGhZmA3Wv4tB8vWTIaXld5mFlYkaQ=;
	b=B1jZXUHGkgfYdehU/bCJR7CIe4L7Jv8Zl/hWelwmGvMbPk1uc4H544kPvNaRVc9VMly/
	 Uu+pDzvbNHY0EoJQ2vM20qEE3kV3SANe6gqrOCOBdFoSjQkNWr4Z3nAOt9yJWyJgjGK2O
	 jzy6gA9llhKLCd1i8kWLEL92JH/0qoaMdUaVEXeQL9E5PyQ5n/SNuJL0dMJv8m6EZTVYj
	 UcIIF3a1AHfkzm+nVBWT/kersjy2mlnw7DxS6ZOU/S6/6rjFZH0yONCFQyIa9q3lhQOWl
	 r0VsnZUKxaZgbrRE3jGiHu+qv10yxFOU2bEuSLNL+GP10FbvIntWelToGdBd9/25NOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KJ6H9a22;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85717606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 17:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85717606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KJ6H9a22
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=o8
	L+G+fz4UVCTCnGhZmA3Wv4tB8vWTIaXld5mFlYkaQ=; b=KJ6H9a22sPHkirGhZ+
	t3zm3Nq78lFq7IfrFZruAPov2h0veAPoan2CFSSGe1g/+JgB4VIejxuGd+Xl+aKg
	Ce/WqIscU0aq/83PkHBUSMPmoqX1nlxR9sWTyhgnZ//sChwUWd0W3qgoegwprktB
	8JwS/CGe1iO/NYqZbU9xLZpUE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H1U+9RJrxwiLMA--.31009S5;
	Sat, 05 Dec 2026 01:15:46 +0800 (CST)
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
Subject: [PATCH v5 3/3] iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe
Date: Sat,  5 Dec 2026 01:15:39 +0800
Message-Id: <20261204171539.2120579-4-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3H1U+9RJrxwiLMA--.31009S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1DAr13KFWfur4fGF1UAwb_yoW8Xr48pa
	9xtF1akryktr4SkFnrJFnxZF98GryDK3yIqFW7G34Sqay5ZrnxWwn8Jr10vF18GF98Aw13
	ArsxZFyDKF4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDb1OUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gLsjGsS9ULQQwAA3R

twl_i2c_write() already logs error messages on I2C transfer failures,
so remove redundant dev_err() to simplify the probe function.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Changes in v4:
- Wrap the commit message to around 75 columns.

 drivers/iio/adc/twl6030-gpadc.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index 4dcce641c53d..59f064c4b845 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -940,30 +940,22 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 
 	ret = twl_i2c_write_u8(TWL6030_MODULE_ID1, TWL6030_GPADCS,
 					TWL6030_REG_TOGGLE1);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable GPADC module\n");
+	if (ret < 0)
 		return ret;
-	}
 
 	ret = twl_i2c_write_u8(TWL_MODULE_USB, VBUS_MEAS, USB_VBUS_CTRL_SET);
-	if (ret < 0) {
-		dev_err(dev, "failed to wire up inputs\n");
+	if (ret < 0)
 		return ret;
-	}
 
 	ret = twl_i2c_write_u8(TWL_MODULE_USB, ID_MEAS, USB_ID_CTRL_SET);
-	if (ret < 0) {
-		dev_err(dev, "failed to wire up inputs\n");
+	if (ret < 0)
 		return ret;
-	}
 
 	ret = twl_i2c_write_u8(TWL6030_MODULE_ID0,
 				VBAT_MEAS | BB_MEAS | VAC_MEAS,
 				TWL6030_MISC1);
-	if (ret < 0) {
-		dev_err(dev, "failed to wire up inputs\n");
+	if (ret < 0)
 		return ret;
-	}
 
 	indio_dev->name = DRIVER_NAME;
 	indio_dev->info = &twl6030_gpadc_iio_info;
-- 
2.25.1

