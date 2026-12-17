Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546855;
	b=1Dz+6dOPnkYaC8zVrlmXa1NbAUYn1ofRbe35+LyHrMJI14FbGYDvNIRNwpds6Ofhf8z4
	 SmAxVwMH9c6eH/LguVwsHWmYX3cJTDCVFJK7tEt7/NpnLLrlxKvZf1AI6l1Z6EQSzh53k
	 vOsQYstjhuNeop2BALZxN92zmU+rDYIIFoeW2jA94qaI0/hLdmbtDry/s0s7aCX5WytSH
	 kkHuJqETvFTdWEmrnFzg2GpWkM56dBrK3flk/BttRbk/H9MOy9GRce0fRwMSS9BzJIzDs
	 ZLBF0WCA33ROEMtE7j+F3U0fxRPGwMsSdFF5n1hsQDVUmjJcJ8EFUpElBav5xg0dOdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
	b=e9crrAqh/EcV7NHtNs+DFrZ6MOsPodI1Gz0vFIICd4Mtlm+wXWF3cVXYhHk+Fq6yn3bQ
	 snze7xfat0hdmZpe9uUWkbIJrY90GgNf0HpIQFyvvx7/L1zov6LAScTxk3j4L3Jstjvs+
	 EhjkhoV14Tfe3R1TA9Ob3g1LbVqln7kWzMlXRX47tRtDaN0YbHPYam5db/UT/xEv1WDxq
	 6uWtZExyyb1TmPl9hF0cd/H1h+Ay3UlOWRzQtTbNJAr/OKllW5ZWAlcBh0Hfj10qqxlpm
	 nyQrk9K4KOxJL3E/cHW0sH5OU4sD3j62K9C+wJWe6ubJPt4lbF6X2XSU4rvFFGP0YqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TS4+IZpX;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F19760A2619
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F19760A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TS4+IZpX
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c553eed3da8so179760966b.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546854; x=1798151654; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=TS4+IZpXLHnOmawQvxj4PB4/RVcExdpCHuVdFIaNElhFR2JMJ7lSXzaGnC8nUwuyBN
         SX2gsNOLp+1Uli63Tcj1ZRq1kuWeUfF8kgFJuMSCF98Zvm1Hgo2N4Bce5UkLwRF/6DzE
         7OZ/slOuwAn7pI1G4uQ8Qw4I8eS/uOJvQ4JUgRGLNRfR+wTmn1eul81thY8P/f5RvOmA
         gczh+YrsPrQpgnrYGg3M8wy7kARkc5jaheu32I7BBBC3NWZbjYqCTGKXH1heB1I2RUF3
         Gl7cT0aULPvknQWc/TXQl52CItaEQmsfzFeWUXB93EWKjeHnIc7s5uLKq/tMgkNptO62
         NY3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546854; x=1798151654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=mmzA4Fatkcf9E+geAE41OxgoCKfdIMGp6GhNopJsmALdSP/9B1rEdWRgXvuoFR+hi/
         Q2Mbm8icguicH2V4bH/XySrjUxmtFWDJ9X1gO/GI/7wQB7/YRB1RNTdxThSf3L2K2brV
         RelcmGpITeQWfKZc3Y8ql8D9Crik7fJwzREbzBvW9PN19lqytcxUwYx9J8i0/dA8+nqH
         PK1sXbG45dLTSMcXGkSk1+M06gPpNqix12Rw+RzwGnN9P3XOTEj9mfEUVZdkriL8y/hK
         MqYX7TLEUGCb8qSPhePVkb8tH+eGiMrE/W74RyTL3iZuqplgfNVkLSTtUBILOrZt65vH
         DPww==
X-Forwarded-Encrypted: i=1; AL+hErFfxR7mop4xr3sHgpCSVX8zLB1uNNyHgAumx0GiM3joOjlN2TQ8Tq7uaHLImhPIPyMgXgw3UGDBRys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe1Yvcqs40ulvVIwf0RPThUgJdCZBQj4BaKrxD77cFa1jgJwF0
	lgbrwyrBOtxAA1pFRiw1qAMbg+RL/sGG/vqKs29rK3c5AVOwaehFGQnOvkTaQbGiMQw=
