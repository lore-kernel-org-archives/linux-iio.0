Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584541;
	b=3P86TcqOX9i7e++4EX2O6AUkqqTW2mUOHtYMa7sqs64jhrQwz+HfqSUtRnIAtkp4XJHh
	 ZbDdrmecQDCBVItVhx/WzLIKu+oGbJju5rNVGeCqn5u5kHPZahsfjeGDEvimpSbRaZ+qm
	 tZhEibF3woRVunXkbR+sNfmSrCF9LxM88JUml4iMN4l3X/bTO4/mtrIn0aMSzq6nt+O1a
	 Yz0VPbkvhI/k01ca1f/WngLo1LFT5VT04lmrZAbwpi830Y7kNlMzNmta+h/C5zZwrBugZ
	 +Ap7N71/GOFuOI0CSqWIhM1ZZZRZa4nsxF5/DzyvC3ROnYdMuM6pYqoeNGPD7HkZIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584541;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=Np1lRYXpm83hzJepuWbIMj5DQXkySoVyxEe35sB1kZE=;
	b=SXoiOtmh4STMydm88urnxyqBE+ikpWlLAzqr/uUUYq9j1i9+CjBC37mN194wV3z+INBl
	 8vMGB/lHs9jmgynYdlfGpuif4nCkj/UL5lqKXtmKwZTdOFL2J4Ec9UwgeYUpIyo75oD1F
	 rf1wyNaueD9E4A36r842NnPcK/61XkRlvqPnyUhS6JD0IqzJqjLeXbE1ku64xLleDNf0U
	 E9A24SyCgTO29Qsb9LXx/2YZtvGE7hOV0GYx27kDHeRhjV/XvXAOoHL4lqQycJc1VQqHH
	 g7lZPHtIaAfqUiqAMRLWOOZCq65u5Vdc4uq3JNV6zy4Rg5Ya8YFQC5s/2Pbg5ykvk8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NrQ3RPt1;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FB7606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FB7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NrQ3RPt1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 527664E41A1A;
	Fri, 18 Dec 2026 09:02:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 20F126054E;
	Fri, 18 Dec 2026 09:02:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C5CA1103C0FA5;
	Fri, 18 Dec 2026 10:02:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797584538; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=Np1lRYXpm83hzJepuWbIMj5DQXkySoVyxEe35sB1kZE=;
	b=NrQ3RPt1L8x+nskm741/Hy++s/fd7BskfvwpsyjJQGpi/wlvYiwyN+5lsOyJ/0tJL6UXJ7
	DYg8SzAzGtX0c3rWlLjebimq4hjMXiCXaQOWbbCUN3UPUSAMj7JhTmmAPZeV9BZ6A1LubN
	Qs/8uJ1lRt5FxqQUFEh2eONqgzEMZQ80+e2Mawm/u+A/U1tmsq7fmT3lbBA1ZyJ+xJvgT7
	yuDUHUSJIqs/3Y0F9HqPb7hnfN6X6UGWz3uvBp/ElOD2pgkRmuD5IVIyzlacfCMcxEyDKo
	dSr13Cu6RbCN121PdxW2gMnpqLrJ0ja6WE8cfxGAOKI7A0KSs+ipmdFVmc9dRQ==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 18 Dec 2026 10:02:04 +0100
Subject: [PATCH] iio: adc: qcom-pm8xxx-xoadc: use
 devm_regulator_get_enable()
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQ6CMAyA4VchPdvENUqIr2I8bKVijVDcgCwhv
 LsTjt/l/1dIElUS3KoVoiya1IYCd6qAX37oBLUtBjpT7cg1qGr4Zetx7JucM2bzLWOUbv74ySL
 WHC7uKiwUCEpljPLUvB/uj8NpDm/h6Z+FbfsBMKYS/IMAAAA=
