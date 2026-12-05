Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464799;
	b=XRu7tc59vZvn+lKGWfOWKLj/WeEdXy2Dr1ZAN0x9kxmuc56rvhKoWhPFuotGQD41gnwQ
	 56yRcXIX/6Ub1sXLlh0hgAe8GR0RDVH5diJQECNYKon9uzOGXBx9QMUASn4zRpDwrWQzs
	 hW1dnzVzBUuboEJ+Sl3dqJC+F3TvDshP70+nd5wKGItUAL2Ho6Drx97kSKF0bBh/SKJpk
	 AeI92nOoUCXkS1UIf7JzaeL5kDJ+gw0rDvzzW9+RJa4YbMLhG2GkOCxdSasN6Shl9ztFS
	 4aT4mm2jRYw9pTvd5tVQPaUVxIsprXuE0pQ48k01V6Kaw6G7IclPPxws6uIrc0Vjr/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
	b=kaPZaqGDiU9MPxqzq5BsW0FidFzct0J3IjqJRoVX8zsAe09jMsiKbRKdxfMiMiSVisRR
	 LmkdP6FicsDgpiUvRx2UUwapdV6/NiExBLaICCHrboAWBnuAx/oqIwS8pUkrd5ssXsrbM
	 7iMQ4OznDj0Jp5Dza3kQOjIX5A671qZcX/SttCvkasYRaQMMuDyv9jSB8FvYToR+a5428
	 /435Lmsmi9O/MqvfHwyLF2JloREQ4Udp/VmyJ/GNyZyb3uknT0SgQHa+nryDFpyjHKRYQ
	 5U1ArJWReTz+BO58mwpUwMIN1awhDGyImN25wYBeVK+YOg3LCZ3aSUN9xFhvPXOrfZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS8OmNn9;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5D3606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 09:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS8OmNn9
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so2884529eec.0
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 01:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464798; x=1797069598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=JS8OmNn94YpmXKS5H8z5lmkonWuEo9hPBVMN6dLtsLtnf10Iy6A4qb4/nksK071dJJ
         rKdmfmYk7UGrgonKiUQJwBvqluz/aSPVmGNWAeMt0ikbov02XD382E+XIaNV1CpNvioa
         Ks/xZcTPtI/kJslNS4ItszHSXaKtGBonsX6cH21sVf7gNY5q9mpvSCiBYVy3V7rPDdJb
         wLaL9PTbc+OmfDDLQ5q0P8lSAykZvXwYESSiaQg/1FC1vgtWOXYTRT0OKSnNM6hwjCIM
         ZOqeGOtl2msEgIhUWFXnOCHdz3kmW492cJI1h29GoenFJD7Kg/bAkzrzMtcjWyQuaQKJ
         XpoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464798; x=1797069598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=hE7WIjR+PznYOh6xMoRcROb3T9B8Vbwc7m6iol+4kMiTOmpi05K6m2ZcH3GWhQrE6Q
         hCgaxdmi72KCUxzHPoUcBsB6+wIyQALK4mo8QKpN/hNR4qscxeJEGujY37tvAziJuj66
         WqCkznruQGfUWTHJZW7eIBhhUt5UuyWDnoSc++Nfmp+5kdlKTHbu+VR1ZS+ufdyOsvH6
         KMihmM2Ah0EKFDJ5yctGBtq/GamLda9VgJ1eY+jIKoypvPUB8vw7NOVcyu+YmLclmo7m
         AzzPzv/HWu1bDQg/iFPsCW5NZMaXTDC0IP0caiZ7gb3EoU8hwNKbnKnpq1y55+RQGTmg
         xhJA==
X-Gm-Message-State: AB4q+uG7nGxdt6GmbGB9KyZYMTJTyj0Q7jrEa6XgJAwuu96GGJuFNoKq
	/1TSxhyfTUrURTKh1liATGoluf/gKN0S30dapJ4rAWbCncQ1G4EVXc/I
