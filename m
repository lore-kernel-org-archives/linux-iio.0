Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319228;
	b=WcC6VIjo7bkWelTSHlhvrsoMD1k1Z6XPs3l3Pvfm9i6C34BINbQaYHNTqny9d4wc0Nhx
	 B4leM1YS59itULZazEh/tV8kyGUG7vcZ3Sh78Y9dB9pLVRHbThe/nkoEyScx1LZd+tRkQ
	 tGL8anfi2bRomiB+EwttpJsVFGnZTAL3xgUwusY4n257wxiFEzY7TgSrMhovpC4Gj+3f4
	 +J8WMwMFCTQvZXIRVhejpLvPKwt+CywfP5mIVtuIlStgDNwX6ZY4ZqE3sduTRxroUVFOS
	 9QkrJgyfdVk2OVsI7KQDuaL2UM4/go7fOGqTqK90v10CRKEDiL6tjsM00YoLJt8NXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
	b=L8pTBIPSOjMUw0it+hdY6OyY6PbIMInaIxdNKaRc3WlpyBZXRLgVsCEmWk7VUCvn/Le5
	 6qjflG2aBZK2U5zuNBpg4AZyzCh6UrDrn3vzouOZT8EIiXER1mmi5eelsCjt9evnyWdXK
	 94Sg2+yI+fBw/God4K55ruoZSNw2FzTzsaN8YLS3Xe0wTrwz3CBHHi3/eT9Mu8BDtCDBd
	 9YWxZsjvcOuvBEmNY/QtEFBw6oQn4ClpF92dBotf2CCmRVU0Rrpx3efu16jDEeeh6yOIu
	 q3bx1S3W2y9v7pgSin3iVrRVFSx9JPNHO1/Acq1NR2JwaSi8oi/dBl2ZJpUkoCNgwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePPxLYpm;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C160A2611
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618C160A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePPxLYpm
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so194295e9.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319226; x=1796924026; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
        b=ePPxLYpmLbaA1hItotiZwJXuWUFZSRLw+laMOpRSXvvh8WkbeCQ6Hw8wM+dBCOONAR
         FyzMOVsGYDSdASlfYaPj/eKGZoqRovfgO32MLTRDX5R8+4ek1Awb8Dpb5Q8SJdlHUD6U
         wgAGfGsj3UjdYLg/XjhebTRD9R5i/DMfej/0esJA5m0F7IvAWRwpR8uIZmwhPyyLVPjj
         lLSF7+IYE60tnr07TKWlwZdogNY9SHOPjQ122nrsiwG95u92cAa7TNCRhUDLayf5wCIN
         4amp9Ex0C0fxtvUN1jNOkFUbP7xhJgUXEJFW1yFw0SDphO634WSQHh5UT7Ob28Lgdui1
         JrmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319226; x=1796924026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUMyOfFJv8vskpAdzhWUbUIJQQQwiGuO6BIWdPZ743k=;
        b=rom5y5skmbFqYugJooXeatGvrPTKaWPL4JKjejA/BFeVeqPtROKLgGiDjY4ycEUjvM
         wofAQFWuNJBaZR/scV9BeBRh4G7/AkC8sOlgROS3EkPse6LQhBXeEKEMmBOf5Rb4vwjr
         biXA8WGKUdQduG6VPdXMksagt4TeL32RYW8RJQ/0DN2WA3vCq1Ydx3+aVsW3cy5Zu7sc
         IKMAgcxIhK0ILCxBIJ13NzAvqQab0eBpw1NlUQavB+xtN0dNTnJT085qkvKaoPiKkD3B
         Ydr0V2SI/E0MHp5bZqhS7X/gPbiQ/Bbj8myl3ctOhcg+EoySJh8sGeEErXzIsnNhBewF
         BEXg==
X-Gm-Message-State: APuU4Z8Y0dalibQoAwaHTqKA0X+wlByknvLIEKcx8pnVrPRqzFmU8cZ8
	RWDw+2wSfsl04gdU71LigzPs+RU1HASyNUu6Ra2nF9aaMnpoSQGp6f8a
