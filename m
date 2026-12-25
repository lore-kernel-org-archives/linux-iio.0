Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188874;
	b=n6bFJ2JqYfiR9haCPNfQol964StSWZcieVrVRH7lAFUqZSPX59RR66eynM0J20N6OcES
	 sBmjnG3ZK07e7o8gxS2gM+hCKByH2iuus+Wk3yqPfIYGPogiMCP82c9RXdnCjD0NN11wb
	 q2vdIfKo59qUueGELBXibJa8sYAk/O0CzSp8Y4KWCHFbxMbnwu7ynXgwe3OZ4zDkTiF8X
	 3LSn9LuBfhWRup3hzQDbKEt8fMIeV1KNqCNarKAFu/3YN0A9+i7RO/XIKVE4Js+RACT7H
	 Ps7czXO0+ex3Og1QB7Ni4sbuHVg++FO/Xybhlh5ad6XO/lmOWw/OGUgmrQ/9u75th3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kEGZGdsjgNVWEEeaGfWFE/T9tdQd/6KqfMV4mPuDbSg=;
	b=hniiuURFAO4tLnxH327DU4QOEDg3iXri6WVDmlCuaEZn24iXURSNeDcZcXsI4SCHInU9
	 sd9cZlyryVaRKhfNuG5FK5Ig7n9mehSkiUPZXarrtKdMM9di3VlcbllLctFf23N6Gx9ts
	 GGFaMljS6vVSREcfKApsMfMhf6b273spp1lGWp3g9rngfJTINyhaLUVGY6Z13XKmML5nb
	 rp+LxoN9iL5B3YDpl/cttfd4bSVBwf1nR/cANjze8QHq+UVnvygZqo04pMmSCmwIwtu20
	 V/oSyh9Vv209XLDZfXhBQG/XUQfZi9WZmn6F3W2MJMxwc6hmcIDHCNsiEBjOiifRILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OASNrb/+";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFBD606A31F
	for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 08:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OASNrb/+
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1039895a12.0
        for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 00:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798188874; x=1798793674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEGZGdsjgNVWEEeaGfWFE/T9tdQd/6KqfMV4mPuDbSg=;
        b=OASNrb/+fI0W25UrxtxTikkT34TTPWqAzUs8mOzzix0ba7oMxh62mMqCYRlUVF4CrY
         FCqReGko6jTD2wqZjOWqoBT+UXbeIAi5b0yTlQ8JnbonM07j/TjA7NdMPHOCec/JtwIY
         NGQsMg+clRkTIGZJ/tFmCRl5wqF+Bbz9tIjzzHq6SO0w8SOXl3Mto6DKjUJbhQhnJO+x
         JMTb0tpJ2N1LSmt0nVC3XeHHRdGPHByqhH5zirm1zIPiC9vkiYt42fVf/Bd9JtO7oDje
         Q7GzVCRBUVMCRqRKnVYF9S2UzL/3g2Am0oNQmT9BVoT4CqGcVh4toYOcze/sTcXtRd67
         j74Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188874; x=1798793674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEGZGdsjgNVWEEeaGfWFE/T9tdQd/6KqfMV4mPuDbSg=;
        b=KQq0kRbR8tiPWjDVgq7mn6uaHZkSRaTZzCaPjgloew9MqU1sOXNObQfdAiQo9TE93w
         Z0DZEy0wVza1M4js4Qq1AjQTVHehchvt7/turaurC2w02JqINxWAbLVxzmTZkCizgZcU
         Sfg4ehCOxM6YfzB1ran8cjwsK3tC9guwfFE68HCWWNgVguFWxBmDnP6pRpgtRzx+PNyj
         K1GhfvQ8HLeVIlL+MaWHbmG0SGcW73z3H9GL/7Plyr1VkNZoIZarwu6kBNWpI2GZdVt/
         pNn2cpCaiVbl/JUyFzKNs7NwNG9t66uCj5AOVO8Sj2pATSUS1GOY0BuRE1qHvTf14w3/
         aWPw==
X-Forwarded-Encrypted: i=1; AL+hErHMWX6cLLDAH9chyTvvuftdq/DHKPfUpEUQMEckQCylWHKqSXU4iMGo+U1R9jJm7Qz3OR1QCHJNDjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+M6sH3VN0UCk7ycbaX7SnPglSTAd3uxTRix4ghmcZDiYYIEub
	80TcVMJueiR8QQKJtgQy9cGUOrl6Bi3/34QALvz/dPPgH0VtXv2F/MYm
