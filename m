Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619107;
	b=N+MIyxoQwuthX1IGqap4OOm31UYW1spgGp3EU7mH0pvemNqGIdZE4LM+rVoX3/OiVaJ2
	 qh/XEJmqZ22yHHfxkMj+yq7bUWRzHeyAQ8jSuhq019LIBx5bhIxE7wzxIXhlAGR5tZ5RY
	 dPDBUq7dyVow6NkDESXuzxUMEQ9/ncWEeptFo86RxjU4ceMXtUTG6VI197GYC8brIg86M
	 NTzW44qzxZaYzXrzLz73o5M6U5v3MnidjzyPScSTZ+s8NwW+zGRzGZdZUEgJfQjMCPYMD
	 cuCxfNmGoetljyo8NSwrLTPOPgBsfNDwGmdadTCcRLgMByMtJBQGu6+zuJzu2rGCJFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
	b=gNNy3aNK+VNGVr16Z8SSCvTh4r3s61raugnqrBMk0YG9XjTqz9RF+/eOM6leeUidL4Dg
	 SCNgk52p9TD3NENoqY8gEyx1VO6onZt9DCkqiTLxqYioS48ryK+fCwQyIStGcV3ERYJTQ
	 j8qb/drI4fo0rcKA920jjo75Q+6Ry7Dvhyo0QA9LBJGLV9q2o/yAsvZ5SXPfhAwAPaJCd
	 edK6vnuz6CluCRMQVKzsgE0fi97Mo6a1BEY1BbF1j0J/T6h3md5YoM8Knv5LY1cUz0eKy
	 yGyD3sqd+G2C0vnQf64APctBMnC5l+wNxE1G1yJSMUu3rUrtyuqyboCvKupUemhcCow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4PNmdr7;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E67606A682
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E67606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4PNmdr7
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71743cfafso41030415ad.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619106; x=1799223906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
        b=u4PNmdr7R0h6A/y0T3S5+Z12ibBGClG4QzOJfOynrePGqidaUq7itX0QC1OPKkQ5/9
         25HuAk4z5JtIAzVca+Cv8BCACcySzLyd6InBuBkfh0Jv2JL7UBcQkMMciZZvLhCP4uZE
         SRrnvQJb/5KUICCAHNuTzH/8YpDEMizt+Ja1pjPEBPAfYpKl6Y1hBkzYRv8UEy/TMV/1
         Hb5Vj6s1DnsKr0u/tH8YjKAhPzD7I28ZTQVmIMh35nJt1bpNWmEqWy0ArSHMDTKnUmDc
         7SZlH7XSgBaT7Tbh837Xw/jme13Iq/8REDo9k7a875gJhyS4P/+MumxTAuLi0xAze8wa
         AaDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619106; x=1799223906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
        b=XJs5igKVsyb+pDW8V9ig/obcS72zSQzSn/wN0jqWW4kFe8Xp48DQLHAWsm/AZslXkZ
         ecoLn9vPzAb1l/v4ce36PluU3RLWRjOkSsTyxkER0vzEw/pr4cTZFAEEU4ppzeMVr7v9
         LnVy/3ZPm0t8tL5G3DycQPE0huLTqu2opuVrNBsFyUVLSgGe6kRj9xp3WjeioB0IJFHq
         WNgw80SY/knhQtnJzZiU4VzI1Lq1CWG1h6RNaIWM1SvlN9l14XQ1I1dLPUlKYQwG7YHv
         1bNw1M54u1L/kanHxOZa5PZInzNe9Nnc1katjqQwmdjvyEo+p3IvIrh7HSrnBpDJrova
         /OXA==
X-Gm-Message-State: AB4q+uEZJ/puATPKjmhqgFTt4kRmtdzxVD++RrgS8mkxn5rBRz/YJoCB
	j6JScNN4X82BQbG5imOClweVlFSTw0m4QSqCIM5i4K7rYrjwer5UqjUf
X-Gm-Gg: AZFdTZdkm6BLG7Q/uJtc96AnvD4+vU/NeN8aY/f+JVSU22ZkPq/lQoJpj4VUCUx44k9
	8k1gVIy/m/1lxT4Kcam3F3k3xU5PMivbLRpcBGpeWj3WQ5dXKxEhtT2PZftFRy84ZlmCMkImY6u
	kr3evKASXNHxEc5dhuhIafWgZR1YejvrHhJr4MgLJcblJchH+Wqq96uU9C2vTS0UQMXz4xJ/MR2
	sXsuqD3gP8mFDl9KyZ4Fni83vLAHB4DbdaEUfb5U1iZMT4W1ady2uwT+SiZ0kVNma+HSKT6YLkC
	+2AvVHaFWKsusXs+5G/JWjmX5sHQQIjzxvNbsEi8wUlpdrzPoEivbmYXuooyhWZYgp8zO9mc9yO
	aFUI0zLotbn3JE3LgvxqPiMg7jaZCzTXmxIl00QHRWc0bKq1UaBhV/ZLAr7PuXLzWNRoq+NdFvB
	LNe2YBCG0vaKBjnvnH7LgHeqxKMkOyskRtLiZ7AGHKf11W8sbO3xkZFozF+PrgrXzzghRqZIuFj
	m9wYSOGdxxGAR6yS4suKUB10Jbo6XnZ5zRWtByS0aJHx3N0qX3zPu9d4HUQN7cAiSNujXdzBz55
	DeOc6Sd5mH4DzVY/u66fbgQZ6soqx72CRwN05si0JZcgYvA4jgYvOkcZ0qeWdRgV9Qx/GHv1Vf2
	9JWKn5hQwK8U5eBvDWUy6lA==
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id d9443c01a7336-2f7722eac7amr203251775ad.44.1798619105946;
        Wed, 30 Dec 2026 00:25:05 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:05 -0800 (PST)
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
Subject: [PATCH 10/12] iio: gyro: bmg160: move trigger setup into a helper
Date: Wed, 30 Dec 2026 16:23:31 +0800
Message-ID: <20261230082334.1664618-11-jerrysteve1101@gmail.com>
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

