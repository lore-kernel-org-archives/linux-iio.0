Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481449;
	b=cKX4vgIptL+f0Ze22+zT4C/z87Ed0oBMTu31piAFps9/B0lZHFw/76WZ5LN4lgJky6/7
	 FaJx2JijQnxw1c7jkGLX8GJRA379LCcbXCogWXna2qFfERpRvi39z50ebPClt74FWXajH
	 DuJSJcX1c1xqH99l+gxUNoPwbYao/emGd8wvpzRUryQE4ITQWA942xvR7bJMOEQl2kIS+
	 blZ72EVVppeOG6vkzNsW5mg6vsr4esFfPKMMetgEbxd9CIMHJ1Vic986p3jvjETInww8p
	 yll+0U6weF10EjWLMcRSwTv2OwuqKDYi6SN3oDFfjjDLNNbkS7RxaGX1WgXMKtmQjOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481449;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=oTm3d6mwtOoagdnY2a1DV/rypYZyGS6cH9S292rXT/c=;
	b=GSrdYvw6Ub5BVYbRUriW2li5SCwBx8rXNkpmkTqgrCYW/bwyeJmklP6ikcRK+QiPAe+t
	 0r8V2uTXnPNuz9448fV/PACd2lk1Q/qzobc9/5ZK5W2pQFq++cqEOxF9F+nw/ln2EHRWo
	 g9ygCjNJR3GExf65z1W5qMGypHLGLvhtlgrXClr7IPuSE8bFfBUPyslErNFSFxHKGnYXH
	 LZfOG5xk6evkG/iIW7Ow+kLas0n/chBA8gMjvRJAneEB2NJ0a+0IPwTRvb6A2bhV9SqHO
	 UI4SrVtI40PVaQhwhRaNSC5mRz/2SBQlJyM9WRtWctzDbRvmeepbO/m9g6lXr8iC/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KQsC2tQE;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7CD606A33A
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 14:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7CD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KQsC2tQE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=oT
	m3d6mwtOoagdnY2a1DV/rypYZyGS6cH9S292rXT/c=; b=KQsC2tQEBs9tpLypYp
	WQt9QUhi+tbwTGMCZF73ZTi4WycNcApp08q9w7mtZ04GvwowmSHzSpV0piyTs1NM
	Gcmy2rYBxrof1p2FFf6NOJdmi72GtF/wIrGjbxh9OH7RoBFC18GMRBZ4atuS2XIc
	OmRsL6HdjZAtQoFpycoC3wClQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAnhi9vIRRrxmvAKA--.45164S5;
	Sat, 05 Dec 2026 22:36:39 +0800 (CST)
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
Subject: [PATCH v6 3/3] iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe
Date: Sat,  5 Dec 2026 22:36:23 +0800
Message-Id: <20261205143623.2692915-4-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgAnhi9vIRRrxmvAKA--.45164S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrWfKF1rAF4fCFWDCFWUXFb_yoW8XFy3pa
	9xt3WYkrykKr4SkFnrJFnxZF98Gr1DK3yIqFW7Gw1Sqay5ZrnxWwn8Jr10vF1UGF98J343
	ArsxZFyDKF4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UgzV5UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RdF5GsUIXcArgAA3c

twl_i2c_write() already logs error messages on I2C transfer failures,
so remove redundant dev_err() to simplify the probe function.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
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

