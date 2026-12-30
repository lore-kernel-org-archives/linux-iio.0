Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619087;
	b=eBk3CabSkJfLIOqNIt+5Ot+8i0ss02GEKTbn4nR6EGT8216VT0fQ+EC6whuGwwqLilyz
	 7o9rZn5+vdgmFgrSEbUQAJGktf58ed4OXFOJIyyVU7khEAIpF6p0eFGYl0McDIgyLKjB+
	 mgofKVEKymclI9aN29t5UcwlN8NDNSeXg5OLfqNzHB8Uk7mFz8X+/X8Y896wn8N83392A
	 gYysD7JLzH9dIDZ07QehFyqQFnxAXMkUOvEN3lEVxpPmzmxn3SqAiiIeFXePB+/bez/SC
	 UhwdkVPe2CsOXRYYvngae5yyCG1jxgNBuOxzX01VqiWcTa+lAj3FfdKfFXwtE5KbW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
	b=t0rXGyVsN4Yh2jj1qI2/y/RU9ReVQ5FaX8CFZQdV4lqAlY8/gPJ3+g1UgvIPbJ7eWq2b
	 mWzlwvrAnV9UDZWsNgfY6Qh/RxdUxHz4DY6l3w+hzFaNroUIyD+2AmZ+gaQS+ybSBTLE1
	 uykjFLxIpaqinY4cVotxu4lS7wRcDv6HKfV0nxMpFzI2YQJVScnqx2w7SU3b56ANtMMsc
	 nQZfapkt70o4zvMPkaD6F5SRkrZZy7Fz5pgLr5KKJl3rOUKRbsSTqcDrbKUY8Pfm6ZB2b
	 0fsCwHHSHWzclPDZ3ThaVW/dbZWDJuStHED0eBWFP2r2h50d4NyHIYRzY1tgwk10q9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8kBbGjN;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA92D606A683
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA92D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8kBbGjN
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f71743cfafso41029365ad.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619086; x=1799223886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
        b=A8kBbGjNIa2S8VV4cll+HVYoKMVMMTHifhZ2ayhigdF47pMUiLRVtNAkIG+uZw8lZs
         gbaSD2wgxz+BS1uZIwf//EdMYTxApBO/p9tm0dlmLPoT2HYAwA5f+2KNZZqUyijejWUk
         CshpwuBT6D3JGmbEV7l/37swY2jkzdYUdmGKH34R8y1TsliCNdGnDUXcojTybnX+tpZs
         pJMZYtzacX+Zwq2wL0GNWkjiQpIOzceeQm2gubhxqCmvloD/m5T1NKtJUD5JdxewDJt2
         lqvGUTQ2oJihLTDoIVoQIt/efCP5a+62B8CphPFsdCTLuLp4s7RO7mvyX41SgYH8/eq/
         NqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619086; x=1799223886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4apGqIeo/QNK4eJ1cAHcfI5M/VR3mpW6yY7g2GbMrU=;
        b=y4I0Vb9p8tI95tNw+uNdlYmm4fczj//4fDkaP7LAiMHdcPsoby6yQt6QLe3CaepOfw
         pRQYYlN9AEaBjIzOy9q3HjZf6uBmuE6oD+yghB45yDv+qM/kdbDg5fmbojKuesTdoS8O
         xF4W225xGB8HXKsEzR2a2y7NTeB6rRQnrvv4AC101i3vz+jzFDnVOFeyvdDVS1tKrsqX
         7jSPigMFsae1QrjJHEq2XQk68duIhz5I/gRrJWjEn92ztN9B97IVrHgWvDeAH5eLTwTL
         d/wrLf8taVvSfcPG9w1c0EBL7JTTut0K8cIs6Qo4LYlX+a8He/Qby7UIcge/M4QXJrkc
         NODA==
X-Gm-Message-State: AB4q+uEes/tIXXrP3A+FVoWwcZPo0/q0YRqEQFmVL5x5riN89Po0VL8t
	BK6TiLsxFAQ1gEAVXvGkCScxW04nFMk8tmco0ALGxe/l43BKyLPIXuLg
X-Gm-Gg: AZFdTZfFRg2C6rmajKm9XXqYz1offw9QYEBtVbDZTZ3vjy25WhRmk4GUFSI00JiTVPK
	X5arLVD27gDIUmuh0dMEo1cK6HWxw5+edzjV9BZ4GGKs5ldCoXHbo/jfLolAOljZ5ndi/Nbff/C
	2QHEBM7v6t2k9BO9QSQFu9m3I/YpPEzglOzHJkbEnTLUG+RYWh6U1kPYI0nJszpdNU72smpHuoV
	sNkKfDuvMpv6qzFJ/PFIDp5ct3Uxmqv1zmdJVvZgb8pn0Lh2uoe5/A4fo4tktutohIovoV8tsRW
	NXNyy7HNKEaeV4+Esuv5XVi/tcwat0YMCyrlyN6t9czN+r5eth5ZOmk42WIpTx1M8qocmlIft/q
	cmHcGcuF2LVI6KRdTu//meFDxQ1klVOGjN6E2CKacVs5oE4iLMtMne8qfTPTKGz6XoOicrkJXeR
	L9q/kLlo2h6z0dyPf+p3xRoT8GQ1eXVcYnIGPOgFsJPboANnN7giyJAo32tEm25M/8ZWGDSXWg6
	69/dIKXpzU7579bra5xILIRcYsHd+jOX8f+s96QG4w7W66b4m/gI4zaqodqbr0j/lvlcXLjrK2I
	kCS7mIZc1DBgxIrCjjRB2Zi4Cm6ELoZgk3023k1XAwG2SBGX48nXtty93cO5W1GdfRBfM306IDO
	VKJBy6YMpucjtdQXwIKwDsQ==