X-Gm-Gg: AZFdTZezBzGC4LGXFwSTO09I42GmYeqJ6p4dWMyW6q3vCJ4dyio9Sf3Va6fJRwo7cwf
	WbPHhC9HNKWlRELurxLEED6HNPZqI0ETeO62lDxlLNg5udf2LcHAL9c0DbZIWsQDlXbCETzXEly
	YIVjEAgNMluRkavcpyMhd+J4Fm8tMPcwzqMMf6JzRE9t6FIUE5FSJzufytOSO0HuwJJ/Cw+IWvr
	JXbpOiL3krok/JebM9DPpi08CnE+dVdFC9JvJnJ+1mwE5uJRwfQXn2pLiafK+lS4B/GAX6aJAD7
	rm2SYEP7l07zJpdOa5LFo+Oym3p1sy88zfEGzh1+/03wQeyyE3Uh206Y6eLS169Hj0yb6YRqkq8
	1CdUlUGuQk4NfPXfLPY3tDFmWf+lGn610FXtTEdRZzG59eKuxgMOiznce7Yqu+8wUIrBlmS+oCr
	g/DTNuO5w7GmKZQlc6k14XJJtphnLy5xMdPZmflzBEY5Fzx99tPXWmgl2djwNlwxC1T7oUOBs2Q
	TO39llrbkL+BeM3lyvOn3X9oqPSWdKI4x3dpIQus2f9q1kNx0wV1npEYh9W7JtKEM47u1lcYxLt
	+4ATdnev7P9SSe5us7WuaWa+Sm0lNvgS1C82US73Z0bEGQVV/Zdk
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr1000040815e9.8.1796319225780;
        Thu, 03 Dec 2026 09:33:45 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:45 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:12 +0200
Subject: [PATCH v6 8/8] iio: adc: at91_adc: convert to device-managed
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
Message-Id: <20261203-at91-adc-v6-v6-8-bfa754299f54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=7871;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=ZRxMbh1Ka+Du6V6V5H6Pdx2KeUAdlTcgxhHmYYuSBn4=;
 b=8YBDtqtxefaJmzJb4x1Q4b12fem0xszLMVJS7sZxHk7Mu75LDX2vGongE1kx2AeKiEoi76kEP
 fE/ZUkplVkJCSrPpIBw+WfZhiXc7iSynK2foOS7ZViYOsJkTOUvlmqn
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Convert the driver to device-managed APIs so that all resources are
freed automatically on probe failure or driver detach.

Includes dropping redundant error messages and helpers.
The triggers are now only directly referred to in probe() so drop the
pointers from struct at91_adc_state.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 195 ++++++++-------------------------------------
 1 file changed, 34 insertions(+), 161 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index ed3431b17ad8..6c1a09c4d9f2 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -229,7 +229,6 @@ struct at91_adc_state {
 	u32			startup_time;
 	u8			sample_hold_time;
 	bool			sleep_mode;
-	struct iio_trigger	**trig;
 	bool			use_external;
 	u32			vref_mv;
 	u32			res;		/* resolution used for conversions */
@@ -606,104 +605,6 @@ static const struct iio_trigger_ops at91_adc_trigger_ops = {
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
-	st->trig = devm_kcalloc(&idev->dev,
-				st->caps->trigger_number, sizeof(*st->trig),
-				GFP_KERNEL);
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
-		/*
-		 * iio_trigger_unregister() is intentionally not NULL-aware so
-		 * unregistering an unallocated trigger fails loudly.
-		 */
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
-		/*
-		 * iio_trigger_unregister() is intentionally not NULL-aware so
-		 * unregistering an unallocated trigger fails loudly.
-		 */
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
@@ -944,17 +845,13 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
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
 
@@ -968,12 +865,9 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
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
@@ -984,20 +878,7 @@ static int at91_ts_register(struct iio_dev *idev, struct device *dev)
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
@@ -1161,16 +1042,34 @@ static int at91_adc_probe(struct platform_device *pdev)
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
@@ -1180,36 +1079,11 @@ static int at91_adc_probe(struct platform_device *pdev)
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
@@ -1359,7 +1233,6 @@ MODULE_DEVICE_TABLE(of, at91_adc_dt_ids);
 
 static struct platform_driver at91_adc_driver = {
 	.probe = at91_adc_probe,
-	.remove = at91_adc_remove,
 	.driver = {
 		   .name = DRIVER_NAME,
 		   .of_match_table = at91_adc_dt_ids,

-- 
2.56.0