X-Gm-Gg: AZFdTZdg5UDTWJQhioCGLgouBtgJwGjiK2NcmBiVBSw6kwwDd++zQSymmuDeJn2jXWr
	PJwpBVuygsu+RJpZ5KUKMdXDMyzkygeaXaTAUfBxYdZGTpkjgkO/ZNAq06qmoKZ9rl8mfOORItg
	dW6UauWeK28WZ3Pgug1OaogunjB9pfwbUkWnFfVkUXqYwr55IhzxozOuuCk8aagC43HYF/0YYW/
	bmLn6s7+kyJgyKr5vucmHgW5ByDdSMbsX116ciobCVtHAGzk3hjkE6iJql81btG2p2l4p6H/CXU
	q9Rfw81CjBb0aYEvQ3zYByA/E01+O9tlPSRnOKnj1dnGXM/t1wLDb9HTjVpHsI7slA+2j2o69es
	Uu4uuvoPTOUfn34cex9QOc2Pjw2XoGNKhX8rUY37YDPuMDSj5UYLJxcx8BAafi+WDYAfPf8K8ec
	lD+VJwTFCLK9ZDO1OYK8lmhAv4qLxyiBIhksMSRTkC680w88gt7eFTt3lghd10aLjECxh0+ljV4
	xw2tMOK4W9P93lIbk7eb83QGytk/TEGn4Rkp1CP6XuTxX2S/X9PjDtA9EAwjo0g+/nG72ekPreo
	FXJxeGurugzOViZ/010yUaWUvdfgBQUEgRe//q48cHcCliWvLV07d584WZTSwu2Zdg==
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr9478244a91.0.1798188873726;
        Fri, 25 Dec 2026 00:54:33 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm14530764b3a.53.2026.12.25.00.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:54:33 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	crofts@kernel.org,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] iio: humidity: hdc2010: disable automatic measurement with a devm action
Date: Fri, 25 Dec 2026 08:54:17 +0000
Message-ID: <20261225085417.40529-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hdc2010_probe() enables Automatic Measurement Mode and then returns
iio_device_register() directly. If iio_device_register() fails, probe
fails with AMM still enabled, because remove() is not called for a
failed probe, and the sensor keeps converting at 5 Hz with no driver
bound.

Register a devm action that disables AMM as soon as it has been
enabled, and use devm_iio_device_register(). devm releases resources in
reverse order, so on remove the IIO device is still unregistered before
AMM is disabled, and every probe failure after AMM was enabled now
disables it too. This replaces the open-coded cleanup in the
measurement setup error path. Drop the now unused remove() callback.

While at it, use devm_mutex_init() for the lock, so that the probe does
not mix managed and unmanaged initialisation.

Fixes: 0115a63c9993 ("iio: humidity: Add TI HDC20x0 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2:
     - Use devm_mutex_init() instead of mutex_init() (Joshua).
    
    v1: https://lore.kernel.org/r/20261213105125.235354-1-vineet789thakran@gmail.com
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    HDC2010 hardware.
    
    linux-5.10.y has no devm_mutex_init(), so that branch would need a
    manual backport.

 drivers/iio/humidity/hdc2010.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/humidity/hdc2010.c b/drivers/iio/humidity/hdc2010.c
index 82d68987556dc..a1bb8f7bf2969 100644
--- a/drivers/iio/humidity/hdc2010.c
+++ b/drivers/iio/humidity/hdc2010.c
@@ -248,6 +248,14 @@ static const struct iio_info hdc2010_info = {
 	.attrs = &hdc2010_attribute_group,
 };
 
+static void hdc2010_disable_amm(void *data)
+{
+	struct hdc2010_data *hdc = data;
+
+	if (hdc2010_update_drdy_config(hdc, HDC2010_AMM, 0))
+		dev_warn(&hdc->client->dev, "Unable to restore default AMM\n");
+}
+
 static int hdc2010_probe(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev;
@@ -266,7 +274,9 @@ static int hdc2010_probe(struct i2c_client *client)
 	data = iio_priv(indio_dev);
 	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
-	mutex_init(&data->lock);
+	ret = devm_mutex_init(&client->dev, &data->lock);
+	if (ret)
+		return ret;
 
 	/*
 	 * As DEVICE ID register does not differentiate between
@@ -284,6 +294,10 @@ static int hdc2010_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(&client->dev, hdc2010_disable_amm, data);
+	if (ret)
+		return ret;
+
 	/*
 	 * We enable both temp and humidity measurement.
 	 * However the measurement won't start even in AMM until triggered.
@@ -294,26 +308,12 @@ static int hdc2010_probe(struct i2c_client *client)
 	ret = i2c_smbus_write_byte_data(client, HDC2010_REG_MEASUREMENT_CONF, tmp);
 	if (ret) {
 		dev_warn(&client->dev, "Unable to set up measurement\n");
-		if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
-			dev_warn(&client->dev, "Unable to restore default AMM\n");
 		return ret;
 	}
 
 	data->measurement_config = tmp;
 
-	return iio_device_register(indio_dev);
-}
-
-static void hdc2010_remove(struct i2c_client *client)
-{
-	struct iio_dev *indio_dev = i2c_get_clientdata(client);
-	struct hdc2010_data *data = iio_priv(indio_dev);
-
-	iio_device_unregister(indio_dev);
-
-	/* Disable Automatic Measurement Mode */
-	if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
-		dev_warn(&client->dev, "Unable to restore default AMM\n");
+	return devm_iio_device_register(&client->dev, indio_dev);
 }
 
 static const struct i2c_device_id hdc2010_id[] = {
@@ -336,7 +336,6 @@ static struct i2c_driver hdc2010_driver = {
 		.of_match_table = hdc2010_dt_ids,
 	},
 	.probe = hdc2010_probe,
-	.remove = hdc2010_remove,
 	.id_table = hdc2010_id,
 };
 module_i2c_driver(hdc2010_driver);

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

