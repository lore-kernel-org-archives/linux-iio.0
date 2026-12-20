Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769377;
	b=zNc14VrI2/GMB8K1OzCNqN4r/0o1TOidsjQ1YlpZqej97nVFEl0UKudkDhF7gRFd+Ddw
	 7f6amQ8Ulq3/RGrph16Njnxfcz9YLSEBxaAKqSa6IL1u8H7sto7+Qmbj+iBHgioxzl0L8
	 WlNz08hBfkDa6d01M4ZXGRX2bQA/8s2umGJLqwUqtqqM85yxcB+tTvQCP0KjKHc+hMR/R
	 2Vqtqjf0QZZ8Vx7+deMKLo/yzBw/1sPx8qIOGv120Kiwj3Jfn8hkJInJr3pGpYN2ab/Jj
	 00YLnctElObRje+8kOTzD88CGiIWH0ss7cl9nwkHyCOycIVePNuBIrntHoKeZA1Z13A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cjw3DkXfVzJuxmzcy+Yws1ANgBsTly0rqcn2ue78J58=;
	b=NbaSzledquRUzXbcSf5+GII5nyXdqvOoqKAtKCtniE8XBpjigxmKA5+uV58S2nGAioOo
	 U5UiB0hqj3r9ki2BBsl+8Wfbn5asHn8ab7BbZ4fObNudfJjyAPms4TOQGyEIywzgf7m0b
	 q0Ca+0aW7Z+iTVFaPEFaZub/+flqOwBWLump0oti8WBtlWy7oLIUDd7V4of5HkBQn9q/S
	 CIoyfZXFcTgIUQWuLg1/SBaJfkjw61fzzUUKQ+lw1k0C/a/0CTsShFfIGEITxOJpWGGm2
	 e4uzTUsipqkddSwQvi+QLqEKbFEv9R6gJp2+hpF2CrhtLqAA+XQfeWFBw+Cqy+rNqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ac6kd/1i";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F148606A33E
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F148606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ac6kd/1i
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2495654f8f.0
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769376; x=1798374176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjw3DkXfVzJuxmzcy+Yws1ANgBsTly0rqcn2ue78J58=;
        b=Ac6kd/1i/uCj7hjFHuE/n+o0hGoOeMcmnuUl0oWa6khLfPmwytHC8JtcMCAU7PvUvz
         Rq0gZD53n9VIRo8vV3AxiEAoK0ufQAoKZYSlRf9FYdsGwB9Z9bODrq1avDyT8Fg+mfve
         EeiIm5/qbZ8GFZutPa3GMvYch5RJH694t01pwMvjQHrRh4LFA3f7/eL3SrkN/5IQ5fmi
         HfaSU3QyteEn8BJzc1TWHkjrj13rmwBXv8TYUO96iyBKI5+Cm2ROzfh5pwen6lal3TCr
         ydXnfw9dY4uVG7WKEJhbQk+zAvwGL8lGgBb/0zHYHJfon9koR9ds2Wn5FpAglpHWe1va
         nhrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769376; x=1798374176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cjw3DkXfVzJuxmzcy+Yws1ANgBsTly0rqcn2ue78J58=;
        b=kAjAINxyIhntW4pB1WrMkJkLvzSi2ZG98ZskHVg5xqUSIIkHfa5LWG2tpuQIXRaW9R
         t+PB2oMx5lGzlNWlhq9fIbbni683h6Qr9xqkBe8sdOd4jN0ccwdtIP8kVxyVl3x4fUMm
         9/hDdV3m8+xQDrzDAhPdn7pgXwIMiUFQ3OSBwpqOxXqRdBC3x82cwnreufjWl7MuNRB/
         IMZvPCWw5Q1ADlfvYWQjfW2gLStD26AvefEgYa5YX8MjZmfUTa3AnXLJp9slRPmBqjB3
         IcFplLSBoo4Be2LCJFdH5+b0jvAYGNcPq2OJqBedjpOhO8Jpjksb/CdNtXdeA/1zGKEn
         FLrQ==
X-Gm-Message-State: AB4q+uH88E3KrZ3qwABVbFSEeBMpM6UKbhkSuzGxmE93ZpDWzcXieQkJ
	CnjvkV8ISwI6QC0nKqMTDnbKUMYZy1PnJj8aA742UOabGRoB5TMcTHg65eUBPtWW
