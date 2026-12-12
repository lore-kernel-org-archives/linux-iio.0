Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069851;
	b=3kuWxh2GTw1FxauTo73l0Rg2iorxwmkwy5qK9dmzdHjWiDrL0R1n01W6mCo07ioxYD8m
	 yLY8A4fBkc9yt3RRnyHTbzoMLbBRimMzgP3ckXdf6jWrcdRLRxEgRIMLqe3TGRj7oHeP4
	 TX6jGpd0E41ttxLW5Mia0LH8vTsINdcwRw+pZ9npF6DY9lPVzKoiCRRsjPMJvLaRNrTeT
	 qH228HvUJgW/W3HPeX6DzSOKZlF9fBPTVLYfkKDDeS4LUH8SSKqYUAqIfs4Rju1/kLt3l
	 8OXIenVFZIq9/a+6PG+AA9cjTH6ZQ0hPpP3jHFL3WYpGRamOMCSYqo8NhC8zzCxDpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GZlGvFHNcMCML7o0Nn2P8MDuXYflylWUM7T0HPQibq8=;
	b=HI0wkhxfSmZBfKeDiupNmeWv4PNpLfDzKaX1tT3xbuvei3wJs1VCJXu6HQT8FQXacjAq
	 flTevVwhtmaYFC6kzeWmfsC76QYsaO/gTi1jFRA9pdOBI16M3mQSU5jAxv0EMbrIdD0O5
	 f3zrWnS1caVn0PTbrAKbGMfd5ZUK7oIe3ceVIsUoWFbtO+ibUhQXWNuig9zf7o5AQVKbr
	 lLpayShHCzkH3UInpl2dl+YTz/Wy8zvXJ7Wk62mTAbVFA3xsTdHAk/r3Hbvxik50m8U0r
	 yvppzZ9loEOr2WIzgH0cPhIBHNLXFfYdwWF6L9WGQHc91nt8Ib13B/3Zi7uEFSsQq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuEnxXzS;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A2A606A33B
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 10:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A2A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuEnxXzS
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so2373258eec.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 02:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069850; x=1797674650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZlGvFHNcMCML7o0Nn2P8MDuXYflylWUM7T0HPQibq8=;
        b=nuEnxXzSlw7S/MfFadyyxvnMNYIkR9Hm5meeDiTQIoRWeSmCb2lY+iOQo+uBG2+9hx
         Y5kWNmf1fmiogzLWuREsRWMtbxYfPXxP3n55sOYPmPI2g7Bmj4kM7fl/Wf/pknmghFPG
         ZqWbhmMwFZrHH0+2pHZHtcnupj2ZLSNG2yimC3rgA9c/ZlKnmz9ipBuiInGrRMH5XssA
         sxgRrvaqNjPgTPw4IUCl4rrH9L4fyuWYsjziIAWalC7XsdWKuR4A9aN/ClF3NZUY9WKL
         hDCKh0gP48SdQX8ALu0+pB72+Cepvpg7/MRRrm2FXL+yQN5XhzxUL7lU0L05Suj/M8B1
         JhNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069850; x=1797674650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZlGvFHNcMCML7o0Nn2P8MDuXYflylWUM7T0HPQibq8=;
        b=2WYWu3Xf4RIBGEr8kpzrA4axw7m3y4b4rpH9YHgwzW+B8KAP5y+wi7c5LqOp/C/Ofw
         3rqm8rnIpuXqWF9f8XYDezVTiwncNX1laoAyD/mugNgkfbfbtIO8c9dhZ3YvmqyKXQOG
         2gPh2SC1zZ2i0OlyLO5CC5MUjYgBP4k/1lW4qhlaiRXeTaONwfv5EXN6NelwRqq6JFgT
         JkyR56FbKls9enPjcy/od5Bh1aRZr11RJjU5TQpvVqW31Wh/oh4ea2uzG7vPff1zFQXk
         NZNS1d5vWqtJd7W7WpDLZMe7YioqzhjcQG2KaG9BjHUSTPHXQ08xX9c+8OUbuluyZZxC
         hMfg==
X-Gm-Message-State: AB4q+uFPbi7tXXxIGG+iCtSZ32JZXxNCCc+f0D3QVyoAe67RWCpocmDQ
	EsRgKTEnOXBS1L8OfDFdPvUiwS+KKHlIgtiRmBK3FHd6o8Vtu01Vpi9h
