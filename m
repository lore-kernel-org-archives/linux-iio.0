Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812888;
	b=gW5zVFwyQe0/+efm4HggTWOoy54EiOKYiuJQPTKMsEzJpi9LbErBV3iQJA74aJkyeM+L
	 VpRAmroY5PRS2/0xv0us3jfFaIfo7c9Hp7OwIO6a+CoP56SdAzfOXwCYqYNCVzb0GZR7d
	 ONleu0WY4ogRJOIbrq5jEJe2Huavnr5YUZIcK6jfx01iJp0NzSdogcPlwq5kNDWeaZ5Hw
	 Q6rnIgEEQAnMFLd2160IkYksSWutuXmOxeSVVyxZ9KAontxnOGa50dYsstoVCFbiX5Wvf
	 t/cvDrzrI2NUH/yu0gZzkw9krtXNQnSux+W1pUFTVICG5jT4O9GvjobV1eSID7QSPwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5QVCc/i5jc0ad1qviYP/NKquvh6t0eoESw61GuhGxpU=;
	b=GwJR1diPJFBVoMvKau0Kvj/swu3+WGOSrmNRCbAX3isu3w2jrcNku7uK8JkZH2F2JF2M
	 lXmub8Pmubj4q3oJlkWPrzu1ovV8n0lNrKXC3dccKl/ur2HWor1usxHvV1Pedtq3MmUe5
	 jbK88LwLxdshEwBViqs4IbrOyxSQTuE1LuTtBqqHCpA5Z7IFmkBWwEKlI1B37htypGSxY
	 CdnoISlmlc4pm7XzKpX9PqTlDg0o80g8mZxbP2cXUa29W/TIN6L2gE3kGevRGg30oeO+M
	 4+rwv9llche2OkDO0Odr36J6scbTrjsGbtGGPxpODbI0LEdpyN9CvcgcD21CCKuN0DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzl9uhNp;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39D7606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzl9uhNp
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f22cb83019so4071677b3a.0
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 06:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812887; x=1799417687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QVCc/i5jc0ad1qviYP/NKquvh6t0eoESw61GuhGxpU=;
        b=rzl9uhNpmAEc3sCdgxK32cFCiU1qpe6JTxQT9G9Ex+/0uc5ljXEhrWSkb1toHQf/8y
         U35HNqmkZabQk+KgZ5VBE/A/ttaEN2HK8d94UjfIuYrm1CSOKN8pX4FfXAkF0U77a3aJ
         931Bu9sztIreFoKhHusQbcGA24EnDsbpK5nqNdQ037w+fhrB1Kw6d2yqv/EYZ6aaLMpK
         gDEqlcZnfwuEuKrq4PX3eKj6ZPahRJ3fwlcIWpIMKZj+o5IlyvAoTANaHJ1HB57Ob/5/
         8YN4vyB5OZsB2+3ZFZOF1fU3NY1CVH7xtaj6Dv14eB4VcCaD4q8jRWEQsZh8qnVGkztJ
         VQEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812887; x=1799417687;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QVCc/i5jc0ad1qviYP/NKquvh6t0eoESw61GuhGxpU=;
        b=yDDoz+jhR2Ls9NMXhiDe+8Sbk1z4TeYvaLVNQW8/Q7MWkeDKTl0nwWfxhC/8W2dto0
         23Bkt9uIzOJHQB6jrUG5Mpgmwsdd1MUADk6HRzJr0y/o8IAixYaIrYFM/DrrbLCGGSUY
         jC6tfp4zjMmd8oi6F/gGPm5xZ8TxGEeOr00NARVfnAqkq232EBO0VAFBn8rS5N+LO+bE
         swPOJQTUS4N5gzgorrsxuoOtOgy07k+Mqq9yIO2p8jvjaGYHiqh3WZevgCfIORgVeDdX
         XQk+oJecwr5ThsgPC6OShsHLOHIt8g8lnbr9mLDcIGKH/O5EhHtLVZoCHGi848UVmKk/
         Sp1A==
X-Forwarded-Encrypted: i=1; AL+hErGp5B9uF2JctJfMpUuObf9eS5yYFikgy3/n8N0bqWQO24FvktQheQ0dIPYvTaWuUpLuGlrFOpX7cxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpn58ZcPFqD18vVX9S2AAbuEyFTAEtsRbWD3IN1uw7bqYxBjy7
	qzH4GL90B4wOaPoOKdVfG20/4D5GHGw5s14FxXI08aT4WB70n+HtTazUDaRFckq1CZcymfFR