X-Gm-Gg: AZFdTZd65RMODhGcnSutd+WCMkpaDdBIeJJEAXsK9PvMB4frMmyNUQxH8UnaZIC0RKD
	XHMHYuJakXIrjZ7ltUuHjUpfDNzVUwVa3iHvMSAPxXaDS3F6r2eMcFq9w37BC5IWfepBzTH7ijg
	Et1RJF+tAD9ftWyVddYt1uQNbVoRkjN1Ozd5qEaTuKCLfBHloWregVv99J/IUrwluei3cWXsPY+
	a1JG+s5EnglV/tO115GW3l6chHLA3o1b2n/zE5RaeBzBX0NV+KtiTNFK7BdjY4Wj5udtrXa97YQ
	4DzWdCDiO9KevfRpa62Yb8NAPGJ7eiOJBu4l0LeYvBZ0LKIzJeIW2WSJdYB5pSacuiJFR1ZEMWC
	TkSn2l4c2NnnPW5EfK76ElcssGs89WC/YYkKCJpbdAh/ygvBghPkOS/tJVgup88av6xKmb2J6Z3
	egE8vHs0vEMF7foeOYzzl98R5PUyYRKfFKkN0mO4ZYNsXym7EG4O++JYrgMsrI/ngQHIdaNZv4L
	TRt4CXMJBAVwcW6/4smkHYDs0WcfrzhQNjDwGKMnpufyfiC4Yi2ifhz8l7GZjTqel1YcnHMhNuZ
	dz0mzHHlehyUB42tVJx9FUo0m1Q4sT+O9091JrA07OINz2x4S1K/Sc92oT7X9EJi9p7TlbSdlcE
	jYZiIieDKoBjvNm/1Gg==
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr6981642f8f.22.1797769376096;
        Sun, 20 Dec 2026 04:22:56 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:55 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:19 +0200
Subject: [PATCH v7 05/10] iio: adc: at91_adc: convert to
 device_property_*() APIs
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
Message-Id: <20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=4925;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=5T06OshPp3qTdGNm+0WVAh6IIdnWn+L5vSweLS/lgAI=;
 b=G9J7UsamTQ0Wvc1SnsCPcCyM4ljYBjRUMgd0YAH+JYzGbOtX1fWOjsah8NPq05Yd9o+3MoRQC
 2/TUVrlOzbIAsSH3hrQGcFhC9jqPYc0/wOiShSEwhRVuM7Y+2Kj7u6i
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Replace the OF-specific of_property_read_bool() and of_property_read_u32()
calls in at91_adc_probe() and at91_adc_probe_dt_ts() with the
firmware-agnostic device_property_read_bool() and
device_property_read_u32() equivalents, so that the driver does not
depend on device_node based property accessors.

Rename at91_adc_probe_dt_ts() to at91_adc_probe_ts() since it no longer
takes a device_node, report the actual property-read error along with
the property name instead of a hard-coded -EINVAL, and use the local
struct device pointer for the property accessors.

The atmel,adc-use-res string property is converted separately.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 58 ++++++++++++++++++++++++++++++----------------
 1 file changed, 38 insertions(+), 20 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index b6a665a1a29d..f69ec5653546 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -791,13 +791,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_time, u32 adc_clk_khz)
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
@@ -815,15 +816,21 @@ static int at91_adc_probe_dt_ts(struct device_node *node,
 
 	if (!st->caps->has_tsmr)
 		return 0;
+
 	prop = 0;
-	of_property_read_u32(node, "atmel,adc-ts-pressure-threshold", &prop);
+	propname = "atmel,adc-ts-pressure-threshold";
+	ret = device_property_read_u32(dev, propname, &prop);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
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
@@ -992,6 +999,8 @@ static int at91_adc_probe(struct platform_device *pdev)
 {
 	unsigned int prsc, mstrclk, ticks, adc_clk, adc_clk_khz, shtim;
 	struct device_node *node = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	const char *propname;
 	int ret;
 	struct iio_dev *idev;
 	struct at91_adc_state *st;
@@ -1008,27 +1017,36 @@ static int at91_adc_probe(struct platform_device *pdev)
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
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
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
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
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
+		return dev_err_probe(dev, ret,
+				     "Failed to read %s property.\n", propname);
 	st->vref_mv = prop;
 
 	st->res = st->caps->high_res_bits;
@@ -1044,7 +1062,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	/* Check if touchscreen is supported. */
 	if (st->caps->has_ts) {
-		ret = at91_adc_probe_dt_ts(node, st, &idev->dev);
+		ret = at91_adc_probe_ts(dev, st);
 		if (ret)
 			return ret;
 	}

-- 
2.56.1

