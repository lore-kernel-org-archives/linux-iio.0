Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546854;
	b=Df062DNphvEsgQ9sd66oiTFZN+TwyzTOWnDDjuTH9gYklCwlzJpn6KT9mb5olDyU5IQC
	 pCSxDSGKSCe+Nt8HqXhUaXF6rdAWnwG4V7eYs1D1ZvG+2SSvhU/tI5e2XitKATQ6IlYh+
	 ehFuDi+5eq8uqMV9+j+JTJxZn8I2tbq0qOwmCNMKKoq87uKJ50tJGckEMgQvFXjG97ykJ
	 jjtNgc8iVhgwfWizU/xSamhzwwyueXKEGl0Epe5MXI874Qv8InV7O34mKp4wQjxP59pB1
	 amu8e8mTXQlHeCqu8qmnBhs2P+YAhgYT9YMGkQDEfVYhrNp2GKEMiiugS187B2YoAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EoC3R4st2RaevesXhVBgqtPHGQhNXd8S5Ro2NlZJUiA=;
	b=VparSpp9F8v10AS6vTVRYq7OsEByfI2CTQo0wuTrvoPPYQoEZ9dzvJF+oYdkrlDxihTe
	 fKgFqQzYsMkjlPwz27lr3NDqP6cxE09ie+NHGrd0aCR4rlm9GO4u/u8iGA0V9fWEV8qlE
	 xq+EH8yWDpKY5q8bUn4EizZQk8cvMiwhnNDCGi8aQaA9+5Ql8HSqygIIUDKYhaZY16Jl6
	 0QRXC2XpCEV20g5Rp8B16dQhY6UqhVuGjmlpA6YYtoQJzTiidNJhntjucxmIN2RLPVGxL
	 8992gvMpZ33nSjScdohOcZnhtjUh18Fziy/Fd356cP17o3g1ZBNHGjtjrYD5LH8ilBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zxWtdGAf;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B0960A261B
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B0960A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zxWtdGAf
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50aaad19fbso152777466b.0
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546853; x=1798151653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EoC3R4st2RaevesXhVBgqtPHGQhNXd8S5Ro2NlZJUiA=;
        b=zxWtdGAfqSQQvCFVcQpX+M73LPxGYDP1yzoUy6qdt2YDslGscCeRzzn+lRzQgezRXG
         HtPyYsr6Qn4d2JwAFQi8P4g2U9JAscd3xqZ/3sKcyx9p0DcFtN519vVcacffpiFgfPvW
         8bb5wrDUr7OeNGKbyg7offAflbgR6iCt92S/XTUpI0n9qPwQIxoIPlH+73llQThHkJZQ
         5ywPTw/B6uHszVQh1yrle/rn9NCurfi8O+sxKsQaVE9lM3/ZOhFogcOUseRoif23gA3O
         o18lKmnL+hRI/CcakBbAc09LKyIwR1ynz5dyk5rBCNZYGpp2owJcwgOzZbbyS1GXDzjA
         buWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546853; x=1798151653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EoC3R4st2RaevesXhVBgqtPHGQhNXd8S5Ro2NlZJUiA=;
        b=KsShZNjErT54Lvf6o5Oq0nA2AD2K2eTy4Vq5hyAL8p7nDxk6Em+/2dCqPWvlzXiaZu
         AVrFHVmu97Ne4aCxczR4xPDCwvPYKRsIaRLLpf2dYBDBOJTRQgz/2KG1Hbpx4zuUrCTl
         xluou+f26qxaZE30Nop0FFb/kk50c8tuXCR3MM8qtdreI7vZ14B+z2AE7ZTU1t5Guypj
         XdhWo8XVCxcn/W0w164Iv5NcApqBpFLIHIr2r7nWIsWIOJK0qYdsXVjj7B5VfdNyD39y
         UHdy/D9+GLFOETzjSsUwaa7QghWGxV/esAxFEfWi4yiTr281BSJvsishMy/FBVJ0z5bU
         4fBA==
X-Forwarded-Encrypted: i=1; AL+hErFm+Ddyba6RcDu8aDOJdnLX7XGEzBQyO+vK/L6Nc91CEPe8ouiQG6r7LKvc+jtpteBAF8I+4wky6k8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyxzCgJpXoF1OLJyR9/gcb2MYbjyiKY9mjln9GSqGbog2B+Zyc
	7hC13egkgRGMDznepmLrc9ArNMJ2RmSHMR5Kq4KboaozWWSIZpukPiZARIN9wNhraEE=
