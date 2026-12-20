Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769394;
	b=XJFAO7oTuTnOSbeGiZp/isSXvxqcYw9jx9IlboOFnq67JKDc+nsYCv4wGyyxLd12v3LM
	 y7XF/Hn2yPbQdnOzbH5JKsLnrDDEvxHoffelqOQILHmrQBF5H07eevIYEjXQjSM6IGyN1
	 d4llibFzfxT9NFI3eQXGujcFzwXrhOVdzxo6U8lg410/bYzjyQKTOknj2W0wg5H6RgPN8
	 5t92DyTf4iXVOIVlmrpsW7+uW0E+vqlrSWzLG5Hzpw5y3lEeDxDpD9VEI+b41o0g0ELZe
	 RZSnn1zoLhZTeJ3SD/D0QKimqQMCbe7i3BDOSZr6wthrw/GHwdkgN98HjBSVTLRYniQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fEOdSExaQSck2NRrtnWexYPVWtRsiduJ0NYoptftZPs=;
	b=O6OILvpPHusdzebOZip/bqHF7U3CfTMkRgKEWQY7ah76m65vzxb4rSR93uqVbpXtVxEu
	 VNhcmSogD0MRQnBTwY+fe+g0ja2Dp05IhrsAxs15z4jHkLLeW3Az7iaf91D0cuozPBE1+
	 S+JwhnDgZtn8YYYpovCwTHkhnHey/wLrHTtfpjsPt/I8ocRvH13mmV4soyG9TX5HNx1n0
	 AoJrIvWYyI9Si4Ut0MisDZ6Dj22WosxQEr6rGRoqYsoR7srcYHX4vzWZkaYjTjxMUQG0e
	 fMMC7KITDKc8gSlYMr9khSKzmBY1Xa/Pwtj/rJQNFUXulzJ6vYhiedYiFqdNPR817Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wnb/Mkrj";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FA6606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnb/Mkrj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso5946965e9.3
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769393; x=1798374193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEOdSExaQSck2NRrtnWexYPVWtRsiduJ0NYoptftZPs=;
        b=wnb/MkrjIf3KIpSAGc0eAOW4ZN9xIuj1h9+oFJQYQUlYg1JDF3EvO+kS6IcBb/uIqj
         w/E+U+XQ0zG7zF+rMdkbEifvCZsws+bfSItTShQa1nSY4HfBVzZt3y8vrnL3cUFeQKNT
         mr8KauLvznNywnRB+XNGPhDTCW0CRtX0S18/zAZaialmGjmUGu0Quxq/GMKQxG6bp+mJ
         glwjSi2mVYsANu0v50iFsjQUTeVN0TkVmEO8PU8za43TII2Y9vg7TcpDjsvm8oIY2S26
         /g9wg5F3HyPst67r1csg1hMn03hANve2wBPtsrpxeb4Y7cOMksbLTBZYPjRQ9KkT1K9/
         a8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769393; x=1798374193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEOdSExaQSck2NRrtnWexYPVWtRsiduJ0NYoptftZPs=;
        b=zYevY8QxQAFcmpyNW1s0smneA/hVgy2dlTn+P+PE0AMLu+JeJtcJ9LJHCLHGS3H+BJ
         S51xcVg+TwOM/rh1B7JrSYelWxf6U0iy26N40urAnjuT/8izaeXwOMYVNj/1wcluQY1Y
         4Oy/xnKEBTBRjBxfCZMW/1PiXk2k/EtcoCu9jA2fDYGqKbqOq0vtRGL9jU+14AVyyKUT
         n/iTuYE3KxQ9UIU7Yyz1pRGDiuzkZzg500135Nc9EsylWhp83tAngQWtYx9vrJjv5F9u
         srorgp48jsm475OpgBYQwDy9qG/IkbzmNcM/qiZTzRJlmhiEKmV2FE4mWT+uquRL69p7
         CAbg==
X-Gm-Message-State: AB4q+uEYk3oiHvpyPCA74WgZoSgne0E4E9WYR2/FH6sevygQkMfbYaBH
	UMsHI3iiNunNa7z/wfQ7pKAHJ6K0dJWTZfS0J0yBjsoeiH56pJxtt4YJT83fVnxq
