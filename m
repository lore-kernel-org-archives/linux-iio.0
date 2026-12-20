Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724869;
	b=lImTzYg3TnlGo2oepSVfdRpnwkvAysHq86OwtXb+FTii/8Tw1I9gosFtZXhuChZvOkdy
	 QjDMUCQvjePFh9d5tYB/xvfO1hdSIznZZmsCETOwD55SwDqeCKQ7FO+tJNfcUfpL5I0qv
	 1q3gbF1ynKdp+KqOOoVeYYOspcDKI4eZ/TPa1EaftpNYglBAlo4/CFxgOoORqPds0kMv0
	 A5EFuheHjhRNzAwBz6HOcXwIhfEHuu1r+anvaJh/LI1IxDwlmP/qAGxyKmr9URZWsH5Lq
	 YcLeoUMP/5gJ5QPLq7a5da//d/xPsoHn05oqzQ/KXwREugUTA1bghQYrVHWzJZlSwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
	b=z94LqoDgmUk5D3tHErOkduQ/h9FaPXH4ibYgZ4U6I1RFwIkfLFGVeab+BB067bq7HqKw
	 w2rdFTj19vyWjYdOu+S2ZWgN5COLwUnQpJTI6ENTgRMFde8CkIM6JLAfm2R+SsfQgjUxl
	 fGrJveKNHQlz7FOWi2C1Ny9t9T1HZVtEQyAuy1NGnUMr1GWrVH8rn6vJIRsRHwsi7aIM4
	 rqYwsYhVcfVnzSbO9tahsyymMGiJ+yZswRxYw78NbicCzbHZm8brZ43o5evtxdNp+e6Xq
	 gMw/LCP99e38pSPPNDHUi/Qd8IE5O3DF0bj9we8ACC/oAdQ/R36W4K08maK1BwOsK1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIIKRydG;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E166B606A332
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E166B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIIKRydG
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso3067347e87.2
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724867; x=1798329667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=cIIKRydGhMKGFpehpaQuv8lw47uG5HjYGXyjhQAv7dSFf7Q7hDjmhz8LidWl8XJm8T
         EC/9TSdMzYQuEjwtBZxwZDTVHprpg80rX/JD5SDJxzOBaAExzwI7wJYZ7kqw8kD+LMIj
         5IIE/AQc4KN9cQI5VZG52R5njtemq1OBbRwWOISlk4mBcKIy0Dz0KjAxYHo4g9kRUJvp
         0ceHhWl8Eo28b3Wk66jKWzu2ZYGST7PGlp/IyGCUTsSPNacQecJmtOsDejZzET4vsSdG
         WuZZ+b3jIkksbUryj6HdrUcvHpEB22NKdxBLr7DZ/ySAgxhzSpqwLaAAnVTnQ6Ve43rV
         A/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724867; x=1798329667;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=H2pRmrLzmn+dDKluHKUKIZbIUEsJZIMym9O8goZapCI82e1w9ax8WzTLulYlMysuvB
         OkMoHtl5EDs2ceGDqAMlkidSxchDYGjKNLDzl370ikrR1qnQaeyd9RgfNnbE3NvW5Vx3
         JFQh/FQsm7jMDXxz6+FrraHMt8uqcg6bfhJq+48se83rWC2TFEK0VfNosb1taV4FEv/a
         vSrLQwmbuk9aA398db3hD/HfYhey/0Z9VHA4Vll7m2k48mgNo6fDX/6dwuctEHYZIiQm
         dEYlyT3Ox/nSQyiU4zaSPL7/Ze9u0LhwIz0YAPWIBOZUBJBNVayHXabqOkVL0hrRXUiy
         fMlA==
X-Forwarded-Encrypted: i=1; AL+hErHXbI1yWqw8NF0hY4mbuszXGh4Tadc6BxhUiK+1G6QhWTDhMdv+zNO8XsatRT+JPPnkzVhEzMKqpW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoTVyjanwPqQjzYBK5fFOKILFPKeRq3X5dq0JmWAhOqC59Xwg2
	MLlTlnpULQ2PSaTY3y8AMiROstWqQiEaV0jcxPxnqgc/roSnztbAF5iO
X-Gm-Gg: AZFdTZcYlmEIDjbOjo9Q9pMoh5l1E9Qhc1YMzfZsJ2JP2Jj1u6a/w0z8mxzUnMuOMWI
	9nyuhe9mfC2ter5GKpuBxjGE4q59vj3UPvQVZCQfkKid+7b9qKnXLOxRixgyteE6KoLXcjBQsNw
	mWBKyE+DdABa3EDMO3Lj7w8QaolZacOzV8cjuZiLhukrCCoA9RorbFnVTZmXFNu2OFqppSqWbRi
	nQjgOytejpV/Lm4pgtqwDl/bkFoGHs86n0dLM/05fHF0Oh6WhxuXINoFrIb7P5C0FnN2yTnLLne
	qVPWIe4EtkR5VVsEakvXYEdYQQfx4KVJhcMnom7/xqRDmGXlxymatYPkXV3bpIIdPyJUvAsAvGJ
	6ZQH5ZrAXgj9KydfUoh8O0ktx1lOb1j8MHHDZySlvoqA+uQw0sCvXk2Xyk6mGGBZzIZnYWI9cBc
	05OJQ2Eaoqpt+Pcw67Ccucs7AJv+JURcWfrwo1crgvchD4I9paLdLOIjBybYrS6UPHNvaRHlgYq
	HDn+TkX54tcH7mcRUezrnzFkEX86UY/f7G2B3+vtsCaI6eTnj2sMbP7kHSvUUp13POtt3fKfv3Z
	AsKxnARqp8jfvoUF094/E74UbL+NmT0bfhIwqiT20SmVhaPWLtcIC6uhAgZvqCFEB9My69Y8W2I
	x77pSd0QACXQZADQnOTHxEL9MbM1x2EINIF8bTcU=
X-Received: by 2002:a05:6512:1047:b0:5c3:a76e:cbd with SMTP id 2adb3069b0e04-5c580a5bab8mr591824e87.61.1797724866903;
        Sat, 19 Dec 2026 16:01:06 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:05 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v6 3/8] iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:50 +0200
Message-ID: <20261220000055.301209-4-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/adxl313_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/adxl313_core.c b/drivers/iio/accel/adxl313_core.c
index 6dc918c4ae17..4f4336a9dc11 100644
--- a/drivers/iio/accel/adxl313_core.c
+++ b/drivers/iio/accel/adxl313_core.c
@@ -1131,16 +1131,6 @@ static irqreturn_t adxl313_irq_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-static int adxl313_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			      unsigned int writeval, unsigned int *readval)
-{
-	struct adxl313_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info adxl313_info = {
 	.read_raw	= adxl313_read_raw,
 	.write_raw	= adxl313_write_raw,
@@ -1150,7 +1140,7 @@ static const struct iio_info adxl313_info = {
 	.write_event_value = adxl313_write_event_value,
 	.read_avail	= adxl313_read_freq_avail,
 	.hwfifo_set_watermark = adxl313_set_watermark,
-	.debugfs_reg_access = &adxl313_reg_access,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static int adxl313_setup(struct device *dev, struct adxl313_data *data,
-- 
2.43.0

