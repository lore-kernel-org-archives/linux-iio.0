Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891983;
	b=mLKx++BuAtRN2F+KZbY6VgpGvVU5vvJp8kAM2ttEAaI8Hw2saGqXifAJ/yLUOuiVD4sQ
	 WxYf6DMkX+gYdfOyobWDCYuzCYyduYBVJXulSLrK/08UWV+ZTElojPOs5HzpQIQ+Oq65D
	 hZc1Hk+lmM8DofPjzd2CQw8XN8Bxm3mwbvDzSRWkzTpU8l6aRjDV68CKMXQ7FM3DkajNl
	 PqWhV+e9czGH6diNiOBsAthC6catYoKNYGS73xBpLq08UzEwnx7zGn9siPxY2Txkdt3mo
	 8KwTQqXfe6AZ1ofc9Y/5DALa0A4s+XKW1jnvpHIvSY7aJ8zv+jqHhDTzOgJ4JH6yhng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891983;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vl0Jlb+HKfxELmfGQvgpU5E6Rr3UbnsJWj5iEcVdyJ0=;
	b=dSfziqZQRiAIpI7LEOylKARWYm3XQvACQ01CItnWkrRfa5SmsxZGN6OhuctznRRr9Aa4
	 490bLtyiKQJuwGwLR5LpXlKJBvCmW8eBr/sgT9hwCdHWQWM27zl3a3BUBYm13JWduGP0+
	 K7fNHDBklB9Z65WDrk+PBGEcc1Pav5sPPg6LOJ3EOW3ElaZzD1JWMpegh1QuV0CoybiZs
	 88tpeNR8QSKc4ZNyXREFho+O9uuLP8KbAmMA4xPGCDVZWmhWlwF+//ST7w9l7HhVzxa3d
	 EckiBk6FipqTEaT5hrqA7NtFOvq2if4CWu+/pE3mG4BOWuSwhvmAsZw07mzb0ko0LcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b="iAb/hHoD";
	arc=none smtp.remote-ip=95.215.58.105
Received: from out-105.mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7D2606A683
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 12:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7D2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=iAb/hHoD
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TVdlU7vSGhjScK5WQoyC5k7RoPgWcA73k1SPWFwj0aQ=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798891980; v=1; x=1799496780;
 b=iAb/hHoD/MKRMN3blHM8lHOF7tXfdtA3AQzT+0dFotOOFJK+nT8ajOO6NPNuBkgtlD3+8N+/
 a4I3sy1IFyf/EZsyJKyYMEkii1H2dGYTBskwlJ+UeyQrKCOx3HDME5XSlVOb0assWr+4B1CMVJG
 QQcYpjklQSOpFbWZ2THRUlxFmA1p7NPLpzvHAD3ff4Nlcf2NGXJCSpVtXUoSQFWEaSwNFcbnsX1
 N1SCSB+kNA1kFF+pq/eeApjNKMkknDY6afp2Ax29OzMkYhWpXDbxMYy5brW8U8GZZnwyiUPIJg2
 8PcOdW3lqu7aGtys2Q3dSobBdomgHCUYeBuZW7gOveKQw==
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1e4ff49f562d656b;
	Sat, 02 Jan 2027 12:13:00 +0000
X-Mizu-Trace-ID: 1e4ff49f562d656b
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v2 2/2] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
Date: Sat,  2 Jan 2027 14:12:05 +0200
Message-ID: <20270102121205.101216-3-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102121205.101216-1-jenneron@nura.eco>
References: <20270102121205.101216-1-jenneron@nura.eco>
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

This is required to use with qcom-spmi-adc5 driver on SDM845-based
AYN Odin handheld console.

Signed-off-by: Anton Bambura <jenneron@nura.eco>
Tested-by: Vivek Desai <aqemail@gmail.com>
---
 drivers/input/joystick/adc-joystick.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joystick/adc-joystick.c
index 71aa1f07bc443..f168d4621e52a 100644
--- a/drivers/input/joystick/adc-joystick.c
+++ b/drivers/input/joystick/adc-joystick.c
@@ -16,6 +16,7 @@
 struct adc_joystick_axis {
 	u32 code;
 	bool inverted;
+	bool read_raw;
 };
 
 struct adc_joystick {
@@ -41,7 +42,11 @@ static void adc_joystick_poll(struct input_dev *input)
 	int i, val, ret;
 
 	for (i = 0; i < joy->num_chans; i++) {
-		ret = iio_read_channel_raw(&joy->chans[i], &val);
+		if (joy->axes[i].read_raw)
+			ret = iio_read_channel_raw(&joy->chans[i], &val);
+		else
+			ret = iio_read_channel_processed(&joy->chans[i], &val);
+
 		if (ret < 0)
 			return;
 		if (joy->axes[i].inverted)
@@ -231,7 +236,7 @@ static int adc_joystick_probe(struct platform_device *pdev)
 	struct adc_joystick *joy;
 	struct input_dev *input;
 	unsigned int poll_interval = 0;
-	unsigned int num_chans;
+	unsigned int num_chans, i;
 	int error;
 
 	chans = devm_iio_channel_get_all(dev);
@@ -279,6 +284,14 @@ static int adc_joystick_probe(struct platform_device *pdev)
 		return error;
 
 	if (poll_interval != 0) {
+		for (i = 0; i < num_chans; i++) {
+			error = iio_channel_has_attribute(&chans[i], IIO_CHAN_INFO_RAW);
+			if (error < 0)
+				return dev_err_probe(dev, error,
+						     "Unable to query IIO channel %u\n", i);
+			joy->axes[i].read_raw = error;
+		}
+
 		input_setup_polling(input, adc_joystick_poll);
 		input_set_poll_interval(input, poll_interval);
 	} else {
-- 
2.56.1

