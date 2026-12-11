Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969307;
	b=wlpABDq3wUl81+M7q9xZEtRGNrZNViJyz7g0OVSknyEZFg322wCj29vVLSVOIRT/VCrv
	 gY9od3PgGgDaVh+FRZkjhu9Kh7LcPPntQWtzqYBTQJGNZaNxsl5Oy/s0Z92IukZImKm3j
	 iDB9m00CJXnR6dkqkoxsrhZ3eEUiGzLOJU5L6+V+i4CGMOkb1j+HWd6K9pNHrEYHJas27
	 Hlbx4rZdJqWlMqBn2sjaBxqzCqT+e5rrKKBu4hldn2AT72d3P91cSrhdnDV642ufphKMc
	 CJ7cRdutnyMEXdrJrYnBBzbZqNZ1dFASFdDzPrMuPFVFpstm4Bng5lAJNR1onfJiTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z9ztMlqJ2gFrmclOJhU1k81U7hm/rXgL3BUwb+6yhsQ=;
	b=bL5QRRQFllcrjH4k+bCQ9VYLSC+9yKsGknWL4BCiqrb8lVAvWlHn8+LSzely0DuDe0tE
	 7L6TmpZWf72isIOhQGk555mht1R3l/OJZ+QZ/9Ix/SGbrwB3AvWurKK0zkmqG6R1nOThQ
	 0w7Ly2xdCmW9SdzMZQFZKdHIThQYLle7pqcm4MjXtqTRXyN0YfIKY6E7C77EJdXJB27Qj
	 fjg+vdkF6gfoSMSex5anyDecbIBeWW22sBKOAqtbhtcC6DADq0dBdPxWjX/4Nz9J9XEyP
	 uekrVl4vafM502WLFmJqgYFeC4DKhkGukxb4IDUE/ldtra5VtWTGLDV/ctfosoPeSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="deEWVzG/";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74346606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74346606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deEWVzG/
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f037bc348dso4269185ad.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969307; x=1797574107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9ztMlqJ2gFrmclOJhU1k81U7hm/rXgL3BUwb+6yhsQ=;
        b=deEWVzG/dIh93FsVT58r08EwSsPj2nsODb67S+L3so81fnggP10yPgPicJC+lbqOhb
         YUkZPnBdVGgIFJ+ybZJbLjFPmE8a9qkZO706xR5iuV5lhlfW+idVq5KFqTW5YLuUaa7d
         DHz/Zf/yWaFO9LxOloVa64Xv/R8VOulrzngLAV0SuWFywd14+bbfhIELrma8W4ejBR7y
         6pml5ALej7i3tK+yKZjanW6yA/4yCA9u45S79NIhfpCwXr8rxtKZVOxH/f1IRL48+dy1
         DBOJMI6noexzQOjBtIHrtIfV73cTHePruCqqxCnPv3bxpPOAZ4l9dZrFw3GS/sX3xrsh
         1T7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969307; x=1797574107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9ztMlqJ2gFrmclOJhU1k81U7hm/rXgL3BUwb+6yhsQ=;
        b=D2aTP3QB1TjnoAtR8K7pQbIKezOc4lZV056IVi0as8IOLdCEWXarM54uTqomdW2TlR
         SP5QC5uhox3sBbMjGgTVAenqpHfHZNo9Hw1bZaLn4oEWqrMsDcI2u7BmNpbrPRpYjgDU
         drGhKJNjTjHTGjkSJR/KoHD4v1rXuGBg1CmuPyrwLVcnA6ungRh7xxDKrChiEJ6D7K6o
         AA+KwacdFpTRO2EUJQE/QCfe2n3UeDrQl6ZC2hrSvfngyxl8U6dckNAvyHsIusjMfoqW
         qrzy2Tt3q9IuLCxzJcd26LsYaMYtvlVQ7DotKCfy3zTd4VLdK17KMOnFOcxQNj3GrjSs
         dMHg==