X-Change-ID: 20261218-iio-qcom-pm8xxx-xoadc-regulator-6cb415ece2b2
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584535; l=3274;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=3dWs6A1tWRaY7B4Ty7Hua7hl+IdIrUf5626xZcoDTkQ=;
 b=0Oi5qmnYfiObESnuKKv4h6SXAZjElSKnL4Oqj55GCn/xBYGKEHr7VQkZnFx8ctMwjZEKV+9Fd
 SDZjAQ99inkATQjJV8KN3ukvCml3yQY3tuqVP8bPsRzWB6N2hLOTLea
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The XOADC reference regulator stays enabled for the device lifetime and
the driver never uses its handle after probe. Use the devm helper to get
and enable the supply, which also removes the manual disable from the
probe error path and remove callback.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/iio/adc/qcom-pm8xxx-xoadc.c | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/adc/qcom-pm8xxx-xoadc.c b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
index bb86b2f3a8c8..7543c3f6c634 100644
--- a/drivers/iio/adc/qcom-pm8xxx-xoadc.c
+++ b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
@@ -388,7 +388,6 @@ struct pm8xxx_chan_info {
  * @dev: pointer to device
  * @map: regmap to access registers
  * @variant: XOADC variant characteristics
- * @vref: reference voltage regulator
  * characteristics of the channels, and sensible default settings
  * @nchans: number of channels, configured by the device tree
  * @chans: the channel information per-channel, configured by the device tree
@@ -402,7 +401,6 @@ struct pm8xxx_xoadc {
 	struct device *dev;
 	struct regmap *map;
 	const struct xoadc_variant *variant;
-	struct regulator *vref;
 	unsigned int nchans;
 	struct pm8xxx_chan_info *chans;
 	struct iio_chan_spec *iio_chans;
@@ -914,21 +912,16 @@ static int pm8xxx_xoadc_probe(struct platform_device *pdev)
 	adc->map = map;
 
 	/* Bring up regulator */
-	adc->vref = devm_regulator_get(dev, "xoadc-ref");
-	if (IS_ERR(adc->vref))
-		return dev_err_probe(dev, PTR_ERR(adc->vref),
-				     "failed to get XOADC VREF regulator\n");
-	ret = regulator_enable(adc->vref);
-	if (ret) {
-		dev_err(dev, "failed to enable XOADC VREF regulator\n");
-		return ret;
-	}
+	ret = devm_regulator_get_enable(dev, "xoadc-ref");
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to enable XOADC VREF regulator\n");
 
 	ret = devm_request_threaded_irq(dev, platform_get_irq(pdev, 0),
 			pm8xxx_eoc_irq, NULL, 0, variant->name, indio_dev);
 	if (ret) {
 		dev_err(dev, "unable to request IRQ\n");
-		goto out_disable_vref;
+		return ret;
 	}
 
 	indio_dev->name = variant->name;
@@ -939,7 +932,7 @@ static int pm8xxx_xoadc_probe(struct platform_device *pdev)
 
 	ret = iio_device_register(indio_dev);
 	if (ret)
-		goto out_disable_vref;
+		return ret;
 
 	ret = pm8xxx_calibrate_device(adc);
 	if (ret)
@@ -951,8 +944,6 @@ static int pm8xxx_xoadc_probe(struct platform_device *pdev)
 
 out_unreg_device:
 	iio_device_unregister(indio_dev);
-out_disable_vref:
-	regulator_disable(adc->vref);
 
 	return ret;
 }
@@ -960,11 +951,8 @@ static int pm8xxx_xoadc_probe(struct platform_device *pdev)
 static void pm8xxx_xoadc_remove(struct platform_device *pdev)
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
-	struct pm8xxx_xoadc *adc = iio_priv(indio_dev);
 
 	iio_device_unregister(indio_dev);
-
-	regulator_disable(adc->vref);
 }
 
 static const struct xoadc_variant pm8018_variant = {

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-iio-qcom-pm8xxx-xoadc-regulator-6cb415ece2b2

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

