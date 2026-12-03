Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319217;
	b=fLKlaD7frXRyVm0fkkhmy8Uqi3nvN/NVwDutFMURlI2dCZTvO5ICC4iwSEliInv++PbY
	 7P7PVzCiUCB5i7bA9uBwdMyikKedmJ2uWwsXLJS4cOfdQOvMYRazKiibB/KwMHaub9rb8
	 9EPdej7hL412Tx8AoYUrpiQ2uJgkVwcC7seDs22J3JSr2/Xex7gLdqCfNhsJJsDv7FBOv
	 5GnjCxAkCV9Us643OheQQwAAZvyrHd15VydoWYviiL+32L85kx58jXXFIxWMgdWing8sZ
	 sWOKPSyvaxf6y6d0rJMe6xA721g6E1Oe11r6pMYQrWkT+q4Km7fyeOpurMcRdZgwhxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=SDrOQUasKXhcnBIKVYolcFrj17/ZLirToIrTTqdyrcU=;
	b=uemkI42iiny8YWWO7iMj5kPjDpgpvuW6WLTCR36ThaR8Ft1uOITM52b7l6SWfg8b0TXa
	 sdJU+hlU68JGMGUvsGe3SDOlXhaicXBFWoGEEE68poPItYtWRyk25SEbfNeSxQ59McsmR
	 qi0BypSxXGubddyKfgcgQn+T4L8kx3lqo7FyBc4wNhpFS6QsxdKq8yMYPL2FG78Z5dfKU
	 CkOBVTYFHNYBTl9saM5cGmKc1rPrRLs9Ub8FeVdmCt6xyNnItr3HnXNUCF+9kjr2klXMp
	 YiGRckUIAuUdnfeMOepZodLEy6GTJWGONS5G0PK8L/eEWnG28MaI8mraQMru/uFFRGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mct67qb1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A1D606A68E
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A1D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mct67qb1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso10563955e9.0
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319216; x=1796924016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDrOQUasKXhcnBIKVYolcFrj17/ZLirToIrTTqdyrcU=;
        b=Mct67qb19X1uFI5WZh50NMIkfLZlB3nVd8zXFHhzkSoiDUHllI6EkZ0pUpHMfhojYl
         9JUWSL7Edfw+H4IQIcQMREMogoJTbnAefqbJbEmzIq2NYPV5mVoTwID3YQlq/pWCbwre
         1LA432l9va28P/hd9U67LTtSiu2HkWOZ2k1Z6Ychnx/JyT0bNqj4zIEBiJxH+WGRqd6a
         Lv16ivysYmJ2x8aTY/ay8sty5MDSV47Mc/7O4kItlPP802LsW0m9/AnBHjaD48N1Mt6B
         LfY6KDPztkrt5kU9Fehe+HXEKP3vRZnkVITy34ZsWkYjD8MzgVLPMqRq2YHNJROGZmco
         ShDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319216; x=1796924016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDrOQUasKXhcnBIKVYolcFrj17/ZLirToIrTTqdyrcU=;
        b=KLn9oKssxfwZKAzL2NYJge52/UZJvm9EzxzM37JCYUkHv6s84TtrA3xeF7rtRuT6yO
         vc9BfaOH6z5+optMZUqj+/Jo4LI0byHgMaUjxXqAlH1+/1v7vE8dWV4Negv21xqlWCMH
         a1nCooZSblu7jbzbQVlFsMBrYlv0lDl6ts1EatPxxg7eZoDydTlMXbNePjZoXQxcWiok
         9zcL793kaqKeTi7zcxi0wsDxBWgwWCnRG01ZLEZ0RXw+IWkm1G3qQrnp8wAPvKzhusm7
         1a8EzySDyFQspez5tawTSjrQ8dWeIUbKrKQQ3Y6bfiEUJOZHq2pQPWOOTMGukw1jj75R
         wmdw==
X-Gm-Message-State: APuU4Z9pmUrI5BssSVmSxvwAO+eQ9qD0Gjm+uQ55nCSdA5KoEjolTaYl
	OQUhPfNP/Lp+lHooZdL1sNCtlBbQ2nu9vQT1J7xg+iABdS8oveuRb8DL
X-Gm-Gg: AZFdTZfUtNco60yBGz5w64vZEKJ5Q8W7dfZVPVPJ4TSyjRbgL2/RhtDkpKBQPmRNDPb
	pTE8Mw3i3KehgU4NUlvaewx33NzsZ7BPwAuUBphYw3CaeaMKwITlJjtYzoLMHcKlOPpn149R9L3
	J40NPGeIChP4VVLLOeht9jRs2B+VXDxZHXVFMex0DMLI6J1EaBd4p54nb12xj2Zi3vxjjVp06hj
	a4kvx1RNsRZDHZHhJtz8pN1yG0ZSDo9+gf1Pt5kCTZV9AjcN26wy5a+pUyJurgCogvaMwL0McH5
	e4hfFFMB2sZ3l2YJcUUPtnrtpwIbeCbe7rIP+aEymJ+2uMRtNBcdP/owQeMEOK9r/8ETTRvYqFG
	yqB+biCbk7Oul8VOgXyt4mOn4SAPceHEtFsuLW10yq3MyhNQRhQ1bgxMcKbaRLu1xMvL/8cEJPm
	7HVTF1Z0rIX57jjmz7Xhl6y+u9U3Bnp24av8h//HQye7+QW9ryx6FFoMXufSNUPQH5Uv1gM+auU
	JDpjjX6QySyrdEaK5u8oUZiCH1+sKzxVYxBXPsxSZjfXe8m3Vy7CgY1Iy2dWC92StFRClXcU76T
	NVnagS8GBngfNXQhgGp+W0y0w5pQzEZM7UAxvwZxc/GXQBK95RWvZw==
