Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769381;
	b=FKN7doA4sncwrnvdHTUXNQnW4jAATK5Id+XzDxZOfIK+EFax4lUeGzi3kSCSr0bvDnkf
	 5a6VGQ76RlVF6vHBWJhdlC5uQ/FlJc5tqrMirriYIp5VEaoJAj5+pMofmeRzXCpN4KhrO
	 wpzE5W25xf7F9WDRRrNprPzdp6NjrKhZC+DgE9TS6mX/NI+4NGo9kPepVy55p+gEG/yjs
	 0cs9at+iUgey89bTQ9v8Rkw/0g+bbyutqwlHeCpAdpf53XkC+nIHqEzfmC9FVP+hTjwfD
	 byRmip5R78Dxjza28ANF1J8oSZ/ASZriB7SVo8eI6GiHcihv20Gcn+F0kSpvx8Oj7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=lLo9ENZC2HUfYKuRnPjTRe+32g+LUC3y39pzJDAn9wk=;
	b=RrVKrQhOCD+Z8nQ/Y+2RXAz/rdNpMC6MieDoqvZM/RXeWxtZTFVp4J8vccpeODfRyjyj
	 hn2yfx8MdDFbJDEtiO/10gjizDRAV985UmrB5JAPY/hLmQtUUfdEv2Sby64treyxzm2GU
	 UaXjOQSxyE0sCUd9YmrgQK/4AzVlJAJSx7z/W8Qz735HUhS35aH4VpGDWdMoI3X/TCEAt
	 MyVqdzWBFFaLgiUBditftiTLkyLtxdyuGZzJJeDbkBsdO4iDd02G1Kz9EtXycp7LFgYQj
	 vBNa12mxaho3bggsdAqQcxCXQsr+ACKYT8HHHn2+yAIbTLOc/lP+Yb0Svx1xfivPeXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7opoj2t;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BC6606A333
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BC6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7opoj2t
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1365891f8f.1
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769379; x=1798374179; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLo9ENZC2HUfYKuRnPjTRe+32g+LUC3y39pzJDAn9wk=;
        b=C7opoj2tuCrLKev80DdH2H2yi4rC0sDqvUVXjVp0Ck8xNofrG887oIlvK+HyHU+esr
         CUoSYpEtyvth8dI0hJtcQnpg2lk5Q7AvLuEeIVNNLeW4JZL9mpSbt99jkIP3EPbmq8HY
         CVKnmhlcO49UkqENN4RNlNQfpFBf/JZRE7u+rmhnEqDHAgCzlZsUNQFo33mp/E9tltJK
         6l7jbt8PaMRvzdDiCwIrXbQKTb4DrZldYPXDAGt7bcay85EMeHK0FNuodabBaADBHRiv
         YEhe0X5FHgpgoaAl8I1Dcq6IO8JOXg6EUj9pE5Yu3/jHQG3ABIzD/6ASHTyYLvS2uqHf
         T3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769379; x=1798374179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLo9ENZC2HUfYKuRnPjTRe+32g+LUC3y39pzJDAn9wk=;
        b=Nv5NHRE2N0D4FcjYAuv3s5+16TuKZKZutC1UvbhKDHTJLiMe51Y+8k0AmNSuHTkK1f
         GYEIbOak9O8LfUzLOHZYLpdpLAzz1tI1Sni654barp/DYwKGcJMF55fq29GlYgI5WHq6
         XUucrPpiOc6g+ZLM/uskMrJu1zoETGvN7ESJNGi6A1ILn9MPfbXukcGQwsDiVe6DsbQo
         GyS5Y8bgs52PbHFtJBkav2YFfBDy/doSgTOXYnnbq3URD/rleUQvln2BVwiLfGE7pK42
         P4gCmV4vi31OSWPLplCLmW2Nr8GvOmVLHYX+Jie0Abxp7PmPX8TyaQSUvExVAC3f+TuB
         pD8A==
