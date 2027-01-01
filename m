Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768605;
	b=qnwJjT81IWtf3eGd6aGQj47aYEmkWPSjRw5v7bxpF5RIiP8u2qaWeNsN5EvGF+2QPxan
	 zqW22cyFD1NXYyhFLLSOxSydCKfJhAWcYIwmaPhsqZ1MN1wihSVPCng+NCGLQmhoQ0INI
	 FzQECsaQkVth/keWQsFS9o1ngXv8Blh/k8q6K5GMOHgbjvj2NmgxQIcCUMj/CPtTIP4Fv
	 4SLRAxseyweymof83NtQ/a5oWjmHimESmad81ZaOu1flj5aTynJ8RxMS13mDyA1aGJ4It
	 NCi/fvPycz7ggTGeMPrpKEWH0LDfgfeALxR55mirhAV9w1HSTiOZkhZQRQsts7ZzWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kt7zGKnueahdHSYjj/r8g3dXFE5ZkYMb4XcyPWZnL9Y=;
	b=NBj5MvZJC7seTpNyv9CAjjTzn8uvF1/y4Tp6r1eLn17TaWThdFucQVcHGrydjIL0Q472
	 dFePyCnCsEl5nXNe8D64Jh6gLJAR0+BzARE2UXbwH+8A7qfx2ecfQg5Ifi1MgUyur3u6y
	 rZdZj+WbYZTTka7KzIYytFAQvrSy3Rw9idqUW8krOpkvp3yRS/cnNcWWIc5D9Xrajdwr+
	 IgGVqWUo1GHFC9ij9bh4aN3gRkouWXOdC7xWkGFR3ApNZcYYxW9pjtA8V+VdpLIBWI1Ji
	 D5fijDdQUOK7RyRSwrlsUeXwx89/xELGqYtaRFjMNQhP8NFWvkfH/0iulGkQuu0pViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msX4xixE;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA815606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA815606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msX4xixE
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4f13c5e7a04so1592672f8f.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768603; x=1799373403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kt7zGKnueahdHSYjj/r8g3dXFE5ZkYMb4XcyPWZnL9Y=;
        b=msX4xixESM4IrSV+tZmsrZ/1WLXpuPzvmtKU44STfzz0+VxmZ5qj57bfWVfNBLAO6L
         x+/bbbEa6zbUBkZ/yJnZMR8k/09edWaQVZsjkwfgcT27JK1bg14StztUz+WLS+KUqJca
         f6esWTEaSIqLJX2LUBeOUYkzl+S+dRiMjgCRrri4ByZmUfUFAkoKXfIK6aICajjfcRhZ
         6YHqgx2D9l9SMbEv9aOxf8W8l/Luc571vrW7M13ByS4bzGCgy84ITLZOcHBu824ic538
         VYjywuFCBsfGy0cdOIzyKArH8bfmoD6l9yYF68hkXuF6Lk3GBr+QVMAy4NPEoP0LViB+
         Ffzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768603; x=1799373403;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt7zGKnueahdHSYjj/r8g3dXFE5ZkYMb4XcyPWZnL9Y=;
        b=Zd+Zgur9zI2qpa4GRnO/0jr/mkIceHo3OPq4ANhd+lJKsMuNjRs8fJI2z5KG5cLLG2
         E7jzIdBd3RtKpvatUF7S9otXRY7/Ii/U+HPfX8pUvMThJnHlYzbfZCGIYMTZrseBavOU
         DUUbKtyvuckGeHnvTb1Rc+49SKVG+NE315Fj6PmbW92AW7lVjn/wLJGehZylpdQQaWFa
         0pW+wgInK3fEmGrPxcFviXrw0hlXcIM9Z2jlBOilHs/KZcgyoCvtl0oW2JgQuxoj3WIt
         8xBhVIj9z//8InS+JGXS+KmtYcg353x9zCDU6IkdTnTbjXR7pxbTlANRxKyBjlhE2aSI
         lI5w==
X-Forwarded-Encrypted: i=1; AL+hErGs8NauKRJcZOS/jAJHUAmue9g8AXMD/ljfIGjpVQNS0k1V2tP591yVWAGSHSuysuIGW1uiAKG/0Ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXVukHDubBFfAEb+4ob0YnEE0bd1PuG9MMwKba+PPrlRxtD4mc
	+M2znDlbMxVfCYu/sBWWmM3RYUiVloTa+dg4ng7QHhEcXaC9eh5a7Vfz
