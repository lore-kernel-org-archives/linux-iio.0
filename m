Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317776;
	b=Y+BcuMw3VLtXvqmRu+9sXrEgWv1bO5ex5Oc5WMGJHyunjFZki4CrxFayQEDyTKtQhVj4
	 Wk4HOnjEwOjc7t25AzYcPYDYpYxBvnyn/n2Gmf5eExgn2ECCLA94qDA2yT9ofILNJxe9y
	 0Y3taXYOZovMEysE/F/H2HUDxnGPxFUnWMehNOOJRXgDTsqR3Ys8W0hsaskmiYBFSquN9
	 8JFqpqUX+AY/Y4oMBHuhfhALPX5o1/y1aiGyuZYj3toktmC8ykGCBtHrzb8P3UFe4xthk
	 J5JCWD68RH4eDUWX7/KEvoxKycxkdX4G4eGBsHcQkDfjPy/n0pcdtqraqphcir8PD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m51NEkO3Lc0ITZtx15T3sNhWr1uhduSeGEc2PSUsFzs=;
	b=b30i2xjEJgpALNB/C7/8IfWlbbHaOJNWVO01fDHQzM5diFh/FpaleMoLBmvzcdzikz6W
	 D0Vegy3fTjEvfHv78PqbH19gyzCPXxnE8GwP03KIazVE4d3ZhUtUqWuyNdQf5s+eqKXeB
	 YhZmDzhdW6PSLi9SDzATe+Z7r9xZLVuMi2rAMG1xm9Dd8RJI5vs7/VsDPbhZhyJaq3DqR
	 OcKEFEcF52TqVOOpFwOk3s+UyCD8LWELKNsr2WidDn64entoV4Ruy2GhwOfzXZ8kH1kEX
	 +a56i3nNntvy4dP4V2VdD8hQ02Sv1Gdsswlj29Fsez5NEodaH9e1M1ug6XGKiUlcpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4CaJYzB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3FA606A32C
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3FA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4CaJYzB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so589783eec.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 09:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317775; x=1796922575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m51NEkO3Lc0ITZtx15T3sNhWr1uhduSeGEc2PSUsFzs=;
        b=x4CaJYzB0oPID5xoJtMKrGkZVnVo7nSN5kQP9ofg5KGSiD8Avrgpd7mfCCmx0557V2
         1JyzvfHYCAb6nvAxo+pgn7QuJvmDuB7zZbA92CJhvB1d6hLEonYZ1wl4INU4I3dv0N2T
         XTW9aqbRdq9PbXUwSvlzc7L8sGvpbOztPcHFkzEm+yEBdWeYv1+9fvjklXJ+vjQ/eWGl
         IFNc8UcOCev4FIrp90P/hWFt+JONJ+tMBuPDLsGv1GiD80RZVp11ovAv6Fn5a9doKrzY
         pIio+nhQ+0vc57RGuMGxK5TYhjxh/I3JZ2SxU3goshTwz5Z4ttAjK0x1rJ2OAANestK7
         l/fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317775; x=1796922575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m51NEkO3Lc0ITZtx15T3sNhWr1uhduSeGEc2PSUsFzs=;
        b=BTaJhl0jPs8KTU1jIwwj19gsb9BP6KWMuc3N4HLiDQivlXaXtuCgAMqZhr1EIYB+uJ
         UOAFQjR+QIF/NcdwuHapaYbkr91JnFZv+uDXXLRnXE4zKnvkiGCJdL1ZnxS6pSH7XfQ7
         1Bfkm9kYEME+L3ame+Krdy1eqOdnTgevwv+sfQy3ZxMM1eizYcnvnBEbX2n1utApR1W7
         vCkadqu+iXw0CW5wtEgPev81AgnqV6GaBGIeJqNexkSS/q7+zGI8hRtFAvNkV7venOTB
         nAEvKl08qytsdHFLvOR/bkZguOiOZpjs+BC6Hd1iFuPHS3B7sZcBBeBhKa1P82+rqmDu
         7tGg==
X-Gm-Message-State: APuU4Z91b6ZKgwInh3viF2YoB+ZcL7pfbj0bUnEnQqqVFtcsF/w0U77A
	y1YUGT/2GhMrgSn1qJlo08wuqYlja832agVumzmMfKZS3NU10RvIDscg
