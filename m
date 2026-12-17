Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546860;
	b=EH/mGVXmsRCaOToskHiNia/G7G7CprbzENuWQMEROPs5VPZUVdQBtMGVIHyfU1whhbNI
	 WSIbaGZF+6Ssy+dc4ovY/RexdGoytmkR1XitU7bfUGy9uhlv7CKRieAP2etlNQCuC6Cbb
	 TOigA8yqhoF7Uoy/xNKKU8gM7kZ7ZvSn8v8ZAYOgrL3fMZVj7smouLclNV1oMu9zEa2lT
	 +dMFABkpVaz0kbA8pCdryxiqq/ukngO0hZRblMlNaa4brhd2/nbc3GJPN9Mr3RaBkq03m
	 LrVVDjOoxca8YfBGfxGLvqwq7cPg9/i7Www5tORdGdPHodJ/Aae8YdTg2SIG8F6yeFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
	b=cx90L9E4Cp3i17g9lI5GLJDJF9o9NFk4FoXagb3c4YR/FqnJsXpvTJVqRTqeqajIs6+5
	 b0uuP1YTDVvIt2pCfhSOsZkye2RkAmYdcl8f/9iZDSmlNfkZZKgUKkkjiguld4OJRvD65
	 O3LEvUkbiGm0i0onC0bXuuyct9MWGB+0UWrkr8E9DhV+dvZOAgkDUrL+Y0rLSkBGn1Blj
	 70zD6K/wkUDDFpI1sDMsqDWLnf15thuayK34GPHU1Jn9kYkYoi/HM1rES3ATBzGaAkJR3
	 rO5RbNT3qCvDqLGbghNGNbXL7uK40Z6+LKJhgBU5CeQetN6LKl8yIbwWrz2n/TkfcUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UkPfmwn5;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F01606A693
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F01606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UkPfmwn5
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ee895fc8so191436366b.0
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546859; x=1798151659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
        b=UkPfmwn5IQl59idhiQbUy1vRan0dUKRegCKcqO7KXrrSfWycqdcyanU64dHSV4otef
         SLkGdMedUkaQWqF1T4kXVMxozrEADM286XDAS0zgcEp/7V8rBUW3S1Syh//GNOXk9/uU
         +bzQcGu3tBgVJ2JH96NTLxAjO7D1awIvRg+kym4SD7KfoppVRXgnex1SyXhcnIMXunBe
         UJghJ6Y3x/St0o1tOxbWHGHlRGhhqPOPztSA2l/8jdy70Qsy+W/wj7ZPILISgjvSdOan
         yF1q9hxQGEyWRF66dQbBInvPyFLHHng37XisuMA6HJ7m8ng7srSWjcp0pP9n8EM5zg/i
         aUnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546859; x=1798151659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
        b=1aPZgv7SwoxYqhUA8J4ka8O4Hh9m2xMAQkd+sfvR8N3bqsFm58ufd9+0a0Hi8TcKWo
         Y993xPGSWKVdfy8Y9fRBMaZ78/QvxZQ0APs/YIevQgnVfHUmMIvudvhx1wVRBrjnsI8x
         YqnygM4/n1UgKu7DdVcUBdNSRfFcxOOMyR1uRQJfRu/dLAX1G6YKcDP8/RGI48ecWcZm
         z4m91UhPY1zjFj7tHtV4d2a3L0RWr6NFXrj2QHsEJDlUqTYsRqX225nYU17oKWP8i5m6
         soa9Q7981wm7bCMnUF1ZHFmScLZ3FJJq0XQ594M4PsUy+xcLY4An66dMVpgbFnQqUc3V
         MuSA==
X-Forwarded-Encrypted: i=1; AL+hErFrNb6fyHyiVbcKsWcgzahyD51QrkqvopByHSwFC6mqP7M+ly+vAss4RsnvDnNVLs/FBjqfhRuPj70=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4n1amc624NtF9WAP6gwffXc25QVzGW9zEtaw127dUO8yMBs4k
	d7Ng4OaNQR4Tnuf6lCJS8Ld5+Ro+Nn2Mw9RTdFzvkNrdch2ltCRtLPB1Cs+A0iGkYH8=
X-Gm-Gg: AZFdTZfA/nSOxE189hsFXSyViCk2FxFaB0m55F5h8GyufQSej9cOUFbhvOXwjiSrMfZ
	lYkkZekEq193CFRaC6dAfW6eHwadRm2JHCdZE7FeV9GfckUSQs3d5wL+8yxkVxqsNS60Yqxn+Py
	WvKWUf+04UmBNL5TUKYLItGnckshEA41nyRIc5KmdixNH1c+CoPNDJ5HgJbBDv7LDkKRur0hOJ2
	oeLdJqChmtS5s65o8vEcmSI46UWKo3RmP6zCaj+frM5SUKmlFJKye57KJKl0GF+D/oTJlBmEdla
	eLojE0OaQQWLpWwxwEY5b9HPAc8sD212DBZENgx3qznV/UkeH/YJJUboqRtyo8Ee43I14co5jRq
	ih9aDeS6vOY7GNdHUbzP8jlLiMw65aRtWcnbVYOsQrU7mZwCXj2ZJAFAOLkHbw3p2JH4Y1tXBpk
	b7Pzsmd5tpSZ0uFz1wXC9+eyW/Oz7esvGGUj65oGWc7AnP7VFtJP/2yEkwRRJ6IEkmFGzh8emoc
	z9paCAwdee6na191GxOImsHfq2pmf7ydRESWUTup5C3dWzzpG25VQTJrqIyUAhzk2FHrIpjshoW
	JAQWQyuEM8d3EIEL8O2EEm2jB4q9IDIncD/5wXJ1w3F8jlkHgA0iOeFZM+HJibFty355yo4wfcJ
	nEFko/zxSR2F//pjUsyiXyxd8qRA1Tdsnd6o5aIs=
