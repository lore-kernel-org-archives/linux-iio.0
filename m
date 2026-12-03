Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319219;
	b=uboeCGXNeSU2vz+rvsj5n1Fm+Osp+Kr4vMHLd+sqGi/vnw/74j/1W1Csf/e9/L+6mEwm
	 cU5rX++QtcrV/lqdd/XSARVlHwsq3zL71SW4Y1RtEUOrEGxrlK/9QKKVlVpGgaAKLgljg
	 uZAercg98K+r5chgXqUUp5CCERYWJdetOz3eXxWUN2gO3IzsO2vj3kc2qfZQyN5akwJ7K
	 DniIcXSJr8m6B1T1t/Sol9eOO7yMDtMWul4RrUnoAM4smpehb7E8v0btR0flUQCXOpUhA
	 HDliTdk9Tg2zJ/bAPNUohg8itZLWKwbMKPXzC146r2/JzXDhqtnuHRtqZvPp4R0CC9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
	b=DX9wdRIBOoQD6yvoLkJ0rT7z0AvbaRRLEeY7OcY98B4f5knthWGG5+vo8P7Rhgp2ZX25
	 H/6OBc+p/1gGZ0O4RnRQzKDg7/9eMIkEnEOI0UR6ihVdQ8IzFT6YCNbpmo1DQmAH2Sc/3
	 J38/ga3FbKQLbZATWdGmOWFbEfJe+gyonHF9khwXFgY7SxRhwlHoGemlb+PPgFnKHtIaj
	 E5Ote1IoA/Fu8N+xj7pf0mtiUI3Wk4tR1CZFZHqKhEIJb8313DceY4C6gdCkLp7l2YCZZ
	 SCuNA72JjFfOk9trC9WCfytJsOFgDhh0T07hM+HHIjBdpZr3k3HCEYkxkhNDG9o5ptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKsha3eZ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82261606A336
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82261606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKsha3eZ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so146475e9.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319218; x=1796924018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
        b=PKsha3eZjaN8nYmDNf4WtPgfANmJMf4QyEyF/hforP/bW3YzJrg6Ft5aTaBUKxtJQl
         MIeq5uuHNfws+nU+U74E/OOoUiGYaBTA4ugCOBxP+nxNevuXSjZApCfnXyJuW5mxJZM5
         MZY+SYe1CUcbJwl7uZKfFsh34G8IjdXoDIU/ctJ9tu4pg85yqjVamCO43o3sHojRZCjH
         D2TkDMJAfxw+ReeXG8E9CFn5Gb/nykdCzD8OQkhZ8WXulqZh5lNTw3GepYx8g5jc6F8h
         JwoV7AWaAL9NPt8KkbgZC7QbSZPO5pZsWf7QbctUs5i7aUZGZ0xLM3kCKASC5xqCb4Wc
         QMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319218; x=1796924018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
        b=WRu4tAmn5JwuSlOTFCzBfMCL9ON/LknvBHDGqe05aUBjp1DuKi4Kh50cob/UmYazpH
         B741Xcpk3JhYgcLUGYNtEkq7eJkSESYdCzPQtR6RZnqMtSZugR7wWlo7Gqlfw57IynOh
         cz5GzZc4qNENddtW2hq2F4I8UveqKWcIj1NibG2seHZoPoOwzNbswy+gR8JAV4NodRu1
         8A+Q1qYdMj8BCmxvS9L2lu81wLnvd9nVspHp5h/yqDdpj8hKzTyQzNS3bev3+Y60WaRL
         AZJpPskydNd4tZZ7nqAqSbRpm0Dws48YsVMkRtWU4G3iZOVeah36lzAn/gstZvN3oocY
         XMig==
X-Gm-Message-State: APuU4Z87N2eT0cvY9LaGPkkWPI6VUz1L6nwtuig2LVPrA3JcxvFTeeJH
	n3wUABvWHysvUfU355n/D4Cv0ju03wza4jROZUBySsXwpXw7N7TpM3vn
