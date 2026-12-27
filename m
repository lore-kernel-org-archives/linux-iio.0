Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391100;
	b=4VU00Rus+WI5uaDlIGAOtqak6cLWBtRA7uhm9kqv3BnLJfa5Wkmq6feyYROin2EHmbY/
	 iF0indBoEy9Wwqhq9qFkfVn5U5BjQBJcpVbgyiESlaIMdjVTIKdG4N3nhlmejq5rkaAze
	 tL+1BarB7YLzRH0a+mynA9Ew2PjxVdWWqsRIyI6QNSUVzFF8nGp9sEl847XOr6zJ/ZJeN
	 OLsHxDHgaL8RpYCgCQx5dkkfYQ4KcLH8Xn6dTDFiAAoTY4G6KwrZYpfYp+D+z7eZ1mmaH
	 YA/vLC1npWqOYnJegfaRdBkxUQEP3Z7/yad/OUY7jznwHW0igC1fFVDF2zVb6k2N5xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r/MHRKQbYHGsXUd2hD5K/c3SALkBIFb0hTTglukuwMI=;
	b=NQFVg1knNUY3YQ2USUg150ZZeqK1J/aAJvNh1P0nfwzMPOp4q8jjsdtf+dWaDnfULrdR
	 BYCfgJF1xTH9u/Vgim1jgPAQREwtNFyMiuLZsgJpk3bNf2fLw8xiz2c+NdKPVPunCOzqe
	 wotqhUGTtdiU5yR2P0GfgEgjy2Re1EGWiD5//PeWsY89/eThmbOQcQyNjcVLsLacCZ088
	 Y8wMOwnbjPheSbmXnvwzjwOcnsICMqNW9VqJOzUgkU5khUFzIkT6lUYfxpllocFMjyikV
	 9dK1KVG33CvnOFprSgghiWFRz/sgOx+iJNvQrE8li+wlte66+wb6hYSjnqU6MEWbiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGrVkkVf;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B3E606A31A
	for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 17:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGrVkkVf
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so11113816eec.0
        for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 09:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391099; x=1798995899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/MHRKQbYHGsXUd2hD5K/c3SALkBIFb0hTTglukuwMI=;
        b=KGrVkkVfSbtOCDU47EYI3ZJGvrY1d9vleMbRJqloZrcdiZta+JuhsvEtzs8n30QGCY
         iY9amBLXO8nnDW5L8QYe1JPpspXLO1rrmkFWz/x7QVjmsQDVu1XrBoXjIZhIL1UW55rq
         LJn/l+W3UyKd2KjkapyFVop3o1n9Y3UxX3albjoWoswXT8s8QHmWhBDMjvRIyVLy2xrx
         5jRHNpkgkP7efCfg9xlWaZIBRnEp7gQT6qFYs2XWbXjkyhv65nY8yYe1qegaSd6fUrHf
         4aonAv15gytn8j8HzG9EB7x35kj9jQR6vMa8XY3/3nRFlWEiGrWydhGYylDeYyHRvD5x
         iw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391099; x=1798995899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/MHRKQbYHGsXUd2hD5K/c3SALkBIFb0hTTglukuwMI=;
        b=SdEHbPjnMRAsYMc5HF5Y/tnC1CEaQBx4eTVs7jTMvMko1vfASiAFbtmMYyzoYSne0i
         1fe14tasCgaHBVP2qmvJcOa38HC53AtM9tXNhJ4A0iZS+OLXLna94HboWb1Gco8QDKrQ
         JOkrASUnKv4iXkkoWV1xiVDbgRxdrPkpev+OHH4dwadUdsqRtUCZpflPnF8Qt3nHnS3z
         G1pir+Fffd+OgHlK3q0ikBtfgxIeOkbe417ss53XQuMgdL7NkNl+N2rMpzHYfcDJM1wc
         +0VykEIzfIp6AWL50yIRV2x3EDVztFpdZ6EBYU/NcrWi+qJP7mcQeIsPt1RgqownkzjY
         aaTg==
X-Gm-Message-State: AB4q+uH6h+e7WWrnwrS/ufkJFOZGJJkJGtr56UHgpaTWJ01WexDvOK+g
	SDvHvAmbKAjTwCNb5eerkMPQlMerx4QgaAlr7To2WzYwwKZHWhBRhwNtHfjLxEjn