X-Gm-Gg: AZFdTZehsHfim7Th0liJ/FUSo4YLBoT7CEY5635E+gDHziP0q3dzl8vhePdn1G23p4e
	bFe/qi4z/ZHABnTH9AJNpKeuy4UOCT44EuiiRJnqLPVf+7MOYV1sjcZnP5NsGEOzz4viiCKBZQ8
	WfMDKdUpTuxo4UOn8wMcqtax7veY+pdO/6bks4ou1ikPXV0mSQwYcUVT9QlUPpdfq0l6Okn2UiU
	uCsIzDfAP+jYzd797ONbBMLtWD5zCwVC2GjngiDt+cDAg25B/9JcBReFx8LZAPOCcMRdMYcwinN
	55ISnahyrUl/haUgJfmII7tHkQd5K+u3/0QDWhLX0yK3NFIF41rL/EBuogGYmwHypy/aXuQ9piR
	MObtquI4ncIjX04RQXI1FlNOksPZIWOD72SqgCC37D81Xgyj/HeYxM+8xfXBbc2EXyIv2MOivOp
	kILr1FpxzW3Foc4OihpSzuk/uLAeh+ze6g58nkcoIY/qP9bTFW/oPnYw2jqzlftyGZ20VDRgTtn
	BSTpmxqhX3D1kmpbWdBEYWT5rfRPBSMT+/z6IogkHfnWeEFzKZVmgfIcHap0gfPXnR/CCZG/Qqx
	I1dQTZuLYcw/a/1NgLbhg0jsdGPUa5uTHaju27JCkmxoDA7Mnt05jXw0ee5ljWz9iRqeGd3+za5
	k5yKFfXYGzgBV9NOdaNftpsqOx6p42pjF+59EM9XKM9MQfhoJhDILNJjAxw6M
X-Received: by 2002:a17:906:478b:b0:c55:f01a:d12 with SMTP id a640c23a62f3a-c56bfbc6debmr14175066b.30.1797546852768;
        Thu, 17 Dec 2026 14:34:12 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:08 +0000
Subject: [PATCH v2 07/18] iio: adc: s2mpg10-meter: add external shunt
 channels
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
Message-Id: <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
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

Add support for the three external shunt-sensed rails described in
devicetree via channel@[1-3] and shunt-resistor-micro-ohms, exposing
their power, current and VSEN_P bus voltage channels.

The datasheet gives a 5.4 V / 4095 bus-voltage LSB and a maximum shunt
voltage of at least 30 mV, without printing the shunt or power LSB. Use
a 32.5 mV / 4095 shunt LSB (matching the downstream driver and fuel
gauge load-step measurements on Pixel 6/6 Pro) and the measured 3-bit
right shift between I*V and the 21-bit power register.

Whenever an external rail is measured, enable all three EXT_CH_EN bits:
with only a single bit set, external load steps read 12-13 % lower and
idle readings shift upward on Pixel 6/6 Pro.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 178 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 160 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 43454ad430ed..3bdb4bc1ee60 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -18,8 +18,10 @@
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
 #include <linux/lockdep.h>
+#include <linux/math.h>
 #include <linux/math64.h>
 #include <linux/mfd/samsung/s2mpg10.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
@@ -27,6 +29,7 @@
 #include <linux/regmap.h>
 #include <linux/string.h>
 #include <linux/sysfs.h>
+#include <linux/time64.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
 #include <linux/units.h>
@@ -39,8 +42,13 @@
 
 /* METER_CTRL1 */
 #define S2MPG10_METER_CTRL1_INT_SAMP_RATE	GENMASK(4, 2)
+#define S2MPG10_METER_CTRL1_EXT_METER_EN	BIT(1)
 #define S2MPG10_METER_CTRL1_METER_EN		BIT(0)
 
+/* METER_CTRL2 */
+#define S2MPG10_METER_CTRL2_EXT_CH_EN		GENMASK(5, 3)
+#define S2MPG10_METER_CTRL2_EXT_SAMP_RATE	GENMASK(2, 0)
+
 #define S2MPG10_METER_LPF_C0_BYPASS		0x80
 
 #define S2MPG10_METER_NUM_SLOTS			8
