Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142185;
	b=kYuOdOxMYkwYz2ZeijxViI+6OGKuYBacc+8xWQ83tNXQjIGQ7NlauI++KMCPqvg/iQRO
	 O73C1iLBJd2kJD+6Ir1u13muJqFTB0Fh/tr1drMmGQxFFwAF//RU0Ser7kythperfjp38
	 6cK6ENCl/CF8BU7zYD2EzGLNspZCvoY/Tm+ojlRL5FQ1snoKW1WvtLs0y9RJicV3KAwnl
	 +l8WszFyLlQZjNpTlBGJCTUUnY9oYmx35OxczrMTlcd/drnEmt3KaCCWNY3WMSYcI8ui5
	 Am2YA1KZYkSkTTT6riV9mUhAPArBS5HfyArtQ+45YNGqS0VIRUOUkSnVW6qv35dlIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zaEv28dlN8V8sWpSfkeDD5h+MVwR27JxUOh1w81yksw=;
	b=MKbOAiLT2rPDQQc/UkXI0WDueT9STYhJgP1Da2jS8abLzI8P1Dfssx23qk72NJCj/UCf
	 cTgJvXB6mOxAXxH2uKGDLqPojSZhsacuSsRrdxWF7uXlNY7TVdKcYJGfv3oKm8V1pojc3
	 lhKkf2IX0FELA3X3Xav51vGKAwWm2adFs5bBzerqPQoNisPA+EXw7Nv1GXqAhF6tNMYgL
	 2FztIHDqngMqOuMqmEdkbpQRfIlsdRs2bFKhiwnSdI0lxciZGDf89j73Sf6Fdol0jjv10
	 BfwX4DCz/gmAeTWBVdxZbPRwNssxBjeGsMzc5HkSwz6FBYSmSDleTAKkOd20nYiiaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8vBZyJJ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659DB606A322
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 16:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8vBZyJJ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c71feeeaso9390993eec.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 08:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142183; x=1796746983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zaEv28dlN8V8sWpSfkeDD5h+MVwR27JxUOh1w81yksw=;
        b=L8vBZyJJmedmfqfMkKGNUJGqClLU8Z3Zk69u0j5nr8CD+AusHh2J0TUR2yKmGPEtdl
         /aevbL3fZalxb1yf7JLsh/ep7/dAyO9L1JGexCMtQt78jorUhJDbjj9YIKAuKQBw8xHQ
         FzLo3F3hkdutVLw/jgyLQYGG7n39wQx16pG9mQXgTapXcw3OJzLUddNGcv3nD8Npjht1
         g142zLAudB2Ln7LY0ae7G8e2nJJ/ehK20sQ5nHu7vZVI5Mqqlrl1xkkwums/ateGKBVP
         RAWv3fsAuMvhuAqpAXIzwNxejGDkukffkKYItFuJp5n+aOzlNgPhbW39InQKcf9erZXu
         Zogg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142183; x=1796746983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zaEv28dlN8V8sWpSfkeDD5h+MVwR27JxUOh1w81yksw=;
        b=epF5ewJIY9TOl7+b/jAWka8mGFfx8VcIPPxar7cqerdWb4qhM91XKvLdL/Gyb0YvNM
         xZFflsOfzti9aKl43RR1bk9Bug/auk9M+MHFbOl3057g06VHAudYCJ1NRFaS46wlUaCo
         aOUmoWRCUNVgWaR+zETYuxkKpqw7D1hwYKLhvrEDHfO2e6eXRDBSOuqjyT5hZrFyp7jd
         LPsrfqQBqAheKbH7nroDLk4quA4QBuCPNsWsEyjFS+LGyLM5vjQhJnVmI0vs1dzIosau
         BkoyGWT76q8GLErWYF3qFzkI2GhV201ti6dBA98HjS9ydgsZmTv/E5Ns4WBM2mprBxOO
         CARA==
X-Forwarded-Encrypted: i=1; AL+hErEn5C2qqeQNOb+crnYNqwDp/PzFYYkaQH05CYlCzcs+DJ0cd3oRu4h2bzwDvcjeVaQBtqLUz2BCSBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fvwuF7zvidItKVgAJ7ntdPEiDB2n2x/ERuxrrpDq08KmGG1qn
	Ldk1x0b5RLoKYO1cTI7eNmZvJj6bHIbQy73cwQJmp+vvmc2IM19g9TdC
X-Gm-Gg: AZFdTZdR+lqc45csxWMxh3v4PElg94BXtm77EUP9mc6fouSqQHeXzOUc/UvvavoZDaX
	BcD19A3/s10XjBADjAd6WG6Dh9Wlmw598fFqkAdEwDlu0+VDKGCe3wj/qen9rUmtcihEpdBw2MN
	XXsCLt7VP+4xYQ5bmmWYnjRSWvaf/EFsOShz8NGsPoFUIr+tH6+DSWAzKRgocCaTfBw86c+x6aC
	L8/4PQvP8zOPpE6PiSW3lbiEBCQ/y9eA6gpb45++RwXKxBc23iWuiC2Ya7JXdGeabLLFgh330pm
	PgU+Yxgxdkkvuwx9NBjuHrckv34zBYttu2f+vV3opgIxH08OqQJyTYi6wrJlXDQe4jksJdybAjg
	1Y/bp8YGJ6fcYrnP+6AYSApaHku3uwjg8Xmaj0r5exHd7DLp2h7SB2hnZzlt/siF2tBvAZNKnB0
	Y5GQzmci9z7udLRq63PILaCjyNY1ImaVBI6NEoQRiRsHoXOoafbd/LFUt7MbgjWZY9FZT0rcDGR
	Jt2M/8a0AuNEi0q6PHrBtWcW7+FzNMzZ5DGdAPR7k4NQBg0wh6HS9ulcZr4AZXBG1WmT8nJCI48
	hW9C87ZC4i8UFr8NlBF8UuEK4IEQDDa3z36wtrCJxy4=
X-Received: by 2002:a05:7300:b089:b0:386:9c9f:83d8 with SMTP id 5a478bee46e88-3869c9f86bbmr32633109eec.17.1796142183086;
        Tue, 01 Dec 2026 08:23:03 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm36517680eec.27.2026.12.01.08.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:23:02 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] iio: light: tsl4531: Use device-managed cleanup in probe
Date: Tue,  1 Dec 2026 16:22:17 +0000
Message-ID: <20261201162217.111071-1-vineet789thakran@gmail.com>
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
 drivers/iio/light/tsl4531.c | 32 +++++++++++++++++---------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/light/tsl4531.c b/drivers/iio/light/tsl4531.c
index 2f91ed8a9..463f52d9c 100644
--- a/drivers/iio/light/tsl4531.c
+++ b/drivers/iio/light/tsl4531.c
@@ -160,6 +160,17 @@ static int tsl4531_check_id(struct i2c_client *client)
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
 	struct tsl4531_data *data;
@@ -171,7 +182,6 @@ static int tsl4531_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
-	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
 	mutex_init(&data->lock);
 
@@ -186,6 +196,11 @@ static int tsl4531_probe(struct i2c_client *client)
 	if (ret < 0)
 		return ret;
 
+	ret = devm_add_action_or_reset(&client->dev, tsl4531_powerdown_action,
+				       client);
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
+	return devm_iio_device_register(&client->dev, indio_dev);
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