X-Gm-Gg: AZFdTZdv7hMKhNhI+9Cb6j9oqfjBSdrM3PN6ULigRPG4aiEQnKdvCAEZs4Z61VLuDIv
	/ME08okR4lnJjd/0ptD4Y5GV6tXb169M2LtmZTF1UEIqVPh7OQNwE/cje4e47/y4iUqtba4yInr
	6Bj6+tKQyXgapA9AM/DebW4+OanhukhEtXu4ZjtOJzLX2xU8UhIgXYqDr2Ir1wtJDeb1e8YcD4I
	x2Z32XtUclIaPoSHTnNFQukpKhz8wtQxOcJISc9TzhSjgDuq7PjxINQnK9eTM/GAdlzfCrWK39H
	XTKjIu333SSWJY0JwGenuTWhfycldX4cXA0mcnn/FuYlJ+obdkncPwbUwDQqYrhBEXqcU4v8prY
	9Ii6vHEJ6alTu05qWlowaYmCA4VT81FfmOUCukNNvXSmqa16o+2X4jRuw35BXtmQdTjH+6+v+qu
	fYhlbgLUoETWo5uT6ADatl/D9BpfzF54I0qHX/1yj9LVuJvohTU90gjaBWoloBy7ytIZsiAY8Cz
	5RolS5EoJbniSYyIUUnHz3ytGWGkIhhXmYkAiDrm3aBpxZ8fnIORV80W5fvRE/PQX/PXbFtT6xZ
	E4eRWYgSGu8a032wYRUWUop07v8GG3Ith8ZC6FYQ+QwHs+MdWSKaVZoDPCTSQOsaWrjOkC+e
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdb2571d42mr66985925e9.29.1797769392880;
        Sun, 20 Dec 2026 04:23:12 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:12 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:24 +0200
Subject: [PATCH v7 10/10] iio: adc: at91_adc: convert to device-managed
 resources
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
Message-Id: <20261220-at91-adc-v7-v7-10-9ef936d4e3d9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=7877;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=pxPtaMoJpRynLwidAG+98wu1otGbW06fVnjM6Q9whTQ=;
 b=fdJ1BzUbRe7IVTQ7NnSl1tVByyQeKemhGR8eCzoXdmM6qg7lZc2CyOXGpI1HWtZuRg1q6paoH
 Mx3S97fjhGVB7w3hNZUsf1wQiKu0Eb3xfSAmkYVFDdtQsGJrh4gA9rW
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert the driver to device-managed APIs so that all resources are
released automatically on probe failure and driver detach, which removes
the manual unwinding on the error paths and at91_adc_remove().

The triggers are now only directly referred to in probe(), so drop the
trigger array from struct at91_adc_state together with the helpers that
only existed to manage it, and replace the buffer setup and teardown
wrappers with devm_iio_triggered_buffer_setup().

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 188 +++++++++------------------------------------
 1 file changed, 35 insertions(+), 153 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 8751de76c339..6f4accf28b9d 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -229,8 +229,7 @@ struct at91_adc_state {
 	u32			startup_time;
 	u8			sample_hold_time;
 	bool			sleep_mode;
-	struct iio_trigger	**trig;
-	struct iio_trigger	*cur_trig;	/* last enabled of trig[] */
+	struct iio_trigger	*cur_trig;	/* last enabled trigger */
 	bool			use_external;
 	u32			vref_mv;
 	u32			res;		/* resolution used for conversions */
@@ -608,95 +607,6 @@ static const struct iio_trigger_ops at91_adc_trigger_ops = {
 	.set_trigger_state = &at91_adc_configure_trigger,
 };
 
-static struct iio_trigger *at91_adc_allocate_trigger(struct iio_dev *idev,
-						     const struct at91_adc_trigger *trigger)
-{
-	struct iio_trigger *trig;
-	int ret;
-
-	trig = iio_trigger_alloc(idev->dev.parent, "%s-dev%d-%s", idev->name,
-				 iio_device_id(idev), trigger->name);
-	if (trig == NULL)
-		return NULL;
-
-	iio_trigger_set_drvdata(trig, idev);
-	trig->ops = &at91_adc_trigger_ops;
-
-	ret = iio_trigger_register(trig);
-	if (ret) {
-		iio_trigger_free(trig);
-		return NULL;
-	}
-
-	return trig;
-}
-
-static int at91_adc_trigger_init(struct iio_dev *idev)
-{
-	struct at91_adc_state *st = iio_priv(idev);
-	int i, ret;
-
-	st->trig = devm_kzalloc_objs(&idev->dev, *st->trig,
-				     st->caps->trigger_number);
-
-	if (st->trig == NULL) {
-		ret = -ENOMEM;
-		goto error_ret;
-	}
-
-	for (i = 0; i < st->caps->trigger_number; i++) {
-		if (st->caps->triggers[i].is_external && !(st->use_external))
-			continue;
-
-		st->trig[i] = at91_adc_allocate_trigger(idev,
-							st->caps->triggers + i);
-		if (st->trig[i] == NULL) {
-			dev_err(&idev->dev,
-				"Could not allocate trigger %d\n", i);
-			ret = -ENOMEM;
-			goto error_trigger;
-		}
-	}
-
-	return 0;
-
-error_trigger:
-	for (i--; i >= 0; i--) {
-		if (!st->trig[i])
-			continue;
-
-		iio_trigger_unregister(st->trig[i]);
-		iio_trigger_free(st->trig[i]);
-	}
-error_ret:
-	return ret;
-}
-
-static void at91_adc_trigger_remove(struct iio_dev *idev)
-{
-	struct at91_adc_state *st = iio_priv(idev);
-	int i;
-
-	for (i = 0; i < st->caps->trigger_number; i++) {
-		if (!st->trig[i])
-			continue;
-
-		iio_trigger_unregister(st->trig[i]);
-		iio_trigger_free(st->trig[i]);
-	}
-}
-
-static int at91_adc_buffer_init(struct iio_dev *idev)
-{
-	return iio_triggered_buffer_setup(idev, &iio_pollfunc_store_time,
-		&at91_adc_trigger_handler, NULL);
-}
-
-static void at91_adc_buffer_remove(struct iio_dev *idev)
-{
-	iio_triggered_buffer_cleanup(idev);
-}
-
 static int at91_adc_read_raw(struct iio_dev *idev,
 			     struct iio_chan_spec const *chan,
 			     int *val, int *val2, long mask)
@@ -938,17 +848,13 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
-	int ret;
 
-	input = input_allocate_device();
-	if (!input) {
-		dev_err(&idev->dev, "Failed to allocate TS device!\n");
+	input = devm_input_allocate_device(dev);
+	if (!input)
 		return -ENOMEM;
-	}
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -962,12 +868,9 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 				     0, 0);
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
-		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(dev,
-				"This touchscreen controller only support 4 wires\n");
-			ret = -EINVAL;
-			goto err;
-		}
+		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE)
+			return dev_err_probe(dev, -EINVAL,
+					     "This touchscreen controller only support 4 wires\n");
 
 		input_set_abs_params(input, ABS_X, 0, (1 << MAX_RLPOS_BITS) - 1,
 				     0, 0);
