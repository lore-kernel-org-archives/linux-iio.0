Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969268;
	b=oKKKrOm3qU+3LRUafS7+BggJMYIDOKmswI3SPkMjhd88C1UbwfJSZYFxyek8B3FCpibP
	 QJ/78Jx0loFsB2SjZUb7TmskR5vWP6CcbrB1Eowrk7jpdbdHQOGR24R3hwbmiu4cYABfg
	 eimCFuCerBx+DaxzaA5QKHPlpG30rmItLbIesTw4RUu22XFWe5aAYKmwy6rVgNjF5Y/LA
	 gw09IMoId2/oPGJ5/yj8s26+Qad1uw4aqNgQkY+6nC9ozsMJErcUyrHxwq7tIagveIOhB
	 bfb05qbpJ4CsgIDhPRZJCtF/uWUYQlfplUSbTU1jvOZMlF8PnQbGWfyheoyn1CYEn3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CtPurh9nP5v6J/PdC9q4yr2Kpc3EGfiQcCFQ/T/qOS0=;
	b=147cLFMB4zCs+WsgXtI+sTcY/Wi0+at17jiYtKLS0oAheRv1vMIA6/PUKa4pAQRFx5kX
	 EkODpsUnOE9xZjbin0ik87fV758oo4sSDJVf2lDWLvcWDH2f9msJGl3yOhHiS71vJgj9Y
	 6/uNwmixSi9L2Z7FrJscfcY5FFrowi9cQZ6bJeqXS+nKwWRZDQK8zBMJ8SkHP+qurqn6n
	 fJZKDrQJ6WiuKwD5FUitMvY7CSsevIjsFv9jmeRPaVKXYyZrea2BFiX+e5is/mWhqcOST
	 R3RmMS6uysXJBDk2Qs8mvvRbZ2b0vBC4JhFaqFV8rtww0stTVgHFsEXXUhZ4ajIr6aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMgDoybe;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8287B606A33C
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8287B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMgDoybe
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f06ff94acfso1899675ad.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969268; x=1797574068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtPurh9nP5v6J/PdC9q4yr2Kpc3EGfiQcCFQ/T/qOS0=;
        b=EMgDoybehySc4Uvz43CbMPMNyYq+vrrNenhDcEwRSC6Ptsa0gvC//d9Ky8IaNizO4m
         j0XgWRXU81pd15l7gHsfe4uG0s62N+j645+9pQoXJH8gM8cBW/5RkDY29kIRWI8El6D2
         QDIN7uWkXqAA7bM2unl8QDP3+X00yiehBO/bTGyu1m/bYaTg7dJL+9+B9uZLcwbems7S
         At9uOb8fg7g0CNRddrPuEnBa+tqvB2iG2kGXUGQOA9m5yk/xqz63ALnwGb4TXUl4kmoc
         V6YSkjwu+nSWLR6lfy9FtLxcnmx6pwx0JDBNfqQEnZTk3VoHUWLjKr+jbahJT3jkmUfz
         hvyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969268; x=1797574068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtPurh9nP5v6J/PdC9q4yr2Kpc3EGfiQcCFQ/T/qOS0=;
        b=bNNPX3TjmKHpvBDk6ZuW7QLs3PzzC1TyM/hmvGt+XT6tRH7igPH85OxxOF4DnBMJAS
         8+75dT5o/74btjyUtV29NH9WMcvSTlbBwltlx77LRd+QLRZMbXZlh3HqYLnCkKP/NXkk
         Lq/YwTUfohQwrD+40+dFKdTla1V9WBToHrQIdBS6cQdDqvX3P8HAVekGWxxWcs2GM9yT
         v06NPyThVy7ehfJvM2kCyDHkDSwHHWe3gUzCaLtyH1C5pvoA2ZBB8L6ixJL43/8v+VOJ
         cIC2eUEwlQivU9CLU1lgDQKp8TtAQHhqyNNJhA5X8DxbeCSCe24Wf4gauS1Z/iav6d4j
         p13Q==
X-Forwarded-Encrypted: i=1; AL+hErEX5RHfB+AarTwbkH3fGD8WerYSqR+NWNJyaMeivQBATHp9clblT7lGBX7Prv7bP71IDvou4RrS/jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4ELVxiIuOMPdJImY7rvA5mZvHYKX0++R61P5wwpxrOav4KItP
	6RwpUq0Hg44dDp+Hq67UJNQSYaU/0shkNnKS4/WyLGdtbhnojnrt3FZc
