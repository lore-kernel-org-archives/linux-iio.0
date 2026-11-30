Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007915;
	b=T6cewebIKAnNp7k8O550DY1XK8ot6ZnSC8HDEgYELHh8S0jspGr/4l0fCU4iJX1LDYCw
	 T4G30REOLxcSyDiLI3J7c2bX9gUhRPHW2j4sjEtGBHUz9VF3zA+gxEcoQUfCdzvRdLT8I
	 MbakFKBQGYaBknrwUjQmLLR0ItEZFP+ZB4CppDNGTE0q/tvbzP6JjHwtqlv87AGciD2Md
	 uXczFuL6rPQG6uPftwwW6gtI7qSzpGSgd7t3069ozCOH0rqBmeIy2+jCGsxDZDTUkaj/9
	 VRReFmyXPeGujbH4QKRUzXke6lyWJytEMUHT0obV+w63VGVzfCaaQYd0gwyjbL/i6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007915;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=JdlCUYdz6ssS/wsuNR8ZuH4WEG4iO02VeWREs29zpVk=;
	b=JnokbQmazhpmhnyK7c/yc5WTuO1LxJ1eLalaEtR8p/zc1scBhwjPqjWu2Ar6YiOzJsWK
	 QG6VLIe+tbcXosk+iPBAFKfvdfEJCskkUCXrj9d1ZU2I2QDt9eUlZlQfQ3aI87/pegzQj
	 ee1OglKy4Id0SH9wM16lhLKzj5DSCoXW6fYZcz30vwJj3aPD/RFkJF9apZA6bT6mxKji2
	 uGZlK2LfMQiSXK9CxMvuP7oE+EBGw4tCzcWgwwEbGUn5oc5GALpnfsjcKqKOaEgNyypfw
	 5PVjWOkjdhD98BgvJkgr6/qsdcUIoaPgUU1E0d9jfe9/5gBzqjaV8JjJhAslWt60cJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kPdAAGJT;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1553E606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 03:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1553E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kPdAAGJT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Jd
	lCUYdz6ssS/wsuNR8ZuH4WEG4iO02VeWREs29zpVk=; b=kPdAAGJTVFdFfbFkPp
	ecNlHY5pIj83LV84OcZExOdV2T1Bw3oBtn33z5dQHzuJ81L6ZjR5JFfRPZXAhv9z
	HbRGZqiJ9CpV5oU2W6whqn8jtVnXunQS8x2D8bCK2EzPImzw2mImh9KIl86YJ9oH
	ua5t5bOvnf06QtcYypMcdsxh4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_6+z5wxrHZAJKw--.61027S5;
	Mon, 30 Nov 2026 11:04:31 +0800 (CST)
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
Subject: [PATCH v3 3/3] iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe
Date: Mon, 30 Nov 2026 11:03:59 +0800
Message-Id: <20261130030359.2144888-4-fuwh1120@163.com>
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
X-CM-TRANSID:_____wD3_6+z5wxrHZAJKw--.61027S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw13Gw18CF1rXw17GFyxGrg_yoW8GFyUpa
	9xtF1akrWktw4Skr1DJFnxZF98Gryqk3yIqFW7Gw1Sqay5ZrnxWrn8Jr10vF18GF98J3sx
	AwsxZFyqkF4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDnYxUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7R8HpmsM579u-AAA3+

twl_i2c_write() already logs error messages on I2C transfer
failures, so remove redundant dev_err() to simplify the probe
function.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/iio/adc/twl6030-gpadc.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index 591c7b3322c7..6e20e5a31211 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -935,30 +935,22 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 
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

