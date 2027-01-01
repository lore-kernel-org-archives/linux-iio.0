Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823559;
	b=w7bb6IOb8YTLUM4qaU8HFESYQ2Huy+KrdG9jQ0Z/BpsVtj2XgveBxo9C8Gk59wyApqsX
	 CRf8wIKXwCf7LLc419N8VAx+3PD/2oBB+zi5+M5NYexTkLJSKre7hKymRcYPCyfwS1hwi
	 VSjpGVATQ8SdVKAAk9ZWEJuZP0EDK3pG6UXkP9YmkT1qJHmw0mH/5A+mgoJHk2ReXekm+
	 V8LWB5bJzaAxW9FKnu2twhY6y+Pghy77oMBJVHUeryrvZaMSUA4huEdfUZ1eKfmXKNX7w
	 hzUuQesqx3cM5YAQAx2JX+8MXf04PsC6xJahsdlsLIbLq6aESwmMW+xbRgmx57UNvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fbtKwGT3dwoovnLQM2orm0ggl6Pj8sTCLxczRVpwk+M=;
	b=VYvV/gT/T3W55kyhamiTrTKU+mxNDy9GRFqUuTlMtH6uW1uK+H2i3i/hze99JUDCYfDU
	 Ic9d292hdWa4MQKsDUHSfRxLzoDjYIBfCE+oTvGXw9uUMNBoYjcGm86vGGL3E3s/frPmW
	 q3c5I0uSPnkySboJYUuR+TzmvhHmVjf3t1xAGqhWbNgyb694hYDkl1VOvTUC5lo8de9wO
	 VlijwU+aAPmMcKTYagal/yHZWGh0TtjL6RfLk7sxBrljrDD6J0VchNnG0s1hk3gp1JoL4
	 5FFWogsTz17kaI2EnG7DVRuBBIuGSIAAXpX/dgLbydToGTlYHuPlHWP8+FxNBGgmpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpXIpMyl;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76563606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76563606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpXIpMyl
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so4112908a91.2
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823558; x=1799428358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fbtKwGT3dwoovnLQM2orm0ggl6Pj8sTCLxczRVpwk+M=;
        b=ZpXIpMylUS+Bw7JtjWVZr1ra36fqd8Qm9aDXXuA75zl67I3Uk2L1EHOGUnzS4L0DwE
         zyxrMb7symaj3CA7YKLz7eZ6nEgvRrSSJqDnReBFy1hKtBPDxB+XsItqu6cnZXO1eqDg
         VEXXogcYHKnrgRayHioY2BR8xURCzbb2mP2zG5Y6rC1xE8FX4JAJo/5cek+C9wueY3f9
         FGoUZWpb0EuFX0kPxsb3Wr0LjgmE8TyM8kWgERR32vnOjzslMf/15jhmCiBMehsyYhNq
         6MT5xxitpmr8+IkCnhcRX4o4TPsLksOB6YDnBm+b4HgYbb5GjiqS1q0WOjurZ90YsMaz
         Krjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823558; x=1799428358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fbtKwGT3dwoovnLQM2orm0ggl6Pj8sTCLxczRVpwk+M=;
        b=nkeH/wz3BYxZOKhmwSYkTRE6RO+nSbOrRhI9JNUYZRBvXchLuCdx3ViccglObdwdaC
         nWWOUSscNeZSnPdX5BuIl7K1AogyKo7eZNEVi8DBcs9p7PLXfcaol2RHnTW+ow0P54q0
         zcGiRBCSNc2x3m9qf1Jz3fc3Xxi13mFH9wVeOvKEoDtjtcIaeQNfX5ITcf1o7btn8u30
         /kgf8DweTYTbCoMR6MeYwz53W8CYhVevYsCiw5akqhvnfSFpttt/fI7B5VAvSU9GDmoI
         es5APbibZsmH5sVMK2CpxVSkpKD0/9/Ao/6Od8QGf4PKpB0IXPIRjl/UuTK43YedwzBf
         QHKQ==
X-Forwarded-Encrypted: i=1; AL+hErHzR2x2xDxsUG0FFbEXkJcUxoHSBwJOam3F9/Nf6n8R+aX5NxYtgxGzr8s8IDszmOxmACmDMgcp57k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWFNNntjzgWAC1g5q6FxnaxgE9oi0HgeAPyKujTJjJaa7HCo3c
	fr+OkuxlqYMm9NzGdiVAC6F4uRm/M5wDXYgFgoTWRxUK4oXWp5/iqZSw