@@ -50,17 +58,44 @@
 /* Hardware MUXSEL register values */
 #define S2MPG10_METER_MUXSEL_BUCK_FIRST		0x01
 #define S2MPG10_METER_MUXSEL_BUCK_LAST		0x0d
+#define S2MPG10_METER_MUXSEL_VSENP_FIRST	0x1c
 #define S2MPG10_METER_MUXSEL_VBAT		0x1f
-
-#define S2MPG10_METER_MAX_VOLTS			1
+#define S2MPG10_METER_MUXSEL_EXT_FIRST		0x5c
+#define S2MPG10_METER_MUXSEL_EXT_LAST		0x5e
+#define S2MPG10_METER_NUM_EXT			3
+#define S2MPG10_METER_EXT_CH_ALL		GENMASK(S2MPG10_METER_NUM_EXT - 1, 0)
+/* VSEN_P of each external rail, and VBAT */
+#define S2MPG10_METER_MAX_VOLTS			(S2MPG10_METER_NUM_EXT + 1)
 
 #define S2MPG10_METER_INT_RATE_DEFAULT		3	/* 62.5 Hz */
+#define S2MPG10_METER_EXT_RATE_DEFAULT		3	/* 61.025 Hz */
 #define S2MPG10_METER_INT_SETTLE_PERIODS	2UL
 #define S2MPG10_METER_INT_SETTLE_DEFAULT_US \
 	(S2MPG10_METER_INT_SETTLE_PERIODS * 16000UL)	/* 16 ms @ 62.5 Hz */
+/* Measured external rail startup settling: 150 ms plus 6 sample periods */
+#define S2MPG10_METER_EXT_SETTLE_BASE_US	(150UL * USEC_PER_MSEC)
+#define S2MPG10_METER_EXT_SETTLE_PERIODS	6UL
+#define S2MPG10_METER_EXT_SETTLE_DEFAULT_US \
+	(S2MPG10_METER_EXT_SETTLE_BASE_US + \
+	 S2MPG10_METER_EXT_SETTLE_PERIODS * \
+	 DIV_ROUND_UP(USEC_PER_SEC * KILO, 61025))
 
+/*
+ * External rails: the datasheet gives a VSENP resolution of 5.4 V / 4095 and a
+ * maximum measurable shunt voltage of at least 30 mV, but prints no shunt or
+ * external power LSB. The shunt LSB of 32.5 mV / 4095 is about 0.01 % above
+ * the downstream driver's and fits measurements against the battery fuel
+ * gauge better than a 30 mV full scale. The power register holds the 24-bit
+ * I*V product shifted right by 3 bits (measured).
+ *
+ * The S2MPG10 datasheet also specifies an input-referred shunt offset voltage
+ * of up to 100 uV RMS (about 13 LSB) and a shunt gain error of up to 3 %,
+ * based on simulation, so readings of small currents are not meaningful.
+ */
 #define S2MPG10_METER_ADC_MAX			4095
+#define S2MPG10_METER_VSHUNT_FS_UV		32500
 #define S2MPG10_METER_VBUS_FS_UV		5400000
+#define S2MPG10_METER_EXT_POWER_SHIFT		3
 
 /*
  * Voltage inputs report the ADC code when their slot is in current mode. In
@@ -184,6 +219,10 @@ static const struct s2mpg10_meter_input s2mpg10_meter_inputs[] = {
 /* s2mpg10_meter_parse_dt() tracks the inputs in a u64 */
 static_assert(ARRAY_SIZE(s2mpg10_meter_inputs) <= 64);
 
+static const char * const s2mpg10_meter_ext_names[] = {
+	"vsen1", "vsen2", "vsen3",
+};
+
 static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 {
 	static const u8 zero[2];
@@ -192,11 +231,20 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 	lockdep_assert_held(&st->lock);
 
 	ret = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL1,
-				S2MPG10_METER_CTRL1_METER_EN);
+				S2MPG10_METER_CTRL1_METER_EN |
+				S2MPG10_METER_CTRL1_EXT_METER_EN);
+
+	r = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL2,
+			      S2MPG10_METER_CTRL2_EXT_CH_EN);
+	if (!ret)
+		ret = r;
+
 	r = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1, zero,
 			      sizeof(zero));
