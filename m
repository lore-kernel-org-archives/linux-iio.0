Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319222;
	b=ZGemncknpf+j8HgR3ooM5FnyeU+q9TJm95MTR/9X8FkRQolMYJPhOGGC16wCsjq0qStY
	 avVb0aFQusKA5qmqn+buR/R6U6KbsWFilnkMthQAV5JB2vU+88qXKkpsC0hr9HlLhqHzl
	 51WaMkyTubHhZ5IBOWxv24O5UugLnpiq4A2WVexTQ6D0x/Ed2QTagmLMyp7VNyTRZpLZi
	 vMU/2fevL8MORWKE6wBEYmRlsiXjeX+QawtYOylPhN//SSpx9izpXT1k99oz3+pLahW2I
	 G6/TOkmEFLYDx9ZPrK0w3nCw0/BhDpBlneKB/LqRaBIQlQDgJ1lTkuI5fDS1Lkd+zcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
	b=Ra8ALHHrESrhB+jlAcAmUUEPm7kDLCIYf/RZfdPHVYA7IVsoT7N0miKuHjKA0+ig8if0
	 hho6fMRl9nMzrHqDjfx6YB53YzHgEWZ7XOEwksRaxNmp3OqgOwaWIrJ2ffo2YB1AvSVPk
	 dFdyD62GUDKlZVO/HLA6jYoWH30o8qCE81uGChqMh7pWGdbcOxDEWaywHKWF3bVdfRuz4
	 P8t1A9CmUWlCi8l/AvXDxPrpWBDSQgjxYTnMd57yvNJbDDbN0X2Aj3ZGFhb6x9Q/FcJxL
	 /n2mVKPrslI6sktoVfKlCSuh77mIpSyVy/aZkH3gSSFtzgpnHwjh7NKJWgi76WRGqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHy45mQL;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA26606A689
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA26606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHy45mQL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso160895e9.0
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319221; x=1796924021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
        b=tHy45mQLRt+lJVjxOJMvVT2vQB06O3SAknHD+iDpBZMhQDhHAf9vmbjq9oWFbjalua
         Th87goBDet149C5L+0G4wsONQzAqdy3ZzG6GQliv0Nc0iU4fGSUkwdcOvvRzUI/SOJof
         bHxYS9x32aDkvqluMmI6YHWVnwQsqeJ9VEvw8NBLTKSYY4/oQ7ud580zkm26KbHn9GHN
         VwzIrjiagMJ6QRes9f6n/wOO2/lgx05KoO7Gu3jW/IjKu4HSNP7QENkGdz22immKt+LW
         QHl9cn2nd/vYAcu+AYO8/4djI9b1Al7+BpzfjDkEfy5YOwWgxy35lEkwOUacO4N80L3D
         dJIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319221; x=1796924021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
        b=VLcCvMZwANlJB925Ai0PfBYJxT80prarP3LsQg/uYk2gPv0zfPaZ1m6aAeKDqXltAP
         ExjL7ReD0BvjzvreHYpBTOIakVBQJI3fTCFQ9Chm7u6SRfjTslwH+BXgavEWCFPI4vQJ
         IKlqO/0M61DM1jwE5xSA/uI2GJ6UQ1LKDc9/hzazBJPATbWTUySSdLBDI46ND3q98KWf
         PP8Ww1oLDYGdQ9IRQ/czbIQSCVCv08ZrFFqxqzVXe1IEQsD9OOismR7Gxg6JweovGXNm
         prH+yxtCkLbb+aHXR75uw1JV4e29lF1z9Ip4GS56dpq7Gf2jg7hn/vkO3902NMmUZWPb
         zdrg==
X-Gm-Message-State: APuU4Z/Sn8ExVZhkgZ4lsU7xiJtRQxKJf1IbCTOdkkUnS3yVU4xSJ8aL
	i0uaV2GlZhnG2LD4Kxz8Ia7JEJOvhTYUdzpSCt++8Dg89eS5Omg+lukd
X-Gm-Gg: AZFdTZcvu80gODQ/mv3T8Hv6n43HmSXoby3jGsL4AUKAxxhKc9BU4kIpG+z+XMdsGTW
	SSEziKz4GHBvJ1UzHbX9/ZB31MavfCY0hppDzmWOcg8K2P2ppWz4RsIHJurId6K1dgI3ZtLIK0w
	0ImLhjLRMtV03otZ46kz/qz7js4n+TXCs87uvNaczoBw+vRHfM+LwJRcgnbeSgS3W2qfS4V7Osh
	mV6qF8EIEaVS4lY1fZXf/W0vqC4v4z5WVpmCmHtTk/UpVlnOENnYsl5Xt/tUI/BC/Y0Wl51PPwk
	bVJM3H9aso8rtWnQwJfVXm18i77KIfL3ZcW3PhbiYSCpaMOZdTjyQrFgwQAp6p1ZFDWE0lba2k+
	DkebEYnE/rFkaTjrmizBEknSlulcV0UHfO7ZiaXLkUMkHx6+KNm/Ib1hjizj9TGFY8EpKOmHIUq
	nmclgQE9+z5fO8Gkyhjh2q+fNC1dpexjPtA6DSVDx3meCCl6/ul4/3uY4TczPnjPPtbIRnxl98/
	gqVRTRNK2iKKggP3uqEr2zcfEjGeJqU8q0DMm//pVEXeO9/URreHw/TDkJIjyfxAAoOgSLcj1Vd
	FtdzslqLpNPFjqJvD0J2MbVDhHwAvSPryVCV53LZJuAf6PulTyjOH3397iB491hrz7fMNy17uQ=
	=
X-Received: by 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr847256445e9.16.1796319220603;
        Thu, 03 Dec 2026 09:33:40 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:40 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:10 +0200
Subject: [PATCH v6 6/8] iio: adc: at91_adc: pass struct device to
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
Message-Id: <20261203-at91-adc-v6-v6-6-bfa754299f54@gmail.com>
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
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1803;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=yZQairxRAnrh74wF69BT1z8ce95dC1Ta/QZFoaIeEAQ=;
 b=c1fsf8Mkq/UsApOvD5RBFF38SHfB5Swq33u2dN5Rnbc5xWoOtl7CsrxvnyjK1390H30scF33J
 m16SPXsAb9nBNFC9Uv6QiMGYGaUkd+yUxv8uGsys3I9wqivj+ZYz+c2
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

at91_ts_register() only needs the parent struct device.  Pass it
directly from at91_adc_probe() and drop the platform_device round-trip.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 2d49fb98fa47..ca998dc91af4 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -939,8 +939,7 @@ static int at91_ts_hw_init(struct iio_dev *idev, u32 adc_clk_khz)
 	return 0;
 }
 
-static int at91_ts_register(struct iio_dev *idev,
-		struct platform_device *pdev)
+static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
@@ -954,7 +953,7 @@ static int at91_ts_register(struct iio_dev *idev,
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = &pdev->dev;
+	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -969,7 +968,7 @@ static int at91_ts_register(struct iio_dev *idev,
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
 		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(&pdev->dev,
+			dev_err(dev,
 				"This touchscreen controller only support 4 wires\n");
 			ret = -EINVAL;
 			goto err;
@@ -1173,7 +1172,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 			return ret;
 		}
 	} else {
-		ret = at91_ts_register(idev, pdev);
+		ret = at91_ts_register(idev, dev);
 		if (ret)
 			return ret;
 

-- 
2.56.0

