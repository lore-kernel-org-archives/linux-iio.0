Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860288;
	b=jXss2HbkwbreP1HNSHQzEJ1a9R8/u8gFJXaYpZy0q3xFFnA7jlTpBxF3owoGzgPOiL/g
	 7oBDRumIY5mT4cYfsL6s680ZB4HYXXYSyAamGuSHU6L5uRGC7NTkQH0Zgpjm6+L7O3yKH
	 gM+p/1pbK7gofq3O8aHLCDyx/UcftBPAjeDlVqUEPLvlI2Ezyj6J9rE0KUQ0rKOHGr8QH
	 i7QuFRtxQuLQeCkD49AotQOm4E9YdfLdwrdYqq9IepQ91eVjUVFiDll3dlLSXZAIQKu9z
	 vPdodSHQbgU6dedn10B5a84LsS688uiznpUVtaPBtDkxDVH0EKkILKJcLxsHKhCXnkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UiQkGu7TNN4YQd/xFoizZQI7Da5kv8to46WJeDY7z94=;
	b=PMXHvZPWlqKzpov1gphtVIcqduQk1bTCKWLx+Jh05Heak1yBbceaiPUL0OLlfDM6OQR+
	 qplhYhxpaGd8Zdz7fDBzlWwkOsLrmiFv5Lxs7j1h2q7+P7f975AlCBHt7BAj+t0fZwaHY
	 A9k+8/N1ndWbM3MH1iShdUVoI8kJSBTamt3WcbpC6Y7VWAiN2QrpZkyEqheiVqN5+WPhK
	 WqVrRstxxnRu9ULb5WFAdzfK11G21JXlptWmFNBGMnZPTPFQE4+Sh9jv8N+GlQykIJSsD
	 pMKzEKq1+ge1STIhscc+tUdKcyCiDyZ4o8uXmtN8zat4IAtUl2iEBxdVYnQz2XUj7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjCD3sHB;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C86606A69F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 23:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C86606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjCD3sHB
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so2161627c88.1
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 15:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796860287; x=1797465087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UiQkGu7TNN4YQd/xFoizZQI7Da5kv8to46WJeDY7z94=;
        b=bjCD3sHBcHTlxh7fbT5pTPAYqJcw7B6z/ACenl8G1MDt5VuckZiwZw3sV35RozjOOw
         Z+fZW3L6zDPxVq4uctoYJTPw4JUBi7cu6WJYrHVj7N/B0aLjRQrVlnZ3owoFcG/gYkz8
         1HTVCAmaxCmm2XScjudXRYl1GAb8HgyS6O176TOFqOHZJeuznbUi/yYL+YLPbKMGJjGA
         /z2Cn957RETSKBMVo9OHALKRVfP1yYxRR7tj65LKeVkdC8HRqNxTg/RZtpwLziNaY17l
         MQ4Q2agecYV6F7dgX8XtLJkSz/1/PSh2gxn7nI6r2THWsq0ahKQ9268ERZnLHgUS/h5l
         +BYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860287; x=1797465087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiQkGu7TNN4YQd/xFoizZQI7Da5kv8to46WJeDY7z94=;
        b=UzfsuX4KoUtm+fgLDfjPCYTMeZygthU7EsymfAxSE3o9QNo0vdiGa5W1dPECzbEY+H
         4zAO42uxBhURj9COT7d6XnhhuQfXbuWPOERdOUGA3U/Objt+pDXHTxPOJuHH9GUHEvTi
         6UkVKRcM5q6LNsd74QAdolpVXBiW9EQvgS3DRRbrJXb269CtAIrRKxBM/ZfDcBscdB+a
         lbvlJ2Mm7cUa5+dbUixnpmuqONdZjgSa9IqY8oS1PeNnBaBhdH8cuwxb2s/aZ30F2Vh7
         d9XNdt+9HpWh9I74qSwF3dKG/K6eKhhQIeh7O+2IVzfftaDETFmuFTIcrp9KvLYtiruk
         h3+Q==
X-Gm-Message-State: APuU4Z8WkCU6Vimgrcb8zzYCYWEL8LtTf2DQbHv1nkg6E5Llg7zg3RwW
	53cZ9nCzsMGjNvw01bL+3+9KL0KsEhXt3ZWJmlGGxMT8qrC9E5PQWJaVcmprzM8igxc=
X-Gm-Gg: AZFdTZdZXQyxkKU9Ph9S97/x/+MlY4aZIZGVNVQcpf59ZyNjR2QhdxTFgLmJE86aWx5
	gkUVUgoCQdvnmz90elzD5+BAWIQ6eTK7AmQCRbCMftswQom8LTKnHj70jx3NSPnXJHZaKy2eSu4
	NRexRQeBWyqtU8R1GXomNggSIwhW1FetZJnskExCZIRGknXgb83VI3V8oaWz+E4ilnqvR1gR51S
	yYxGRw8IX15bc4uDrp3pwly9zEmIQEaa3dNtuIDpXz40zhcWcJsPncP0kU+RD42EAkENO1rS4co
	Kf6Xl1isuGCDkCbFv7LNY/SWrUuQ2fkD2nvrpwWvXB/JJjCyC9XQh4oVc80EP5zVz6xZ/honVZY
	uOqVTvJjKCWU1heXUjRdZi02ZT7zCNdkeF+MDl1KOGvQ/8NYkziLNi59eUNgDrtz4fD2HwiwLIq
	4OFguMtU4JJyVcqbYl2yS36qqeEr2PJJjUnjED5dkXXC77gFkW8wXdSYUfhYvhja7sGG/7J1Myx
	kejxGVBypADeu7+p+vumBXdkcP51EIE7qjfUo/io65wT1++1fPNQ8EOdBI5OZuSLozue2mX+X4K
	CO/KHlJw1dwNNEwDWMRfvwY8bGc7YemX3WJigXVi+5U5nWuhUjTsD53X3AqHNwzAWltkOXBZ2Md
	dCKfYjg3xJWGoM5VC9I0/0pdYPiQF8RYovEZ4mAvUTkUmxxN/Ns9sUxEunTfA3wAClnlprnZ7
