Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069256;
	b=BozOV+hX0BHU85ff978yyYnAGlvZESgfMqFLdkfpoOrCuVv77NugfmrSFbsEGzX2dtN/
	 8Ds49SsoJ6EcI68c9+C7SSH0PLNrbe6+qzHlZCsgtHFmGPIaj18QQjzG5j4Zj96hFYbjw
	 NK9N1QCa8IDR4tpdNsEkzOP6DpG+nOB0roHhvEEok5hOdkhgiOmM4BlMyOf5cF2Ic0wd0
	 AVuFx0PE4onUUlqPWuGuD7iUw687+Y2cotZCHKGl9fmDS0V2mAeCcLKGtud/YjAGdXA88
	 8yfl7Cu78AqCSv9mqF9K8f0KqLoAgR8q5LXgMdxXUeC6gqN+DSaT7wHKUbA1UtZWlPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
	b=2nQXoyrJ1w+/LdebVgNRDyKPEkDYuREBruLblIeOrn6zt8Zew7IWEYiSQuduX46GH9/x
	 r87RrWS6UAq/4mzHMX304X8rCIhcZolK4iskoALlLUE0c6HK8PDGrwTJG0oGo/Gg33VHK
	 d2wv4/AYbUA05N50wLNZG/DgcqhBPYYKvWW3HKU4CdiuozMG9x6CRtp390ZhCgnJtiLM5
	 LUW+Hbh6Vy3Wjlg0NOoZblmMJ7b2OHB58125Gz1xLkG5V/rPITzKdLyZbuaHC/6S15dZk
	 FjoU62TvZVTVAXvMaUUvLVZRHs1ylg6dcG372okrtmsVnDjhyQ6eZlH7Ro2f8RyBzcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORDYN0vt;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407E2606A339
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407E2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORDYN0vt
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so12432011fa.2
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069254; x=1797674054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=ORDYN0vtdOd36GxR8LjZ/tGpq7XzSWfoIA47Ef031vzX28Y4gK3uzjR6N4rf6jXbVm
         7BUZ95+8/E9l0XkuxXR9B3wUQom3Sggml1SpQQ7jgKI7BLCPclpOd2+sljWteP8utfsx
         2+4z3QM0QsWcWHr9KcAgX51/Awjxi+JW5FMc4j4Cp61jYTspZ4zCosaR43r2MDfqVJxt
         LQ8oZ/1HKtggY4diPwWuFanKNRwALK+kGlA3AAAtAMUzAc+dBgaNONoArH8krDXrwHVF
         gHEUHEaaCqDeMulpX1Nh8LibnA8ulM4jTP+zzMrXdLxsKs6LKCubiSyeSrOWMyHXhBSY
         FNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069254; x=1797674054;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=nO/3QRfqvW4yccOm0R2gTRViLgDOwwwMOZP+muJsksfiHhmo4MVh968Ks6C5qIJcfJ
         BbrwflzWxG9rgz2cNjgodhhlBs22nvpzm/rMeAr4hLUtiqJ9HvzK1Cu7K0sAgR0/1Sev
         mY4pIXPxSib1J8Z4lQIDqPpa1pNNKnCNqBxZ6wo3qXbAPtpBnoKXZvHaJGn7k8Fe1Myk
         olVqOkNKW+xYUOJeSWGH0uA7FpEbT9DuCbahxILzM8u2Zdd5kI854emthEip7q8cyac7
         5rBlGM9j+/jcD6/u/BP+BSTEmvJXH1HT06WRLN6tjhvvW7yL0WEBShUWOO6BCPgMt2ou
         zwNQ==
X-Forwarded-Encrypted: i=1; AL+hErHdrDpMo0O0iEFN16cJAQQUT4NrsAYilUUJhID5w4VcRybQyZepv2yBbinO4M2hRnTDJEiUER14XW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/9qxiCCfjj2TmKM1SF3gDbKsbXsCl6h65LokCO/aDmkamLNmT
	sAqfZm6X1/VUSKY1MZXWa7KQ8A/kRLc6x2NFASj+zq/XJL6r4kTipiBj
X-Gm-Gg: AZFdTZcyiq4pu3MQfoco2kRbjYXDLnThlQyRsTHrLzXVxUQsFyc9vICQ9dI0KQrWG/h
	2AncEWhqKjdsg113wqCOoliUU+tuZ3Vwx0icsflsfuWR26ItKaapWjkPP73n56kry+viw9QWA7+
	5c1T8mYtL5mBDnS08C+0MC4V3xhN4+ZYe9o3CXhuaiHzQcLicF/NTSmaMmMgrTeuR2gSyQTEiRr
	dwtuIn9AjBA9hVLMkq/rewMjn+/+NFUPMJnPEeVHufFRRYmtghR+GJFy15n5U1Soh3L42701gPE
	m76mVm7ujZm7q6E5M0NqOpnvfJvnk41Oi/6Gu31Rr8Z16cREu46yBF+9UchLptQ3AbhhKPLTusf
	5tXis7k7uP9F1kCxnx0zWxr1FzBR278rJra6EP7DMOsSAXmz+0JwVDvugPhJaQ7Vm50EBENlMqW
	CWpug7nQ0ZmFZtFSlUV6WmHwwGMVqSfJQhLj1/Ofs0xEM/b1NuzRKsv8YCfXeyQE5taCh6LlYoY
	NFrlUvxr9AdhTHMOxLGLcXS0TN/5Xvcd+r8vF5hS6u4vy93eIQh3Y8Jju9fA03crItJ2HAM0aVb
	GScgRuzlbPY5iHywQVs8BfaKV8X9npucjoSKq3z356wgCb0mgLQHZd9qkBW44UZ4T9eXVSiRVaW
	5q80u4YNH62qotgEzyyL8FhXAO30PjZfrbSZ/g8E=
X-Received: by 2002:a05:6512:2252:b0:5c3:3a1b:68f9 with SMTP id 2adb3069b0e04-5c5189b21f8mr116591e87.64.1797069254363;
        Sat, 12 Dec 2026 01:54:14 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:14 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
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
Subject: [PATCH v5 3/8] iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:03 +0200
Message-ID: <20261212095408.134360-4-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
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