+	if (!ret)
+		ret = r;
 
-	return ret ?: r;
+	return ret;
 }
 
 static int s2mpg10_meter_start(struct s2mpg10_meter *st,
@@ -204,14 +252,21 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 			       unsigned int num_slots)
 {
 	u8 mux[S2MPG10_METER_NUM_SLOTS] = { };
+	u8 lpf_mode = 0, ext_en = 0;
+	unsigned long settle_us;
 	unsigned int ctrl1;
 	__le16 bucken_le;
-	u8 lpf_mode = 0;
 	u16 bucken = 0;
 	int ret;
 
 	lockdep_assert_held(&st->lock);
 
+	/*
+	 * With only one EXT_CH_EN bit set, an external rail reads differently
+	 * than with all three bits set, and only the latter followed load
+	 * steps measured by the battery fuel gauge. So whenever an external
+	 * rail is measured, enable all three external channels.
+	 */
 	for (unsigned int s = 0; s < num_slots; s++) {
 		u8 muxsel = slots[s].muxsel;
 
@@ -222,6 +277,9 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 		if (muxsel >= S2MPG10_METER_MUXSEL_BUCK_FIRST &&
 		    muxsel <= S2MPG10_METER_MUXSEL_BUCK_LAST)
 			bucken |= BIT(muxsel - S2MPG10_METER_MUXSEL_BUCK_FIRST);
+		else if (muxsel >= S2MPG10_METER_MUXSEL_EXT_FIRST &&
+			 muxsel <= S2MPG10_METER_MUXSEL_EXT_LAST)
+			ext_en = S2MPG10_METER_EXT_CH_ALL;
 	}
 
 	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_MUXSEL0, mux,
@@ -239,17 +297,35 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	if (ret)
 		goto err_stop;
 
-	/* Never write CTRL1 whole: preserve NTC_SAMP_RATE bits */
+	/* Never write CTRL1/CTRL2 whole: preserve NTC_SAMP_RATE / trigger bits */
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_CTRL2,
+				 S2MPG10_METER_CTRL2_EXT_CH_EN |
+				 S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
+				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_CH_EN,
+					    ext_en) |
+				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
+					    S2MPG10_METER_EXT_RATE_DEFAULT));
+	if (ret)
+		goto err_stop;
+
 	ctrl1 = FIELD_PREP(S2MPG10_METER_CTRL1_INT_SAMP_RATE,
 			   S2MPG10_METER_INT_RATE_DEFAULT) |
 		S2MPG10_METER_CTRL1_METER_EN;
+	if (ext_en)
+		ctrl1 |= S2MPG10_METER_CTRL1_EXT_METER_EN;
+
 	ret = regmap_update_bits(st->regmap, S2MPG10_METER_CTRL1,
 				 S2MPG10_METER_CTRL1_INT_SAMP_RATE |
+				 S2MPG10_METER_CTRL1_EXT_METER_EN |
 				 S2MPG10_METER_CTRL1_METER_EN, ctrl1);
 	if (ret)
 		goto err_stop;
 
-	fsleep(S2MPG10_METER_INT_SETTLE_DEFAULT_US);
+	settle_us = S2MPG10_METER_INT_SETTLE_DEFAULT_US;
+	if (ext_en)
+		settle_us = max(settle_us, S2MPG10_METER_EXT_SETTLE_DEFAULT_US);
+
+	fsleep(settle_us);
 	return 0;
 
 err_stop:
@@ -417,13 +493,47 @@ static int s2mpg10_meter_find_input_idx(u32 reg)
 	return -EINVAL;
 }
 