X-Gm-Gg: AZFdTZfYzNPQJo8gmcuRTdR3XVy0SIp8qyc3TraOLDnWtSc+7Di77wH6545nALl8tEG
	9ZaYzQ5ZLwrNgkoLqZAnhTrtdWaRWi/OXZqI8M3FhyQKs5fob99p2NOzWo8A9prKz/cxWD4n4HQ
	oRHSQXb1nyciy8EMQKTV78UMCJA77nkl8QT0xManR+6prQbTg5qPj5E3Wm0tpV7VLUtWKm5AoT0
	35asPcST+r2BJq/DUIkgOd3M5ghSigtLKqjQDeW+N8qVKzgDWd4Vxwz7tGA3m0JLSj60IPfVT3u
	ivdc0msKI7QNANz+E7soVH3Y9p7wWIeHadhv+EFeE2I1IMKCF4XIP6dzxDnvRIYMM16753RDTBZ
	IbE+nc3LHd1qGLTHZJdW7mzweHkz1q1f1MsWif3j4QGiRa09tTnOvoAFPaj9LoO5UjmEaQ4o6UJ
	VMkna3Qi0dYgfbSH3wwBzbPXLhtH174/H8PgQjw2ckPlbasqnulMh1KqmBhIJvoLt66W77HDbsJ
	3Sfwbfg8dzOpvBSgd5XSdpfwUPN+vkXqU2J4bNTrMytWvkUrr6xTfBu/LNEIdzLFUmm1LOShFr+
	dTllHnleRjRhRywZIvV6eRSHEvvtcCsccwebEqvH6fo5/HQfGIfmUj1ul1bFfyi/PenuF5FdOSc
	J7XIbMaFC7TwFEbzH9sYYcmHjWrXkaLUG17o+eeY=
X-Received: by 2002:a17:907:3f04:b0:c55:4633:c206 with SMTP id a640c23a62f3a-c56a36fbaddmr236906766b.31.1797546853946;
        Thu, 17 Dec 2026 14:34:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:09 +0000
Subject: [PATCH v2 08/18] iio: adc: s2mpg10-meter: apply DSM offset trim
 workaround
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
Message-Id: <20261217-s2mpg1x-odpm-v2-8-662d53412758@linaro.org>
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

On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
undocumented 8-bit signed delta-sigma modulator (DSM) offset trim split
across S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and
S2MPG10_METER_BUCK_METER_TRIM3[7:6]. On oriole and raven, the boot
values read -26 and -23 respectively (with idle modem and RFFE shunt
readings clipped to zero), and each trim step shifts non-zero S2MPG10
external shunt current by about 1 LSB while leaving voltages and
internal rails unchanged.

Apply the same +28 offset on probe and restore the original value on
unbind and shutdown so rebinding or kexec does not apply the shift
twice.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 79 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 3bdb4bc1ee60..2929c02472f3 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -17,6 +17,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math.h>
 #include <linux/math64.h>
@@ -105,6 +106,18 @@
  */
 #define S2MPG10_METER_VOLTAGE_FS_MV		(S2MPG10_METER_VBUS_FS_UV / MILLI)
 
+/*
+ * S2MPG10 DSM offset trim: an 8-bit signed value split across
+ * S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and S2MPG10_METER_BUCK_METER_TRIM3[7:6].
+ * The downstream driver adds 28 (saturated at 127) as an S2MPG10 power-meter
+ * offset workaround; on oriole and raven each step shifts non-zero S2MPG10
+ * external shunt current by about 1 LSB without affecting voltages or internal
+ * rails.
+ */
+#define S2MPG10_METER_DSM_TRIM_LOW		GENMASK(5, 0)
+#define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
+#define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -139,9 +152,11 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and @shutdown */
+	/* Protects hardware register sequences and state below */
 	struct mutex lock;
 	bool shutdown;
+	bool dsm_trim_applied;
+	u8 dsm_trim_orig;
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -333,6 +348,60 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	return ret;
 }
 
+static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
+{
+	unsigned int lo, hi;
+	u8 orig, adjusted;
+	s8 trim;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3, &hi);
+	if (ret)
+		return ret;
+
+	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
+	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
+	trim = orig;
+	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
+	if (ret) {
+		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				   S2MPG10_METER_DSM_TRIM_LOW, orig);
+		return ret;
+	}
+
+	st->dsm_trim_orig = orig;
+	st->dsm_trim_applied = true;
+	return 0;
+}
+
+static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
+{
+	lockdep_assert_held(&st->lock);
+
+	if (!st->dsm_trim_applied)
+		return;
+
+	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
+	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
+	st->dsm_trim_applied = false;
+}
+
 static void s2mpg10_meter_stop_action(void *data)
 {
 	struct s2mpg10_meter *st = data;
@@ -340,6 +409,7 @@ static void s2mpg10_meter_stop_action(void *data)
 	guard(mutex)(&st->lock);
 
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
@@ -360,7 +430,11 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 		return ret;
 
 	/* Accumulate power on all slots */
-	return regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	if (ret)
+		return ret;
+
+	return s2mpg10_meter_dsm_trim_init(st);
 }
 
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
@@ -731,6 +805,7 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 
 	st->shutdown = true;
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {

-- 
2.98.0.rc1.299.g237ac43ce3-goog

