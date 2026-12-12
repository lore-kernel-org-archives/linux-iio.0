Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069260;
	b=tLX5df8q/L96HuX2hU84JwQtvFutWtb+Qg6Rq9Kvu2UmXXRSD4LRsJcoZ6EtLe1cJvNE
	 6uuuLBL5yddaoZJ/KmTIc4KdVLB8iXFgA8ukYzd+ApW8AI/3xlgYfE2cwzbqwVqjUy8Df
	 xRAyY4/0eXoKfItBXsYjq16QL+ox09215NWkYviiLOSy6Xx2prPbhAmh8nqaRchF2V/jp
	 1dUsACUoaW/B8majzExCg1wTfWlikEhImbo+sLK20AwtIhm1J9E6X8qzv+6khsI3FUeaM
	 2tkoAe3QabY/rKkQUNl9uXct3XUEgl683uYALwek9s2ZEq65UUF99ugYVZ/KXQDW0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6jdjHC6uH3FAW8QNmZFU+JGowevW1o5AWB59GYrSo0k=;
	b=5k1EAc4emVWoIpCk8k/8l8+76DS27EMVl0YE02OSaX6G2gsmRjbpRDK8+MINbMZQRCXk
	 Ft7ZENrMQmknHeBJI9qFHQkx54E349pokuQsRKXMaNBXZ3eXPK6C8bzpcyVLKtmSC6016
	 BDhSGNo/WYnqQLtO07ji3kzxrM1BepvkdKAx/aoRFYEBXH3Io4Bx/DeGRq5wVUvr5A5Fl
	 VEZrfHZX7xtoCeh1fMAXWoO7DhGyaZOtWy/+W8F5Fyxzid3Ch7LkmhCa6xtWirovPNazb
	 2Bm4bDioeV9g2AL2v8aFWovhNYrE7sJs+HBuUGtchYb9u78JWEu7yStpzQtP4ppH0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUIkUGiz;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8558606A32F
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8558606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUIkUGiz
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso14781091fa.2
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069258; x=1797674058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6jdjHC6uH3FAW8QNmZFU+JGowevW1o5AWB59GYrSo0k=;
        b=JUIkUGizWIOAitAW9UEjSjNaxpUwMYiQeTb5/HlKW08AONL3kptCzOw+wKvNnFKkHT
         V1Hbx6X0b/2zu0mR/HMt47f4N7tutbMFMjrPaCwTPN5Nh4qZsz+/piaIDhQpLRRfwinY
         cSREQ3cEqSZ7EIiAr0d2ciVYX56TCYKorpRHSuM+5WrIALa6dZYNFuSaMjvsyO1TggzT
         u8gnVyp7aK6EA95ifU5ZjobUbysub/fpB6Ag8G3gGj9iAxVPBLcBx+xNcMyF/AJ4GBRd
         l/MBuHI2f6edFx2MjIcU9oYrh/uLCrkQurSB1hObYE2F1VwNfnX3Z8WdeReOvscj/DC7
         HGSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069258; x=1797674058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6jdjHC6uH3FAW8QNmZFU+JGowevW1o5AWB59GYrSo0k=;
        b=sH7/zKoFbod9Xa6MUh1V3E2HBwIeAPsQQFSFjtxGP/hqE6ERn3zhh0IPdEn+kANtAS
         PZogQ+NByT6zZ17wbi2pt72A8/uBbqNhzRKU0h+DcNYyfNa13lq10iij3Ate/8blypdb
         /luGTiX3knprBhI9iSnCu7gHjCgBBhhJ4QppzbfXF3YnNBxiE3k+s7dTD1G/49nJakHP
         SgF1gdbjjPLwFEuKESuCem4ddnxYOHNUGqN4KFTHjTSJedyD52A7OpT/6Vdt5sKL2uL1
         Cxh3+E66yzc6xUXe66t7EcJF+okp/wyD99+csv5O4aftdxuGXjHEgKCWGQlsFOvZ87lZ
         LVVA==
X-Forwarded-Encrypted: i=1; AL+hErF0epOiCnrfA3lFjO6WFeFWD82RXFIBKNMIBHSZ0RPRZqeiuBfJ5aqTbrFxVKU2E3JHAM0VWKkA2R8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgEfPw2bVAsZIvgw3TRC+5j6oGt8F72PL8rRAJDHZRgzsoyIi4
	JvpcQDR4O7EgyW3mBm+5AcnrAQ6TsZuvfZmr5QiSCzTQofsxHp6VX7bZ
