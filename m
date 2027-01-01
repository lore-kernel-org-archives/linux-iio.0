Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790139;
	b=2xWxwPwUTbjiCZspci1t/6vOoO20MDMKTOmjQI3kP2rJguzHT6d2BLwZgCwLE6jvdFrY
	 vkjMlQ3BZ43KWXEuvFq3E/KEC3LOIEexsHoGNv24EuR+ryQALHdMWB1ChdXalgMQTX19I
	 DbEmKNtzAJKPpEVA2Y+xYwZp1fKc5z/8K9lAmn6snggohOoWBfeDKdKPCwjOSiUIQ6SEe
	 AUklm15sHB7DFZ9Q8hIIx//19SC9qkgh2w/BvE2jGDNVan3ZK6I95mqqmDLgd9mUT77ti
	 mhlUywuZV+s8qSFI/PRWJQqOPCZvfMVmarQQ7thYLwAKswTKosjY901qXBi5aUMEQww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
	b=OE1gisghIVd4r3i6Qi8h1IxBzOVUK41QXsLKboZuXPcY3uATW3aRl60x/euqwwa2UDpf
	 Rp+nlJt1wZPHnokkptIU24179cAPqy1uSlzZ7yK7JV4P4PgNqNe2isVTNuXceJztly3yy
	 0nxPVTgR1Ft3bm4NnX/0eMb4J3OAC/XoyO+ylM8BSa61X8c1mYArpQlBA2NBOJbv4WOYw
	 EiG/9qXCSX9c8RW4mXKDvwKSEWeFwCu1KCnq4Sq0MiZM86u/B281u8omIepClYtwygNBy
	 UyP6vi/1ZWpMBkFLweXzw3LgSw/DHY+L4R6QFkOpVefkRwr2jyLXPHcrdYTyZ5njZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5VYLuyS;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D87606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 07:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D87606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5VYLuyS
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c9deb9c5ccso34466921fa.2
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 23:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790138; x=1799394938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
        b=v5VYLuySYWJzL09WWTt3ANsioW0skejkah7kUoV//4Q95pqBc2TgI/fMkf3d57TrSy
         o1v+ZXkgu+BYUwef2jyv/cYYZcl+PUYpw3l4txBjBcFxUUCnPoA6+BVZu2uVh10zp4V8
         4V56S2CL2l0ZP1mcETSf6kgkKBSl+z4No45dAp5caZMA/b64hPNfc6n+3PdfUP1JK2iY
         ebcXbt7Q7fdkOOg5TlCl5bAzkdwjesLyxjh/ymlgVCPu9l2zupqrq6yFkfH3KERitnag
         GQ0tpb1UzQ/w1EVUokLDEy2x+I+B6vp18X3P1QaK8Xca0c5L26PptqY/JDSvz7Dz2CRB
         YYWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790138; x=1799394938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
        b=nPA5U6wNg6AumRc3z0ZfJIlJkkTCf0l5ciO7EKgXpOiJM2mRTPNwbiiygDbgmPPv7i
         r2776D/x+PwBUOfeD6E09oasZ5O9QRsqGJR1YKiD9Wi8iLXBYLfmR0QsmwzfO2RAuNJN
         +XdOveDSYv5ytbDiwUwt+UIvqOtVSTdDBgB20GtX7V9K0i+opUPruNG4p+SM27uPW4Ni
         Qj2vNnWLJqbCo8q2xUYUmXanQ2Aa2NdHiMFLYI6HC2/AxaF7xEsxlmAOI52OystUOv4z
         FtYzPwQxPrWIEIZEDHEsmvw9/9czvBbWTHTfDCbXIIBErrXNOhMNaCWWyTXBjpdFiqtO
         U5bQ==
X-Forwarded-Encrypted: i=1; AL+hErFOuMyJ4owpNac1MgQTOQjDaUy70DHsUZ5nudz/puLHdqJTruwEpT4m8J5+lqU2v7A0Sw9H9FSD5dU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBNWil+DZR1ahMejbb72nTKJgQviNqSsqWVAzqn5C75788O21J
	XtmWCzq1/S5mRLZKkrKt7H6BPXVuK7u5xGv9jtyUHMM3yAEymwHE0a/H