X-Gm-Gg: AZFdTZd1YvnMPVjio2n4crlG5iok3IJ9ui54UVDbbvvt7HXBjG4jb5OVxDJVYZIUUTo
	YJTyBSsImvqtplbaWfF/y285WI7ljwVgq+4+q2xAlmjFwVjjWoAKPmxj5TcgYKv1WW5qSUpZXcp
	yaN29Z/FowsoF5zew+XsHZFX7jXs20QK4IUMa3GBhoFSyUq3i1lCsKP1WYzgGQNgMpnet19YuRC
	+8X1qCKiG5AgalYgqu8Q4YwHL+tKvPKUFE0PJOPxzlkMS3X/IupcOKkT2yBPwfPXIecUACsH/wu
	tNeHYVYqN/HYt7VUdllzt9xdJKTs/4jUsa76gWN78GjPF8yRbIYpqTH/m4HrOuQxxx5I9dJ4Gdx
	AftdKLR/Ci/etJHI0cmI+OS3MX2M63+pzPwYcHCG+67IRi7qCpxVAzu5vpFTkeWGFAUGyK8wxX8
	I9uTkTlg0IrA0YscSL5IbU8H6kErV/RlWaQAzpnQESQSbpDLyUs3lMeBugdIszSAexib9y5j2/a
	LbYw8vOqwIaQHM7bu7WrMfs/pjOQRXloxPa+2p37TLG+vUJE3SiflytPr6rkJ8Htq1ve/hBXX5P
	Q3PKJl4YPhweGBI0d8yEfQYRpMd9ZrZ5tutoK1WIZ4HPWDfokcZh
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr483763835e9.15.1796319218134;
        Thu, 03 Dec 2026 09:33:38 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:37 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:09 +0200
Subject: [PATCH v6 5/8] iio: adc: at91_adc: use local struct device pointer
 in probe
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
Message-Id: <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=4812;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=rYD3qIrBz2/dEsdAm3Yp8CUAxmwrNxiXAyZgSP3llco=;
 b=pjP+CXpVTLHN/iyFf/gQiVU/0K/T6teZXgH/8UkUA0jTdBc6EMMbdRaJvuuVEces2huUt4HaX
 yUnnx5EJ8uSCwtfMSzp/CnwmQSCeSW7rRSjsOC0DvuDaobSHlLsKZYY
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert the remaining &pdev->dev and &idev->dev uses in at91_adc_probe()
to the local dev pointer, and pass sizeof(*st) to
devm_iio_device_alloc().

Diagnostics that previously used &idev->dev now use the platform device.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index cbaad9473239..2d49fb98fa47 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1010,13 +1010,13 @@ static int at91_adc_probe(struct platform_device *pdev)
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
 
@@ -1054,7 +1054,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
-	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
+	dev_info(dev, "Resolution used: %u bits\n", st->res);
 
 	st->registers = &st->caps->registers;
 	st->num_channels = st->caps->num_channels;
@@ -1068,7 +1068,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, idev);
 
-	idev->name = dev_name(&pdev->dev);
+	idev->name = dev_name(dev);
 	idev->modes = INDIO_DIRECT_MODE;
 	idev->info = &at91_adc_info;
 
@@ -1087,24 +1087,24 @@ static int at91_adc_probe(struct platform_device *pdev)
 	at91_adc_writel(st, AT91_ADC_IDR, 0xFFFFFFFF);
 
 	if (st->caps->has_tsmr)
-		ret = devm_request_irq(&pdev->dev, st->irq,
+		ret = devm_request_irq(dev, st->irq,
 				       at91_adc_9x5_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+				       dev->driver->name, idev);
 	else
-		ret = devm_request_irq(&pdev->dev, st->irq,
+		ret = devm_request_irq(dev, st->irq,
 				       at91_adc_rl_interrupt, 0,
-				       pdev->dev.driver->name, idev);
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
@@ -1116,13 +1116,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	adc_clk = clk_get_rate(st->adc_clk);
 	adc_clk_khz = adc_clk / 1000;
 
-	dev_dbg(&pdev->dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
+	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);
 
 	prsc = (mstrclk / (2 * adc_clk)) - 1;
 
 	if (!st->startup_time)
-		return dev_err_probe(&pdev->dev, -EINVAL,
+		return dev_err_probe(dev, -EINVAL,
 				     "No startup time available.\n");
 	ticks = (*st->caps->calc_startup_ticks)(st->startup_time, adc_clk_khz);
 
@@ -1149,7 +1149,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	/* Setup the ADC channels available on the board */
 	ret = at91_adc_channel_init(idev);
 	if (ret < 0)
-		return dev_err_probe(&pdev->dev, ret,
+		return dev_err_probe(dev, ret,
 				     "Couldn't initialize the channels.\n");
 
 	init_waitqueue_head(&st->wq_data_avail);
@@ -1163,12 +1163,12 @@ static int at91_adc_probe(struct platform_device *pdev)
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
@@ -1182,7 +1182,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	ret = iio_device_register(idev);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Couldn't register the device.\n");
+		dev_err(dev, "Couldn't register the device.\n");
 		goto error_iio_device_register;
 	}
 

-- 
2.56.0

