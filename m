Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661419;
	b=2ahQPMwECtQkLGB6j3L7m8hv+yo9Uzp7Zp2PDPnzhP34EBZwi7xg6rN+94/RokxNIcQa
	 Rapq06E5DifjRV7Z1MBrBKOns3Vdgh4Y+horzZ8j7+KkOSSya9EBx6QktvAoKfWCJhexD
	 Z+BbenRNeVgDEm31nRljLxOtPj71KkDv2Kx2tBXF7gkBwqnXRaKlCBh50nQk5p9mZnniE
	 SOPR6/K60Sg6hXKUwgx4iyfNAuu5vfAyTx2mjh5RlPv4EpOm7a6UmPJVdfRrmRhKk8uTs
	 /qqEWsd+2FrI3kM7uyswrt7tn5gZFoVUHJVVihdmRRE69iFyLwUSZpw1akfemI6QE1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/gPpQQxXjbhgSA/a7oTkVU4Gr8YwazMThGswTSMx9B0=;
	b=X6SgsNjMZEIXfmCMZX0lfKD+FPxP55LxTKqZ9nx2PLSKm1p7tJ+RaYvoXjmEZ7iR+rRf
	 OFspgy5AMBrNTy2T53pV724eLvSugi+/S0p1OHUBLBSExNw1/6Z9OnZMf3yur2gLZvHt2
	 oEYrTEomSshusoQnz1g3+S6m52gg0uXk0NfqSa4lp/QhdU3MWI8pFk8N/SF974qSR6xZM
	 ADkpUcrrIRjAbDqO693fve9SkQbZ/ZC267OQJ2sIq0N5zgbqs6G/ZO2kWax/8+qZkJAq+
	 dt2QvsIFwQNNu1zqTw18fkf/5K9V2DMusqUndkEe6ANRATiWov2lg0m893nd3gbQwnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndS1GOtm;
	arc=none smtp.remote-ip=74.125.225.74
