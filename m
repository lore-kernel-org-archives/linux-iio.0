Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159109;
	b=1vXkQX7CAVQPHQGc64Tb38AOihznAX9iczV5rxJtsE7nMLVnkIzIAx03pWjYLlmx4Afa
	 igNC7m9BF6NWGWHGTIocRLTpQJcLHJSJVXkZnGNafnEtRyT82jCJ6JotbInUrnkwouob8
	 pSnyCwF+zc4pmpRrFtN6JUYdwpw/2TmjnW1Av30YxcEObm4VzpDlQ+6KpQqKDnqJcDylf
	 p45bQQC3MsJ/NNmQunvCk78dz800yDxOpDyjti59gsIzMd5Ioe8oJG3yFI0Ejl/pKM9Gl
	 5qXT3rFfeu7K3/92fyMQzHYdjNfpDdaOb+wYU5f8TPJgf7aH4V9B1F+cgu0VMY0VmEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVxR7p+FpqPD62ISACus4/7KdEBZdkoREeFD0ZfKpTM=;
	b=dk16SO7kdmq+hz1c6pTQmHTHpeKQu1zJzJUiySReGpjoT7PB1gb3NZDazHg+7JHMyYij
	 X9XU2+wlHTihKXnXavdjS/wEkH3u/erMh+yHrA7FHniv1/8fQTTbr6TrxY3aCEiRBFflH
	 j2//xKf0S05IPc0HVf6UrpcH+dNltsOPBPMRYNCHn9K8tn5LfUdcFV9486UlaWVBdWxKk
	 6U5G4tGZuW5p7QLC08zbrdM31apRsapaFZ1PVc64uknsT3TqmlI8MXqS2hdrm4x/kSzGr
	 LBE+BkWyPTRBxEeP5kK3Rh78JdOKCKuSMp6sSX/UVfswz4KmxODJo+d+5wdQbS3+Z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uQcBFUZ/";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CBE606A327
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CBE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQcBFUZ/
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so3836364eec.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 02:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159108; x=1797763908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVxR7p+FpqPD62ISACus4/7KdEBZdkoREeFD0ZfKpTM=;
        b=uQcBFUZ/kiURuNt6BY93D1C6aUisRt4VjfbeDV0V7Po2E7177lAJpofhF+ITKW2Gl7
         rrREG96HxxORDHxXuhFY2/8Vk2bU5jnmeIaE2tW4enPK7HzHCEM9HMNOlXwEDeGfb4gy
         LOSVniVAhf2vd3zxGF+y8d3zELzVfB6KB3ybXpDDMSU3SW0xppfbAlxpyHtLPrbqpGlZ
         8M3gD5BXCtyjkrDbesNVve2FmfrpV6ps/ZcjzPKE3fAAYHg8bi3VnB+G9TOZ1WbQpFtN
         4dPINqvTmZ5ofq3Onuz/pmjAe76uNIPVShdOOxv6MeAaUFWjVV9Ir5GPZ85NsZkJTsA7
         KrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159108; x=1797763908;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVxR7p+FpqPD62ISACus4/7KdEBZdkoREeFD0ZfKpTM=;
        b=hbWJ/+dyuxOEmjNMuxmhCBGH+KgT80as2hiPWhwm4KTpg5S4bamprDPDUkdOjrAQ4G
         t1uGlUw74CCq/nlsySytbF160ZwS5MsDO9LQyk82Vk8NYs/gzcydnZbuPt5icq2wl6yu
         HN93pA+Vt0NeQT8chgySKRgLvwFcg3G1QLCDqybuQrFVvtzKBtOMTqTzJU7KklTf2MvR
         3NE8LiyZHo5SK8+nTCgJfkLmUAhR4+TWl9W5c6a/lkjpHbzeXbkaiZCDzbMVB7d53EhM
         fEm5QbpAX3uA3pszzugstEKWI8B+SPpiJcSdFW91+tKlnvmVMwTuFFKSwwXmPMLsYf1V
         VSnQ==
X-Forwarded-Encrypted: i=1; AL+hErEU13gz/7uCBALvNPEfWCO84qGCzVM6m/k9vpawn7WpHZj/zH4iIymBe2+ARjaOEHt1Ijq9334iinY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EUOovpELJNBmOfpqmM4ur47zq96oj8odmpNYSeppohv7QmVsX
	6kEsqfcvYKeQ9/19La6uUi6JcBfKMgnJFWP7Ur4wK6h/MsfLG7a1rd0rKKg9l4yF
X-Gm-Gg: AZFdTZdfjloGpTsc9MJl01pAD74R8PfCSxkdv4R3bvurzCuUHMnKftBp+lioXmejx7X
	/se0JeMo3ZsY3hPWPYwISK8D6pCmGzYa0kLZDZLE3AS/K1JQVU61GHQ/a5tyBR7qLdO2nn8lqee
	XgRlkk/GvFw0f/bGnpUo45sMF6UqPnHmTXyqNMOY/SC8qRFUkTeWlp6PY8mXShSb4l007R+PbYX
	rcY9p/KPIPKuTqbLW88YM11EA7sFYZyq2pXdvTYnL65xIPvozNwuUERrwET+nebmk4vqQ5I+4uX
	dhho91Ssf5XubBi4NmAZHpJdYHtVKXW+UiHfW1ATAnfiUp8fCIdE622y05U7wwhC1pYArcviVPq
	qRiJoWHdFEc7mWLnFzuO2Gu8UTL9/QH05PGFQGtoHWzsOJ0vTt1OtR7A0K5DjorlkLTVEvysrz9
	LUCl3blHgHu8F0NW2tw4MRqAEgf+2UyJKhKDH2n1XdKG4jOtK5I6p3tG6P6kzJTmthrWTS67vEM
	AZf3+Goi7/Qzi4wSD2WunMZL3E6nBnIpXVl3Pz2igDtb5KiAFQs9/bI3Wq9LvYl5Dmv8tNr1Sf9
	oKtXZ8g4Qoq0Nj7zY3i5Bn7iLYoWzp1dko3xQwL/
X-Received: by 2002:a05:7300:640d:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-389f6400d81mr5067772eec.39.1797159108181;
        Sun, 13 Dec 2026 02:51:48 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm31019074eec.18.2026.12.13.02.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:51:47 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: humidity: hdc2010: disable automatic measurement with a devm action
Date: Sun, 13 Dec 2026 10:51:25 +0000
Message-ID: <20261213105125.235354-1-vineet789thakran@gmail.com>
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

Fixes: 0115a63c9993 ("iio: humidity: Add TI HDC20x0 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    HDC2010 hardware.

 drivers/iio/humidity/hdc2010.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/humidity/hdc2010.c b/drivers/iio/humidity/hdc2010.c
index 82d68987556d..5b3676fb417b 100644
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
@@ -284,6 +292,10 @@ static int hdc2010_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(&client->dev, hdc2010_disable_amm, data);
+	if (ret)
+		return ret;
+
 	/*
 	 * We enable both temp and humidity measurement.
 	 * However the measurement won't start even in AMM until triggered.
@@ -294,26 +306,12 @@ static int hdc2010_probe(struct i2c_client *client)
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