X-Gm-Gg: AZFdTZcrCj7nNbpesj45LZzWYcEkAweUsjzumqb7QG3FeDOzQQ2dSyZ0SBmf9INttA4
	ec6vrSLDgAxNKLN2Q23CJSnkdTAaUXTAUoRV8bawyKIXDyN8ZoHHYTxbs+IsP105kaWoauNXfMh
	ViOZHdjJbSwISsfcpWCtNn8GIAHICE/o0KZW8/askOd/zJSAyRKIkMTbvvNdJ+0f85DyaI+jlcy
	8sPkSeCst758u16yaFF0FgWUNcKmJoxXoVO3naVdHXujFDIJwuBPV/HaGx0wXPUB4fqm3L67A1/
	gmrT1jVOUJX0HC679km3gQvtYKfhUkUd7HYicun5w116D94OG+X938tGp90CUPI/ntRzDMI6+3j
	+XWjhXq1cgR8EhrJkaOWd6JNSfrA+sD/Jszt0gnTa7DTKhI+Crk2BWzGXbj4Ni8CIa0+MtNjgfJ
	Y3PIStBTF+x63+C3bqE8cSaYtqM5RLodGnyz4M7i/i6L5a/KwVPRFQzg/mEQ6rBxcNrgx68OwUj
	nkr0SdDjkchWtRfyfzMfYQmxNmlJ+itot5a+KEP34HYGy8Nf64pq0F1AvN/Md9aXYQj/NiRcZuV
	AiFV4CQVWMk8o7/fu60WXCKpItD/RBTic3KRSdjsv0c4A7iB2Ayu1JoGNgh89lA6k4bU7aQf6tQ
	6ZrKjB+EGeWCn2bJjAq6dmd2IzOyDLpVfrLRtCB23kgc9WTjDAQZ4zg==
X-Received: by 2002:a05:7301:3e1b:b0:38d:36bc:73a3 with SMTP id 5a478bee46e88-38d36bc7b19mr9722108eec.23.1798391099112;
        Sun, 27 Dec 2026 09:04:59 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm19297436eec.10.2026.12.27.09.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:04:58 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andrea Collamati <andrea.collamati@gmail.com>,
	Qian Xiao <heyheyco@gmail.com>
Subject: [PATCH v4] iio: dac: mcp4728: Update cached channel data only on success
Date: Sun, 27 Dec 2026 09:04:57 -0800
Message-ID: <20261227170457.3223693-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mcp4728_write_raw() mutates data->chdata[] before
mcp4728_program_channel_cfg() sends the I2C transfer: IIO_CHAN_INFO_RAW
assigns dac_value directly, and IIO_CHAN_INFO_SCALE updates ref_mode and
g_mode via mcp4728_set_scale(). If the I2C transfer fails, the software
cache retains values that never reached the DAC. Subsequent readbacks
report the failed value, and powerdown exit, EEPROM store, or a later
write to the other attribute on the same channel will program that
uncommitted value into the chip because each Multi-Write frame carries
all channel fields together.

