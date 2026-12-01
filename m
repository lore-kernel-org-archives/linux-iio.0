Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098183;
	b=W27mZWCLfh5PMC8MreEKBgR7QouDhqN/wPdKhxOR6xFWhOfKF/vEMq+E1S0R0xnwn+aq
	 Mq5MHtJXEcvpXLGD64qUtcCe/RCh4VOGJQSjLT8vzMWmBWxqKlT4zVhOjpGO9Jqn6U43B
	 QmxDCSGa3mjbrVuTDioU5jVq19D1XHqc1yY1+Hp3r/0a1gpCRZ038eWx/rM48uauHnCVy
	 g985W9nqSy+ddDwHfOOkrOy5hyCS5vVfv6kPKgaq3eGQGLuCjrwaTgq6ZOBCcUnJZ2y6w
	 FMC+ktivMLb7643CIYfxfos38hQa5uD5UQSiXE+hd6+QpQY6ifh8too7a0Y9S9omO5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098183;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=NA4vWTSPStHq7rlD5R6aSOKFVotCKt3Bu9TEh1SUdzs=;
	b=NU38E8Syk13ugYvByF4zxl3I66vOFxAJHZukkckCUxLworvYhLFAOA6uMJxkBX8et83S
	 esyfd5/sytznTqMkp9hGtYJh2rAekVRSIt/tl545xZhVy1IyUO+4ltPPUWTdIJy8MvlZl
	 9Lzgdtyyyo8SBQ80ThOlyXqRX9x4pqU9ER3zTI/qBs8EGgt1xdJQZ53zIrKv/risQcdUT
	 lMzpEKmDEbXRm6sb8KFsCelrRWwK13+q9nTQpalaeH9VWvURujeLuMdxTAlarnsKWKzEv
	 YKcuZrPYynDkoKPuBZUhrdnAjjA0DFvwY2CvHw7K2SmijkfCRp7JvZz9YiFcKm1NC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GqgwjmE2;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD962606A32A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 04:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD962606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GqgwjmE2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=NA
	4vWTSPStHq7rlD5R6aSOKFVotCKt3Bu9TEh1SUdzs=; b=GqgwjmE2RyWcE+sRv0
	lMI/i9JT+Ljiv6WIkKU7togjZxZcfyX28dVjJRXPEviGk66lz+dbNaKEeL9HSnle
	PR3ffFn3pWwHBcr6oDGOo4gBxso+DFJHLOWE+DPgryxS4II/MAG7S6NLBcYMAh+v
	Q+m8rA9jJDCBsixE3GaldLO3I=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3n6xaSA5rCxLjJA--.61570S5;
	Tue, 01 Dec 2026 12:09:04 +0800 (CST)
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
Subject: [PATCH v4 3/3] iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe
Date: Tue,  1 Dec 2026 12:08:21 +0800
Message-Id: <20261201040821.3003891-4-fuwh1120@163.com>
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
X-CM-TRANSID:PygvCgD3n6xaSA5rCxLjJA--.61570S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1DAr13KFyfWw18uF15Jwb_yoW8Xr48pa
	9xtF1akryktr4Skrn7JFnxuF98GryDK3yIqFW7Gw1Svay5ZrnxWwn8Jr10vF48GF98J343
	Aws8ZFyDKF4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDnYxUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gCIKGsOSGBTCQAA3Z

twl_i2c_write() already logs error messages on I2C transfer failures,
so remove redundant dev_err() to simplify the probe function.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Changes in v4:
- Wrap the commit message to around 75 columns.

 drivers/iio/adc/twl6030-gpadc.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index a4b62a77edab..9455f48437eb 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -941,30 +941,22 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 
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