X-Gm-Gg: AZFdTZeouH/LeXhxxvUa0XmUu6ZBnPzg4dp8411kmHG3tjvRIlaA8PMTcjw/1HLmThu
	LEzuZAgDEaiNU7W4y/WnFOOfKaAHn0FOpFSHFBVdLrVdU7Ypbm6q8O/mFVIb0nV7yN9vx8X1FFM
	nYLvd+wkeZXksalI0bA/nnZ7giOb7Pljq5JSSo6yPOd522bQzfQcRuCKA4RlGysQAHB46TgfBy4
	oKEeVnYoPGYU4aBK7Q5B1fi0kxoizHdyGc/TJCqNxLC1GuNabXKzgOU5XJ1wcQmzUCDin8rN140
	NALS4xNhapCKZox4llLU6dg7CmjLcTa3W4uKah6Yi6EtC2PYGZXFeh59i1uYJD1CWkwHWb1BQMT
	9CZVoxg1Cc3P4YHkxfw/1OoNePV2PXqYJ4ZHcLlDW5y9NnbTZxC9a9KCQgB/Z3WnReuVGqHT2JP
	+RQUc6mj7Lo6ImohH0iJqhBAXzxSILPFDJ738ktCXYr5nTNX+ZbdJ6HiUMNfodXxAIE+BjlEkvQ
	W55F106j9faeLbRc1zZcD8wzrGjCJzX0vbIvzs0CAPYG+psk7PPwBdpQUQvUAr/8ClHF6ca9uKs
	42VKBtTCB6lzvFPv3XqDdb9wBkCfTOftq+UemfptRKXwI1QrW7U=
X-Received: by 2002:a2e:a815:0:b0:3ce:e052:98d6 with SMTP id 38308e7fff4ca-3cee061db8emr14093681fa.11.1798790137659;
        Thu, 31 Dec 2026 23:55:37 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:37 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] iio: adc: imx93: handle runtime resume errors
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.110-2-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.110-1-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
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

An SCMI IPG clock error can make the i.MX95 ADC runtime resume
fail. A raw read still starts a conversion, and remove still accesses
registers and releases resources that the failed resume may have
released already.

Enable runtime PM before IIO registration. Stop raw reads on resume
failure, and avoid a second powered-resource teardown in remove. On
registration failure, clear the PM active-child state after shutdown.

AI helped review and draft the changes. QEMU injected resume failure
into read and remove; no ADC was tested.

Fixes: 7d02296ac8b8 ("iio: adc: add imx93 adc support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/adc/imx93_adc.c b/drivers/iio/adc/imx93_adc.c
index 1ced0c59609c..e231da42129e 100644
--- a/drivers/iio/adc/imx93_adc.c
+++ b/drivers/iio/adc/imx93_adc.c
@@ -255,7 +255,10 @@ static int imx93_adc_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-		pm_runtime_get_sync(dev);
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			return ret;
+
 		mutex_lock(&adc->lock);
 		ret = imx93_adc_read_channel_conversion(adc, chan->channel, val);
 		mutex_unlock(&adc->lock);
@@ -314,6 +317,7 @@ static int imx93_adc_probe(struct platform_device *pdev)
 	struct imx93_adc *adc;
 	struct iio_dev *indio_dev;
 	struct device *dev = &pdev->dev;
+	bool pm_active = false;
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
@@ -379,20 +383,25 @@ static int imx93_adc_probe(struct platform_device *pdev)
 
 	imx93_adc_config_ad_clk(adc);
 
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto error_adc_power_down;
+	pm_active = true;
+	pm_runtime_set_autosuspend_delay(dev, 50);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_enable(dev);
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
 		dev_err_probe(dev, ret,
 			      "Failed to register this iio device.\n");
-		goto error_adc_power_down;
+		goto error_pm_disable;
 	}
 
-	pm_runtime_set_active(dev);
-	pm_runtime_set_autosuspend_delay(dev, 50);
-	pm_runtime_use_autosuspend(dev);
-	pm_runtime_enable(dev);
-
 	return 0;
 
+error_pm_disable:
+	pm_runtime_disable(dev);
 error_adc_power_down:
 	imx93_adc_power_down(adc);
 error_free_adc_irq:
@@ -401,6 +410,8 @@ static int imx93_adc_probe(struct platform_device *pdev)
 	clk_disable_unprepare(adc->ipg_clk);
 error_regulator_disable:
 	regulator_disable(adc->vref);
+	if (pm_active)
+		pm_runtime_set_suspended(dev);
 
 	return ret;
 }
@@ -410,18 +421,25 @@ static void imx93_adc_remove(struct platform_device *pdev)
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 	struct imx93_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
 	/* adc power down need clock on */
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
 
 	pm_runtime_disable(dev);
-	pm_runtime_put_noidle(dev);
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
 
 	iio_device_unregister(indio_dev);
-	imx93_adc_power_down(adc);
+	if (ret >= 0)
+		imx93_adc_power_down(adc);
 	free_irq(adc->irq, adc);
-	clk_disable_unprepare(adc->ipg_clk);
-	regulator_disable(adc->vref);
+	if (ret >= 0) {
+		clk_disable_unprepare(adc->ipg_clk);
+		regulator_disable(adc->vref);
+	}
 }
 
 static int imx93_adc_runtime_suspend(struct device *dev)

