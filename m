Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769389;
	b=4rgGnpDecQAaZZY0QqvHi+C6AAYu9bDTHxT6aSK//Mbc8rmFFK1bI1cM1nuyernk/9M4
	 BkUCeoLojkhliyp6vMi1d8hsyvToHBQg8OqrUYhjzPyu5SeMhNsxGKzTNUh1RyP3Htv6S
	 cnZ0+kbc/iCXASMdjVDdfAVM+F45HJdRmpTzyUruKh6aTng1i9o1Cn46Yeu3BRbIR1kNO
	 vnS4AOzcFC2IklwJ/LfVS0NKT/K8EJiPm3U2JJLRGpg9g7wL5ULTizLleu0Jl6NwxU5K7
	 dpcP8VHsOvDZDTCiimEIrFdjbpckr8gw8R8drt75Byo/pu07vyDvd5s7sK4Erm9yhyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=54Cb8WvzWmMPZpKTr4R6uWCqqg+87Yd1zT79R0IIsWQ=;
	b=x3vNhugZw+QXEnnqcO7ODk3dZqO/JST54UDAxv5xfQdrTYj+CDD0Rf5vemYFhDI4EtFE
	 t+vu7ACNmevOKYt2fv1yqBoXDKngd4oc6cNpUC8VGsxAPrlk6u0xAeOnYJZv6Mgp4q8dI
	 bESO6+Ulb1xrIQtvMjSKkSWz5i+ci0LA8tJmwQGbyNyJ66WSCa4B8D4JYMZSFE+4xdR0V
	 uPadctvl4R/zUEnHi6fJSxtVsRx3nGV81TegzCAIDDMQGUvm5JfuGUoi0GhvsjZ78UgnJ
	 ijJ6wDNHKXXC8uzWX+sTChyR0U1R3pVyTTTMAkIgUmbGBdAwlCtZTAqbfXTdcx40cnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi3D3Ms9;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D03606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi3D3Ms9
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso5946695e9.3
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769387; x=1798374187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54Cb8WvzWmMPZpKTr4R6uWCqqg+87Yd1zT79R0IIsWQ=;
        b=vi3D3Ms9AOTzOt+GXt4kc9hbn+zRx5zWWbsCavb2IxTE8cBBQ9qB2vrb3G2nxZPehF
         xhlwKkkCrPq7QvQ5Ta4AsaIbMnCAYRTdpvVt6sLRWknBT06s0HkU0HaHyVMgbKUfMhCn
         P0LOZ6hxbNuSQcJeBp0MWVDFWqfMs1yn1KobN6kXjaECp3S6apNSv7tiIz4nE+1C45Vr
         DxzTI/8SXH2sHsKF9tNpeTXyjnFZprWJX1tHlzlsQQGGm3ZdxBknj7dlOPdP98P3hfFr
         VH45Lm6I2MP8drJKkm0rGHQ5z0zl3ZWxOzgi9BOungZqDeP89P06VawF8jAdfByC6SmZ
         Bpcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769387; x=1798374187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54Cb8WvzWmMPZpKTr4R6uWCqqg+87Yd1zT79R0IIsWQ=;
        b=C4uPBa2jwytTM/tNVkfPCRrD8I3VPIpx1ExUw5Xknxv9iCWcD/PrhbGEfykGBN8ZIu
         I6J6NBHHZdjd+E2UEtAH4XSUi4aDkcfA2uINZ9RKbpIViKFce4zfBkDU2kM7dxPFDxbk
         0x4Hf0lBvboJY+0O7MN/Wdmh7f9tLMb6NiiOxwGkBbZoJ2zxLLdJ8e3oUD0rQVVdceHs
         wdCdYmX0Xru7s22KrwW8yLnSlTgUm9Nc21RBXF2utBgVMaJwos2YI8z7zM9dadtQP/gH
         TkJJJ9WqcgzePuQENmhQVKl6KI2QKTN3cilUWKlR9OhCDSM6imFyE3atQd6yYz2wE7pE
         WY9g==