X-Received: by 2002:a05:7022:b18f:10b0:1b5:f6c5:fa75 with SMTP id a92af1059eb24-1b5fe8792d4mr3479174c88.12.1796860287116;
        Wed, 09 Dec 2026 15:51:27 -0800 (PST)
Received: from andreesc ([2804:7f0:77c0:414:e698:4764:a1b7:e41d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm11337665c88.14.2026.12.09.15.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:51:26 -0800 (PST)
From: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
To: Matteo Martelli <matteomartelli3@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Victor Duicu <victor.duicu@microchip.com>,
	Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
Subject: [PATCH v3] iio: adc: pac1921: Reject negative fractional shunt resistance
Date: Wed,  9 Dec 2026 20:51:09 -0300
Message-ID: <20261209235109.34360-1-andrescgoncalves@gmail.com>
X-Mailer: git-send-email 2.56.1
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

pac1921_write_shunt_resistor() already rejects values with a negative
integer part. It still accepts values with a zero integer part and a
negative fractional part, such as -0.120 ohms. This results in
negative current and power scales.

The scale calculation (pac1921_calc_scale()) uses the shunt resistance
in micro-ohms as an int divisor, so the value must be greater than zero
and fit in an int. Keep returning -EINVAL for zero. Store the computed
resistance in an s64 and return -ERANGE for negative values or values
above INT_MAX.

Tested in x86_64 QEMU with i2c-stub. Zero is rejected with EINVAL,
while -1, -0.120 and 2147.483648 ohms are rejected with ERANGE.
The rejected writes leave the shunt and scales unchanged.
Values of 0.000001, 0.120 and 2147.483647 ohms are accepted.

Fixes: 9fdf1d033316 ("iio: adc: pac1921: Add ACPI support to Microchip pac1921")
Signed-off-by: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
---
Changes in v3:
- Keep -EINVAL for zero and return -ERANGE for out-of-range values.
- Use a single cast when computing the resistance in micro-ohms.
- Reorder the declarations, use the uOhm suffix, and update the comments.
- Verify the error codes and range boundaries in QEMU with i2c-stub.

I used an AI coding assistant to help identify the issue.
I reviewed and tested the fix myself.

v2: https://lore.kernel.org/r/20261208235550.58780-1-andrescgoncalves@gmail.com/
v1: https://lore.kernel.org/r/20261206215639.104032-1-andrescgoncalves@gmail.com/

 drivers/iio/adc/pac1921.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/adc/pac1921.c b/drivers/iio/adc/pac1921.c
index 730416ba147b..c550d65faa5a 100644
--- a/drivers/iio/adc/pac1921.c
+++ b/drivers/iio/adc/pac1921.c
@@ -792,8 +792,8 @@ static ssize_t pac1921_write_shunt_resistor(struct iio_dev *indio_dev,
 					    const char *buf, size_t len)
 {
 	struct pac1921_priv *priv = iio_priv(indio_dev);
-	u32 rshunt_uohm;
 	int val, val_fract;
+	s64 rshunt_uOhm;
 	int ret;
 
 	if (chan->channel != PAC1921_CHAN_CURRENT)
@@ -803,20 +803,22 @@ static ssize_t pac1921_write_shunt_resistor(struct iio_dev *indio_dev,
 	if (ret)
 		return ret;
 
-	/*
-	 * This check validates the shunt is not zero and does not surpass
-	 * INT_MAX. The check is done before calculating in order to avoid
-	 * val * MICRO overflowing.
-	 */
-	if ((!val && !val_fract) || val > INT_MAX / MICRO ||
-	    (val == INT_MAX / MICRO && val_fract > INT_MAX % MICRO))
+	/* This check validates the shunt is not zero */
+	if (!val && !val_fract)
 		return -EINVAL;
 
-	rshunt_uohm = val * MICRO + val_fract;
+	rshunt_uOhm = (s64)val * MICRO + val_fract;
+
+	/*
+	 * The scale calculation uses the shunt resistance as a positive
+	 * integer divisor.
+	 */
+	if (rshunt_uOhm < 0 || rshunt_uOhm > INT_MAX)
+		return -ERANGE;
 
 	guard(mutex)(&priv->lock);
 
-	priv->rshunt_uohm = rshunt_uohm;
+	priv->rshunt_uohm = rshunt_uOhm;
 
 	pac1921_calc_current_scales(priv);
 

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.56.1

