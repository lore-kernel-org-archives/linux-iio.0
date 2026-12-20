Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769384;
	b=MZzahievFDKOErh3Hpp6rTmdrQGChQ2fNzE57G0lwXgCLjJ9VE1J+uk0FGcp5qREZDnm
	 CDynyn33TYjpmfdAdwXgtLNww2LMd3IZZfRdO9Nnxrzv5c7J2yfMmXq012E0j4HMQpiYC
	 SMWoWhW3YlcRo84yHXGsdaaTjlCComcHtZkpCDuMyHC7nKVUhjrF2ZD+2vy7eO98iy0ox
	 MgPFj2550DEkhvXeYjreh7R/LxE+58eqLSRbXdsUUmmmeoSL2qcOOCG4SbBR/xtPlYP7e
	 zS0zfVIzD05IYyvEu5k94WxsM+zfVVxAEiokidKh1JxJBgDKX4blPCwtqKivL1WOGHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=as7hQA3nNPtHJFp+DnbIUUMsX2rGOcnFISqaBpVeCcQ=;
	b=STmzhd70GRk+SpnOW2XlZz0Tc7rZClpbEBB+h9Lub5Q4X3mvMpA5985beQwdDOaGxoL2
	 OayggdnYfF4r1ivN3FawSRtkGG41PBkUfwUz4OUoklPcTQGXIj28GlUNCKcHUEULjIi45
	 s++zfNxdurCmYfr7BhOmPLkeKR9lW+yuDBaE43S2N8et3Yuav6Lpudg5ug2zH0eDOHHaT
	 xJJBxmp/eGKdHpVlZgavZvVfgkPYgXUwJZTiMTt/Wvac3HgDIUJZeotyZ/JLyArNlInLT
	 UyOrezkQlFToLSy9OKPu8XNMv42KHg9KzbZoUksI9L5CTQ03fz7nsyQ7Zv+jX2IHbLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aLb0SN9e;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E6A606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aLb0SN9e
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14006765e9.1
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769383; x=1798374183; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=as7hQA3nNPtHJFp+DnbIUUMsX2rGOcnFISqaBpVeCcQ=;
        b=aLb0SN9eBQRuofFk9nN0YuVaeZkMTal9YnbKturpS0B8UGN5u6T0F4kaecfIukEnJy
         zXe3NCpU3eadHPtzpfXxjjwQHqR2oHeVzHycdnAEit0iHvFicpD7rDkH2yS4d9YSHfkO
         4Iw2XrjdkKDaxcTrDjG51Zh0roICVYEQJt6vTCjOMYB9p5N7DCeb7IR4piXKflmw4ca/
         6xxiPid0qP3yTDaQ+VFj5vvuhkh9pa/N7ElmOIvmicIoiXfJ2Xpfvo/PLvZELJq0tzei
         m1QATa4uw49Xmt04DvIct7O4blMV2fPuA7jdTaSA1shyZrNCafSAUz9CnJheHA8MAcwi
         G7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769383; x=1798374183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=as7hQA3nNPtHJFp+DnbIUUMsX2rGOcnFISqaBpVeCcQ=;
        b=L76h8ZgxZkgsABihysU2IcoFyWpPZuw2EjGMHRG9ny10kTB+9q6ZKR4Cl4FoShdlYU
         n6vKJlTdH0f9PkKdRPU5nIp5cYMchPqZlJckhuReiGknYRlrpQrfrw1NN80ELFWRfLyn
         Hytg+0xhnuKo/KoRdKZtuVfLeI0MfY/vFkpQrIQQVl7ug5POWrVDRUfguRTUXdPwdl9N
         GFuMD4F5AELX8SSiYsA6LAbMiksWNvZM13F29PQsZvv4TLkZB90uPygt+G4La2pv0xCf
         GUBT47jifIJRgg6/NcRJde/wjf1H0shGB5bKIUhphVyDftlPNCnJ+GboDfRmB+IsRyQR
         aPvA==
X-Gm-Message-State: AB4q+uG22KZWdyBUkWilGCslics5k9rNpJYYTN+Z41qSoPrc7PItfkYR
	Rkc5xifrNQGZyPII0/DALOLQm19D4sF2ChtS0ZmTABNB1BVvoNwi6NvV5t3BWZGR
X-Gm-Gg: AZFdTZcSIGLEoQ/gXcm7XE0pwHiLb4n5lZalo7yeJJfEMO+y6J8/Z847/OeZDV/s0pd
	OfI/X43/b5OZxTy1A5ENY2erHQtqfz8i34SY80JhiMjlxzPyAxgMJkwuWD8HTCGskmLPcRq/xfZ
	nIuU06vuVtsz0or5K7ye1fEkXNnhKBEQA+uxeIPJryY/xaoDhaJqHjKN3C+fC1k+tCg100tjJUD
	Cd5ZlUrGxuQyFjk2LCgPvcWYmkNX9BbQbzTtsaCoqzjl3TNR7kdBb5/hvKFpXqDySQHAyJobk/G
	5SV0QQ5PgiAPotM6jzVFtT5vGFKbj1gXJS7LxYajytyYUMtLhIQ6XLOzGAO21mwaE26Ub7bOF3u
	PJvxaTUeXiMP8jOoNy6XfEcn2qb4LijdeoZmBaZ7rdXqbuwAXUfIlIO/3/6QQM4Uzc58G9Y7HZT
	H9Kz71YrLhba3LxB1D8T5WJc7DnkYQZV+ktJWkV+VcZcBkVOfiHLU1hq7w0Vfxgm0afKs7/aphC
	eB3n0FeRGGknzDc39HOgHeGDvGSt7XUsCL1BJ81zqsJuWnif++U0H3ax9UXz2UyQnpqEE0RTgSH
	m5eQ9Y9YoABMW7uen9WewqCaULv8VJuHhxhdmS/VZFE7KSl80t7S8P7i2BSMO1Y4se+k4HjE