X-Received: by 2002:a17:903:2f85:b0:2f7:58be:d904 with SMTP id d9443c01a7336-2f7722eb14emr216656785ad.42.1798619086163;
        Wed, 30 Dec 2026 00:24:46 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:45 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 06/12] iio: accel: bmi088: support interrupt trigger type and open-drain
Date: Wed, 30 Dec 2026 16:23:27 +0800
Message-ID: <20261230082334.1664618-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer interrupt pins support active high or active low
polarity and push-pull or open-drain drive, but the driver always
configured them as active-high push-pull.  Boards using active-low or
open-drain interrupt lines could therefore fail to deliver interrupts.

Parse the DT trigger type and drive-open-drain property to configure the
pin and request the matching IRQ flags.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 48 +++++++++++++++++++--------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index e428c0b52f1b..888ea7bd3b26 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -45,12 +45,10 @@
 #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_FWM		BIT(5)
 
 #define BMI088_ACCEL_REG_INT1_IO_CONF			0x53
-#define BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT	BIT(3)
-#define BMI088_ACCEL_INT1_IO_CONF_BIT_LVL		BIT(1)
-
 #define BMI088_ACCEL_REG_INT2_IO_CONF			0x54
-#define BMI088_ACCEL_INT2_IO_CONF_BIT_ENABLE_OUT	BIT(3)
-#define BMI088_ACCEL_INT2_IO_CONF_BIT_LVL		BIT(1)
+#define BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT		BIT(3)
+#define BMI088_ACCEL_IO_CONF_BIT_OD			BIT(2)
+#define BMI088_ACCEL_IO_CONF_BIT_LVL			BIT(1)
 
 #define BMI088_ACCEL_REG_ACC_CONF			0x40
 #define BMI088_ACCEL_MODE_ODR_MASK			0x0f
@@ -565,10 +563,11 @@ static int bmi088_accel_get_irq(struct device *dev, int irq,
 	return irq;
 }
 
-static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
+static int bmi088_accel_config_irq(struct bmi088_accel_data *data,
+				   bool irq_active_high, bool irq_open_drain)
 {
 	struct device *dev = regmap_get_device(data->regmap);
-	unsigned int reg, mask;
+	unsigned int reg, mask, val;
 
 	dev_dbg(dev, "using interrupt pin %s\n",
 		bmi088_accel_int_pin_names[data->irq_pin]);
@@ -576,11 +575,17 @@ static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
 	reg = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
 		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
 
-	/* Enable the interrupt output driver, active high push-pull */
-	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
-	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
-
-	return regmap_update_bits(data->regmap, reg, mask, mask);
+	/* Enable the interrupt output driver with the requested polarity */
+	mask = BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT |
+	       BMI088_ACCEL_IO_CONF_BIT_OD |
+	       BMI088_ACCEL_IO_CONF_BIT_LVL;
+	val = BMI088_ACCEL_IO_CONF_BIT_ENABLE_OUT;
+	if (irq_active_high)
+		val |= BMI088_ACCEL_IO_CONF_BIT_LVL;
+	if (irq_open_drain)
+		val |= BMI088_ACCEL_IO_CONF_BIT_OD;
+
+	return regmap_update_bits(data->regmap, reg, mask, val);
 }
 
 static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
@@ -656,19 +661,34 @@ static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
 				      struct iio_dev *indio_dev, int irq)
 {
 	struct device *dev = regmap_get_device(data->regmap);
+	bool irq_active_high, irq_open_drain;
+	unsigned int irq_type;
 	int ret;
 
 	irq = bmi088_accel_get_irq(dev, irq, &data->irq_pin);
 	if (irq < 0)
 		return irq;
 
-	ret = bmi088_accel_config_irq(data);
+	irq_type = irq_get_trigger_type(irq);
+	if (irq_type == IRQF_TRIGGER_FALLING) {
+		irq_active_high = false;
+	} else if (irq_type == IRQF_TRIGGER_RISING) {
+		irq_active_high = true;
+	} else {
+		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
+			irq_type);
+		return -EINVAL;
+	}
+
+	irq_open_drain = device_property_read_bool(dev, "drive-open-drain");
+
+	ret = bmi088_accel_config_irq(data, irq_active_high, irq_open_drain);
 	if (ret)
 		return ret;
 
 	ret = devm_request_irq(dev, irq,
 			       bmi088_accel_data_rdy_trig_poll,
-			       IRQF_TRIGGER_RISING,
+			       irq_type,
 			       "bmi088_accel_event",
 			       indio_dev);
 	if (ret)
-- 
2.56.1

