Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319225;
	b=V9Go+dpUFZF1GEMZuvlIcS87NvT7zI2pwwRJPdcJbmUa6GuYKKzZ1ReU3XFkPwbBVBmd
	 sbXFXvovhGKXTc/AJ4Opjmo4eEsIYrhsGG/OFTH/MwJtXCVtyau5H2NcKEXoZFtNZkrrh
	 8ds6oTm5LpKw05Z+tbf1i1a+I3j8mwVgaGVKaq/Cj1e9+jEh2JDj2puhvVe9rxIb7TzK2
	 S5+o0f/lUIS4qsM6Wvj5SzvijSnvqwzsd2wIbA7JcnWSwvVy7Zzkpijq3EWPJs4UuuiGy
	 Ftx9VTYSPYL0XTYNqx/jmxlrZt5i1LshSTbfIDx4H88JdngLMRCP8NuHEWTSJW026xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
	b=FTepfQUswc+3IptJzVWJc3kAWoDqbzYQ8qNNH4HEcJjAiXsq67cXdZHhVky2ZEq6a1CV
	 2XDUwo97xo1j2EPKmS3R+WWCWc6j4LQcbpnPb0QCzJjh1FNLnYkijb5Idls3PC7rvtocb
	 BW1c0TtazhHehfFePMEfxyTxiIiJfm9iVP5xQRHWRA6x87PsgOFb1w16E7LMIFBHeqso0
	 wDOlPmm0YAL5i/lzYkR0y4saXFN9oHEoQw5fW/cPGKslgFBp7R9j8SkrcffCICgbUMWNe
	 YrBOdso161LEtY4OtDexML9qwPfeckiI1H9W8mbVdkG4sZrEzE8np4pLOvOMOw/uXZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2anqHpg;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A6C60A2602
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A6C60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2anqHpg
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so147385e9.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319223; x=1796924023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
        b=L2anqHpgGqKrA3tjoZ5gLzRvPsgSJIMe2DY8I3J7ce9/kMoKevGbyKPAqwXBCTRQtC
         c8bX60+vcqMlQ/wus/dUGscOKGV6ikfF/8UWCxjKaJkPBmpiAQYOzm5efDFe2J/y4mNr
         nXAgYDFF45FrtLRfnVbGp2KcbIvS8a1lpmAchiQAWJ0P//jNi2Y2zSAQuT+Izoqr5Tnj
         WGz8ZladzO3gYMkR8Xn0juHS251HIp0qO9S1OU7wGK4dVooDroJeWtVobrEY3qPW96Tg
         cfStHL5vgpuhZ7CNeKWhkrcdTlRlLT0hQ7Qw+2IgHQLFS8VnMEKqngB5kV2lyZySNJCi
         9wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319223; x=1796924023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
        b=WVNtJ9uEEknwn1dQlfsgAZSwnbE35HkjV8KdMDMVc3En2e5GTOsSeVsAZ7X1NcV+IX
         vsmVOBSrmzhQe91MHEj9FcRC3YeuHlGW7kVMnB5ds2GQ28rzlkhy/AWh3dwDIIkWsmSp
         8AyndlLbmJSSKq8wSvljQPBufGPZTmLqRRLdLWf03e2FmI2rdFBwLZ7gglvqNvupS9uD
         23cxTVxdeOeLKzM9pgSdpowNHIr5EuRyGROiZDSOWj2YskiIyAUpXuSteTzTn+OG0COZ
         M7XBWgRQA8OeAvBgifcfvUUMTPGJ6zY2iDueWWlO6Nor2kWudu1PqQfDZtwK/AGpUbcr
         7FDA==
X-Gm-Message-State: APuU4Z/S/85IMvGvRYilLF06g+SUoKDd7Url2tZFwDCE0q77KoDMI4HP
	cJS6tAkZTLEwgoYkzPr4MHVR/h2FkgjUblaxqbvYVbDFoNFsJl9Xzyv8
X-Gm-Gg: AZFdTZfbdc0Kpuj9T5RwZBvkCVpipj3SHVC+RWsb7oe4ImU29y+BYIgnBV7HBjwDEGX
	c8W/IMd3H9/do1rM+dt4Lb4BlKravveTX+653DFX7otvlyPaYm9j10606dNtAZSVxG1vHg982C9
	ZBiOLpbJzhBd2TtFOwYI1L2LrtVYgJ6BNg7EwkQnIiM5kSAYho2pZBJBKFrUbAPulFljk0yn+3p
	TsnnSpPzV/ToNgmO3hXDAj69YcEkKWuPOmfvb1xA9cvrUFq80+o56AyXEz2E1b5lUSCeRePD1Mq
	d20dvAc1CI4TWEJeueT4/B5eZtNFkuTjAU8TlpGpjDtQkyBTcVsQACmLNcBW+EBxVoM2rTCdON6
	1KrO8RbMFvPjgelaQCkWOC/A10tmgNuc7RFWVFi0wbigcDI5r5vBB+5FCmMOvAmF2XvdR4+bfXa
	4bZuglItgBHTPXaqtZ/n3UoK3F8qLRFfjSo5ARFlgKvfwxcP6O0OPz3rwCUZ9S9qLxbsHvaA4+E
	Q6Rv1kES42AufxykF5iQ1ByDEwhm4TKcak8rMEhefSKkaK7KXmIG2FOUcnBFdSUDVeeWnu+iJ71
	PTQBQxQ8JcOuTWuvCbO4w66f5+WPCkVlgxfZeGgcoUA3kBojp56Tgw==
X-Received: by 2002:a05:600c:8287:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bb887e064dmr873316145e9.1.1796319223571;
        Thu, 03 Dec 2026 09:33:43 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:43 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:11 +0200
Subject: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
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
Message-Id: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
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
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1030;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=oG8qkwxCI4wQrAsfDPnGNwoMGnfQxVgh/w+625MjTuI=;
 b=HU7NX60CHzTNx+TOrpRwWr1JM2d5AN/sVaDN03VXeTK4H3NbIn2m7APvtwqU2E1TwbtxXIKlq
 sGU//86LxRHAg0c4VvcZvOXxsqH56w1M6jJYTzjiqgR9VZ6STsklevt
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
divisor in at91_adc_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index ca998dc91af4..ed3431b17ad8 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -20,6 +20,7 @@
 #include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/units.h>
 #include <linux/wait.h>
 
 #include <linux/iio/iio.h>
@@ -1113,7 +1114,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 */
 	mstrclk = clk_get_rate(st->clk);
 	adc_clk = clk_get_rate(st->adc_clk);
-	adc_clk_khz = adc_clk / 1000;
+	adc_clk_khz = adc_clk / HZ_PER_KHZ;
 
 	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);

-- 
2.56.0