X-Gm-Gg: AZFdTZfXodYHL9FX5RfnGJs6+kB3jjKLP/y1ui5VXk2GbpyZlFLmkhj+waHVShzhISe
	q3rnR4KvqI2P0xUwxJ/L0lcok+RTYurCXvZMIn116gIU0W3Wn0C5AS3OnxCGxVndHCNiBtt+kkq
	JPHsXIADWDVb5qY0h7WHiPe6CEO0Pt++OqkWINIHHsEXpTSh5/sEANgWVrdU2ABGYEK7DmJjNYi
	8WobYQduStkKZb6tgLAHbG0B8n7yGQ/P7/hmZKU4MYYh4lh18TfZkl5xwsqnXlnUCzlcRSsSGvI
	HNLfXOyMjrRyMTDue6Uj5KLYHKAisKohJI97VTU+LN8P3sOMBZc5Jm+lE4Cz+Xhi6q6uvJGjtzT
	r/4A//5FKP3TdB9yJaoqEr5vf56AxJbRH/5zWgge4GSUQqle40W4rNpvpT01rI6nr2kSsIQposW
	VOUgWfeDeVkEQmWRJwzd8rasD2WGmm6w3qaxMPAvgC9sf1Z3x/RLwQxLx+fb+DLg269FHH0jgP2
	IRbq/0YEr4SVNAxrJWa3WYHUIFKgpYeKVL9HGXBdRGDCfQyRRVOT4roWk6hmYEroIAKBPsJJF5y
	yYZcYx2o/uw6WJY8T5zQLwZZJivLrPoR2IyhCn7RInagVAHBU469G5p8aLgEDQ==
X-Received: by 2002:a05:7300:f797:b0:386:a93c:a637 with SMTP id 5a478bee46e88-387521e7326mr4869494eec.34.1796464797633;
        Sat, 05 Dec 2026 01:59:57 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm16860064eec.15.2026.12.05.01.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:59:57 -0800 (PST)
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
Subject: [PATCH v2 2/3] iio: light: cm3232: serialize access to the cached command register
Date: Sat,  5 Dec 2026 09:59:08 +0000
Message-ID: <20261205095909.47225-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205095909.47225-1-vineet789thakran@gmail.com>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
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

The driver keeps a copy of the command register in chip->regs_cmd.
cm3232_write_als_it(), cm3232_suspend() and cm3232_resume() update it
with a read-modify-write followed by an I2C write, and
cm3232_get_lux() and cm3232_read_als_it() derive the integration time
from it, but nothing serializes these paths. The IIO core does not
serialize read_raw() and write_raw(), so concurrent sysfs accesses can
race: two integration time writes can leave regs_cmd out of sync with
the value last written to the device, and a lux read that races with
an integration time write can scale the ALS count of one integration
time by the other. calibscale is updated and used in the same way.

Add a mutex that protects calibscale, regs_cmd, regs_als and the
device register accesses, and take it in read_raw(), write_raw(),
suspend and resume.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Fixes: 1ec28ce66aa4 ("iio: light: Added PM support for Capella CM3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 7e81b1c8ce9c..6f0ec4ce6207 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -8,8 +8,10 @@
  * IIO driver for CM3232 (7-bit I2C slave address 0x10).
  */
 
+#include <linux/cleanup.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 #include <linux/init.h>
@@ -67,6 +69,8 @@ static const struct cm3232_als_info cm3232_als_info_default = {
 struct cm3232_chip {
 	struct i2c_client *client;
 	const struct cm3232_als_info *als_info;
+	/* Protects calibscale, regs_cmd, regs_als and the device registers */
+	struct mutex lock;
 	int calibscale;
 	u8 regs_cmd;
 	u16 regs_als;
@@ -237,6 +241,8 @@ static int cm3232_read_raw(struct iio_dev *indio_dev,
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_PROCESSED:
 		ret = cm3232_get_lux(chip);
@@ -260,6 +266,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 {
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
 		chip->calibscale = val;
@@ -337,6 +345,10 @@ static int cm3232_probe(struct i2c_client *client)
 	chip->client = client;
 	chip->calibscale = CM3232_CALIBSCALE_DEFAULT;
 
+	ret = devm_mutex_init(&client->dev, &chip->lock);
+	if (ret)
+		return ret;
+
 	indio_dev->channels = cm3232_channels;
 	indio_dev->num_channels = ARRAY_SIZE(cm3232_channels);
 	indio_dev->info = &cm3232_info;
@@ -377,6 +389,8 @@ static int cm3232_suspend(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd |= CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd);
@@ -391,6 +405,8 @@ static int cm3232_resume(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd &= ~CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd | CM3232_CMD_ALS_RESET);
-- 
2.43.0