The trigger allocation and registration are currently inlined in
bmg160_core_probe(), while the interrupt setup code is about to grow
with trigger type parsing, interrupt pin selection and output mode
configuration.  Move the trigger setup into a dedicated helper to keep
bmg160_core_probe() focused on device initialization.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 91 ++++++++++++++++++++--------------
 1 file changed, 54 insertions(+), 37 deletions(-)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 4246042606a8..cb2c9393aa46 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -104,7 +104,6 @@ struct bmg160_data {
 	int slope_thres;
 	bool dready_trigger_on;
 	bool motion_trigger_on;
-	int irq;
 };
 
 enum bmg160_axis {
@@ -1059,6 +1058,57 @@ static const struct iio_buffer_setup_ops bmg160_buffer_setup_ops = {
 	.postdisable = bmg160_buffer_postdisable,
 };
 
+static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
+{
+	struct device *dev = regmap_get_device(data->regmap);
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	int ret;
+
+	ret = devm_request_threaded_irq(dev, irq,
+					bmg160_data_rdy_trig_poll,
+					bmg160_event_handler,
+					IRQF_TRIGGER_RISING,
+					"bmg160_event",
+					indio_dev);
+	if (ret)
+		return ret;
+
+	data->dready_trig = devm_iio_trigger_alloc(dev,
+						   "%s-dev%d",
+						   indio_dev->name,
+						   iio_device_id(indio_dev));
+	if (!data->dready_trig)
+		return -ENOMEM;
+
+	data->motion_trig = devm_iio_trigger_alloc(dev,
+						   "%s-any-motion-dev%d",
+						   indio_dev->name,
+						   iio_device_id(indio_dev));
+	if (!data->motion_trig) {
+		data->dready_trig = NULL;
+		return -ENOMEM;
+	}
+
+	data->dready_trig->ops = &bmg160_trigger_ops;
+	iio_trigger_set_drvdata(data->dready_trig, indio_dev);
+	ret = iio_trigger_register(data->dready_trig);
+	if (ret) {
+		data->dready_trig = NULL;
+		data->motion_trig = NULL;
+		return ret;
+	}
+
+	data->motion_trig->ops = &bmg160_trigger_ops;
+	iio_trigger_set_drvdata(data->motion_trig, indio_dev);
+	ret = iio_trigger_register(data->motion_trig);
+	if (ret) {
+		data->motion_trig = NULL;
+		return ret;
+	}
+
+	return 0;
+}
+
 int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 		      const char *name)
 {
@@ -1073,7 +1123,6 @@ int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 
 	data = iio_priv(indio_dev);
 	dev_set_drvdata(dev, indio_dev);
-	data->irq = irq;
 	data->regmap = regmap;
 
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
@@ -1098,42 +1147,10 @@ int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->info = &bmg160_info;
 
-	if (data->irq > 0) {
-		ret = devm_request_threaded_irq(dev,
-						data->irq,
-						bmg160_data_rdy_trig_poll,
-						bmg160_event_handler,
-						IRQF_TRIGGER_RISING,
-						"bmg160_event",
-						indio_dev);
-		if (ret)
-			return ret;
-
-		data->dready_trig = devm_iio_trigger_alloc(dev,
-							   "%s-dev%d",
-							   indio_dev->name,
-							   iio_device_id(indio_dev));
-		if (!data->dready_trig)
-			return -ENOMEM;
-
-		data->motion_trig = devm_iio_trigger_alloc(dev,
-							  "%s-any-motion-dev%d",
-							  indio_dev->name,
-							  iio_device_id(indio_dev));
-		if (!data->motion_trig)
-			return -ENOMEM;
-
-		data->dready_trig->ops = &bmg160_trigger_ops;
-		iio_trigger_set_drvdata(data->dready_trig, indio_dev);
-		ret = iio_trigger_register(data->dready_trig);
-		if (ret)
-			return ret;
-
-		data->motion_trig->ops = &bmg160_trigger_ops;
-		iio_trigger_set_drvdata(data->motion_trig, indio_dev);
-		ret = iio_trigger_register(data->motion_trig);
+	if (irq > 0) {
+		ret = bmg160_trigger_probe(data, irq);
 		if (ret) {
-			data->motion_trig = NULL;
+			dev_err(dev, "Error probing trigger\n");
 			goto err_trigger_unregister;
 		}
 	}
-- 
2.56.1