X-Gm-Message-State: AB4q+uGkIeQLxhh38XFWmrjf/LaizxAALVSaB/8RV1mOA3kXLST7joGG
	vGb2viJ4WLlq2NzdJUkE2ZI0B95WPwV3UDtNN1DypDASpvRVJcugAtmkvGMd+blj
X-Gm-Gg: AZFdTZcXAqw88jZX8hEbE9MSJz6sYYZyMv6nRO3rf8g2oKFm3yEKoBAns+Dx5zYS9PU
	7y70a38mKxK2MR5POiXwOFXrXdCTXxzXrYbvUkDHUUX72nN98EWb93/AGLZWcG6DZoCrBwCLMuC
	np0VfQBn4Cpvb8DvaUEPf4Pxwx1C8qzSTfavF5eteUqsLJ7STvHNirbK03KnaGY0rdjvjmsupVj
	e69FyUHaNgVyvhQckIDbSsGWiPyRTjfJ8v1Ztje1JNL3OnRzeAq4hF6aoTCR3vuk561jEGL/6so
	TL6UfoJCPK/QQ0se8vlWhZ9wQpVBYUSN9CgOOIKn9o6IorV2L+wRwlWVOgMzB/eTDbMuAKo4Imk
	RshecVj/DnTvdGv5kdwxeJhiFJnGHGdz83oCLxPZxOx+8+7k+/DmisVqiazfyQmo3ONLjNzz+RL
	8M246L1XAlgoDGgg+RZ/UmErUJCuHmDl5w88k0B9/zcP4k4PcvS8xJgGuoPhwCvc87PAXhMbkDT
	JEYQgJuOTzIryGrSc/9F7MjHD4vyraq/bXL+Uo/3YE9gwSFTWFdbPas65SRVrDiiCttvbHfkPWS
	s8jzgLlw1s63HzcGVFyX4f1P1FAYnK3Z37BfKkTToYEegZsJp+3DPBufUz5UPPUQV+arEQD7pQ=
	=
X-Received: by 2002:a05:6000:29c2:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4ee5051445emr6977996f8f.4.1797769379155;
        Sun, 20 Dec 2026 04:22:59 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:58 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:20 +0200
Subject: [PATCH v7 06/10] iio: adc: at91_adc: use
 device_property_match_string() for resolution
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
Message-Id: <20261220-at91-adc-v7-v7-6-9ef936d4e3d9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1891;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=PrlsfmjE3BT4ILgvcg/34Qoa0qrYTLQrTUicnaebo0M=;
 b=3xgd6UpL1uCqLW8ExcqWPcmphyb/KEkpWtDZ5aVNrDlmUDZfgrssIHe4xodJNpLV00hAS7AFh
 8ILoxzNMnyaBn8o9laZr0XDhiQJ/QJ6ct/xvYG3RaVU2qE85mR85BCt
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

of_property_read_string() returns the raw string, which the driver then
compares with strcmp().  device_property_match_string() does both in one
step and uses the same firmware-agnostic property API as the rest of the
driver, so the local string pointer can go away.

This was the last OF-specific call, so drop the device_node and
<linux/of.h> as well.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index f69ec5653546..565709010ae5 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -16,7 +16,6 @@
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/sched.h>
@@ -998,14 +997,12 @@ static void at91_ts_unregister(struct at91_adc_state *st)
 static int at91_adc_probe(struct platform_device *pdev)
 {
 	unsigned int prsc, mstrclk, ticks, adc_clk, adc_clk_khz, shtim;
-	struct device_node *node = pdev->dev.of_node;
 	struct device *dev = &pdev->dev;
 	const char *propname;
 	int ret;
 	struct iio_dev *idev;
 	struct at91_adc_state *st;
 	u32 reg, prop;
-	const char *s;
 
 	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
 	if (!idev)
@@ -1051,8 +1048,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	st->res = st->caps->high_res_bits;
 	if (st->caps->low_res_bits &&
-	    !of_property_read_string(node, "atmel,adc-use-res", &s)
-	    && !strcmp(s, "lowres"))
+	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
 	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);

-- 
2.56.1

