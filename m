Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546862;
	b=0Ne4WuhTL8AXXL96myADvdbCz3Glm62a9k1efFxLPaZo02RlYDdBYJkcwKfjvoNY5FoE
	 M/DvTq8zSMhIEQkjfIb2fT5Aw4a8BEz++RZiAXnb8RroZTXpRwj8QJE6ZnKmqaFETCdgj
	 SspPBXymRSF8lMuegD4yR/0feWX/tkr/nsvB0C6vPzGhKMFiiJ6WNYk/H7II4Rzvj+voA
	 gT+rs7XkafnL1l+zXNNhg7/neNdYIFpXKOe6+PwBr4Mi+T9CCMPzYIw47VSuNHs6BkT0i
	 99OhDimrzgua/lRSWkPeDJZlq7lxuuWJ/X12Bw2XCAceeTUx7F5LHohV1QC2HQcQcIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
	b=VM1eRLO+RB6l52fOYv34bwBOG0vf9STi4KhovAuyiVnsu8dNiRxzCnJ+acpAPdXkKYC5
	 eL9a87974rKFF0LFAHNRpBU7aW0bW22wWXuAXthztUKTpsdN92gyLc4OR0ky5Koan+icE
	 H9G28+0Upr9bo8KRtQ2POIFKT9tqIixTpJgO74ed4xpc0MeKmIfh5P3pG+M3UImL8eCjv
	 vPdd7Xl0DQAygceQY79oKNhXqWP2Xn+QP3B85Jz6T3AcL79S3jk4hV75g9H7T1hO7Sgg7
	 IczCzu3vBtSoHyCJyZkFdnw03oBPie1VEo7ejAMySxdOmCRxfiABxOmL1VEcJyD/TLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=STelZsCK;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69485606A6A0
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69485606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=STelZsCK
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c560b2eaa55so188930666b.2
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546860; x=1798151660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
        b=STelZsCKPoavEeoG5gGjcBjQZ0Eyvj7RIYFNtl/3Ynh4QtVTIGuecmtP0Wd7JsEKyE
         euYO9fKjwt45incJvSdK9jlyVv7QCO+wkWtT+Ky0A4Ve4Ht0LN42ZT61vqnYfOMRLD9w
         AYL+bVxrd+enwEDcU+vA5fsMEYBBIEckuJdxe6J850Q5l6vDSJy5etr4MVvw+sXU7cN9
         +86BSTY3LkoC4Vb3qsD81Ob6n5Gq1pv7GwhTWX/PXkhc0JvjYyoMDPFHU3rNHlGcO77W
         ptETZaQ9yYOs+te0MREYJE1UWZCeuDmGZfR5jqZhw8IgOa5+b3h1XbqCWKCbW90ma2lU
         KJyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546860; x=1798151660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
        b=KrhgQEBUT1C2GNx0eHHCq2GlwXfgOhOpvz18K/ZXKLPkcxv4ffNSScYxFODKvITISK
         YrNClxVx7kOWO7r6KbSMs7dGZW3JyBmi2b3EeOawR+WO5pqFyHQQ9n706l6zwY/q22Mv
         RkoAGHz7A0qs9w8f/KAXT/9tJsY01BJhLMqqQfdIoLkRaIz6UDfaAdt3xtq0YBnl2Q3+
         E5lCwcQXs2s18O9wOtXC5KcZnfSkHtV19hP9yIs4BaXiGCWRI9isg0zz74bBcv9md8HF
         nncJG2BTbJgpoXVNjd+CE32eDCqzf0LSQcMg2yxkC//FV1NAxbE9eFMVPoF7BTEyBzGP
         H7Ew==
X-Forwarded-Encrypted: i=1; AL+hErFedQVfxCQlN+lJVtINV9ymy6535X15xSWo8/AkF4bKxF/vJzCUL4jSXkCto/Q/6RoXvMIdL3N5psE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpFEDpgwhCDnC9Bu9anFkLgDwhBZ6rgtoqJFzZ3Y13PgyzBz3R
	eQSiLSWUh6lZN7KZwX/pvlDouuDaYCrGsEdfyPOInITV000zvcV7C4yEgsfzNK7kUCs=
X-Gm-Gg: AZFdTZchT+UJtJM1wjaMtrOcLDi95U4IKHNAqKvRV5I15dI/N1uoF6Bw77fi5CX3Cgu
	nNJAaO7pUcU7i4r6W//ONV+vQQgU/qhZ1MhF5eI2EhkE3SUP0P7jL3fFrU6OjaUUDA5kStHOZlb
	sdmQ4pSLNKO/ppAg+WzOaiyEXRNna3bmiomj3VGoZ720RzekqDYQ9VSV9eELH7dGv5r/p0dntel
	sJcB2wfUGFH1dMK/ncErkiX86dP65PK6i8Dqj+SwjFAGgbBt5ebtnvXc7LvNRlXos/iEmczzeVg
	LK3WzQOWMdZ6Y61PP/8dVkPYwValVf2ItGsWbPQM1VUxLe2HjTPhZkJeKZDwpu/OJ/YRToGjmZA
	8Rc3c/OOae3BsY5odM4q6S2ZW6SUDBahcM0a4w5n8JneMAztGZRTyEzLrr26ff4MVJC22cftn+R
	qHMVNeUMRTqrAwL8fnKbJLT1j6KolzNBrVlwqjgfIMwmBO3+QiaAY2/DYWITAyUBDmO7ZpvtAXH
	3eM4PorF0vBSi0Wzylk2NcZ9Mpn7m5e1ivs2iWy5RMsg5TAkacGp6Cz2JW0R3Df3Dnmy8Zd9UBH
	bdueaKWeJkokCveG33ja4ENGTZ0jY+fvvWU94kNU7iVvnM9DfaAlY2HoupDxafET43yuFtXKlSp
	Xhw8qs+w+V/r4T1dm60G1Zf5NE2sSxQF8AfJ5iaeY