X-Gm-Gg: AZFdTZcEZyk+0jsQn4KY2ohe0luON9lGWcf5atKngZtLbURmZc8kMykifUuHDNAUcwn
	W+7VU5D8TFS7a8+Chdsqx8y6RHWgD9/cPTaI2l54x4iAPoZ+2JdAbiBSfoSQ8vGUB2dfstmnpgk
	K2p1jhvHhnwOQ0ZgOI0JBDNh28egXhxYsbz7PIbnJUFdCQRCjbWZoR/lRxG1zE8iM1vDz75liuF
	lgso/DvjGd7WrrRL69aAQ3w3QaTcVfJtzb8+S2vnhF9CxBPxdr6kaNhp+UoBn6yekP4elJu3d4k
	WaJfB8yDmUuPEDmlonI4h7TX2WuDnWwKx81o5u3QMWT6Z3nOqeaSoeVFxzvG2ch3qguQbWr2zL7
	Ao30gnLsreTlIIfHZ7ib8qQ+Pmisjj+28KK+m2qdENVqHXwV8bbTuGW6QsUEERJxCoZNMKhUi0K
	Imm3md1zC7B4MZAcyMp6cYOdtHSJmixdaeKtAwbHTQrEE7lrWv2cJ0rFxXjT9cVHqz2veCPgq1h
	Kej+cs69wkM4zu2oaInecqYcUJALUW0GInOSQk0L8jgnu50ZzF5zF2pUF68PBvL3lbYf+FElxBz
	39uy62I9+CeWD/x4202WhgBCkSgrejmRy/JiBLkUm6bCRKc3ywz7SC5+ZOqah2uvvJHT
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr376780735e9.9.1798768602946;
        Thu, 31 Dec 2026 17:56:42 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1005195435e9.6.2026.12.31.17.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:56:42 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Jianping Shen <Jianping.Shen@de.bosch.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2 2/6] iio: gyro: fxas21002c: Report the scale in rad/s
Date: Fri,  1 Jan 2027 04:56:28 +0300
Message-ID: <20270101015632.1437-3-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20270101015632.1437-1-bayramgokdev@gmail.com>
References: <20270101015632.1437-1-bayramgokdev@gmail.com>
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

Replace the table of ranges with a table of scales in rad/s, so that the
functions converting to and from the register value work on the scale
directly.

The sensitivities are listed in table 54 of the FXAS21002C data sheet,
rev. 2.1.

This changes the values user space reads from and writes to
in_anglvel_scale.

Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
Link: https://www.nxp.com/docs/en/data-sheet/FXAS21002.pdf
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
Changes in v2:
- Replace the range table instead of adding a second table next to it
- Drop the extra lookups in scale_get() and scale_set()
- Add the data sheet reference
- Move the notes on tools and testing out of the commit message

Testing: writing each scale and reading it back was checked in a small
user space program. Build tested. Not tested on hardware.
---
 drivers/iio/gyro/fxas21002c_core.c | 53 ++++++++++++++++++------------
 1 file changed, 32 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21002c_core.c