+static int s2mpg10_meter_init_ext_rail(struct s2mpg10_meter *st,
+				       struct fwnode_handle *child,
+				       struct s2mpg10_meter_rail *r, u32 reg)
+{
+	unsigned int idx = reg - S2MPG10_METER_EXT1;
+	u64 num_i, num_p, den;
+	u32 shunt;
+	int ret;
+
+	ret = fwnode_property_read_u32(child, "shunt-resistor-micro-ohms",
+				       &shunt);
+	if (ret || !shunt)
+		return dev_err_probe(st->dev, ret ?: -EINVAL,
+				     "invalid shunt for channel %#x\n", reg);
+
+	num_i = (u64)S2MPG10_METER_VSHUNT_FS_UV * PICO;
+	r->current_lsb_pa = DIV64_U64_ROUND_CLOSEST(num_i,
+						    (u64)S2MPG10_METER_ADC_MAX *
+						    shunt);
+
+	num_p = ((u64)S2MPG10_METER_VSHUNT_FS_UV * S2MPG10_METER_VBUS_FS_UV *
+		 MICRO) << S2MPG10_METER_EXT_POWER_SHIFT;
+	den = (u64)S2MPG10_METER_ADC_MAX * S2MPG10_METER_ADC_MAX * shunt;
+	r->power_lsb_pw = DIV64_U64_ROUND_CLOSEST(num_p, den);
+
+	r->id = reg;
+	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
+	r->label = s2mpg10_meter_ext_names[idx];
+
+	return 0;
+}
+
 static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 {
+	struct s2mpg10_meter_rail ext[S2MPG10_METER_NUM_EXT] = { };
 	struct device *dev = st->dev;
 	u64 seen_int = 0;
 
 	st->rails = devm_kzalloc_objs(dev, *st->rails,
-				      ARRAY_SIZE(s2mpg10_meter_inputs));
+				      ARRAY_SIZE(s2mpg10_meter_inputs) +
+				      S2MPG10_METER_NUM_EXT);
 	if (!st->rails)
 		return -ENOMEM;
 
@@ -440,25 +550,44 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 
 	device_for_each_child_node_scoped(dev, child) {
 		struct s2mpg10_meter_rail *r;
-		int idx, ret;
 		u32 reg;
+		int ret;
 
 		ret = fwnode_property_read_u32(child, "reg", &reg);
 		if (ret)
 			return dev_err_probe(dev, ret,
 					     "failed to read channel reg\n");
 
-		idx = s2mpg10_meter_find_input_idx(reg);
-		if (idx < 0)
-			return dev_err_probe(dev, -EINVAL,
-					     "invalid input %#x\n", reg);
+		if (reg >= S2MPG10_METER_EXT1 &&
+		    reg <= S2MPG10_METER_EXT3) {
+			unsigned int idx = reg - S2MPG10_METER_EXT1;
+
+			r = &ext[idx];
+			if (r->muxsel)
+				return dev_err_probe(dev, -EINVAL,
+						     "duplicate channel %#x\n",
+						     reg);
+
+			ret = s2mpg10_meter_init_ext_rail(st, child, r, reg);
+			if (ret)
+				return ret;
+		} else {
+			int idx = s2mpg10_meter_find_input_idx(reg);
+
+			if (idx < 0)
+				return dev_err_probe(dev, -EINVAL,
+						     "invalid input %#x\n",
+						     reg);
+
+			if (seen_int & BIT_ULL(idx))
+				return dev_err_probe(dev, -EINVAL,
+						     "duplicate channel %#x\n",
+						     reg);
+			seen_int |= BIT_ULL(idx);
 
-		if (seen_int & BIT_ULL(idx))
-			return dev_err_probe(dev, -EINVAL,
-					     "duplicate channel %#x\n", reg);
-		seen_int |= BIT_ULL(idx);
+			r = &st->rails[idx];
+		}
 
-		r = &st->rails[idx];
 		if (fwnode_property_present(child, "label")) {
 			ret = fwnode_property_read_string(child, "label",
 							  &r->label);
@@ -475,6 +604,19 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 		.channel = S2MPG10_METER_VBAT,
 	};
 
+	for (unsigned int i = 0; i < S2MPG10_METER_NUM_EXT; i++) {
+		if (!ext[i].muxsel)
+			continue;
+
+		/* VSEN_P is only meaningful with a shunt connected */
+		st->volts[st->num_volts++] = (struct s2mpg10_meter_volt) {
+			.label = ext[i].label,
+			.muxsel = S2MPG10_METER_MUXSEL_VSENP_FIRST + i,
+			.channel = ext[i].id,
+		};
+		st->rails[st->num_rails++] = ext[i];
+	}
+
 	return 0;
 }
 

-- 
2.98.0.rc1.299.g237ac43ce3-goog