Pass the target mcp4728_channel_data into mcp4728_program_channel_cfg()
so mcp4728_write_raw() can stage updates in a local copy and commit it
to data->chdata[] only after the I2C write succeeds. Add a mutex to
struct mcp4728_data to serialize accesses to data->chdata[],
data->powerdown, and I2C transfers across callbacks so concurrent
operations cannot race across the snapshot, transfer, and cache update.
This matches commit 098a4c37dc88 ("iio: dac: mcp4725: Update the cached
DAC value only on success").

Fixes: 7b24a034ad90 ("iio: add MCP4728 I2C DAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Qian Xiao <heyheyco@gmail.com>
---
Changes in v4:
- Add a comment explaining why mcp4728_write_raw() stages updates in a
  local copy instead of taking a pointer into data->chdata[], and unify
  the post-switch I2C program and cache commit (Andy Shevchenko).

Changes in v3:
- Add a mutex to struct mcp4728_data (initialized via devm_mutex_init())
  and guard all callbacks accessing data->chdata[], data->powerdown, or
  the I2C bus (read_raw, write_raw, store_eeprom, get/set_powerdown_mode,
  read_powerdown, suspend, resume) to prevent concurrent write_raw() and
  other paths from racing across the snapshot, I2C transfer, and cache
  update (Jonathan Cameron / Sashiko).

Changes in v2:
- Wrap mcp4728_set_scale() parameters on logical borders (Andy Shevchenko).
- Declare err/ret separately from the mcp4728_program_channel_cfg() calls
  in mcp4728_suspend() and mcp4728_resume() (Andy Shevchenko).

v3: https://lore.kernel.org/linux-iio/20261220192422.4019683-1-heyheyco@gmail.com/
v2: https://lore.kernel.org/linux-iio/20261220072708.3690592-1-heyheyco@gmail.com/
v1: https://lore.kernel.org/linux-iio/20261218000142.2516396-1-heyheyco@gmail.com/

Compile-tested only (x86_64 defconfig + CONFIG_IIO=y, CONFIG_MCP4728=m,
W=1, zero warnings). No MCP4728 hardware was available, so this was not
runtime-tested.

 drivers/iio/dac/mcp4728.c | 76 ++++++++++++++++++++++++++++-----------
 1 file changed, 56 insertions(+), 20 deletions(-)

diff --git a/drivers/iio/dac/mcp4728.c b/drivers/iio/dac/mcp4728.c
index 1fe184d49fc5..e660bf4c5434 100644
--- a/drivers/iio/dac/mcp4728.c
+++ b/drivers/iio/dac/mcp4728.c
@@ -14,12 +14,14 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/i2c.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/regulator/consumer.h>
 
@@ -83,6 +85,7 @@ enum mcp4728_scale {
 
 struct mcp4728_data {
 	struct i2c_client *client;
+	struct mutex lock; /* protects chdata, powerdown, and I2C transfers */
 	bool powerdown;
 	int scales_avail[MCP4728_N_SCALES * 2];
 	struct mcp4728_channel_data chdata[MCP4728_N_CHANNELS];
@@ -122,6 +125,8 @@ static ssize_t mcp4728_store_eeprom(struct device *dev,
 	if (!state)
 		return 0;
 
+	guard(mutex)(&data->lock);
+
 	outbuf[0] = FIELD_PREP(MCP4728_CMD_MASK, MCP4728_SW_CMD);
 
 	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
@@ -182,10 +187,9 @@ static const struct attribute_group mcp4728_attribute_group = {
 	.attrs = mcp4728_attributes,
 };
 
-static int mcp4728_program_channel_cfg(int channel, struct iio_dev *indio_dev)
+static int mcp4728_program_channel_cfg(struct mcp4728_data *data, int channel,
+				       const struct mcp4728_channel_data *ch)
 {
-	struct mcp4728_data *data	= iio_priv(indio_dev);
-	struct mcp4728_channel_data *ch = &data->chdata[channel];
 	u8 outbuf[3];
 	int ret;
 
@@ -220,6 +224,8 @@ static int mcp4728_get_powerdown_mode(struct iio_dev *indio_dev,
 {
 	struct mcp4728_data *data = iio_priv(indio_dev);
 
+	guard(mutex)(&data->lock);
+
 	return data->chdata[chan->channel].pd_mode;
 }
 
@@ -229,6 +235,8 @@ static int mcp4728_set_powerdown_mode(struct iio_dev *indio_dev,
 {
 	struct mcp4728_data *data = iio_priv(indio_dev);
 
+	guard(mutex)(&data->lock);
+
 	data->chdata[chan->channel].pd_mode = mode;
 
 	return 0;
@@ -241,6 +249,8 @@ static ssize_t mcp4728_read_powerdown(struct iio_dev *indio_dev,
 {
 	struct mcp4728_data *data = iio_priv(indio_dev);
 
+	guard(mutex)(&data->lock);
+
 	return sysfs_emit(buf, "%d\n", data->powerdown);
 }
 
@@ -333,8 +343,8 @@ static int mcp4728_find_matching_scale(struct mcp4728_data *data, int val,
 	return -EINVAL;
 }
 
-static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
-			     int val2)
+static int mcp4728_set_scale(struct mcp4728_data *data,
+			     struct mcp4728_channel_data *ch, int val, int val2)
 {
 	int scale = mcp4728_find_matching_scale(data, val, val2);
 
@@ -343,15 +353,15 @@ static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
 
 	switch (scale) {
 	case MCP4728_SCALE_VDD:
-		data->chdata[channel].ref_mode = MCP4728_VREF_EXTERNAL_VDD;
+		ch->ref_mode = MCP4728_VREF_EXTERNAL_VDD;
 		return 0;
 	case MCP4728_SCALE_VINT_NO_GAIN:
-		data->chdata[channel].ref_mode = MCP4728_VREF_INTERNAL_2048mV;
-		data->chdata[channel].g_mode   = MCP4728_GAIN_X1;
+		ch->ref_mode = MCP4728_VREF_INTERNAL_2048mV;
+		ch->g_mode = MCP4728_GAIN_X1;
 		return 0;
 	case MCP4728_SCALE_VINT_GAIN_X2:
-		data->chdata[channel].ref_mode = MCP4728_VREF_INTERNAL_2048mV;
-		data->chdata[channel].g_mode   = MCP4728_GAIN_X2;
+		ch->ref_mode = MCP4728_VREF_INTERNAL_2048mV;
+		ch->g_mode = MCP4728_GAIN_X2;
 		return 0;
 	default:
 		return -EINVAL;
@@ -364,6 +374,8 @@ static int mcp4728_read_raw(struct iio_dev *indio_dev,
 {
 	struct mcp4728_data *data = iio_priv(indio_dev);
 
+	guard(mutex)(&data->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
 		*val = data->chdata[chan->channel].dac_value;
@@ -380,23 +392,39 @@ static int mcp4728_write_raw(struct iio_dev *indio_dev,
 			     int val2, long mask)
 {
 	struct mcp4728_data *data = iio_priv(indio_dev);
+	struct mcp4728_channel_data ch;
 	int ret;
 
+	guard(mutex)(&data->lock);
+
+	/*
+	 * Stage the update in a local copy so data->chdata[] stays intact if
+	 * the I2C transfer fails.
+	 */
+	ch = data->chdata[chan->channel];
+
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
 		if (val < 0 || val > GENMASK(MCP4728_RESOLUTION - 1, 0))
 			return -EINVAL;
-		data->chdata[chan->channel].dac_value = val;
-		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
+
+		ch.dac_value = val;
+		break;
 	case IIO_CHAN_INFO_SCALE:
-		ret = mcp4728_set_scale(chan->channel, data, val, val2);
+		ret = mcp4728_set_scale(data, &ch, val, val2);
 		if (ret)
 			return ret;
-
-		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
+		break;
 	default:
 		return -EINVAL;
 	}
+
+	ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
+	if (ret)
+		return ret;
+
+	data->chdata[chan->channel] = ch;
+	return 0;
 }
 
 static void mcp4728_init_scale_avail(enum mcp4728_scale scale, int vref_mv,
@@ -458,12 +486,14 @@ static int mcp4728_suspend(struct device *dev)
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
 	struct mcp4728_data *data = iio_priv(indio_dev);
 	unsigned int i;
+	int err;
+
+	guard(mutex)(&data->lock);
 
 	data->powerdown = true;
 
 	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
-		int err = mcp4728_program_channel_cfg(i, indio_dev);
-
+		err = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
 		if (err)
 			return err;
 	}
@@ -474,14 +504,16 @@ static int mcp4728_resume(struct device *dev)
 {
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
 	struct mcp4728_data *data = iio_priv(indio_dev);
-	int err			  = 0;
 	unsigned int i;
+	int err = 0;
+	int ret;
+
+	guard(mutex)(&data->lock);
 
 	data->powerdown = false;
 
 	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
-		int ret = mcp4728_program_channel_cfg(i, indio_dev);
-
+		ret = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
 		if (ret)
 			err = ret;
 	}
@@ -537,6 +569,10 @@ static int mcp4728_probe(struct i2c_client *client)
 	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
 
+	ret = devm_mutex_init(&client->dev, &data->lock);
+	if (ret)
+		return ret;
+
 	ret = devm_regulator_get_enable_read_voltage(&client->dev, "vdd");
 	if (ret < 0)
 		return ret;