X-Forwarded-Encrypted: i=1; AL+hErEqq1YS/QIWOh8RpI/4hHCBs0dr8YPK2SYyXJDlxwo7+lEzqfK4ufOfERIINmC2jHKFoFdHHlQ4CIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3PiVYhRKuoG5D/LvaH5OxBpfh4UqoMxtbUCUm/6RYKBoe+LNd
	LdkAVhwUwOGNwTPbifhLu2upDvtYpsqWkWUy/PM5I/NTtWJ6vDWeBJ2r
X-Gm-Gg: AZFdTZfq3wWfx2Dd7EBOsEGdYJ2ytjDm3cRymMEbpIN90TVUKpwthVJVOhSzMUVskki
	RRH3ZqLMeXyUKTBvCSoYCUzBJbdjHsL2cYOFIOB+tkwhiRu11ctlmklZE491vwRHaHRabMtDmwp
	o2Hl4ohmM/5v3w+sW97O814GtBk9IqMeOvOl6IqeO4uoX/LRE9iJZnk9ZuYvTYSFs2Wd/IV9WIr
	4MtRfzxCQkFfp6jcgl65xrILdXzBqaB1uZK6QCRuDm/Ii46Ya2xVzNsxjrnnqinNVaxNL5c+0z4
	04gdMJY+gM2KWd0Fl2cdOmhNcPBV1xRBm3S5R/VvKS4LHU134DdKxF4zkl0n23qbnuT+RIbx4ir
	+nwYzFlhLUdCz0mOT9PDjKj1xQFeWfxA1ntWDJtUKqqKVFvhOwDG4Vw+yPMUEhj5rRRrRC8ylrq
	Lo3ekmVQrrULjXkGXyUJpNLd98+6YMigD6ujnl0YL8XIZXoZJy7T7IG1SvT7LBzLDDMrYIK5pzq
	o0R3+8GnrFWo4LgCvIqjYiRKUH6p+BFu6VOgVRXUnDKBl9XrwrkuU8x2xoU+LJM/IidZVUuFXwZ
	ebbFC+GidnEUBvS8AKNAiCEl8n1e2gKBt/AgN8Yznj0jmGUmPTe75/11xHZAstzTL9BJNJBbLgh
	YLQ==
X-Received: by 2002:a17:903:3c6b:b0:2f0:340d:ddb1 with SMTP id d9443c01a7336-2f47b8f1139mr18048405ad.13.1796969306783;
        Thu, 10 Dec 2026 22:08:26 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:26 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 11/11] iio: adc: ti-ads1015: Replace custom shift macros with FIELD_PREP/GET
Date: Fri, 11 Dec 2026 11:37:15 +0530
Message-Id: <20261211060715.22557-12-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

The driver currently uses custom _SHIFT macros and manual bitwise
operations to read and write to the configuration register.

Modernize the bitwise logic by replacing all manual shifts with the
standard FIELD_PREP() and FIELD_GET() macros from <linux/bitfield.h>.
This improves readability and prevents potential bitwise errors.

Remove the now-unused _SHIFT macros from the top of the file.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 67 +++++++++++++++++++-----------------
 1 file changed, 35 insertions(+), 32 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index fd9897d81da10..6534d280518c8 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -11,6 +11,7 @@
  *	* 0x4B - ADDR connected to SCL
  */
 
+#include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/i2c.h>
@@ -38,15 +39,6 @@
 #define ADS1015_LO_THRESH_REG	0x02
 #define ADS1015_HI_THRESH_REG	0x03
 