X-Gm-Gg: AZFdTZeXLPzPHi9ByxCwokh8Az3VNrSSU9qm1/SWHlQaUD6WFooKO9v8jMJ7IXzzjaH
	vZPUrfMQAOPmBz+140BfM+Ix1JIIFbEAoc2zQH2as4ER14Wt5K8TZJmNvLHhyBp6dsMscEMGsbl
	LcSDMxvZJf3bM8fw5rwPaaCdQH1OzEdz49Dp+aWE/63j3npVX7LiXDAhbyrp3aJZjFJ7v8d4ivh
	IT5b+aR9bve+kTwnzTd59fkn/cuwIGfVaRMe/T9TiVC3VK1Eievm58FqUq+63iTWDaNleF5UZUf
	22JPporLpNmwb2SHJt+t7NMKUpm/4tCmQIPCLoh007IFANzdqn8WBkzpykw/iVoRIi2k0njwqsF
	RzIeuudhTbsdk3Hi3EZ/NvVxkP0PReZzok8CJjuuzWlVy856yi4FvXHXZRA3xvqff4AwfmK3E2F
	/4bY+KKvlC7PUBn+TO+6muoFkS5uCdUClh1jd8XxePD/lhRCZBBcW6nYGKBMBWq0UCWkrmHPfFk
	AljcrNs2OwVovl2gnpiwDCZZDAlqNDa/uEi2BevAZVYHsiTVD5LWP/LDfxZ/9rVMOPoBJhr+GSy
	VpQN4mXsL+wwLiwxMc+xwwsw7kcnh3NmIODei6oC5PwNQlbTZBnQke22kV9+CNUvXLOgTXX+t4A
	l8FwtWee0289JwOnvXTjOPqN5xyo6h6GxpXq3m+L3ZcoVZem+xsHlcKGQpdD3VQskMslC017H
X-Received: by 2002:a05:6a00:929d:b0:8f2:2b71:6da6 with SMTP id d2e1a72fcca58-8f274d70715mr23041003b3a.27.1798812887109;
        Fri, 01 Jan 2027 06:14:47 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm28417565b3a.10.2027.01.01.06.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:14:46 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: rmfrfs@gmail.com,
	jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: gyro: fxas21002c: Support the advertised 12.5 Hz rate
Date: Fri,  1 Jan 2027 23:14:38 +0900
Message-ID: <20270101141439.1713-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

The sampling frequency list includes 12.5 Hz, but the write path
rejects any fractional part. The read path reports 12 Hz for both
DR encodings of 12.5 Hz.

Store the integer and fractional parts in the rate table and use
both for matching and readback. Keep integer formatting for whole
rates and continue to accept 12 as an alias for 12.5 Hz so that
existing users can still select the lowest rate.

Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
See table 47 of the FXAS21002C data sheet:
https://www.nxp.com/docs/en/data-sheet/FXAS21002.pdf#page=46

The KUnit fixture checked the seven advertised rates, both low-rate
encodings, the legacy 12 request, the 200 Hz default and the filter
restriction at the lowest rate.

Coevon helped trace the driver callbacks. Codex assisted with the
analysis, changes, local tests and write-up. No hardware test.

 drivers/iio/gyro/fxas21002c_core.c | 62 ++++++++++--------------------
 1 file changed, 21 insertions(+), 41 deletions(-)

diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21002c_core.c
index c2feac450..78befe332 100644
--- a/drivers/iio/gyro/fxas21002c_core.c
+++ b/drivers/iio/gyro/fxas21002c_core.c
@@ -109,8 +109,9 @@ static const struct reg_field fxas21002c_reg_fields[] = {
 	[F_FS_DOUBLE]		= REG_FIELD(FXAS21002C_REG_CTRL3, 0, 0),
 };
 