Received: from mail-wr2-f10.google.com (mail-wr2-f10.google.com [74.125.225.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161CC606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 20:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndS1GOtm
Received: by mail-wr2-f10.google.com with SMTP id ffacd0b85a97d-4f164c2a17eso1801937f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661417; x=1799266217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/gPpQQxXjbhgSA/a7oTkVU4Gr8YwazMThGswTSMx9B0=;
        b=ndS1GOtmQJQ+E5oI/zWhgQNCHyUy9FDfPQ3vdRuu7LOEfq3mnG5Dik8xJQLaqIYjuC
         yb/T1hogidW9Z8hDVHAEU877AzVxW51qJdXetZ0vLIBvXWKbGg+QjDr+00FJrrcnNQWv
         Khj87WJbIqXX54EekIG6+59wRGcH4isN45QFfmIQ3BA458NUVzd1oNPFD7Ewk2dDDncR
         yNvJ3NgFT44lBwd1oPE8ltNtCokrDWoXzNcIjQeJu/HPJ2OFEtp8pe51ZCtacc4WMy20
         lSJsBz7i0YoFMEIE6Z+2B2LA3EKPvvThLyZ96M3Jt6GxgGKZEla5a3r3JYaozT3suyCj
         t/uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661417; x=1799266217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gPpQQxXjbhgSA/a7oTkVU4Gr8YwazMThGswTSMx9B0=;
        b=WziZZ9jXG7eDYUJHQGBx1DvE/H8+0EQ7U5sH0jWV+kO9rFeaSQPCRj9rRwi0ULELfa
         L+ZusjQvSwjBofRVmNjDW7QRRkxFxE5VJFia2qwdG3lYvgMtLhVm32lEWXS7r4VT7w2G
         jui/YIXhLLoZLBBkmeuZywh/+jgLRjkCsAiDr40S972njYoFX9enRctzxWt5aGyrXUwV
         vmTe2yyVUheSO3vtFeuzago1IC5IodAwRV6dOrKaRJyakGUXK2MQ8IJpqotES4z5tnyf
         ainx2kkggGMiGUWExzvbBVorJj/KMohdcTK1Yk8K7yP5DtTZw6capZafvXN5urN8yRxR
         z+XQ==
X-Forwarded-Encrypted: i=1; AL+hErGCaakvJyB7ysRrUQnlRx+1bJtFSzAajOR2wGTQZImoGho8KJquifMfo2tNqXQeCKWTB3OKCFxOXVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX7Mts8fZjc4tDJXVq0sUgV+jozo8xj+qsuoqrCw3U77TA+04E
	NAd+5HcUXADDjoaE4BaMz9kaWiAdqatp9IMnI6sFzWrh+1877PJ25eKL
X-Gm-Gg: AZFdTZcXzbekQgubbi/TYvArK7WjM2SQh/DbMmC9YpJwh9ZNMn+T4Uu7ATJDvpDQ8Fn
	C8Jjm3CW70vfHCPWndHZLjXLgBEIrDXiysgb+d1VtSS5FF6PiXOXn8a6znuZePLpjh1qPcqXgGH
	IAlrDoILp3Mu48afZJujhMBqP/xJ5sR5q7rYwFdsZybPnt0haVyR6jOtA6+0U1vZlQNZoLhcf+r
	CSJTof05V+VM3PEChdgj+H0EKknaw0V3CuvOf65OGHejn0bYa0epSSFfpe649mosNddxSr2SX3f
	5wEnS6YZjl0HDOmu4EhZDEg5xj5e/wqSc+hBFgj3b4AWeX6HSxCkZew/rZeKcfPZSk1q6i5Yo68
	Ixne504SsS62LlN8GireS1qTMdza71dQn3xc0CLRN+yRgLI4MIQ7n8Le0Hg48IRqfWGCdEFHZ2x
	o16ssaCJnka5GD2mArGvPveIKBRevNjKCwbNPq0xDCMyGRtqO6TRAoD+cIfbXvuWZ3ELujDg77a
	jXftmc4fG0Bfq5dYGUeiXrKkUYaKDF9eHYp0JxTx1RXdvbyg0/Y0HXHdN9qzlxmtkBaxcVo5YWN
	wP2ZkHcMKiJV90YN6Y36/w7u750XeMHkv/HjN+07Qux/PYk=
X-Received: by 2002:a05:6000:2405:b0:4f1:580e:4517 with SMTP id ffacd0b85a97d-4f177e7c4c5mr8365361f8f.11.1798661417423;
        Wed, 30 Dec 2026 12:10:17 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55476317f8f.8.2026.12.30.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:17 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH 2/6] iio: gyro: fxas21002c: Report the scale in rad/s
Date: Wed, 30 Dec 2026 23:10:07 +0300
Message-ID: <20261230201012.1070-3-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261230201012.1070-1-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IIO ABI defines the unit of in_anglvel_*_raw after applying the scale
as radians per second. The driver reports the sensitivity in mdps/LSB
instead, for example 62.5 rather than 0.001090831 in the 2000 dps range,
so the result is about 57296 times too large.

Use a table of scales in rad/s and look up the range from it on write.

This changes the values user space reads from and writes to
in_anglvel_scale.

The problem was found, the fix written and the checks done with the
assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
claude-opus-5-6), operating as Claude Code under developer supervision
and review. The values were checked against the data sheet. Build tested
only, no hardware was available.

Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
 drivers/iio/gyro/fxas21002c_core.c | 71 ++++++++++++++++++++++--------
 1 file changed, 53 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21002c_core.c