-#define ADS1015_CFG_COMP_QUE_SHIFT	0
-#define ADS1015_CFG_COMP_LAT_SHIFT	2
-#define ADS1015_CFG_COMP_POL_SHIFT	3
-#define ADS1015_CFG_COMP_MODE_SHIFT	4
-#define ADS1015_CFG_DR_SHIFT	5
-#define ADS1015_CFG_MOD_SHIFT	8
-#define ADS1015_CFG_PGA_SHIFT	9
-#define ADS1015_CFG_MUX_SHIFT	12
-
 #define ADS1015_CFG_COMP_QUE_MASK	GENMASK(1, 0)
 #define ADS1015_CFG_COMP_LAT_MASK	BIT(2)
 #define ADS1015_CFG_COMP_POL_MASK	BIT(3)
@@ -384,15 +376,16 @@ int ads1015_get_adc_result(struct ads1015_data *data, int chan, int *val)
 	dr = data->channel_data[chan].data_rate;
 	mask = ADS1015_CFG_MUX_MASK | ADS1015_CFG_PGA_MASK |
 		ADS1015_CFG_DR_MASK;
-	cfg = chan << ADS1015_CFG_MUX_SHIFT | pga << ADS1015_CFG_PGA_SHIFT |
-		dr << ADS1015_CFG_DR_SHIFT;
+	cfg = FIELD_PREP(ADS1015_CFG_MUX_MASK, chan) |
+	      FIELD_PREP(ADS1015_CFG_PGA_MASK, pga) |
+	      FIELD_PREP(ADS1015_CFG_DR_MASK, dr);
 
 	if (ads1015_event_channel_enabled(data)) {
 		mask |= ADS1015_CFG_COMP_QUE_MASK | ADS1015_CFG_COMP_MODE_MASK;
-		cfg |= data->thresh_data[chan].comp_queue <<
-				ADS1015_CFG_COMP_QUE_SHIFT |
-			data->comp_mode <<
-				ADS1015_CFG_COMP_MODE_SHIFT;
+		cfg |= FIELD_PREP(ADS1015_CFG_COMP_QUE_MASK,
+				  data->thresh_data[chan].comp_queue) |
+		       FIELD_PREP(ADS1015_CFG_COMP_MODE_MASK,
+				  data->comp_mode);
 	}
 
 	cfg = (old & ~mask) | (cfg & mask);