@@ -978,20 +881,7 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 	st->ts_input = input;
 	input_set_drvdata(input, st);
 
-	ret = input_register_device(input);
-	if (ret)
-		goto err;
-
-	return ret;
-
-err:
-	input_free_device(input);
-	return ret;
-}
-
-static void at91_ts_unregister(struct at91_adc_state *st)
-{
-	input_unregister_device(st->ts_input);
+	return input_register_device(input);
 }
 
 static int at91_adc_probe(struct platform_device *pdev)
@@ -1155,16 +1045,34 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 * trigger for classic adc.
 	 */
 	if (!st->touchscreen_type) {
-		ret = at91_adc_buffer_init(idev);
-		if (ret < 0)
+		ret = devm_iio_triggered_buffer_setup(dev, idev,
+						      &iio_pollfunc_store_time,
+						      &at91_adc_trigger_handler,
+						      NULL);
+		if (ret)
 			return dev_err_probe(dev, ret,
 					     "Couldn't initialize the buffer.\n");
 
-		ret = at91_adc_trigger_init(idev);
-		if (ret < 0) {
-			dev_err(dev, "Couldn't setup the triggers.\n");
-			at91_adc_buffer_remove(idev);
-			return ret;
+		for (unsigned int i = 0; i < st->caps->trigger_number; i++) {
+			struct iio_trigger *trig;
+
+			if (st->caps->triggers[i].is_external && !st->use_external)
+				continue;
+
+			trig = devm_iio_trigger_alloc(dev, "%s-dev%d-%s",
+						      idev->name,
+						      iio_device_id(idev),
+						      st->caps->triggers[i].name);
+			if (!trig)
+				return -ENOMEM;
+
+			iio_trigger_set_drvdata(trig, idev);
+			trig->ops = &at91_adc_trigger_ops;
+
+			ret = devm_iio_trigger_register(dev, trig);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "Couldn't register trigger %u.\n", i);
 		}
 	} else {
 		ret = at91_ts_register(idev, dev);
@@ -1174,36 +1082,11 @@ static int at91_adc_probe(struct platform_device *pdev)
 		at91_ts_hw_init(idev, adc_clk_khz);
 	}
 
-	ret = iio_device_register(idev);
-	if (ret < 0) {
-		dev_err(dev, "Couldn't register the device.\n");
-		goto error_iio_device_register;
-	}
+	ret = devm_iio_device_register(dev, idev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Couldn't register the device.\n");
 
 	return 0;
-
-error_iio_device_register:
-	if (!st->touchscreen_type) {
-		at91_adc_trigger_remove(idev);
-		at91_adc_buffer_remove(idev);
-	} else {
-		at91_ts_unregister(st);
-	}
-	return ret;
-}
-
-static void at91_adc_remove(struct platform_device *pdev)
-{
-	struct iio_dev *idev = platform_get_drvdata(pdev);
-	struct at91_adc_state *st = iio_priv(idev);
-
-	iio_device_unregister(idev);
-	if (!st->touchscreen_type) {
-		at91_adc_trigger_remove(idev);
-		at91_adc_buffer_remove(idev);
-	} else {
-		at91_ts_unregister(st);
-	}
 }
 
 static int at91_adc_suspend(struct device *dev)
@@ -1353,7 +1236,6 @@ MODULE_DEVICE_TABLE(of, at91_adc_dt_ids);
 
 static struct platform_driver at91_adc_driver = {
 	.probe = at91_adc_probe,
-	.remove = at91_adc_remove,
 	.driver = {
 		   .name = DRIVER_NAME,
 		   .of_match_table = at91_adc_dt_ids,

-- 
2.56.1

