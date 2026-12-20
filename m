Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769392;
	b=UpUtLeR3+9MMw3gvXYsN6FOuO0JtZPm9b/N/7vgSP5VxKREsSSf1jeKg3e78Sw0SLUCt
	 xc3nidXD8BdwJZpEZNAnjQpD/7uxbMSv+/BzBYyQ+WA8cjqp+MpXZlCWzjuUKrBn/NBoW
	 4I6TjW/gxgiFAVjwDOwcvXYJlKtsoGVsf3ZbqpqMIDOuM00+TFvUcmbOstER7xMyjvlgL
	 AJWyj+jhhHJDup8qQfiCTqqkbsNVh0g9wIbeate9RtT0AEZIGfwQOC8LBE8cbHSE6ohRq
	 /Ehwez9rfyICN/nDwqKrUINzvjtEA0TVETu/J5FL+ZXjSOd/L2KYTp3LXIyPLvlLYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=iKqU7uB32S1PWv1Q4NVoDvvEhOjGeqXAvHVPGx8IDYQ=;
	b=xcNIzmL1AAcmC75e+pMiJPtOQKeAG1tYUFSiUaHmC6GUEbrKfi0rffbucUIAdGccd6Hp
	 Y4yi8taa2LnO/p9PrtCBh6jaM5Lv5eN7p1dEPFCGa6UEczFs/MQZnShg2/gahBeIFzXYf
	 0DsAJuq35OMMOUsCd9aoWjCXOzx7gCEA0e5+nIzzvPhqrE1N5atLghdMhs8nIRvxZeHjz
	 NDcRAGQkWAtUs7NGmTGia4ahHa1ExpdOdMQ7TYx2lWzKKATV5iuQ0b0lCSOcrA+gQiQKw
	 j04NGiOaMpNAvv2PPJURxOaiV6+wkQrrZSjaB05J051Gl9jVQyIA+KCTAEsSRJpnFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFItM2ft;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8535606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8535606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFItM2ft
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23214865e9.0
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769390; x=1798374190; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iKqU7uB32S1PWv1Q4NVoDvvEhOjGeqXAvHVPGx8IDYQ=;
        b=JFItM2ftrrS1bAB5OyrIKKSqW+pSQidOzFeH6MAVa60V8iFXuQn9ibPlqVJNRZE7BA
         quQgqJXUxVoKex4c6fNP0UGMDOvXbIlbGK57OLsR7n45bSkLvQcQNKZvKZCVhHZQB3Jv
         lfdG9oaxLMvm+HukyhiU5d/jcBPXlV4nEmrZANOqRzwvi9+4jpHYkJqEZ0DgUbSJwPW4
         MiRs36zvFb8ISCFMTS9I/7UDc0I6MNqlTI9EtQ0dii1Ckw5ZHjiYK03hQ9PNHLVLCqMj
         K8fxFujnahlRSp2FfKW4vtmca7/6BtnOafJ5uWuRWaKPA/j02ht+Dg+0jwDQkX9UpsnH
         4G/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769390; x=1798374190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKqU7uB32S1PWv1Q4NVoDvvEhOjGeqXAvHVPGx8IDYQ=;
        b=GgqTNq/+Yu7EMeK4vznHmQnfFBvKEILqtc8tYNv+sZTgoP9fytCARH5+k1yRidF2T7
         s9jH5iChnBQGdT+/k4a6zCPiLTGves2ws9PX+3O0zjaUomoILiWBPzak3ASmR8ugLqQ0
         gDRF+QhkEOfN6e1k4dU62+skhkZCM5o+nczUuhbmQW/Gi+hEvO2UQTwgrIML4D3YjOYv
         rnUju3W/MHs7iiDPuK4eJy+CPdSxKaKrjqM0u3I9IqI+dxQeAGThTo0aCymOeFJl8e7O
         AjREZdro31PXHD6543QrCxSwy4z5BkbWyT31QwuLpA6IK9fdefy3KK46G4m78IvIcS+c
         8LSw==
X-Gm-Message-State: AB4q+uFNCx410scJ8aWRtK4XS5VYQOqZ/s0A42bfNz/93UMSxwYwC2z8
	G/O7UQ/zW4wFsG+UKCmcWPM58kyvgAylusAM6Y4VNrhbw7TYzDZ2e1AKs5HPQqTm
X-Gm-Gg: AZFdTZeff2eeekKZmZbM68sp6q/Brpar4UW0tkQp1pqYO5a5QwbfPD9b/HmiRioA6z8
	4h/uPB9SMYUeuahqyCZzVa+Hyys1Hp9GlTdoRV+RSGTkwAJzqPCgqPwWYbkvOWpMHUdFGgxTHZt
	oKKp8G5Pj2ap6r7F48mrKGythF1fknUQ+HzE/RD1x1u67kdtf25DqDexJ6gxgXzNIqFtfsYT4q1
	aWYDAsjBN7pW4YTrU5GqLj9SZAtVpL7jOv8i7TcaWTHRjxl/JFAQls8PxsdiG9aFb8Rkh4qmOw/
	O9lfHLorY9ltPu9LOJ76g903xUKmkRFnn2JvKlgI21uTp7jfPbYlVfOISBLjRQlMXLjDEWPU35n
	UPnsFwgn0J5GWxDuIvDoDoHnODT0ejjEUUglOn6QuFq3aXxDcH8cpq29QrPi7mXJEkHrtLug0iv
	7rvNh5iZ/qMtl1/hxooXsoJxiHJ/wlJu7Nn6+WM0sZNiLN/IP5QURmW6lMDHhbILeaJy21QR6Hd
	ZXAG0TsFxx4Z0zigdWDmzYU5kLbegRWMNM7F6SO4iBGEolv9KF+oIt/LTxYtHCNwpzj/17Qt0wJ
	L2vE9tHf+5vNq8/rZ1pCLN/x7rDpHwh8EO8SwTE66BIVaWToAj7H9YEqEppKzK5uBWen8lPd
X-Received: by 2002:a05:600c:e554:b0:4bd:b769:a387 with SMTP id 5b1f17b1804b1-4bdb769a4cdmr36934045e9.23.1797769390323;
        Sun, 20 Dec 2026 04:23:10 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:09 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:23 +0200
Subject: [PATCH v7 09/10] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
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
Message-Id: <20261220-at91-adc-v7-v7-9-9ef936d4e3d9@gmail.com>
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
 Joshua Crofts <crofts@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1090;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=RSf13n7h//IXAi2xar+JuCaPuGBod/hLXNjgr49ZLxE=;
 b=eZ+t+i6EainP2va/PBkHkDu0tAjCAdPDwhnykFt4H+JAbSKQOqdll10BOGdLH1O7ixjDfYIko
 mSQXuLDVRBvDn6N57e4y+z5fH302katZ0Ki6Al1vauAPoNZ66e8p0NA
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
divisor in at91_adc_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 84b985c18d27..8751de76c339 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -20,6 +20,7 @@
 #include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/units.h>
 #include <linux/wait.h>
 
 #include <linux/iio/iio.h>
@@ -1108,7 +1109,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 */
 	mstrclk = clk_get_rate(st->clk);
 	adc_clk = clk_get_rate(st->adc_clk);
-	adc_clk_khz = adc_clk / 1000;
+	adc_clk_khz = adc_clk / HZ_PER_KHZ;
 
 	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);

-- 
2.56.1