@@ -403,7 +396,7 @@ int ads1015_get_adc_result(struct ads1015_data *data, int chan, int *val)
 		data->conv_invalid = true;
 	}
 	if (data->conv_invalid) {
-		dr_old = (old & ADS1015_CFG_DR_MASK) >> ADS1015_CFG_DR_SHIFT;
+		dr_old = FIELD_GET(ADS1015_CFG_DR_MASK, old);
 		conv_time = DIV_ROUND_UP(USEC_PER_SEC, data_rate[dr_old]);
 		conv_time += DIV_ROUND_UP(USEC_PER_SEC, data_rate[dr]);
 		conv_time += conv_time / 10; /* 10% internal clock inaccuracy */
@@ -730,7 +723,9 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
 static int ads1015_disable_event_config(struct ads1015_data *data,
 	const struct iio_chan_spec *chan, int comp_mode)
 {
-	struct device *dev = regmap_get_device(data->regmap);
+	struct regmap *map = data->regmap;
+	struct device *dev = regmap_get_device(map);
+	unsigned int val;
 	int ret;
 
 	if (!ads1015_event_channel_enabled(data))
@@ -743,10 +738,9 @@ static int ads1015_disable_event_config(struct ads1015_data *data,
 			comp_mode == ADS1015_CFG_COMP_MODE_WINDOW)
 		return 0;
 
-	ret = regmap_update_bits(data->regmap, ADS1015_CFG_REG,
-				ADS1015_CFG_COMP_QUE_MASK,
-				ADS1015_CFG_COMP_DISABLE <<
-					ADS1015_CFG_COMP_QUE_SHIFT);
+	val = FIELD_PREP(ADS1015_CFG_COMP_QUE_MASK, ADS1015_CFG_COMP_DISABLE);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG,
+				 ADS1015_CFG_COMP_QUE_MASK, val);
 	if (ret)
 		return ret;
 
@@ -933,10 +927,12 @@ static void ads1015_power_down(void *p)
 {
 	struct ads1015_data *data = p;
 	struct regmap *map = data->regmap;
+	unsigned int val;
 	int ret;
 
-	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
-				 ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
+	val = FIELD_PREP(ADS1015_CFG_MOD_MASK, ADS1015_SINGLESHOT);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG,
+				 ADS1015_CFG_MOD_MASK, val);
 	if (ret)
 		dev_warn(regmap_get_device(map),
 			 "Failed to power down (%pe)\n", ERR_PTR(ret));
@@ -948,6 +944,7 @@ static int ads1015_probe(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	struct iio_dev *indio_dev;
 	struct ads1015_data *data;
+	unsigned int cfg_mode;
 	struct regmap *map;
 	int ret;
 	int i;
@@ -1018,19 +1015,20 @@ static int ads1015_probe(struct i2c_client *client)
 		unsigned int cfg_comp_mask = ADS1015_CFG_COMP_QUE_MASK |
 			ADS1015_CFG_COMP_LAT_MASK | ADS1015_CFG_COMP_POL_MASK;
 		unsigned int cfg_comp =
-			ADS1015_CFG_COMP_DISABLE << ADS1015_CFG_COMP_QUE_SHIFT |
-			1 << ADS1015_CFG_COMP_LAT_SHIFT;
+			FIELD_PREP(ADS1015_CFG_COMP_QUE_MASK,
+				   ADS1015_CFG_COMP_DISABLE) |
+			FIELD_PREP(ADS1015_CFG_COMP_LAT_MASK, 1);
 
 		switch (irq_trig) {
 		case IRQF_TRIGGER_FALLING:
 		case IRQF_TRIGGER_LOW:
-			cfg_comp |= ADS1015_CFG_COMP_POL_LOW <<
-					ADS1015_CFG_COMP_POL_SHIFT;
+			cfg_comp |= FIELD_PREP(ADS1015_CFG_COMP_POL_MASK,
+					       ADS1015_CFG_COMP_POL_LOW);
 			break;
 		case IRQF_TRIGGER_HIGH:
 		case IRQF_TRIGGER_RISING:
-			cfg_comp |= ADS1015_CFG_COMP_POL_HIGH <<
-					ADS1015_CFG_COMP_POL_SHIFT;
+			cfg_comp |= FIELD_PREP(ADS1015_CFG_COMP_POL_MASK,
+					       ADS1015_CFG_COMP_POL_HIGH);
 			break;
 		default:
 			return -EINVAL;
@@ -1049,8 +1047,9 @@ static int ads1015_probe(struct i2c_client *client)
 			return ret;
 	}
 
+	cfg_mode = FIELD_PREP(ADS1015_CFG_MOD_MASK, ADS1015_CONTINUOUS);
 	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
-				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
+				 cfg_mode);
 	if (ret)
 		return ret;
 
@@ -1074,9 +1073,11 @@ static int ads1015_runtime_suspend(struct device *dev)
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
 	struct ads1015_data *data = iio_priv(indio_dev);
 	struct regmap *map = data->regmap;
+	unsigned int val;
 
+	val = FIELD_PREP(ADS1015_CFG_MOD_MASK, ADS1015_SINGLESHOT);
 	return regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
-				  ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
+				  val);
 }
 
 static int ads1015_runtime_resume(struct device *dev)
@@ -1084,10 +1085,12 @@ static int ads1015_runtime_resume(struct device *dev)
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
 	struct ads1015_data *data = iio_priv(indio_dev);
 	struct regmap *map = data->regmap;
+	unsigned int val;
 	int ret;
 
+	val = FIELD_PREP(ADS1015_CFG_MOD_MASK, ADS1015_CONTINUOUS);
 	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
-				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
+				 val);
 	if (!ret)
 		data->conv_invalid = true;
 
-- 
2.39.5