index b48dd886e..6c1bb055c 100644
--- a/drivers/iio/gyro/fxas21002c_core.c
+++ b/drivers/iio/gyro/fxas21002c_core.c
@@ -38,7 +38,6 @@ enum fxas21002c_mode_state {
 
 #define FXAS21002C_ODR_LIST_MAX		10
 
-#define FXAS21002C_SCALE_FRACTIONAL	32
 #define FXAS21002C_RANGE_LIMIT_DOUBLE	2000
 
 #define FXAS21002C_AXIS_TO_REG(axis) (FXAS21002C_REG_OUT_X_MSB + ((axis) * 2))
@@ -135,6 +134,14 @@ static const int fxas21002c_range_values[] = {
 	4000, 2000, 1000, 500, 250
 };
 
+/* Range / 32000 per LSB, converted from deg/s to nano rad/s */
+static const int fxas21002c_scale_nano[] = {
+	2181662, 1090831, 545415, 272708, 136354
+};
+
+static_assert(ARRAY_SIZE(fxas21002c_scale_nano) ==
+	      ARRAY_SIZE(fxas21002c_range_values));
+
 enum fxas21002c_channel_index {
 	CHANNEL_SCAN_INDEX_X,
 	CHANNEL_SCAN_INDEX_Y,
@@ -506,11 +513,12 @@ static int fxas21002c_hpf_set(struct fxas21002c_data *data, int sel)
 	return fxas21002c_write(data, F_SEL, sel_bits);
 }
 
-static int fxas21002c_scale_get(struct fxas21002c_data *data, int *val)
+static int fxas21002c_scale_get(struct fxas21002c_data *data, int *nano)
 {
 	int fs_bits;
-	int scale;
+	int range;
 	int ret;
+	int i;
 
 	guard(mutex)(&data->lock);
 
@@ -518,20 +526,34 @@ static int fxas21002c_scale_get(struct fxas21002c_data *data, int *val)
 	if (ret < 0)
 		return ret;
 
-	scale = fxas21002c_range_fs_from_value(data, fs_bits);
-	if (scale < 0)
-		return scale;
+	range = fxas21002c_range_fs_from_value(data, fs_bits);
+	if (range < 0)
+		return range;
 
-	*val = scale;
+	for (i = 0; i < ARRAY_SIZE(fxas21002c_range_values); i++) {
+		if (fxas21002c_range_values[i] == range) {
+			*nano = fxas21002c_scale_nano[i];
+			return 0;
+		}
+	}
 
-	return 0;
+	return -EINVAL;
 }
 
-static int fxas21002c_scale_set(struct fxas21002c_data *data, int range)
+static int fxas21002c_scale_set(struct fxas21002c_data *data, int nano)
 {
 	int fs_bits;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(fxas21002c_scale_nano); i++)
+		if (fxas21002c_scale_nano[i] == nano)
+			break;
+
+	if (i == ARRAY_SIZE(fxas21002c_scale_nano))
+		return -EINVAL;
 
-	fs_bits = fxas21002c_range_value_from_fs(data, range);
+	fs_bits = fxas21002c_range_value_from_fs(data,
+						 fxas21002c_range_values[i]);
 	if (fs_bits < 0)
 		return fs_bits;
 
@@ -558,12 +580,12 @@ static int fxas21002c_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SCALE:
 		switch (chan->type) {
 		case IIO_ANGL_VEL:
-			*val2 = FXAS21002C_SCALE_FRACTIONAL;
-			ret = fxas21002c_scale_get(data, val);
+			*val = 0;
+			ret = fxas21002c_scale_get(data, val2);
 			if (ret < 0)
 				return ret;
 
-			return IIO_VAL_FRACTIONAL;
+			return IIO_VAL_INT_PLUS_NANO;
 		default:
 			return -EINVAL;
 		}
@@ -586,7 +608,6 @@ static int fxas21002c_write_raw(struct iio_dev *indio_dev,
 				int val2, long mask)
 {
 	struct fxas21002c_data *data = iio_priv(indio_dev);
-	int range;
 
 	switch (mask) {
 	case IIO_CHAN_INFO_SAMP_FREQ:
@@ -603,9 +624,10 @@ static int fxas21002c_write_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SCALE:
 		switch (chan->type) {
 		case IIO_ANGL_VEL:
-			range = (((val * 1000 + val2 / 1000) *
-				  FXAS21002C_SCALE_FRACTIONAL) / 1000);
-			return fxas21002c_scale_set(data, range);
+			if (val)
+				return -EINVAL;
+
+			return fxas21002c_scale_set(data, val2);
 		default:
 			return -EINVAL;
 		}
@@ -616,6 +638,18 @@ static int fxas21002c_write_raw(struct iio_dev *indio_dev,
 	}
 }
 
+static int fxas21002c_write_raw_get_fmt(struct iio_dev *indio_dev,
+					struct iio_chan_spec const *chan,
+					long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		return IIO_VAL_INT_PLUS_NANO;
+	default:
+		return IIO_VAL_INT_PLUS_MICRO;
+	}
+}
+
 static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("12.5 25 50 100 200 400 800");
 
 static IIO_CONST_ATTR(in_anglvel_filter_low_pass_3db_frequency_available,
@@ -625,7 +659,7 @@ static IIO_CONST_ATTR(in_anglvel_filter_high_pass_3db_frequency_available,
 		      "0.018750 0.009625 0.004875 0.002475");
 
 static IIO_CONST_ATTR(in_anglvel_scale_available,
-		      "125.0 62.5 31.25 15.625 7.8125");
+		      "0.002181662 0.001090831 0.000545415 0.000272708 0.000136354");
 
 static struct attribute *fxas21002c_attributes[] = {
 	&iio_const_attr_sampling_frequency_available.dev_attr.attr,
@@ -677,6 +711,7 @@ static const struct iio_info fxas21002c_info = {
 	.attrs			= &fxas21002c_attrs_group,
 	.read_raw		= &fxas21002c_read_raw,
 	.write_raw		= &fxas21002c_write_raw,
+	.write_raw_get_fmt	= &fxas21002c_write_raw_get_fmt,
 };
 
 static irqreturn_t fxas21002c_trigger_handler(int irq, void *p)
-- 
2.43.0

