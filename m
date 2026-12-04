Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407874;
	b=XBYNBMGYEbAp9AfhEUjKOSpoRjKoQCv/3Q4WRqWDv2CJEvuwBTsA8ZuKAvwmllCa/XK2
	 KxyB9c4ojwWD761N8zhv8rtFOO781TwZYEJR1Rf0p39tl1Sk9XCBFq+WrKiEgOkj+LMFK
	 RYC9QW17rUu63rYT0BS5R/tVeYLnuQP3rxi0DSMwKrEN/3dfAOH3OeK1qgbrLgb2fWvp4
	 I0SFVu4e/TBgmBjD2135bA1HeU0JlmN1TXKmmWk3i+1NmFL/L7+PuHyGCi7Y5mGpfCC+c
	 bdP2wajmdfIhSItif9kWKulvIyl9A0k9Zn9FIO/skAM9yGH+w1PtAL6c7YaE4/C9gFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
	b=WE21tHSl3rQ4onYMaYXVuNMSQGhgEpwDck8Kmgh3W0pKO1/rBgJ4+hDRnfj9txfVmE8c
	 yhW/IN3I8QN0cGEuLZcIJN5HSXHzXESyxuC/IjhVa/CkX+KRsDI0OtzHZpmUyQlG8zTKB
	 EzdXirvhO2ujsFmSCibMXNesCu4PQycAV2xcz0FVRi1LhF6KDFHjTyn8R+MCFMGZtcHY3
	 kJAPi4OMPr/gra5DYWDqHA6MFgu46XeMDHsUaSQK4nOvzs1DyamgEUGPPPG0woyO+H7wG
	 w3QvLjNdgUgrBoAJr6r25VFWgWJOhvyfw2CPWPR2CnoBRFVPAREtHmEbkQc9CyQlJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pr/EUvXj";
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BBF606A334
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 18:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BBF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pr/EUvXj
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1479a959aso1047083e87.2
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 10:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407872; x=1797012672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=pr/EUvXjI6UAuSCx1IrfQhBYcYM4fMkwknQNn1rINuQVLvZAJfIMX40V2wK5YYuJeN
         /ao1nulc0fYo1nUbCplw2Nl617oc3tenJyjks9FO+pyMhn06YMKcj0zlZalReeJD5xV5
         osx4jtpJHkf4MgWqkICm0rmPilnz9+XUAZ06f/vtg6OvovdyFDWpyx31kt/UBp/YO5BU
         nXy2a8xAuNizWpUFdf+vXLw6akMiimxvSlYEQccZpKuH4P1q199QbmkYPRp9PEhP/Ji7
         JXxgx+ZYYN/Pw10f3mM1ctA6tvGnSPhMRCBI0L21Of1wFs87jMAmxwRgxckAXzDjvIyJ
         zkLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407872; x=1797012672;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=e68t7TgtjBbQ0PQSBeUEGNURdDL3bjzLP46SKf7MAtrByiC/se4DSjDyutx/7zLfp1
         q8N4MRPRFLmBUQb7h/dp44qWpv4a48O2TcR1aIVxarIdxq14/dUEt+NaHORts9+rGSlI
         l9wiAw7ioOqjxOojIvnG+1lfNI99pZveseYFQGqlIVqBNJwmo+eFZE0fIilJUA6tgq/F
         7BfEX2aNlwvNpbYbylJJHN/ib2eaYj08YkHRj4PntyCxY6aR0c3V4MPUNFys8wzzM5OI
         cwRr050NGR6ME0XtbPv/exqNtV5rg9OsagIwneoaA+8E2BV/TUN2TjEp+LIhPBKkzDQH
         ZNRQ==
X-Forwarded-Encrypted: i=1; AL+hErFZbNVcZKkWxpUS2H9LHz7avgYR9Kcz09P9YvQD2Ri0QH5legiJH8sEJQxTmyfjV+7JGOGNh341aWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/E7Wk0bkoc7JscgqIP7Qses9VDiTYGGb0CnX2mJBbsdF2tDn/z
	Oy6T450wmCVJW2KR/yvRyn/LzcExVzs8hbWyTeHmXFY6Z32dYgInmZ82
X-Gm-Gg: AZFdTZf3wstMfEJhNDbLx2PQksYoXTEa0EFePdVD7ZdKGKeuUUqa/qn9lq2Bnkc68BW
	O5OIIcBU7wVwPs+4sxS+4NxthZ9g/nrKEA2hrAVoWb0F9wX1YqkiF8lKhiJBo2phmc/oeTn7WhR
	LjVlreYPPp2TmhSebokdQ3eW2DeGlHy2tBjiA9E6RxVwfbGE5XDOWP6U6K+TcjyJcR/BOnly5oA
	OqTJOgeYXDrWiw4NGwa4LV/49LMY66hb3KVfcZHCwrFK68MN0esKYPtn+0dDtva6DrHbOZz0Vz+
	W99lX052clmzMGyflbZUl/mTRPML4YSRD+cDSa6M/Mt1wSeqN71Pni1zgj1qK71g1sK938w4pUH
	KAqYdxse9Nj4hQ2Cd4fPC7HRng6AOK/gBybQQwAFwcA+rkMJ2qIuxLDr+YbCQ5vH0zi1gS6N+fI
	B2rTTLVYVxxPgt/IL4TZcPFsCm54Gc1QhGpf91xvWMvGUMvsT44P83LQw+xixZXgkl993MWY4MN
	ZQqk1Fv0GdcN++eWHwfP2jSlYYOGQjUhZmBzjV4Rym+SnYUH9aJ0XFH0z15RLaSjdofS/fGANaM
	IWA7eU8pfSiKsA0BJz1Tq1KLk8eCJVYVVeTqQ45AsNuEkjZc56MhiTtjHV9w7P4wlYbbtrLVYsj
	Ev4LuXady5MoWujI9fvg=
X-Received: by 2002:ac2:4c47:0:b0:5c3:3b88:33bb with SMTP id 2adb3069b0e04-5c385f30fedmr879705e87.4.1796407871852;
        Fri, 04 Dec 2026 10:11:11 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa37a3sm790311e87.67.2026.12.04.10.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:11:11 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>
Cc: linux@analog.com,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v3 2/6] iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
Date: Fri,  4 Dec 2026 20:11:01 +0200
Message-ID: <20261204181105.150419-3-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204181105.150419-1-zoone.rupert@gmail.com>
References: <20261204181105.150419-1-zoone.rupert@gmail.com>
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