X-Gm-Message-State: AB4q+uH9IEgL2P2Ctn9aE0CwJt3RkQwOLrGDLWKo115pogiG61RJrRSB
	g+NIDxNQtGS49bj8VypjbGPlB11bixrs48VK+KeED2ejG5I+Yu/7dus09HYF+cQ1
X-Gm-Gg: AZFdTZf+h/ijgI7I/j0R8j/t3NIcrBA8dGDZXEt162I19VmVm1oqZGRbT55V/8/Qm0+
	/NQ6PJGhNrlE9yfe6ORdblQwtJ6U4RqTiiCzw31+mAkMSCTu9jIp/g1bt0jMqDcHbCNYxkToiI5
	l94Gj/u5PDF4mM/mpJna/E4fohMkPQ52tCYlquVB/S+Ox7kTnS9fWxf2C4b26qSfon6Tczij90Y
	t0imXD43Rq/ZejfOsfAN1aDxJS/+j5yuzrLTRWzhqPD5XBYYCxIFjXgXDmPkYeWUKz+pqf8FzRM
	c9MpTo+NuoOx/7Mwb7YvjPT/JBTPO7Reh5RKGCDqrk8uEZcbYMgENtFRxW6OT1FFAj6e1wMoz+D
	EgQGk1rWMtxwEBj4iVzAR8HtDVu70kORn+uzy3S+JUkrFR30oWoxBCj+iqUIYF98yFBUwazoZ3R
	jTQrYp0dSnsF4Xw5M3dLzpNcXfw34/35h1aXvjwSo9QRUNfDCNR6ax/1RcS/CsUjVKqnsFpnmcI
	DAoJUgHggH7BYRiiw5yA/LwjHCGafpf3CXhuUOrJ1Z78Z739U8Owi/S6BkzHacqULMeaKWx4DkP
	5bFhSqml9/OqSOLogcTB5qh73jtrprCsgsN+xcn9XoCkL0zOQcxEd4Q2DAArq4l5cv7R3RkR
X-Received: by 2002:a05:600c:4689:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bdb254bd50mr78629215e9.9.1797769387133;
        Sun, 20 Dec 2026 04:23:07 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:06 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:22 +0200
Subject: [PATCH v7 08/10] iio: adc: at91_adc: pass struct device to
 at91_ts_register()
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
Message-Id: <20261220-at91-adc-v7-v7-8-9ef936d4e3d9@gmail.com>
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
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Joshua Crofts <crofts@kernel.org>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1863;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=wf9HoYnPQUfPxE9mFWeoOCQO9Ebd/lPyz131Kl1bBts=;
 b=xuzRx4832gwR2qIMB1YYpolxX6y1inabDUXO26Rhhuv2o67QzsGoUXfpkG1jwZXkZbHZRTEu7
 ZbI+LaM+0fGB9lLwEPiApYOu0OqnnY6sDvskZrczb+Bo4A+s0wTg/Tc
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

at91_ts_register() only needs the parent struct device.  Pass it
directly from at91_adc_probe() and drop the platform_device round-trip.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index b4c9bff27941..84b985c18d27 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -933,8 +933,7 @@ static int at91_ts_hw_init(struct iio_dev *idev, u32 adc_clk_khz)
 	return 0;
 }
 
-static int at91_ts_register(struct iio_dev *idev,
-		struct platform_device *pdev)
+static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
@@ -948,7 +947,7 @@ static int at91_ts_register(struct iio_dev *idev,
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = &pdev->dev;
+	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -963,7 +962,7 @@ static int at91_ts_register(struct iio_dev *idev,
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
 		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(&pdev->dev,
+			dev_err(dev,
 				"This touchscreen controller only support 4 wires\n");
 			ret = -EINVAL;
 			goto err;
@@ -1167,7 +1166,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 			return ret;
 		}
 	} else {
-		ret = at91_ts_register(idev, pdev);
+		ret = at91_ts_register(idev, dev);
 		if (ret)
 			return ret;
 

-- 
2.56.1