X-Gm-Gg: AZFdTZeT17G/RPEJirJa4E/6s/UxKvfSCWAezdMG5cNhcOBmlBTXxY+dV4MBP66iE7c
	IixOqCyV8EXWBuiw6L2oA0XBSgRsAaYeoIBexABxy7Izr5a8Ks0fJVuMv4i1j9VcakIvCg20Bpl
	hC54RYx6/c8CZNaN7JsYbfPzq5hfi6Jlxl6WAz7T5+zkSeWjPJ4eYpqvK/S6ykcYvio4Ybsgo2M
	kSvSj5Hyn4EWXkdOOXDRB7owda/ClS6FBZTFJgeJmsCtbYqlRlkt78yicVNIgCkvx21z+wseCyD
	zHZ5y8mnDBuoORB/hyhvjK23jxnsXjn1z4tTRB9di/qBLPltwh1O/nv1SvKdyAvmGLehck2rmGd
	WJ9dhZL2OqJMQozWo6faHVX7jJDCPzEUh9GJkzZTfHTcXBbVk3rRtaJXFI44MrjJg4M2viBpcBu
	Zm97bfFiphwV6AfrMSAPn910GN7l5k/p8MCJOy38ckyZ1KgsKa1zYnkYq/tJLSgIrRnN7u4fS7v
	+jIiS6djTkeGqPwQgB2tA5GU/zazpboFTj3PwZQu600zqjSkmLTMljfpChgVa4J+wxK96Q0/fs1
	yipfKgb5aDPJfNIGJY8tRKAqpzpZM9yfUbMX0EIq74H4WcaSEaz/9LlycBls3sIkPD2RQJu1v3/
	6cRgBStXb8wCLbdHuYatSUztIka8aM1jwbb4YDmU=
X-Received: by 2002:a05:6512:2310:b0:5c3:a802:4056 with SMTP id 2adb3069b0e04-5c5189209c8mr122112e87.35.1797069257753;
        Sat, 12 Dec 2026 01:54:17 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:17 -0800 (PST)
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
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 7/8] iio: pressure: dps310: mark FIFO_STS and RESET volatile
Date: Sat, 12 Dec 2026 11:54:07 +0200
Message-ID: <20261212095408.134360-8-zoone.rupert@gmail.com>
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
Content-Transfer-Encoding: 8bit

FIFO_STS follows the FIFO fill level and RESET is write-only, but
neither is in the volatile list, so regmap answers reads of them from
its cache: FIFO_STS with the first value read, RESET with the last
value written.

The driver reads neither register, so this only shows in debugfs. Mark
both volatile.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261206100326.45569-1-zoone.rupert%40gmail.com
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
readable_reg would not help with RESET: regmap answers a read from the
cache before it checks readable_reg, and the driver's writes put RESET
in the cache.

Tested on a BeagleBone Black with patch 8, direct_reg_access against
i2cget during a FIFO capture at 1 Hz. Before: FIFO_STS read 0x0 in all
40 reads while the bus showed 0x01 in 17, RESET read 0x9 or 0x80.
After: FIFO_STS matched the bus in 39 of 40, RESET read 0x00 as on the
bus.

 drivers/iio/pressure/dps310.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 74d4111b5e29..52d26413b3f3 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -90,6 +90,7 @@
 #define DPS310_INT_STS		0x0a
 #define  DPS310_INT_STS_TMP	BIT(1)
 #define  DPS310_INT_STS_PRS	BIT(0)
+#define DPS310_FIFO_STS		0x0b
 #define DPS310_RESET		0x0c
 #define  DPS310_FIFO_FLUSH	BIT(7)
 #define  DPS310_RESET_MAGIC	0x09
@@ -734,6 +735,8 @@ static bool dps310_is_volatile_reg(struct device *dev, unsigned int reg)
 	case DPS310_TMP_B2:
 	case DPS310_MEAS_CFG:
 	case DPS310_INT_STS:
+	case DPS310_FIFO_STS:
+	case DPS310_RESET:
 	case 0x32:	/* No documentation available on this register */
 		return true;
 	default:
-- 
2.43.0

