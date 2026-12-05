Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464937;
	b=cI9RgR9IRnNevQ4A1UpexgizdxZadRH4uAosZOM0wquclw5Gunk4Ed111k9i+jtaojh3
	 Og83AmK/a2pqdsLb8ljCCGpTXqCuXv3KnEcmcXruYi4e7o2oPXxi5sj+lqVEk4jOQjisi
	 ile4q2wWceYhvRnP4YsBLMmiS1o4mdH0G2H5xpunDXfr13vKap8gxgDR0TcYurDftqV7C
	 7ZMv3yP3EXYxHQUudm3B6WRJDuZ+Kb3XObnCekkH5ZZ9E5qtx+o4AVi09h1+m2kYs6neU
	 4KtcceCNS4pjY+Rzu0ENLjNZX3Dsa4/inUz3qwkrGyIZUwgDt2YJ3/uMul/1QBiIiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hswCjAs5YDZSIWwWZe1KFbLcAC89bk7f0g5QE+DaZ90=;
	b=NQkaSSvy+WQJVyvca3n0XZN9VO+KTbDVBTKGBo1f0cFt8QoRlrvAaSM1ODdUlMEfhLqv
	 WGvl8n9m5hjrS6aFGQz4rci3J9VM2LNShxnmXGZ8TaMdlwQiKv6zQ4GVP0C29iPN/r+tl
	 636z1Z2iXZPEoYZ3hApl6q5p7ruEzPu36dly9zMWJNRw6oKrUj5poVWr4mn0rXaoRXeCA
	 gwGfSpb+EdMV0RB6QT+Y0bYysqCvHclhwHBP2cQHOeAXvYeQtaIJqv/PrNP6M4uv1KK7l
	 RPp2NqNN362bOOUkKmobQawf7C6xDmppqq/bJfs4AN1YYgIWdXKUYDirdI9b8e16zBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPkPX+ql;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A6B606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 10:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A6B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPkPX+ql
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so2323045c88.0
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 02:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464936; x=1797069736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hswCjAs5YDZSIWwWZe1KFbLcAC89bk7f0g5QE+DaZ90=;
        b=sPkPX+qlgNUNv9Ia4xZA/Ssn4J7iHlBeIvxkzFe1c7FKUcGwVmaSbhY8wY2/9lKDtC
         /BOXD9EINLc48nwGNjbMnv3nvjLEYe7RrBIVTXYbyvco+LhEqnV+6i4jy1eiyjpn9S66
         +NIeknxmi4gxJ73e3JcKyAQrykQfnrJQ3kIHAWO35MLV/IJsUcet2Y1wpgOr0HwZ8W1+
         IrJJixwRKaIebFP32+5dXnGOanSmCRvSrF8z4GYvCKuBXwEbkpNM8icXJ5M+JNeZHblV
         Ewco6JzhB5bxy4EP6/MLaSdTdPX9IxWwE/5VgMVIhj6z19bCarxhvYk9Iwo0GVx73un5
         OhQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464936; x=1797069736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hswCjAs5YDZSIWwWZe1KFbLcAC89bk7f0g5QE+DaZ90=;
        b=kmO/vQ4RkIrQO6uVaNou38dqljeoCyXSR62yCUOmY3z8hE+POTUFnUhBDbY/s9HTKT
         Gnpfusm41g9ZDLnN1nTAzaIIYDgDC7h4CoiCxGmbyuBOIH1p93+BNPqhq6mkw9+mWx5v
         mQpdbVyHHcAZ9cRncu6p5gM0q1zkw0azLNTh0q7WcvsOp03Jfuj2j4oePyn/kl7WOqse
         tNLVDgK2Y3bzxH46Z5HKE8OPHZC2L+K+dStdqIrMI99ao22hUfymukxvMx5ttnoeSYuH
         t3h2gj88Wpm/CVLRsMNZFfn44jDkioNx7RR4jefh6kFRdQkBkGJ5GZgeoDKx4WXhSZHe
         CoEQ==
X-Gm-Message-State: AB4q+uHnvEt+wMhEPMv8/9I9AoyD50MLRcBWsHHEJhwJP4nDwVffF7+z
	wZEsmsj7E4D5BdmlYGJnBxmE+Q6/c1Lor+nH6ZjcN3ZSWhe3UZ/GsdLa
X-Gm-Gg: AZFdTZd91gmO35ZsJeJRsexdT/1nYdB7eZiv196Kwjk658S+ib0t4ZBj7HEH1Rb1kvL
	59GKq156QlIJ57UhhE/C7fs2jrmQQiboowAxy0NU+O63K6fG5Sn4VFaSbcrhJqSM1azEHINC7Vw
	ORdoeztWmo1amC2lETKkYBCPItoMHWK6A3cJ+NsHWbxwfHrxWLQ4aZ1BMcSSqfB66fbp5Cpl/1B
	8+hKi7gsYyTcFvr819WB/KfzclJzdd0/Y76TAYdUET3rAikPDc+TFYRsi96cdd1uV0ET0pUoA8Q
	GXYhcCBxbVKcvl0Ju2jqbmcGZM7wgnGOCwBaVh8GAeCYQg5/qamSS6+V63/KB9yMjM+Ru+/egOe
	XdjhF4dU5JvxNP93bwu6ieX53K67JhTFRHFXVNw7RU0JQSJzQ6SeUS+0Ge7LKfjQhfg7T+YzdWw
	UQK/ppMqmCuVHrOTv9ZHXRpRscvcBJicCvwuhNBrJqu/1m62HKfUKg1D1sgsCmLnqNRcfcfUpXL
	d1JQVs+P45p+SkZe97rdU9wxINSTncoS4iK5vhrEyntPXBqVDmWDW2YK0bE0V25AlaQwQOoDXGl
	ktVkkFVYJpx8djMNbTZJ39mHQwzTmkrB9UxiUZ87
X-Received: by 2002:a05:7301:d811:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-38751e4df27mr4223488eec.0.1796464935774;
        Sat, 05 Dec 2026 02:02:15 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16179884eec.29.2026.12.05.02.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:02:15 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v3] iio: light: tsl4531: Use device-managed cleanup in probe
Date: Sat,  5 Dec 2026 10:01:46 +0000
Message-ID: <20261205100146.51608-1-vineet789thakran@gmail.com>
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

Fixes: aab9ba7eb263 ("iio: Add tsl4531 ambient light sensor driver")
Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only; no hardware available.
    
    v3:
    - Use the local struct device *dev only in the lines added by this
      patch; leave the existing &client->dev uses untouched (Andy)
    - Move the compile-tested note below the --- line (Andy)
    - Add Arnav's Reviewed-by from v1
    - Link to v2: https://lore.kernel.org/linux-iio/20261203170900.161939-1-vineet789thakran@gmail.com/
    
    v2:
    - Use a local struct device *dev in probe() (Andy)
    - Link to v1: https://lore.kernel.org/linux-iio/20261201162217.111071-1-vineet789thakran@gmail.com/

 drivers/iio/light/tsl4531.c | 32 +++++++++++++++++---------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/light/tsl4531.c b/drivers/iio/light/tsl4531.c
index 2f91ed8a9876..c7de208e3e54 100644
--- a/drivers/iio/light/tsl4531.c
+++ b/drivers/iio/light/tsl4531.c
@@ -160,8 +160,20 @@ static int tsl4531_check_id(struct i2c_client *client)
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
@@ -171,7 +183,6 @@ static int tsl4531_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
-	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
 	mutex_init(&data->lock);
 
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
 

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.43.0