X-Received: by 2002:a17:907:e158:b0:c56:b7ff:1090 with SMTP id a640c23a62f3a-c56b7ff1ea5mr49074666b.20.1797546859859;
        Thu, 17 Dec 2026 14:34:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:15 +0000
Subject: [PATCH v2 14/18] iio: adc: s2mpg10-meter: add S2MPG11 support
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
Message-Id: <20261217-s2mpg1x-odpm-v2-14-662d53412758@linaro.org>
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

Add chip info, regulator input table and match entries for the Samsung
S2MPG11 PMIC power meter.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |  8 ++---
 drivers/iio/adc/s2mpg10-meter.c | 76 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 78 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 3741b05d001a..dbc3d2dbc1c3 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1669,14 +1669,14 @@ config RZT2H_ADC
 	  module will be called rzt2h_adc.
 
 config S2MPG10_METER
-	tristate "Samsung S2MPG10 PMIC power meter"
+	tristate "Samsung S2MPG10/S2MPG11 PMIC power meter"
 	depends on MFD_SEC_CORE || COMPILE_TEST
 	select IIO_BUFFER
 	select IIO_TRIGGERED_BUFFER
 	help
-	  Say yes here to build support for the power meter of the Samsung
-	  S2MPG10 PMIC. It measures the current, power and energy of the
-	  PMIC's regulator outputs and of external rails.
+	  Say yes here to build support for the power meters of the Samsung
+	  S2MPG10 and S2MPG11 PMICs. They measure the current, power and
+	  energy of the PMICs' regulator outputs and of external rails.
 
 	  To compile this driver as a module, choose M here: the module will
 	  be called s2mpg10-meter.
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index b92e9c3ac076..b733b5cf30fd 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -5,7 +5,7 @@
  * Copyright 2026 Linaro Ltd.
  * Author: André Draszik <andre.draszik@linaro.org>
  *
- * Samsung S2MPG10 PMIC power meter driver
+ * Samsung S2MPG10/S2MPG11 PMIC power meter driver
  */
 
 #include <linux/align.h>
@@ -28,6 +28,7 @@
 #include <linux/lockdep.h>
 #include <linux/math64.h>
 #include <linux/mfd/samsung/s2mpg10.h>
+#include <linux/mfd/samsung/s2mpg11.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -138,6 +139,16 @@
 #define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
 #define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
 