X-Gm-Gg: AZFdTZeccfq2U/PdinIjIezggpmP+NvYOi3PG4zVKUdEHT2x1Jtc6e0aKTYyOvEh8Uc
	I9tbt/lFgmHxcr0gMZQBuY0Oy8qdC/Sk24o82P1vckJvvL5uetmytTUpV94ljaSSABoCS1/RawL
	AL8MlAzJ9beIbcZ3yvKKqABiEpJ7PYrlOq/LQMXtJ/Q/yLcT5qgToJ3cugxpA8uZpNelhSbOGmV
	BHO3NpsrWYICDnPYowBUFBUoPT6tAW3PGBIkf3wKvK/a/oaIXxlAA/ToA+AtNv0+c5nqzXfiOsp
	uRAnQCydf4q9JJXOGnZ5iX5hN+X1bvrwvdSX2bYJDkG48TVowh6a2DcV83t3v9gSTtN/FQVdTzI
	/R6JGnoo0E2kLErMCQED9ie7TpmPeIyduXx//7PNjOqSRpQW/JNgiLw0IdYe1ZWX/D2UKfF0Ciy
	lEs7eTKWvR7g6rTRIH9HumAHML59RgUxaPgQgE+12JgYAUIEqxsGRn6plBrAy37eXacAXIEJ4J9
	chfQs2oS9sn0vg6OhQfgzNQK2YkrigrzBMZ3roTtlldqO0fYPYwu13N7yuGgq/VbfPyVShQhf6Q
	dTP0C22CfohrfDZpVdBRXmyOjGUf0xF8pqyxke9R
X-Received: by 2002:a05:7301:1506:b0:386:a554:1074 with SMTP id 5a478bee46e88-386a554157emr39216513eec.25.1796317775134;
        Thu, 03 Dec 2026 09:09:35 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3874af8e2b5sm3564145eec.7.2026.12.03.09.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:09:34 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] iio: light: tsl4531: Use device-managed cleanup in probe
Date: Thu,  3 Dec 2026 17:09:00 +0000
Message-ID: <20261203170900.161939-1-vineet789thakran@gmail.com>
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

The sensor is switched to normal mode during probe, but if a later step
fails (writing the config register or registering the IIO device), probe
returns an error and the sensor is left powered on, because remove() is
not called for a failed probe.

Register a devm action that powers down the sensor right after it is
enabled, and use devm_iio_device_register(). This also lets the driver
drop its remove() callback and the now unused i2c_set_clientdata() call,
while keeping the same teardown order: unregister first, then power down.

Compile-tested only; no hardware available.

Fixes: aab9ba7eb263 ("iio: Add tsl4531 ambient light sensor driver")
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    v2:
    - Use a local struct device *dev in probe() (Andy)
    - Link to v1: https://lore.kernel.org/linux-iio/20261201162217.111071-1-vineet789thakran@gmail.com/

 drivers/iio/light/tsl4531.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/light/tsl4531.c b/drivers/iio/light/tsl4531.c
index 2f91ed8a9876..d0d178c9469c 100644
--- a/drivers/iio/light/tsl4531.c
+++ b/drivers/iio/light/tsl4531.c
@@ -160,24 +160,35 @@ static int tsl4531_check_id(struct i2c_client *client)
 	}
 }
 
+static int tsl4531_powerdown(struct i2c_client *client)
+{
+	return i2c_smbus_write_byte_data(client, TSL4531_CONTROL,
+		TSL4531_MODE_POWERDOWN);
+}
+
+static void tsl4531_powerdown_action(void *client)
+{
+	tsl4531_powerdown(client);
+}
+
 static int tsl4531_probe(struct i2c_client *client)
 {
+	struct device *dev = &client->dev;
 	struct tsl4531_data *data;
 	struct iio_dev *indio_dev;
 	int ret;
 
-	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
-	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
 	mutex_init(&data->lock);
 
 	ret = tsl4531_check_id(client);
 	if (ret) {
-		dev_err(&client->dev, "no TSL4531 sensor\n");
+		dev_err(dev, "no TSL4531 sensor\n");
 		return ret;
 	}
 
@@ -186,6 +197,10 @@ static int tsl4531_probe(struct i2c_client *client)
 	if (ret < 0)
 		return ret;
 
+	ret = devm_add_action_or_reset(dev, tsl4531_powerdown_action, client);
+	if (ret)
+		return ret;
+
 	ret = i2c_smbus_write_byte_data(data->client, TSL4531_CONFIG,
 		TSL4531_TCNTRL_400MS);
 	if (ret < 0)
@@ -197,19 +212,7 @@ static int tsl4531_probe(struct i2c_client *client)
 	indio_dev->name = TSL4531_DRV_NAME;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
-	return iio_device_register(indio_dev);
-}
-
-static int tsl4531_powerdown(struct i2c_client *client)
-{
-	return i2c_smbus_write_byte_data(client, TSL4531_CONTROL,
-		TSL4531_MODE_POWERDOWN);
-}
-
-static void tsl4531_remove(struct i2c_client *client)
-{
-	iio_device_unregister(i2c_get_clientdata(client));
-	tsl4531_powerdown(client);
+	return devm_iio_device_register(dev, indio_dev);
 }
 
 static int tsl4531_suspend(struct device *dev)
@@ -238,7 +241,6 @@ static struct i2c_driver tsl4531_driver = {
 		.pm	= pm_sleep_ptr(&tsl4531_pm_ops),
 	},
 	.probe = tsl4531_probe,
-	.remove = tsl4531_remove,
 	.id_table = tsl4531_id,
 };
 
-- 
2.43.0

