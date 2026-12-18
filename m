Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584639;
	b=Z1mgsXje5chWpi5/WkSIfk0FfWi92yRUoOTT/LSKBrJ7khKMQ/r7IKJkG2Rw7JzjYxs5
	 98Tk/md9HoG4ZBjGLB7eEDl14K3oIuwFvXFefyGxm8UAJygArZe6j/yVbYOfthfN6tajb
	 5OyzeIhnutEK2AceeSEWDwFhBebWjYm+igw10NsaojREdx63MTWFAs0PJIY+zGwC28osc
	 eNWndyJSXnx9vzYUBaCCNMRQ+HopFS8ndLPCVnnatXCFRwkYAc4iP5hNxWFfdZY/8SJtp
	 +u3cszf+DI8R+/eL6d7b/knVaUnsEK/grgVxRgs5mP9C+G3aVJWTq22/akmrqIeDQyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584639;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=Bc3EUibIf1pa6SO4dPLjLzesvcjsRF8IZLZ6wcl5GE4=;
	b=akrJ1JDi5LvsrnzlRLlmC/0qbzVp1Z3YDMOII+C6kWJOWwg6M4R846271XYJ/G7kPxIT
	 s/ApP/ukwNl0Yn8a76xALtZo4e5P3GxojSKJ47gr5mEYb/z6DmhuFE0h4nnQF1ylLDIhH
	 xKFPigJVET4KyfbsaJUzVjAwn6eIdcNro8e3/7Mxa0q3OtegO2cQYxu4Nw29QygLIcXSp
	 bZlAztB76rzFEEdn4kEg8oE/M6puTNEfhnfp6eaDnZclu89aOtM1fZ9dgodp4zyfZcvkj
	 NqqQcNKIsZ3Rtu5Il9D7YBMxY7WZVj1KCpbMPZ7PQcKcECwORnodEhhDskjNKmI3lLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QAr6cJEF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895C9606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QAr6cJEF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2F7334E41A1B;
	Fri, 18 Dec 2026 09:03:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 052CB6054E;
	Fri, 18 Dec 2026 09:03:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 142CB103C0FA5;
	Fri, 18 Dec 2026 10:03:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797584636; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=Bc3EUibIf1pa6SO4dPLjLzesvcjsRF8IZLZ6wcl5GE4=;
	b=QAr6cJEF8hPQthcjuJfUvl5jspZY5TvQyzZk+K9NT50quI3WXFGc9T6taMVsivK/5NQnim
	bJXurg7y9A9xk7M187HrJ/7DKsTSuMrLPZ/49Mg1ebEoSzXHu2wYlyUc9TMY1IbHoePuQK
	KaLc7Wz7bUB4S0NHT1D2zv+/9A3movwyjOZuxMRIvoZNhqTNf9ZYfl2qJknS1Wd3A5F73h
	YYuMcXC1i89CTgf6d92QMT09LscPYQE4PQCXX2VkFjo74g8vJds5wYm5Qlop+YzybIXhfb
	tHSMjX5OeNOpp+wA02SNnoDQBe0hjrqHW0eNF0pIlCXX9NyM743eBJug5x+Hvw==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 18 Dec 2026 10:03:42 +0100
Subject: [PATCH] iio: adc: twl4030-madc: use devm_regulator_get_enable()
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
Message-Id: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAwA0F8hPdukG6LirxgOcytYg8x0Q00I/
 +7Q47u8BRKrcIJztYDyS5LEqcDsKvA3Nw2MEorBkj0Ya04oEjG/xz3VhA8XPCoP8+hyVAxt01N
 L3oajgxI8lXv5/PJL93ear3f2eRthXb9Zep6AfgAAAA==
X-Change-ID: 20261218-iio-twl4030-madc-regulator-d95f090c2d7a
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584634; l=2650;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=OlTsiQ2FB8OsUdFbfCCtV/5xl7Ew4cWDV3/YswYaUMQ=;
 b=hIY9wL0JBzUZ3SvlZCCCNn4YBuSH06IqhLNZlVfe+JsoDKALBUUmhA2iKB4PKZmHIkbiEncZ9
 tooCofmaH9gCDr8aLyhmdXFb+ROPwHvgRH9dVHFBvAlvEXByYfctCgd
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The 3v1 bias regulator only needs to stay enabled for the device
lifetime and its handle is not used after probe. Use
devm_regulator_get_enable() instead of manually getting, enabling and
disabling the supply in the probe and remove paths.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/iio/adc/twl4030-madc.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/adc/twl4030-madc.c b/drivers/iio/adc/twl4030-madc.c
index 0ee7e16b5e24..96879e83da42 100644
--- a/drivers/iio/adc/twl4030-madc.c
+++ b/drivers/iio/adc/twl4030-madc.c
@@ -154,7 +154,6 @@ enum sample_type {
  * struct twl4030_madc_data - a container for madc info
  * @dev:		Pointer to device structure for madc
  * @lock:		Mutex protecting this data structure
- * @usb3v1:		Pointer to bias regulator for madc
  * @requests:		Array of request struct corresponding to SW1, SW2 and RT
  * @use_second_irq:	IRQ selection (main or co-processor)
  * @imr:		Interrupt mask register of MADC
@@ -163,7 +162,6 @@ enum sample_type {
 struct twl4030_madc_data {
 	struct device *dev;
 	struct mutex lock;
-	struct regulator *usb3v1;
 	struct twl4030_madc_request requests[TWL4030_MADC_NUM_METHODS];
 	bool use_second_irq;
 	u8 imr;
@@ -861,13 +859,7 @@ static int twl4030_madc_probe(struct platform_device *pdev)
 	}
 
 	/* Enable 3v1 bias regulator for MADC[3:6] */
-	madc->usb3v1 = devm_regulator_get(madc->dev, "vusb3v1");
-	if (IS_ERR(madc->usb3v1)) {
-		ret = -ENODEV;
-		goto err_i2c;
-	}
-
-	ret = regulator_enable(madc->usb3v1);
+	ret = devm_regulator_get_enable(madc->dev, "vusb3v1");
 	if (ret) {
 		dev_err(madc->dev, "could not enable 3v1 bias regulator\n");
 		goto err_i2c;
@@ -876,13 +868,11 @@ static int twl4030_madc_probe(struct platform_device *pdev)
 	ret = iio_device_register(iio_dev);
 	if (ret) {
 		dev_err(&pdev->dev, "could not register iio device\n");
-		goto err_usb3v1;
+		goto err_i2c;
 	}
 
 	return 0;
 
-err_usb3v1:
-	regulator_disable(madc->usb3v1);
 err_i2c:
 	twl4030_madc_set_current_generator(madc, 0, 0);
 err_current_generator:
@@ -899,8 +889,6 @@ static void twl4030_madc_remove(struct platform_device *pdev)
 
 	twl4030_madc_set_current_generator(madc, 0, 0);
 	twl4030_madc_set_power(madc, 0);
-
-	regulator_disable(madc->usb3v1);
 }
 
 static const struct of_device_id twl_madc_of_match[] = {

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-iio-twl4030-madc-regulator-d95f090c2d7a

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