+/* Registers shared at identical addresses between S2MPG10 and S2MPG11 */
+static_assert((int)S2MPG10_METER_CTRL1 == (int)S2MPG11_METER_CTRL1);
+static_assert((int)S2MPG10_METER_CTRL2 == (int)S2MPG11_METER_CTRL2);
+static_assert((int)S2MPG10_METER_ACC_DATA_CH0_1 ==
+	      (int)S2MPG11_METER_ACC_DATA_CH0_1);
+static_assert((int)S2MPG10_METER_ACC_COUNT_1 ==
+	      (int)S2MPG11_METER_ACC_COUNT_1);
+static_assert((int)S2MPG10_METER_LPF_DATA_CH0_1 ==
+	      (int)S2MPG11_METER_LPF_DATA_CH0_1);
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -230,6 +241,10 @@ struct s2mpg10_meter {
 	.current_lsb_pa = 1953601954, .power_lsb_pw = 12210012
 #define S2MPG10_METER_CMT_BUCK \
 	.current_lsb_pa = 2930402930U, .power_lsb_pw = 18315018
+#define S2MPG10_METER_VM_BUCK \
+	.current_lsb_pa = 976800977, .power_lsb_pw = 12210012
+#define S2MPG10_METER_BB \
+	.current_lsb_pa = 879120879, .power_lsb_pw = 10989011
 #define S2MPG10_METER_150MA_DVS_NLDO \
 	.current_lsb_pa = 36630037, .power_lsb_pw = 228938
 #define S2MPG10_METER_150MA_NLDO \
@@ -242,12 +257,17 @@ struct s2mpg10_meter {
 	.current_lsb_pa = 73260073, .power_lsb_pw = 1831502
 #define S2MPG10_METER_450MA_DVS_NLDO \
 	.current_lsb_pa = 109890110, .power_lsb_pw = 686813
+#define S2MPG10_METER_450MA_NLDO \
+	.current_lsb_pa = 109890110, .power_lsb_pw = 1373626
 #define S2MPG10_METER_800MA_DVS_NLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 1221001
 #define S2MPG10_METER_800MA_NLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 2442002
 #define S2MPG10_METER_800MA_PLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 4884005
+/* From datasheet and downstream driver (not 1000 mA * 5.8 mV / 4095) */
+#define S2MPG10_METER_1000MA_NLDO \
+	.current_lsb_pa = 244200244, .power_lsb_pw = 1418251
 
 #define S2MPG10_METER_INPUT(_id, _mux, _name, _res) \
 	{ .id = S2MPG10_METER_##_id, .muxsel = _mux, .name = _name, _res }
@@ -316,6 +336,56 @@ static const struct s2mpg10_meter_info s2mpg10_meter_info = {
 	.dsm_trim_offset = S2MPG10_METER_DSM_TRIM_OFFSET_WA,
 };
 
+static const struct s2mpg10_meter_input s2mpg11_meter_inputs[] = {
+	S2MPG10_METER_INPUT(BUCK1, 0x01, "buck1s", S2MPG10_METER_CMD_BUCK),
+	S2MPG10_METER_INPUT(BUCK2, 0x02, "buck2s", S2MPG10_METER_CMT_BUCK),
+	S2MPG10_METER_INPUT(BUCK3, 0x03, "buck3s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK4, 0x04, "buck4s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK5, 0x05, "buck5s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK6, 0x06, "buck6s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK7, 0x07, "buck7s", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCK8, 0x08, "buck8s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK9, 0x09, "buck9s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK10, 0x0a, "buck10s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCKD, 0x0b, "buckd", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCKA, 0x0c, "bucka", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCKBOOST, 0x0d, "buckboost", S2MPG10_METER_BB),
+	S2MPG10_METER_INPUT(LDO1, 0x21, "ldo1s", S2MPG10_METER_800MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO2, 0x22, "ldo2s", S2MPG10_METER_150MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO3, 0x23, "ldo3s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO4, 0x24, "ldo4s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO5, 0x25, "ldo5s", S2MPG10_METER_450MA_NLDO),
+	S2MPG10_METER_INPUT(LDO6, 0x26, "ldo6s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO7, 0x27, "ldo7s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO8, 0x28, "ldo8s", S2MPG10_METER_1000MA_NLDO),
+	S2MPG10_METER_INPUT(LDO9, 0x29, "ldo9s", S2MPG10_METER_150MA_NLDO),
+	S2MPG10_METER_INPUT(LDO10, 0x2a, "ldo10s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO11, 0x2b, "ldo11s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO12, 0x2c, "ldo12s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO13, 0x2d, "ldo13s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO14, 0x2e, "ldo14s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO15, 0x2f, "ldo15s", S2MPG10_METER_150MA_PLDO),
+};
+
+/* s2mpg10_meter_parse_dt() tracks the inputs in a u64 */
+static_assert(ARRAY_SIZE(s2mpg11_meter_inputs) <= 64);
+
+static const char * const s2mpg11_meter_ext_names[] = {
+	"vsen4", "vsen5", "vsen6",
+};
+
+static const struct s2mpg10_meter_info s2mpg11_meter_info = {
+	.name = "s2mpg11",
+	.inputs = s2mpg11_meter_inputs,
+	.num_inputs = ARRAY_SIZE(s2mpg11_meter_inputs),
+	.ext_names = s2mpg11_meter_ext_names,
+	.reg_acc_mode = S2MPG11_METER_CTRL4,
+	.reg_lpf_mode = S2MPG11_METER_CTRL5,
+	.reg_bucken = S2MPG11_METER_BUCKEN1,
+	.reg_muxsel = S2MPG11_METER_MUXSEL0,
+	.reg_lpf_coeff = S2MPG11_METER_LPF_C0_0,
+};
+
 static const int s2mpg10_meter_int_freqs[][2] = {
 	{ 7, 812500 }, { 15, 625000 }, { 31, 250000 }, { 62, 500000 },
 	{ 125, 0 }, { 250, 0 }, { 500, 0 }, { 1000, 0 },
@@ -1841,12 +1911,14 @@ static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {
 	{ .compatible = "samsung,s2mpg10-meter", .data = &s2mpg10_meter_info },
+	{ .compatible = "samsung,s2mpg11-meter", .data = &s2mpg11_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
 
 static const struct platform_device_id s2mpg10_meter_id[] = {
 	{ "s2mpg10-meter", (kernel_ulong_t)&s2mpg10_meter_info },
+	{ "s2mpg11-meter", (kernel_ulong_t)&s2mpg11_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);
@@ -1864,5 +1936,5 @@ static struct platform_driver s2mpg10_meter_driver = {
 module_platform_driver(s2mpg10_meter_driver);
 
 MODULE_AUTHOR("André Draszik <andre.draszik@linaro.org>");
-MODULE_DESCRIPTION("Samsung S2MPG10 PMIC power meter driver");
+MODULE_DESCRIPTION("Samsung S2MPG10/S2MPG11 PMIC power meter driver");
 MODULE_LICENSE("GPL");

-- 
2.98.0.rc1.299.g237ac43ce3-goog