index f60008b75..d00c55e02 100644
--- a/drivers/iio/gyro/fxas21002c_core.c
+++ b/drivers/iio/gyro/fxas21002c_core.c
@@ -38,9 +38,6 @@ enum fxas21002c_mode_state {
 
 #define FXAS21002C_ODR_LIST_MAX		10
 
-#define FXAS21002C_SCALE_FRACTIONAL	32
-#define FXAS21002C_RANGE_LIMIT_DOUBLE	2000
-
 #define FXAS21002C_AXIS_TO_REG(axis) (FXAS21002C_REG_OUT_X_MSB + ((axis) * 2))
 
 static const struct reg_field fxas21002c_reg_fields[] = {
@@ -131,8 +128,9 @@ static const int fxas21002c_hpf_values[] = {
 	18750, 9625, 4875, 2475
 };
 
-static const int fxas21002c_range_values[] = {
-	4000, 2000, 1000, 500, 250
+/* Scales in nano rad/s for the 4000, 2000, 1000, 500 and 250 dps ranges */
+static const int fxas21002c_scale_values[] = {
+	2181662, 1090831, 545415, 272708, 136354
 };
 
 enum fxas21002c_channel_index {
@@ -236,7 +234,7 @@ static int fxas21002c_hpf_value_from_sel(struct fxas21002c_data *data,
 static int fxas21002c_range_fs_from_value(struct fxas21002c_data *data,
 					  u8 value)
 {
-	int range_value_max = ARRAY_SIZE(fxas21002c_range_values) - 1;
+	int range_value_max = ARRAY_SIZE(fxas21002c_scale_values) - 1;
 	unsigned int fs_double;
 	int ret;
 
@@ -250,20 +248,20 @@ static int fxas21002c_range_fs_from_value(struct fxas21002c_data *data,
 
 	value = min_t(u8, value, range_value_max);
 
-	return fxas21002c_range_values[value];
+	return fxas21002c_scale_values[value];
 }
 
 static int fxas21002c_range_value_from_fs(struct fxas21002c_data *data,
-					  unsigned int range)
+					  int scale)
 {
-	int range_table_size = ARRAY_SIZE(fxas21002c_range_values);
+	int range_table_size = ARRAY_SIZE(fxas21002c_scale_values);
 	bool found = false;
 	int fs_double = 0;
 	int ret;
 	int i;
 
 	for (i = 0; i < range_table_size; i++)
-		if (fxas21002c_range_values[i] == range) {
+		if (fxas21002c_scale_values[i] == scale) {
 			found = true;
 			break;
 		}
@@ -272,7 +270,7 @@ static int fxas21002c_range_value_from_fs(struct fxas21002c_data *data,
 		return -EINVAL;
 
 	/* The first entry of the table is only reachable with FS_DOUBLE set */
-	if (range > FXAS21002C_RANGE_LIMIT_DOUBLE)
+	if (i == 0)
 		fs_double = 1;
 
 	ret = regmap_field_write(data->regmap_fields[F_FS_DOUBLE], fs_double);
@@ -527,11 +525,11 @@ static int fxas21002c_scale_get(struct fxas21002c_data *data, int *val)
 	return 0;
 }
 
-static int fxas21002c_scale_set(struct fxas21002c_data *data, int range)
+static int fxas21002c_scale_set(struct fxas21002c_data *data, int scale)
 {
 	int fs_bits;
 
-	fs_bits = fxas21002c_range_value_from_fs(data, range);
+	fs_bits = fxas21002c_range_value_from_fs(data, scale);
 	if (fs_bits < 0)
 		return fs_bits;
 
@@ -558,12 +556,12 @@ static int fxas21002c_read_raw(struct iio_dev *indio_dev,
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
@@ -586,7 +584,6 @@ static int fxas21002c_write_raw(struct iio_dev *indio_dev,
 				int val2, long mask)
 {
 	struct fxas21002c_data *data = iio_priv(indio_dev);
-	int range;
 
 	switch (mask) {
 	case IIO_CHAN_INFO_SAMP_FREQ:
@@ -603,9 +600,10 @@ static int fxas21002c_write_raw(struct iio_dev *indio_dev,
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
@@ -616,6 +614,18 @@ static int fxas21002c_write_raw(struct iio_dev *indio_dev,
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
@@ -625,7 +635,7 @@ static IIO_CONST_ATTR(in_anglvel_filter_high_pass_3db_frequency_available,
 		      "0.018750 0.009625 0.004875 0.002475");
 
 static IIO_CONST_ATTR(in_anglvel_scale_available,
-		      "125.0 62.5 31.25 15.625 7.8125");
+		      "0.002181662 0.001090831 0.000545415 0.000272708 0.000136354");
 
 static struct attribute *fxas21002c_attributes[] = {
 	&iio_const_attr_sampling_frequency_available.dev_attr.attr,
@@ -677,6 +687,7 @@ static const struct iio_info fxas21002c_info = {
 	.attrs			= &fxas21002c_attrs_group,
 	.read_raw		= &fxas21002c_read_raw,
 	.write_raw		= &fxas21002c_write_raw,
+	.write_raw_get_fmt	= &fxas21002c_write_raw_get_fmt,
 };
 
 static irqreturn_t fxas21002c_trigger_handler(int irq, void *p)
-- 
2.43.0