X-Received: by 2002:a17:907:3f98:b0:c55:854c:3735 with SMTP id a640c23a62f3a-c56a3583a3bmr230775766b.9.1797546858635;
        Thu, 17 Dec 2026 14:34:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:14 +0000
Subject: [PATCH v2 13/18] iio: adc: s2mpg10-meter: add chip info structure
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Move S2MPG10-specific regulator inputs, external rail names, register
addresses and DSM trim offset into a chip info structure matched via OF
or platform device ID data, preparing the driver for additional S2MPG
variants.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 89 +++++++++++++++++++++++++++++------------
 1 file changed, 64 insertions(+), 25 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 0a3fc465315f..b92e9c3ac076 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -146,6 +146,19 @@ struct s2mpg10_meter_input {
 	u32 power_lsb_pw;
 };
 
+struct s2mpg10_meter_info {
+	const char *name;
+	const struct s2mpg10_meter_input *inputs;
+	unsigned int num_inputs;
+	const char * const *ext_names;
+	u8 reg_acc_mode;
+	u8 reg_lpf_mode;
+	u8 reg_bucken;
+	u8 reg_muxsel;
+	u8 reg_lpf_coeff;
+	u8 dsm_trim_offset;
+};
+
 struct s2mpg10_meter_rail {
 	const char *label;
 	u64 current_lsb_pa;
@@ -173,6 +186,7 @@ struct s2mpg10_meter_slot {
 struct s2mpg10_meter {
 	struct device *dev;
 	struct regmap *regmap;
+	const struct s2mpg10_meter_info *info;
 	struct s2mpg10_meter_rail *rails;
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
@@ -289,6 +303,19 @@ static const char * const s2mpg10_meter_ext_names[] = {
 	"vsen1", "vsen2", "vsen3",
 };
 
+static const struct s2mpg10_meter_info s2mpg10_meter_info = {
+	.name = "s2mpg10",
+	.inputs = s2mpg10_meter_inputs,
+	.num_inputs = ARRAY_SIZE(s2mpg10_meter_inputs),
+	.ext_names = s2mpg10_meter_ext_names,
+	.reg_acc_mode = S2MPG10_METER_CTRL3,
+	.reg_lpf_mode = S2MPG10_METER_CTRL4,
+	.reg_bucken = S2MPG10_METER_BUCKEN1,
+	.reg_muxsel = S2MPG10_METER_MUXSEL0,
+	.reg_lpf_coeff = S2MPG10_METER_LPF_C0_0,
+	.dsm_trim_offset = S2MPG10_METER_DSM_TRIM_OFFSET_WA,
+};
+
 static const int s2mpg10_meter_int_freqs[][2] = {
 	{ 7, 812500 }, { 15, 625000 }, { 31, 250000 }, { 62, 500000 },
 	{ 125, 0 }, { 250, 0 }, { 500, 0 }, { 1000, 0 },
@@ -417,7 +444,7 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 	if (!ret)
 		ret = r;
 
-	r = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1, zero,
+	r = regmap_bulk_write(st->regmap, st->info->reg_bucken, zero,
 			      sizeof(zero));
 	if (!ret)
 		ret = r;
@@ -461,17 +488,17 @@ static int s2mpg10_meter_enable_hw(struct s2mpg10_meter *st,
 			ext_en = S2MPG10_METER_EXT_CH_ALL;
 	}
 
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_MUXSEL0, mux,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_muxsel, mux,
 				sizeof(mux));
 	if (ret)
 		goto err_stop;
 
-	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL4, lpf_mode);
+	ret = regmap_write(st->regmap, st->info->reg_lpf_mode, lpf_mode);
 	if (ret)
 		goto err_stop;
 
 	bucken_le = cpu_to_le16(bucken);
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_bucken,
 				&bucken_le, sizeof(bucken_le));
 	if (ret)
 		goto err_stop;
@@ -578,7 +605,7 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 
 	lockdep_assert_held(&st->lock);
 
-	if (st->dsm_trim_applied)
+	if (!st->info->dsm_trim_offset || st->dsm_trim_applied)
 		return 0;
 
 	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
@@ -592,7 +619,7 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
 	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
 	trim = orig;
-	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+	adjusted = min(trim + st->info->dsm_trim_offset, S8_MAX);
 
 	ret = s2mpg10_meter_dsm_trim_write(st, adjusted, orig);
 	if (ret)
@@ -650,13 +677,13 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	st->hw_int_rate = FIELD_GET(S2MPG10_METER_CTRL1_INT_SAMP_RATE, val);
 
 	memset(lpf_coeff, S2MPG10_METER_LPF_C0_BYPASS, sizeof(lpf_coeff));
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_LPF_C0_0,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_lpf_coeff,
 				lpf_coeff, sizeof(lpf_coeff));
 	if (ret)
 		return ret;
 
 	/* Accumulate power on all slots */