X-Gm-Gg: AZFdTZcyFJhUnk3i3K6joLwqjzDHmOPUyKf5MBaSJWZ+gJMFDgA5ezuZrmqOIGlkX4Q
	uiKRM6VoHoNEkPSPXnqLSjFTcP8ymgWHeS3vg7FKJ44Qm8a/LIp9CVCQ8JE8QdmKJwLvhLBuhOt
	8DmDJ4RMqjJ9xp0IROQS2OCQSIPHJV4oEVh6px47WEYVwmZ5ymPM+C0jVdgzUJzqh9mr/iJ3Q0X
	gX56SgAO8bMwonqN+qP+Rm803makerhSx7E5rIfgIW+Cfgl6utnyV44KJXCG556JGR7lCuhN+qp
	MLUHCI2zCm5nhlwILbQASdzGa9amFLQKAvOcQTR5FcFU5YxwYpcuvebwGqI/kgaPkPkYK3aJy5f
	UZsAFzqbkqmghh1nql2IAytO3rhgSmSuH/8KCl1ZhXpRv4L7UPfRyylXdFTuKXvQeU4a2OQGGWb
	wpBeFVoQkhcrKn004FfV1r/px1V2CeJyAK0ab3O7HTANYDSLUbl2jhJvGA11Vwv8pSZl/kfycGh
	PO2ynV35n6JiWa38ce/Af1eI7s0+F5x3npLTBY2fJVhKy3fiS5zPixgSctNZcwskw6ED8gdNnnm
	FzhR9bchttfg+zrJBQVlwhv4BX+7gnjiSiUimdyfQWqo1uirrHVjq/FvZCKNaQ==
X-Received: by 2002:a17:90b:2b43:b0:3bc:e92c:8b7 with SMTP id 98e67ed59e1d1-3bce92c0c0bmr6729085a91.25.1798823557653;
        Fri, 01 Jan 2027 09:12:37 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm32732288a91.4.2027.01.01.09.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:37 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	crofts@kernel.org,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: humidity: hdc2010: disable automatic measurement with a devm action
Date: Fri,  1 Jan 2027 17:12:31 +0000
Message-ID: <20270101171231.1083180-1-vineet789thakran@gmail.com>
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
measurement setup error path. Drop the now unused remove() callback and
the i2c_set_clientdata() call that only served it.

While at it, use devm_mutex_init() for the lock, so that the probe does
not mix managed and unmanaged initialisation, and report the two errors
on the touched paths with dev_err() and dev_err_probe() instead of
dev_warn().

Fixes: 0115a63c9993 ("iio: humidity: Add TI HDC20x0 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v3 (Jonathan):
     - Use dev_err() when AMM cannot be disabled, and dev_err_probe() when the
       measurement setup fails.
     - Drop the now unused i2c_set_clientdata() call.
    
    Changes in v2:
     - Use devm_mutex_init() instead of mutex_init() (Joshua).
    
    v2: https://lore.kernel.org/r/20261225085417.40529-1-vineet789thakran@gmail.com
    v1: https://lore.kernel.org/r/20261213105125.235354-1-vineet789thakran@gmail.com
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    HDC2010 hardware.
    
    linux-5.10.y has no devm_mutex_init(), so that branch would need a
    manual backport.

 drivers/iio/humidity/hdc2010.c | 41 ++++++++++++++++------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/iio/humidity/hdc2010.c b/drivers/iio/humidity/hdc2010.c
index 82d68987556dc..056d48386519a 100644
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
+		dev_err(&hdc->client->dev, "Unable to restore default AMM\n");
+}
+
 static int hdc2010_probe(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev;
@@ -264,9 +272,10 @@ static int hdc2010_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
-	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
-	mutex_init(&data->lock);
+	ret = devm_mutex_init(&client->dev, &data->lock);
+	if (ret)
+		return ret;
 
 	/*
 	 * As DEVICE ID register does not differentiate between
@@ -284,6 +293,10 @@ static int hdc2010_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(&client->dev, hdc2010_disable_amm, data);
+	if (ret)
+		return ret;
+
 	/*
 	 * We enable both temp and humidity measurement.
 	 * However the measurement won't start even in AMM until triggered.
@@ -292,28 +305,13 @@ static int hdc2010_probe(struct i2c_client *client)
 		HDC2010_MEAS_TRIG;
 
 	ret = i2c_smbus_write_byte_data(client, HDC2010_REG_MEASUREMENT_CONF, tmp);
-	if (ret) {
-		dev_warn(&client->dev, "Unable to set up measurement\n");
-		if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
-			dev_warn(&client->dev, "Unable to restore default AMM\n");
-		return ret;
-	}
+	if (ret)
+		return dev_err_probe(&client->dev, ret,
+				     "Unable to set up measurement\n");
 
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
@@ -336,7 +334,6 @@ static struct i2c_driver hdc2010_driver = {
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