X-Received: by 2002:a05:600c:6385:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdbf05ddfdmr20275615e9.2.1797769382895;
        Sun, 20 Dec 2026 04:23:02 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:01 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:21 +0200
Subject: [PATCH v7 07/10] iio: adc: at91_adc: use local struct device
 pointer in probe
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
Message-Id: <20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=5196;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=JfdlFtBt51hmN9it2CvHl3SK5e1qkdSxTu/pFgmug70=;
 b=4O50rb+fUEb3QU2sT1g9btjP6x/PSJSUwWELpYDgBVP1ZLNAR9BnJJFtDkqrGuRxNTHHJ2zqS
 hJct5sFwuyRAZf9kW+OCCtcMu6cXHrf7BqlGVSUNdGCp5mM9AtHZnjp
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert the remaining &pdev->dev and &idev->dev uses in
at91_adc_probe() to the local dev pointer, and pass sizeof(*st) to
devm_iio_device_alloc().

The diagnostics that used &idev->dev now use dev: at this point idev has
not been registered with iio_device_register() yet, so its &idev->dev is
not the device that userspace sees, while dev is the parent platform
device that probe() runs for.  Using dev unifies the device pointer used
across probe().

While at it, reshape the devm_request_irq() calls.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 39 ++++++++++++++++++---------------------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 565709010ae5..b4c9bff27941 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1004,13 +1004,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	struct at91_adc_state *st;
 	u32 reg, prop;
 
-	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
+	idev = devm_iio_device_alloc(dev, sizeof(*st));
 	if (!idev)
 		return -ENOMEM;
 
 	st = iio_priv(idev);
 
-	st->caps = device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(dev);
 	if (!st->caps)
 		return -ENODATA;
 
@@ -1051,7 +1051,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
-	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
+	dev_info(dev, "Resolution used: %u bits\n", st->res);
 
 	st->registers = &st->caps->registers;
 	st->num_channels = st->caps->num_channels;
@@ -1065,7 +1065,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, idev);
 
-	idev->name = dev_name(&pdev->dev);
+	idev->name = dev_name(dev);
 	idev->modes = INDIO_DIRECT_MODE;
 	idev->info = &at91_adc_info;
 
@@ -1084,24 +1084,22 @@ static int at91_adc_probe(struct platform_device *pdev)
 	at91_adc_writel(st, AT91_ADC_IDR, 0xFFFFFFFF);
 
 	if (st->caps->has_tsmr)
-		ret = devm_request_irq(&pdev->dev, st->irq,
-				       at91_adc_9x5_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+		ret = devm_request_irq(dev, st->irq, at91_adc_9x5_interrupt, 0,
+				       dev->driver->name, idev);
 	else
-		ret = devm_request_irq(&pdev->dev, st->irq,
-				       at91_adc_rl_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+		ret = devm_request_irq(dev, st->irq, at91_adc_rl_interrupt, 0,
+				       dev->driver->name, idev);
 	if (ret)
 		return ret;
 
-	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
+	st->clk = devm_clk_get_enabled(dev, "adc_clk");
 	if (IS_ERR(st->clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(st->clk),
+		return dev_err_probe(dev, PTR_ERR(st->clk),
 				     "Could not prepare or enable the clock.\n");
 
-	st->adc_clk = devm_clk_get_enabled(&pdev->dev, "adc_op_clk");
+	st->adc_clk = devm_clk_get_enabled(dev, "adc_op_clk");
 	if (IS_ERR(st->adc_clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(st->adc_clk),
+		return dev_err_probe(dev, PTR_ERR(st->adc_clk),
 				     "Could not prepare or enable the ADC clock.\n");
 
 	/*
@@ -1113,14 +1111,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	adc_clk = clk_get_rate(st->adc_clk);
 	adc_clk_khz = adc_clk / 1000;
 
-	dev_dbg(&pdev->dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
+	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);
 
 	prsc = (mstrclk / (2 * adc_clk)) - 1;
 
 	if (!st->startup_time)
-		return dev_err_probe(&pdev->dev, -EINVAL,
-				     "No startup time available.\n");
+		return dev_err_probe(dev, -EINVAL, "No startup time available.\n");
 	ticks = (*st->caps->calc_startup_ticks)(st->startup_time, adc_clk_khz);
 
 	/*
@@ -1146,7 +1143,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	/* Setup the ADC channels available on the board */
 	ret = at91_adc_channel_init(idev);
 	if (ret < 0)
-		return dev_err_probe(&pdev->dev, ret,
+		return dev_err_probe(dev, ret,
 				     "Couldn't initialize the channels.\n");
 
 	init_waitqueue_head(&st->wq_data_avail);
@@ -1160,12 +1157,12 @@ static int at91_adc_probe(struct platform_device *pdev)
 	if (!st->touchscreen_type) {
 		ret = at91_adc_buffer_init(idev);
 		if (ret < 0)
-			return dev_err_probe(&pdev->dev, ret,
+			return dev_err_probe(dev, ret,
 					     "Couldn't initialize the buffer.\n");
 
 		ret = at91_adc_trigger_init(idev);
 		if (ret < 0) {
-			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
+			dev_err(dev, "Couldn't setup the triggers.\n");
 			at91_adc_buffer_remove(idev);
 			return ret;
 		}
@@ -1179,7 +1176,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	ret = iio_device_register(idev);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Couldn't register the device.\n");
+		dev_err(dev, "Couldn't register the device.\n");
 		goto error_iio_device_register;
 	}
 

-- 
2.56.1