-	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, st->info->reg_acc_mode, 0);
 	if (ret)
 		return ret;
 
@@ -1322,10 +1349,11 @@ static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-static int s2mpg10_meter_find_input_idx(u32 reg)
+static int s2mpg10_meter_find_input_idx(const struct s2mpg10_meter_info *info,
+					u32 reg)
 {
-	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
-		if (s2mpg10_meter_inputs[i].id == reg)
+	for (unsigned int i = 0; i < info->num_inputs; i++) {
+		if (info->inputs[i].id == reg)
 			return i;
 	}
 
@@ -1360,7 +1388,7 @@ static int s2mpg10_meter_init_ext_rail(struct s2mpg10_meter *st,
 	r->id = reg;
 	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
 	r->slot = -1;
-	r->label = s2mpg10_meter_ext_names[idx];
+	r->label = st->info->ext_names[idx];
 
 	return 0;
 }
@@ -1372,22 +1400,21 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 	u64 seen_int = 0;
 
 	st->rails = devm_kzalloc_objs(dev, *st->rails,
-				      ARRAY_SIZE(s2mpg10_meter_inputs) +
-				      S2MPG10_METER_NUM_EXT);
+				      st->info->num_inputs + S2MPG10_METER_NUM_EXT);
 	if (!st->rails)
 		return -ENOMEM;
 
-	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
+	for (unsigned int i = 0; i < st->info->num_inputs; i++) {
 		st->rails[i] = (struct s2mpg10_meter_rail) {
-			.label = s2mpg10_meter_inputs[i].name,
-			.current_lsb_pa = s2mpg10_meter_inputs[i].current_lsb_pa,
-			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
-			.id = s2mpg10_meter_inputs[i].id,
-			.muxsel = s2mpg10_meter_inputs[i].muxsel,
+			.label = st->info->inputs[i].name,
+			.current_lsb_pa = st->info->inputs[i].current_lsb_pa,
+			.power_lsb_pw = st->info->inputs[i].power_lsb_pw,
+			.id = st->info->inputs[i].id,
+			.muxsel = st->info->inputs[i].muxsel,
 			.slot = -1,
 		};
 	}
-	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);
+	st->num_rails = st->info->num_inputs;
 
 	device_for_each_child_node_scoped(dev, child) {
 		struct s2mpg10_meter_rail *r;
@@ -1413,7 +1440,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			if (ret)
 				return ret;
 		} else {
-			int idx = s2mpg10_meter_find_input_idx(reg);
+			int idx = s2mpg10_meter_find_input_idx(st->info, reg);
 
 			if (idx < 0)
 				return dev_err_probe(dev, -EINVAL,
@@ -1561,12 +1588,23 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 
 static int s2mpg10_meter_probe(struct platform_device *pdev)
 {
+	const struct s2mpg10_meter_info *info;
 	struct device *dev = &pdev->dev;
 	struct iio_dev *indio_dev;
 	struct s2mpg10_meter *st;
 	struct regmap *regmap;
 	int ret;
 
+	info = device_get_match_data(dev);
+	if (!info) {
+		const struct platform_device_id *id = platform_get_device_id(pdev);
+
+		if (id)
+			info = (const struct s2mpg10_meter_info *)id->driver_data;
+	}
+	if (!info)
+		return -ENODEV;
+
 	regmap = dev_get_regmap(dev->parent, "meter");
 	if (!regmap)
 		return dev_err_probe(dev, -ENODEV,
@@ -1579,6 +1617,7 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	st = iio_priv(indio_dev);
 	st->dev = dev;
 	st->regmap = regmap;
+	st->info = info;
 	st->int_rate = S2MPG10_METER_INT_RATE_DEFAULT;
 	st->ext_rate = S2MPG10_METER_EXT_RATE_DEFAULT;
 
@@ -1615,7 +1654,7 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	indio_dev->name = "s2mpg10";
+	indio_dev->name = info->name;
 	indio_dev->info = &s2mpg10_meter_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
@@ -1801,13 +1840,13 @@ static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
 };
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {
-	{ .compatible = "samsung,s2mpg10-meter" },
+	{ .compatible = "samsung,s2mpg10-meter", .data = &s2mpg10_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
 
 static const struct platform_device_id s2mpg10_meter_id[] = {
-	{ "s2mpg10-meter" },
+	{ "s2mpg10-meter", (kernel_ulong_t)&s2mpg10_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);

-- 
2.98.0.rc1.299.g237ac43ce3-goog