X-Gm-Gg: AZFdTZcBgY7HDpY1ZbYnHpZ43vds7ZOKoT/PsZRyayfwhgCMgyYcORohSfHFnbqX7gq
	SA1jA4Lsl3n4d2PZsy0ANGfnqI2qXRt9PzbDqXnxa0wQfK2eAhNFTFxFh723aufHWA+/oqLYcjM
	ET6FWJ5ZxHVujkwI6z6QdvCyXJMbjb8+jnkDaQO6dP1l0N9X1dI9vWraawQACGN1AawCU9GFr1T
	Mf4PwG6beb3PYksMWWfElts0KDyhIJep5O3/zLOtROdxRTc7EVKTutd+NsXS5r6T/bdJP5bZs6I
	5VUVTrl4pJ2B2vJ3K6igVDQjCcfVaarkAdNxCzdrvmfIRNASyXJr/O21Ej0cYSYCyoG2AOAbPz4
	41mPrjDywXqWh1o0Wcz5ueneKqe2jBXAcxk6TZi6eq7l1yJoVbDaB8M2+rvXMZNbPJiQsA33NVi
	P8FtO0us0mZTYhgFzNg/9gAAQVVN7ZYJPVyvRD3L99gbjuhoSv/4IVTLi6MMT7PoyLFc7P188o6
	G9lR8KikHRub4/KVljKjH+8b5iKny00JOsVWAHWfyQhF0GDLYd9E/reScGzYpMUYaq20QuR11v7
	AbgejLCSOUgCvas9kCmDjxnKkWmv2DvhtTmNEPybnX9QQnwr7rkM7lgGtFCu7rffaTQZrTlqiNu
	Q5B+bpED4BQNJgLbe5QhjWbw=
X-Received: by 2002:a17:903:3c63:b0:2ef:f61c:f72 with SMTP id d9443c01a7336-2f47bc7f622mr15109615ad.72.1796969267736;
        Thu, 10 Dec 2026 22:07:47 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:47 -0800 (PST)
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
Subject: [PATCH v7 03/11] iio: adc: ti-ads1015: use local device pointer in probe
Date: Fri, 11 Dec 2026 11:37:07 +0530
Message-Id: <20261211060715.22557-4-architanant5@gmail.com>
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

Introduce a local device pointer 'dev' in ads1015_probe()
to avoid accessing &client->dev repeatedly.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 3c2f27f41093c..af3ba6b75c410 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -966,6 +966,7 @@ static void ads1015_power_down(void *p)
 static int ads1015_probe(struct i2c_client *client)
 {
 	const struct ads1015_chip_data *chip;
+	struct device *dev = &client->dev;
 	struct iio_dev *indio_dev;
 	struct ads1015_data *data;
 	int ret;
@@ -975,7 +976,7 @@ static int ads1015_probe(struct i2c_client *client)
 	if (!chip)
 		return dev_err_probe(&client->dev, -EINVAL, "Unknown chip\n");
 
-	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
 		return -ENOMEM;
 
@@ -1022,7 +1023,7 @@ static int ads1015_probe(struct i2c_client *client)
 		return PTR_ERR(data->regmap);
 	}
 
-	ret = devm_iio_triggered_buffer_setup(&client->dev, indio_dev, NULL,
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      ads1015_trigger_handler,
 					      &ads1015_buffer_setup_ops);
 	if (ret < 0) {
@@ -1058,7 +1059,7 @@ static int ads1015_probe(struct i2c_client *client)
 		if (ret)
 			return ret;
 
-		ret = devm_request_threaded_irq(&client->dev, client->irq,
+		ret = devm_request_threaded_irq(dev, client->irq,
 						NULL, ads1015_event_handler,
 						irq_trig | IRQF_ONESHOT,
 						client->name, indio_dev);
@@ -1070,22 +1071,22 @@ static int ads1015_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ret = devm_add_action_or_reset(&client->dev, ads1015_power_down, data);
+	ret = devm_add_action_or_reset(dev, ads1015_power_down, data);
 	if (ret)
 		return ret;
 
 	data->conv_invalid = true;
 
-	ret = pm_runtime_set_active(&client->dev);
+	ret = pm_runtime_set_active(dev);
 	if (ret)
 		return ret;
-	pm_runtime_set_autosuspend_delay(&client->dev, ADS1015_SLEEP_DELAY_MS);
-	pm_runtime_use_autosuspend(&client->dev);
-	ret = devm_pm_runtime_enable(&client->dev);
+	pm_runtime_set_autosuspend_delay(dev, ADS1015_SLEEP_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return ret;
 
-	return devm_iio_device_register(&client->dev, indio_dev);
+	return devm_iio_device_register(dev, indio_dev);
 }
 
 static int ads1015_runtime_suspend(struct device *dev)
-- 
2.39.5