X-Received: by 2002:a7b:cc0e:0:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbe199b5edmr36848345e9.17.1796319215804;
        Thu, 03 Dec 2026 09:33:35 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:35 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:08 +0200
Subject: [PATCH v6 4/8] iio: adc: at91_adc: convert to device_property_*()
 APIs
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
Message-Id: <20261203-at91-adc-v6-v6-4-bfa754299f54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=5424;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=wAkuaBm1arqNxAQkuJiGxxk2eICihWNmOmvvRKKAtUw=;
 b=nwzSMDtebwn7VJrPAkGQYVtR4QqQrcxSt+/5PU87kQRKuZLv7/POeqBPq0uLBMqjz46XTsdXG
 yyRUpy4oTNfCrBoKTVBrFdf/rL+lsJUj8Zpf63ie0Ew+9qkPPf/HbMR
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Read the atmel,adc-* properties through device_property_*() in
at91_adc_probe() and at91_adc_probe_ts(), dropping the local
device_node.

Use a local struct device pointer and a propname variable, return the
actual property-read error with the property name in the message, and
replace the atmel,adc-use-res string comparison with
device_property_match_string().

With the of_* helpers gone, drop <linux/of.h> (<linux/platform_device.h>
already provides struct of_device_id).

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 60 +++++++++++++++++++++++++++-------------------
 1 file changed, 35 insertions(+), 25 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 9439eef7b564..cbaad9473239 100644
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
@@ -798,13 +797,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_time, u32 adc_clk_khz)
 	return ticks;
 }
 
-static int at91_adc_probe_dt_ts(struct device_node *node,
-	struct at91_adc_state *st, struct device *dev)
+static int at91_adc_probe_ts(struct device *dev, struct at91_adc_state *st)
 {
+	const char *propname;
 	int ret;
 	u32 prop;
 
-	ret = of_property_read_u32(node, "atmel,adc-ts-wires", &prop);
+	propname = "atmel,adc-ts-wires";
+	ret = device_property_read_u32(dev, propname, &prop);
 	if (ret) {
 		dev_info(dev, "ADC Touch screen is disabled.\n");
 		return 0;
@@ -822,15 +822,20 @@ static int at91_adc_probe_dt_ts(struct device_node *node,
 
 	if (!st->caps->has_tsmr)
 		return 0;
+
 	prop = 0;
-	of_property_read_u32(node, "atmel,adc-ts-pressure-threshold", &prop);
+	propname = "atmel,adc-ts-pressure-threshold";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
+
 	st->ts_pressure_threshold = prop;
-	if (st->ts_pressure_threshold) {
-		return 0;
-	} else {
+	if (!st->ts_pressure_threshold) {
 		dev_err(dev, "Invalid pressure threshold for the touchscreen\n");
 		return -EINVAL;
 	}
+
+	return 0;
 }
 
 static const struct iio_info at91_adc_info = {
@@ -998,12 +1003,12 @@ static void at91_ts_unregister(struct at91_adc_state *st)
 static int at91_adc_probe(struct platform_device *pdev)
 {
 	unsigned int prsc, mstrclk, ticks, adc_clk, adc_clk_khz, shtim;
-	struct device_node *node = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	const char *propname;
 	int ret;
 	struct iio_dev *idev;
 	struct at91_adc_state *st;
 	u32 reg, prop;
-	const char *s;
 
 	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
 	if (!idev)
@@ -1015,33 +1020,38 @@ static int at91_adc_probe(struct platform_device *pdev)
 	if (!st->caps)
 		return -ENODATA;
 
-	st->use_external = of_property_read_bool(node, "atmel,adc-use-external-triggers");
+	propname = "atmel,adc-use-external-triggers";
+	st->use_external = device_property_read_bool(dev, propname);
 
-	if (of_property_read_u32(node, "atmel,adc-channels-used", &prop))
-		return dev_err_probe(&idev->dev, -EINVAL,
-				     "Missing adc-channels-used property in the DT.\n");
+	propname = "atmel,adc-channels-used";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
 	st->channels_mask = prop;
 
-	st->sleep_mode = of_property_read_bool(node, "atmel,adc-sleep-mode");
+	propname = "atmel,adc-sleep-mode";
+	st->sleep_mode = device_property_read_bool(dev, propname);
 
-	if (of_property_read_u32(node, "atmel,adc-startup-time", &prop))
-		return dev_err_probe(&idev->dev, -EINVAL,
-				     "Missing adc-startup-time property in the DT.\n");
+	propname = "atmel,adc-startup-time";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
 	st->startup_time = prop;
 
 	prop = 0;
-	of_property_read_u32(node, "atmel,adc-sample-hold-time", &prop);
+	propname = "atmel,adc-sample-hold-time";
+	device_property_read_u32(dev, propname, &prop);
 	st->sample_hold_time = prop;
 
-	if (of_property_read_u32(node, "atmel,adc-vref", &prop))
-		return dev_err_probe(&idev->dev, -EINVAL,
-				     "Missing adc-vref property in the DT.\n");
+	propname = "atmel,adc-vref";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret, "Missing %s property.\n", propname);
 	st->vref_mv = prop;
 
 	st->res = st->caps->high_res_bits;
 	if (st->caps->low_res_bits &&
-	    !of_property_read_string(node, "atmel,adc-use-res", &s)
-	    && !strcmp(s, "lowres"))
+	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
 	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
@@ -1051,7 +1061,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	/* Check if touchscreen is supported. */
 	if (st->caps->has_ts) {
-		ret = at91_adc_probe_dt_ts(node, st, &idev->dev);
+		ret = at91_adc_probe_ts(dev, st);
 		if (ret)
 			return ret;
 	}

-- 
2.56.0

