Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585489;
	b=Ns0XEstm781YoC2kvsFU/DeX3qAGORr2hMf62nwVyTeXuVrPjNDPEaDwNOlxKwvMkTIc
	 EfiLWdxc9ZqtJY7irySIiXcvFtndy+qqhMHK9oamgl5V96+pf6R5Hmovzhx46UU2uX1oQ
	 ITNyVm8o2IuK6bLpE8PXICtlhIc/8fXLG/w8e0OFzTmsB5v5kCq+r2yiVp+Uha9T4LB5s
	 ukrVrQKzLr2S0g+NdKEc9IS6ONygQ0PXQphcNvLA7E7na0Ims1HOjGKLhct//GAMvTzDz
	 HOpQ/oUR4E05EYV70edjg6GDYP2POExwR0De4udLj+TiWwa7zMw0Hsub9NUdlhPnQfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585489;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=XRIxONgblGCbKbGakozHIKSBWDmABOVU85Mw+f4vKag=;
	b=FcPlWD3oaOCCgQ7EVjnm0iT+qWcbiIENhOjwapoOvMtuRKDx2lYLOlPePKIfkGPaqAuD
	 MPdfA1jqBUSEGuly8f6DvBqC2hZY8H3mEqZndzVmgHyPLmchDlJP6t18wUCO6cSRHBO0T
	 vzWInqWKqECi8EBf7tDqFSnK5eISu8GBmuUahboyCg9XJGctAcPq8azjv3AeIGm8ONG/9
	 Q/fMKY648A6FCeO+uo80G//LTxGsjt31Ra1CEd2J4YTAtvtgTnAC3Ks+A810AFU8CXMyV
	 U7Gy1nTncWp+aty9c9mqgSXmZ6yT9Fg6SswxzJRa7WO3OUPGIMwvGgjegO8LqUj8svQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CXhYLr1E;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB6B606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB6B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CXhYLr1E
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 67BE11A1B1A;
	Fri, 18 Dec 2026 09:18:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3CF546054E;
	Fri, 18 Dec 2026 09:18:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 601D3103C0FA5;
	Fri, 18 Dec 2026 10:18:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585486; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XRIxONgblGCbKbGakozHIKSBWDmABOVU85Mw+f4vKag=;
	b=CXhYLr1ExW+njuV/eGguOw9XQLox+T3ibIijASs9DavPT0Vt//eweX8RClRSbopg5HfIDm
	+XZ+RE+7q7B1bJ3tdSVNMrB+i+8mqXEqWndU2/2LnmldVUFKONKn/iMH1yffZhvxXO6Bl0
	mmE3nOP0VDcKIKsg7ZlQYNVp5aT5Z5K5puj7peE3LK5KJtOKgbaerQfVwicatNUIIpJ/aj
	nqsE/qYNyh3bMYULD8W4urSFJmwWV2keS1wZ79kKVEBgYIdUU5v2JEgUZEmoenN1J5uOlq
	alPHqMFoltLA9vPrqLIHFw805xCaRbGsefwEHQ76Pfmtsner4qQxUcFmlpgqJg==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 18 Dec 2026 10:17:45 +0100
Subject: [PATCH 1/3] iio: dac: ds4424: use devm_regulator_get_enable()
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
Message-Id: <20261218-iio-devm-regulator-get-enable-v1-1-b00a80ef4864@bootlin.com>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Kevin Tsai <ktsai@capellamicro.com>
Cc: linux-iio@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585482; l=2548;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=qSaLGrnE7+J4tURZluiZR6sVbayZ5uhdAgZGDmY8jjs=;
 b=LbaJJsf1AuizSMlD8h3q5M/DrwHWGr7y8ckfeI9BWHE4fvFvw3JeHEYjlwrcbrdCWZSdGnWDN
 XNtAsQG/a2DDEdLdWwlsOR8w/Pzbiu3+yYn3unsGIfFn89qy34I2ky+
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The VCC regulator is only enabled for the device lifetime and the handle
is not used after probe. Replace the manual get, enable and disable calls
with devm_regulator_get_enable() and drop the error cleanup label.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/iio/dac/ds4424.c | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/drivers/iio/dac/ds4424.c b/drivers/iio/dac/ds4424.c
index b6430b832cf0..66e8bcf60a0b 100644
--- a/drivers/iio/dac/ds4424.c
+++ b/drivers/iio/dac/ds4424.c
@@ -90,7 +90,6 @@ static const struct ds4424_chip_info ds4424_info = {
 
 struct ds4424_data {
 	struct regmap *regmap;
-	struct regulator *vcc_reg;
 	const struct ds4424_chip_info *chip_info;
 	u32 rfs_ohms[DS4424_MAX_DAC_CHANNELS];
 	bool has_rfs;
@@ -341,17 +340,10 @@ static int ds4424_probe(struct i2c_client *client)
 	indio_dev->name = chip_info->name;
 	data->chip_info = chip_info;
 
-	data->vcc_reg = devm_regulator_get(&client->dev, "vcc");
-	if (IS_ERR(data->vcc_reg))
-		return dev_err_probe(&client->dev, PTR_ERR(data->vcc_reg),
-				     "Failed to get vcc-supply regulator.\n");
-
-	ret = regulator_enable(data->vcc_reg);
-	if (ret < 0) {
-		dev_err(&client->dev,
-				"Unable to enable the regulator.\n");
-		return ret;
-	}
+	ret = devm_regulator_get_enable(&client->dev, "vcc");
+	if (ret)
+		return dev_err_probe(&client->dev, ret,
+				     "Failed to enable vcc-supply regulator.\n");
 
 	/*
 	 * The datasheet does not specify a power-up to I2C ready time.
@@ -366,11 +358,11 @@ static int ds4424_probe(struct i2c_client *client)
 
 	ret = ds4424_init_regmap(client, indio_dev);
 	if (ret)
-		goto fail;
+		return ret;
 
 	ret = ds4424_parse_rfs(client, data, indio_dev);
 	if (ret)
-		goto fail;
+		return ret;
 
 	if (data->has_rfs)
 		indio_dev->channels = ds4424_channels_with_scale;
@@ -381,23 +373,17 @@ static int ds4424_probe(struct i2c_client *client)
 	if (ret < 0) {
 		dev_err(&client->dev,
 				"iio_device_register failed. ret: %d\n", ret);
-		goto fail;
+		return ret;
 	}
 
-	return ret;
-
-fail:
-	regulator_disable(data->vcc_reg);
-	return ret;
+	return 0;
 }
 
 static void ds4424_remove(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(client);
-	struct ds4424_data *data = iio_priv(indio_dev);
 
 	iio_device_unregister(indio_dev);
-	regulator_disable(data->vcc_reg);
 }
 
 static const struct i2c_device_id ds4424_id[] = {

-- 
2.56.1