-static const int fxas21002c_odr_values[] = {
-	800, 400, 200, 100, 50, 25, 12, 12
+static const int fxas21002c_odr_values[][2] = {
+	{ 800, 0 }, { 400, 0 }, { 200, 0 }, { 100, 0 },
+	{ 50, 0 }, { 25, 0 }, { 12, 500000 }, { 12, 500000 },
 };
 
 /*
@@ -167,28 +168,6 @@ struct fxas21002c_data {
 	} scan __aligned(IIO_DMA_MINALIGN);
 };
 
-static int fxas21002c_odr_hz_from_value(struct fxas21002c_data *data, u8 value)
-{
-	int odr_value_max = ARRAY_SIZE(fxas21002c_odr_values) - 1;
-
-	value = min_t(u8, value, odr_value_max);
-
-	return fxas21002c_odr_values[value];
-}
-
-static int fxas21002c_odr_value_from_hz(struct fxas21002c_data *data,
-					unsigned int hz)
-{
-	int odr_table_size = ARRAY_SIZE(fxas21002c_odr_values);
-	int i;
-
-	for (i = 0; i < odr_table_size; i++)
-		if (fxas21002c_odr_values[i] == hz)
-			return i;
-
-	return -EINVAL;
-}
-
 static int fxas21002c_lpf_bw_from_value(struct fxas21002c_data *data, u8 value)
 {
 	int lpf_value_max = ARRAY_SIZE(fxas21002c_lpf_values) - 1;
@@ -411,7 +390,7 @@ static int fxas21002c_axis_get(struct fxas21002c_data *data,
 	return IIO_VAL_INT;
 }
 
-static int fxas21002c_odr_get(struct fxas21002c_data *data, int *odr)
+static int fxas21002c_odr_get(struct fxas21002c_data *data, int *odr, int *micro)
 {
 	unsigned int odr_bits;
 	int ret;
@@ -422,20 +401,22 @@ static int fxas21002c_odr_get(struct fxas21002c_data *data, int *odr)
 	if (ret < 0)
 		return ret;
 
-	*odr = fxas21002c_odr_hz_from_value(data, odr_bits);
+	*odr = fxas21002c_odr_values[odr_bits][0];
+	*micro = fxas21002c_odr_values[odr_bits][1];
 
-	return IIO_VAL_INT;
+	return *micro ? IIO_VAL_INT_PLUS_MICRO : IIO_VAL_INT;
 }
 
-static int fxas21002c_odr_set(struct fxas21002c_data *data, int odr)
+static int fxas21002c_odr_set(struct fxas21002c_data *data, int odr, int micro)
 {
-	int odr_bits;
+	int i;
 
-	odr_bits = fxas21002c_odr_value_from_hz(data, odr);
-	if (odr_bits < 0)
-		return odr_bits;
+	for (i = 0; i < ARRAY_SIZE(fxas21002c_odr_values); i++)
+		if (fxas21002c_odr_values[i][0] == odr &&
+		    fxas21002c_odr_values[i][1] == micro)
+			return fxas21002c_write(data, F_DR, i);
 
-	return fxas21002c_write(data, F_DR, odr_bits);
+	return -EINVAL;
 }
 
 static int fxas21002c_lpf_get(struct fxas21002c_data *data, int *val2)
@@ -457,7 +438,7 @@ static int fxas21002c_lpf_get(struct fxas21002c_data *data, int *val2)
 static int fxas21002c_lpf_set(struct fxas21002c_data *data, int bw)
 {
 	int bw_bits;
-	int odr;
+	int odr, micro;
 	int ret;
 
 	bw_bits = fxas21002c_lpf_value_from_bw(data, bw);
@@ -468,7 +449,7 @@ static int fxas21002c_lpf_set(struct fxas21002c_data *data, int bw)
 	 * From table 33 of the device spec, for ODR = 25Hz and 12.5 value 0.08
 	 * is not allowed and for ODR = 12.5 value 0.16 is also not allowed
 	 */
-	ret = fxas21002c_odr_get(data, &odr);
+	ret = fxas21002c_odr_get(data, &odr, &micro);
 	if (ret < 0)
 		return -EINVAL;
 
@@ -573,8 +554,7 @@ static int fxas21002c_read_raw(struct iio_dev *indio_dev,
 		*val = 0;
 		return fxas21002c_hpf_get(data, val2);
 	case IIO_CHAN_INFO_SAMP_FREQ:
-		*val2 = 0;
-		return fxas21002c_odr_get(data, val);
+		return fxas21002c_odr_get(data, val, val2);
 	default:
 		return -EINVAL;
 	}
@@ -589,10 +569,10 @@ static int fxas21002c_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_SAMP_FREQ:
-		if (val2)
-			return -EINVAL;
+		if (val == 12 && !val2)
+			val2 = 500000;
 
-		return fxas21002c_odr_set(data, val);
+		return fxas21002c_odr_set(data, val, val2);
 	case IIO_CHAN_INFO_LOW_PASS_FILTER_3DB_FREQUENCY:
 		if (val)
 			return -EINVAL;
@@ -733,7 +713,7 @@ static int fxas21002c_chip_init(struct fxas21002c_data *data)
 		return ret;
 
 	/* Set ODR to 200HZ as default */
-	ret = fxas21002c_odr_set(data, 200);
+	ret = fxas21002c_odr_set(data, 200, 0);
 	if (ret < 0)
 		dev_err(dev, "failed to set ODR: %d\n", ret);
 
