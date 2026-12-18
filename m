Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585492;
	b=e782hsi3KOBht4Iua9Sb6R4U03jjhOlbw6m0CE4xrNhEDSH0QW47Jveh4p611vmjaVzD
	 Fh8GpnwlmmIovrFArTJY6ZY/qWaz6Mn5YsZU84t3ayiqTTmPrd9mlw4nNJu1AZynRz5BX
	 6LLe4BYYvyfhy2Qfm+e2IMnGusAbFlt2fGrpXmIrkCeCFH+bMBI/JRqrdNGqvGlmI0CDc
	 3XZGkbWuFSINHoXTKXpgAiCzsE36qm9H3xui5brNbRxqfhDRiGX6OugMtlZPPWpDSYOxS
	 igWTiUAMEvHCAVInyUKoPVzWG9T8Pf25P9CoVo0Op5OPdiibXKTZMOQvgX0t+taUOtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585492;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=UIBP0QflhXA8y0lUxG6WDS6ovsGftZ1aOo3KfZrooxE=;
	b=XQOQIYqLAk58fyre5iuET0DLPL2v4mDiMuGMxDPGg758O96QM+88+Qy2Pt7BcA+4QuFW
	 oZpssgTRcBGkDuHG0yWu1mt7/2SMSlE+xst7y9OskZByMFbjxvTw01LrZaZQt3jD6IKSh
	 OHUNGnDdk3o9L7Lqw4NI8sXUn/haoiJzuWLiWlWEc8ardOLSA5V9koWxRWxWtE97g2dp+
	 97QOky66JPnOO6OvYzCjUDITiQC52unntQRx5mhthuAir/bLRLwqmJo1jt4ZxAGwmNjv8
	 ZZv7Wm/led+/+WqFsMHv9TqG8EUwGxNy6nZa/ZiyTM4tTUZIlzmZ88Er+CIfmsTMo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2fE5dysh;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790AE606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790AE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2fE5dysh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 251131A1B1A;
	Fri, 18 Dec 2026 09:18:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EDBDF6054E;
	Fri, 18 Dec 2026 09:18:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72EBB103C1F48;
	Fri, 18 Dec 2026 10:18:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585489; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UIBP0QflhXA8y0lUxG6WDS6ovsGftZ1aOo3KfZrooxE=;
	b=2fE5dyshUmcH1oCRRSgVqANyDbrHYApEGoIAJ2no5bQwpYn7hGO+wh4GsMb69TFzF7msLX
	nbZYVL4dPEDiB19ifknMqzenipHU9Kd1Sao3+amhGg9TMbmnFdNktOPDaM1oZYDb4vzvbG
	W3jkzktkgHtnQF8VuC5IGpRTT3PKgpsT6EaTeZWqLTWn2CSs2aBkqnSNy0MsZ6u09y2vK7
	y6kQfFWAD5OkrE82EdBdJKTGej8woS1EFuAcGPh3HANLirq/DoYuDUrFoT42vEndOnRPvY
	4B1CxO+Hlo5iLXXPMX9/S7iVmaGjUw+HF67vZUktF4XSh6pRPZhC0/1Du7AS6g==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 18 Dec 2026 10:17:47 +0100
Subject: [PATCH 3/3] iio: light: gp2ap020a00f: use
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
Message-Id: <20261218-iio-devm-regulator-get-enable-v1-3-b00a80ef4864@bootlin.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585482; l=2821;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=76sn//W7XELz6OjcWMUkVcfij2M0RD9S62vqFn66Ac8=;
 b=5Wc/EgAw3xswMcvvquMmD3d6kNBsxphWzxIa8UWdynmFjmg/1s08G8SHgZOPRws9Y/x7a1I7+
 X4bxK39phOtC3gv0tMyw4PLbwvw2r1T4l7vleiBjHd2INaNcBJIAv7e
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The VLED regulator stays enabled for the device lifetime and the driver
never accesses its handle after probe. Replace the manual get, enable and
disable calls with devm_regulator_get_enable() and simplify the probe
error paths.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/iio/light/gp2ap020a00f.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 773bd751c4fa..c005daec0b6c 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -255,7 +255,6 @@ struct gp2ap020a00f_data {
 	struct i2c_client *client;
 	struct mutex lock;
 	char *buffer;
-	struct regulator *vled_reg;
 	unsigned long flags;
 	enum gp2ap020a00f_opmode cur_opmode;
 	struct iio_trigger *trig;
@@ -1517,19 +1516,15 @@ static int gp2ap020a00f_probe(struct i2c_client *client)
 	if (err)
 		return dev_err_probe(dev, err, "Failed to enable VCC supply\n");
 
-	data->vled_reg = devm_regulator_get(dev, "vled");
-	if (IS_ERR(data->vled_reg))
-		return PTR_ERR(data->vled_reg);
-
-	err = regulator_enable(data->vled_reg);
+	err = devm_regulator_get_enable(dev, "vled");
 	if (err)
-		return err;
+		return dev_err_probe(dev, err, "Failed to enable VLED supply\n");
 
 	regmap = devm_regmap_init_i2c(client, &gp2ap020a00f_regmap_config);
 	if (IS_ERR(regmap)) {
 		dev_err(dev, "Regmap initialization failed.\n");
 		err = PTR_ERR(regmap);
-		goto error_regulator_disable;
+		return err;
 	}
 
 	/* GP2AP030A00F application note, section 4.2: wait 1 ms after power-on. */
@@ -1543,7 +1538,7 @@ static int gp2ap020a00f_probe(struct i2c_client *client)
 
 	if (err < 0) {
 		dev_err(dev, "Device initialization failed.\n");
-		goto error_regulator_disable;
+		return err;
 	}
 
 	i2c_set_clientdata(client, indio_dev);
@@ -1565,7 +1560,7 @@ static int gp2ap020a00f_probe(struct i2c_client *client)
 					 &gp2ap020a00f_trigger_handler,
 					 &gp2ap020a00f_buffer_setup_ops);
 	if (err < 0)
-		goto error_regulator_disable;
+		return err;
 
 	/* Allocate trigger */
 	data->trig = devm_iio_trigger_alloc(dev, "%s-trigger", indio_dev->name);
@@ -1605,8 +1600,6 @@ static int gp2ap020a00f_probe(struct i2c_client *client)
 	free_irq(client->irq, indio_dev);
 error_uninit_buffer:
 	iio_triggered_buffer_cleanup(indio_dev);
-error_regulator_disable:
-	regulator_disable(data->vled_reg);
 
 	return err;
 }
@@ -1626,7 +1619,6 @@ static void gp2ap020a00f_remove(struct i2c_client *client)
 	iio_trigger_unregister(data->trig);
 	free_irq(client->irq, indio_dev);
 	iio_triggered_buffer_cleanup(indio_dev);
-	regulator_disable(data->vled_reg);
 }
 
 static const struct i2c_device_id gp2ap020a00f_id[] = {

-- 
2.56.1

