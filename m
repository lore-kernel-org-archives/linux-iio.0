Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969302;
	b=GEa5CGzMGiwsrYUjcf/BGYLChvagoEFaUEo2Uyga/VoS6IFfTCCDZwQYtZ6/4C3nNBt9
	 6GQ1RCGDAdFTZhBaU/sb35LTfRa8x55LB+qRQ3lkAtAnJl7Og3JMlO8QnghAPUTqYFVKA
	 S2zUfhXK4bMtYWRVSbkLXEjedvN9FYm0DrUUz3tyDQ5Vtt6fqs5i9cHK35ryqlDgZocRJ
	 Uqwqxjy23G0pcaQYh06oE7D6wtyHeBm3cwC5QUF81GqXy/5gDn+T6Clex56652CDwuAl+
	 VjAvRPDg7c5MJRtnFfBZq+6WIVqFJWBdyxPumsPm+s4yqkGMAqqp20lm2nosu72WyAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BphrqPYAjP+ul3iQ/a50MEu3UlabiW0TgjXyosHw7L8=;
	b=DWMha4TmPDiN8uQk0VAnICU2s6tSA7fTp2zPzCr20TMrtTVdN4Cs5KXMpzaRTQz2gNb0
	 kpQPwI+BQJYy0SPMkmOJ68hweXSJOdLdBOeo1sUDTEfwK+E6uXyYHrx2gXNE/Na5NyM0M
	 zt7FLdbNxSm0Rbcq5axEh+/okFcPRBUX89aRVdaaMp6dxzlclJ9NfflHIJoKuEUxoncwq
	 XS6/IJkD2EgDyjF0vlMQD3Yij55t/WvkRMSpaHIGW+uUSk30L6leHtzWKFEIHxpe5z16R
	 eJlhfk4cbEO56HX6oE424odiFxR7kZCV4FCiPgT2JsncYWy4rwd4M7ybGGXxnlwI02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ3stSLK;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB7D606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ3stSLK
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02f04a426so4595395ad.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969301; x=1797574101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BphrqPYAjP+ul3iQ/a50MEu3UlabiW0TgjXyosHw7L8=;
        b=FZ3stSLK6rFcsfigRGZXE0gWU5sXehs1eDM7L5aHlrNk5sPE57Uc+Cj5qtuzQvjsUR
         aacX+W9ZdSYRaF8dzXLC+Ml673FNUESz5oj8Ti1oGYMGvyPCp04I8Xi1YiK9bLYa6lxJ
         M8h3HObGk8EdpR/XrtMp6Q+FtSgyH5Nq5wFVWMJuF7C+mEtaNblv43RMkdOvmRTcfHnp
         m1SI3sYz9mRZvZHGLNcp2el8bq1RN3i+64wXV6WIPA6b/jnjp39mNyp350qisyOL2m8p
         mxqa50N1M7G9sX0zfrnIP8Vhqt6w7n+qck55ySf3gBUeFvPJp3D2CYSJG5Hswub3VSnK
         00OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969301; x=1797574101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BphrqPYAjP+ul3iQ/a50MEu3UlabiW0TgjXyosHw7L8=;
        b=SEJtlMAT3Fzd5kbW+BQzFf9iPBgExxddTuDPxz4zHTSVUTv9SYyDTHlORyLmKOG3R5
         cBzZ4vqdlDTJIs9VPj2MrdEcanIzFwD/K4fJukq7h6NpdFE9z6V3nTB21l+qfCa5MYYu
         ok/Geeq6dqYVVfE3EqZS4xhf2ZFQWzxoCdDMDKu+jLtlc9HCBLePtYEaGfzy8Vzdqqg9
         anESdR7agnYCjgQN+zw2eb/WlcZdOS0N2TAS2zVK/pNCsqqIID8yyNUtgUxHmrEi0g6D
         VpbujOdZYQ3FZS7MGnxXr4QWpF53r051G9sWjx2lESd89UET7zE+yQy1ISX+EoF8B2V2
         FhHQ==
X-Forwarded-Encrypted: i=1; AL+hErEy5uxb9kzcqU6I67XjUnMPiart5+7sajDGtRF8Va2I19taczfJEIDwh3vmmd3HVflY0lwef7umYPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF5Mw5df2fzs7tK7VGWQdPn48m/Cse8HN1ECy+DEp5Mpn07MqB
	g+AK9xR/0pkjr5bsE0AedxTDrTX1Ah+AtGcvmZpqb1eRdO+O7jQrbm52