X-Gm-Gg: AZFdTZdlGOE6JNTIFf4k+FznhNnoi7UYVGxmJzNmBiAzxSWe4it1vD5oLQF0p1J0ln/
	Jit47br55b1rzB6tVhjGrK+99zghosuynU7/3X76iSvZSMS1GsJYGQOgXxKRcDtLTgTiGxUcRac
	Gw6PXpg5Kau6cc0HUtDH/Qv/kgGl1tfAEK+WkaJhdhwYqZsri6DM6AbVI2SSIpCrP0WuPjxS4CS
	usLCl7igMjw2e47vh6NfiG8qppIxZg+RR2w5h11aCDh8VUjnVmQFI62v5uYOoRLy5fo3zw8Ntw6
	SgIW7klpvbjHmHT1wUotSg8+r+cyjV/rPne4TnCsj/ELuIEekCQpT4HoA3B6sN4mN0OQAN3u4gq
	Lb7f02l9TPjJz2dNDVRAw1XGsQgFcqjFFjy5Yy9M7K7ZnzBY3vmc84OkFLbxVicjWWrG4kIWkkS
	NT7a7BjEykuN1r6poVdpM8a3TCjTAf46zRJ8wm2a2hqUcjYMlbJwRZK4jz0ndls1TjCcHdDoQV4
	mSL7KoJkkibELVL9+v27hmSCEZe/2p3hjCwcNMItFJ15+0Jti9aQD4GEtd2A7ttKvCvvmjFubXJ
	DKPCNKiuiQwHmhIQM/Y4mOChY+bM32hgmlh9T2Qt
X-Received: by 2002:a05:7300:1899:b0:387:6345:48b0 with SMTP id 5a478bee46e88-389f63ca974mr1498373eec.31.1797069849846;
        Sat, 12 Dec 2026 02:04:09 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm5513496eec.23.2026.12.12.02.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:09 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] iio: light: cm3232: power down the sensor with a devm action
Date: Sat, 12 Dec 2026 10:02:50 +0000
Message-ID: <20261212100252.119056-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100252.119056-1-vineet789thakran@gmail.com>
References: <20261212100252.119056-1-vineet789thakran@gmail.com>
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

cm3232_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a
window after shutdown. A read of in_illuminance_input in that window
reads the ALS register of a sensor that is shut down, and a write to
in_illuminance_integration_time rewrites the command register from the
cached regs_cmd, which does not have CM3232_CMD_ALS_DISABLE set, and so
turns the sensor back on after remove has shut it down.

Also, cm3232_reg_init() turns the sensor on during probe, but if
iio_device_register() then fails, probe returns an error and the sensor
is left powered on, because remove() is not called for a failed probe.

Register a devm action that shuts the sensor down once
cm3232_reg_init() has turned it on, and use devm_iio_device_register().
devm releases resources in reverse order, so on remove the IIO device
is unregistered before the sensor is shut down, and a probe failure
after the sensor was turned on also shuts it down. Drop the now unused
remove() callback.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 5f25452633f2..eb4086d0b1fc 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -321,6 +321,14 @@ static const struct iio_info cm3232_info = {
 	.attrs			= &cm3232_attribute_group,
 };
 
+static void cm3232_disable(void *data)
+{
+	struct i2c_client *client = data;
+
+	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
+				  CM3232_CMD_ALS_DISABLE);
+}
+
 static int cm3232_probe(struct i2c_client *client)
 {
 	const struct i2c_device_id *id = i2c_client_get_device_id(client);
@@ -351,17 +359,11 @@ static int cm3232_probe(struct i2c_client *client)
 		return ret;
 	}
 
-	return iio_device_register(indio_dev);
-}
-
-static void cm3232_remove(struct i2c_client *client)
-{
-	struct iio_dev *indio_dev = i2c_get_clientdata(client);
-
-	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
-		CM3232_CMD_ALS_DISABLE);
+	ret = devm_add_action_or_reset(&client->dev, cm3232_disable, client);
+	if (ret)
+		return ret;
 
-	iio_device_unregister(indio_dev);
+	return devm_iio_device_register(&client->dev, indio_dev);
 }
 
 static const struct i2c_device_id cm3232_id[] = {
@@ -414,7 +416,6 @@ static struct i2c_driver cm3232_driver = {
 	},
 	.id_table	= cm3232_id,
 	.probe		= cm3232_probe,
-	.remove		= cm3232_remove,
 };
 
 module_i2c_driver(cm3232_driver);
-- 
2.43.0