X-Gm-Gg: AZFdTZdMT5lN2SnsC07SnDarkENx08ysdx375KKdSZRHTm4HFeQ1vcB323L/GjTrhli
	iJCxpk598dr6D0PG75+kQJW7nKflrrNM2WXouc0fi6IQ3uH6Qc5mHIpOJK+qF2OTyMr0kWKcWBW
	ioIojIwGtFCPjsz+KYqOxcOPbAryrC9yeak83/ixURdG9O8CiXsn0qUI5ArmCysy0j2o6unsFtu
	d/yoHV9n7jvFW+rwi1ofyfJKIbg9/tQPm6HRIymPIS7mOwWtets6w2HvUbc+3I2GKELUGqXHQwz
	0sr1ZjGw3E8488f0IskV2J8v2rCA72rNpHydWQIWA337ijniNMEl3aNSf3Xd9Mz0wuXyS9LspZy
	4xQzr1/2ehwoUqhtzSF4nAm8jUvPrdL30yv3IME0uaxtmbbPABqI8/5AdjWq5ll8MtOMiCgFsmD
	8GeveFlFT4K+JR/MGkFz/TlYsHvNdgQNHvrQNX/Boeb8/ed3/wy4fx6bqw+CgeoTtd3iA4FWywZ
	tO4UP6ydLtNCLPtgkyLuxM8aKU0f1iJV5kfkqXa/dS8HlCwMHXTQ8H23ehWLIX6R4EMTSy78qi3
	iQ1iXNlZDFxGiS9+0a4PXD8v+1mWLvTWI4sT+pfGrPuDrz8cU+7F17gBQ3Mj9HAH/wfMyZv2mz2
	jtg==
X-Received: by 2002:a17:903:160c:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f47b595177mr15596165ad.7.1796969301433;
        Thu, 10 Dec 2026 22:08:21 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:21 -0800 (PST)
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
Subject: [PATCH v7 10/11] iio: adc: ti-ads1015: inline ads1015_set_conv_mode()
Date: Fri, 11 Dec 2026 11:37:14 +0530
Message-Id: <20261211060715.22557-11-architanant5@gmail.com>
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

The ads1015_set_conv_mode() helper function is a single-line wrapper
around regmap_update_bits().

Since the function is simple and only called during initialization and
power management state transitions, the wrapper is unnecessary. Remove
it and inline the regmap_update_bits() logic directly at the call sites
to improve code readability and traceabilty.

Where applicable, introduce a local 'map' pointer to keep the
inlined function calls concise.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 39 +++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index ba5593887a445..fd9897d81da10 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -929,21 +929,16 @@ static void ads1015_get_channels_config(struct i2c_client *client)
 	}
 }
 
-static int ads1015_set_conv_mode(struct ads1015_data *data, int mode)
-{
-	return regmap_update_bits(data->regmap, ADS1015_CFG_REG,
-				  ADS1015_CFG_MOD_MASK,
-				  mode << ADS1015_CFG_MOD_SHIFT);
-}
-
 static void ads1015_power_down(void *p)
 {
 	struct ads1015_data *data = p;
+	struct regmap *map = data->regmap;
 	int ret;
 
-	ret = ads1015_set_conv_mode(data, ADS1015_SINGLESHOT);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				 ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
 	if (ret)
-		dev_warn(regmap_get_device(data->regmap),
+		dev_warn(regmap_get_device(map),
 			 "Failed to power down (%pe)\n", ERR_PTR(ret));
 }
 
@@ -953,6 +948,7 @@ static int ads1015_probe(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	struct iio_dev *indio_dev;
 	struct ads1015_data *data;
+	struct regmap *map;
 	int ret;
 	int i;
 
@@ -1001,13 +997,15 @@ static int ads1015_probe(struct i2c_client *client)
 				indio_dev->channels[i].datasheet_name;
 	}
 
-	data->regmap = devm_regmap_init_i2c(client, chip->has_comparator ?
-					    &ads1015_regmap_config :
-					    &tla2024_regmap_config);
-	if (IS_ERR(data->regmap))
-		return dev_err_probe(dev, PTR_ERR(data->regmap),
+	map = devm_regmap_init_i2c(client, chip->has_comparator ?
+				   &ads1015_regmap_config :
+				   &tla2024_regmap_config);
+	if (IS_ERR(map))
+		return dev_err_probe(dev, PTR_ERR(map),
 				     "Failed to allocate register map\n");
 
+	data->regmap = map;
+
 	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      ads1015_trigger_handler,
 					      &ads1015_buffer_setup_ops);
@@ -1038,7 +1036,7 @@ static int ads1015_probe(struct i2c_client *client)
 			return -EINVAL;
 		}
 
-		ret = regmap_update_bits(data->regmap, ADS1015_CFG_REG,
+		ret = regmap_update_bits(map, ADS1015_CFG_REG,
 					cfg_comp_mask, cfg_comp);
 		if (ret)
 			return ret;
@@ -1051,7 +1049,8 @@ static int ads1015_probe(struct i2c_client *client)
 			return ret;
 	}
 
-	ret = ads1015_set_conv_mode(data, ADS1015_CONTINUOUS);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
 	if (ret)
 		return ret;
 
@@ -1074,17 +1073,21 @@ static int ads1015_runtime_suspend(struct device *dev)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
 	struct ads1015_data *data = iio_priv(indio_dev);
+	struct regmap *map = data->regmap;
 
-	return ads1015_set_conv_mode(data, ADS1015_SINGLESHOT);
+	return regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				  ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
 }
 
 static int ads1015_runtime_resume(struct device *dev)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
 	struct ads1015_data *data = iio_priv(indio_dev);
+	struct regmap *map = data->regmap;
 	int ret;
 
-	ret = ads1015_set_conv_mode(data, ADS1015_CONTINUOUS);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
 	if (!ret)
 		data->conv_invalid = true;
 
-- 
2.39.5

