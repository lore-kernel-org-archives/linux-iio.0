Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794665;
	b=v/lB0NuRQgnw46Fp2Sm/A+2ALUicsv0tMMV1/iTQviJwVgBFgM2N/v7r+yWrtn+Scyo0
	 fSZNMb93vHeoZf68R6S7wWw0BXqS2rLXC6arD5TFdAP8ilKknte6XkyggqlVozNFCIjpP
	 QRKo748ENZJaino1oZSfORZVoz/+4jLQNgqSAsKd0udyD5ndlaLeY+Q//w5Fn1NSVmROW
	 wFWAjfkAz1rk+m9Kyy7p3xkSMelYg7YJnn4yKYgOak8uTxQF3+IuBSQIOKFOeLdSWd9TA
	 VeCFNVWcH2iFJfuHBa6K+m/2JpJFpJc7HUcnurtMWBa0yKMGax9qV7ARf/2X1tfx0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YCFWOZ713+p7hLraytllEBLZ3hxezsHceZ9adiAsnAg=;
	b=t1vbb446LNQGJJNzRG3vDhN5NO1jr7nOJFu0gtyhrjA5Tmdq/0RlLqO/CCkJ+Y2jxD8C
	 Y5DZ/mGt+zyQgp6bDJWjTnTjwfSTm1jsI/1b2UxszPXECZlU0pS2ur4rjyQOrI3mUFKWf
	 +6JSyDFBVRuPNDTl8+C6Ziux1OlpCZzrNfzlkkVlRhLvs0oYTQN/UsZRi1b8q9dr3f/FN
	 cIwgJmckNuNWOtA4GPHmqZ5VkotiGfH4bXmBWvEQbCNbKhoYW6LLFyE5xnNhC3r/1iOMp
	 dauDUutLGgdMXWea6cO35SUDz1UG8RG8f7W1BxsERiuhsFcPUltc7LF0Gw9ZfpFN9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmt7JjgK;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9AE606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 19:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmt7JjgK
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so366831eec.0
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 11:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794664; x=1798399464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCFWOZ713+p7hLraytllEBLZ3hxezsHceZ9adiAsnAg=;
        b=hmt7JjgKjVVh7WmfzAZgsdBbSCaMsxVDACNpObqG6aNbsEpGh81mqXdl00qKCBK/rz
         yaag9L38dp1bVRzfkI3e7T6L3ii182z6o1BtN8yVDZmsV4fUh4YMP08MONr7ZcZnAisN
         jkPofMui+WmHkJ3xXhs9JZGvuOk1UToG4XhtY2ui7cBqppBB8MW+9NJtGzkyUJqUXXjr
         w1rVMLz/HRbvuLayKgB8XMXtSrsUjyHzKh9BOqMzKRQp52TBErBKihiA/Xk7kcH5qAXM
         HywGdrMZSAVn1C0HJNUc6nvgNr/r0Q7jdkcvec52pxOhfHwgl51KTB+pIS1tAuXXB6td
         e3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794664; x=1798399464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCFWOZ713+p7hLraytllEBLZ3hxezsHceZ9adiAsnAg=;
        b=TgvLDLMToy1aDNY+9cAwE/J+n03dZYUAvicoKj6dKZ2b/mShHAm7+a36wP4SM3zTLi
         PZnsPxaK9SuzT0AToDRKC7jOni6Vq6CcJEwQXHdwF189Mzt54WqIn3wSePc4aD+Syq1S
         mMO3Nr9GpKxu5roZM1cNkOOzvtd65nZTfSSNrHyZvmkw4NTMyQJgsUFRIV6rxQPNn3WT
         qdegPnlmXSdl52/ot2EGLTw3dqwbgJjcgzaBqRGmQudoSgAFDXDdlEgSk4UuGIv+QhOQ
         Mgn+v3ywicjC8uJYtAflqt1WWV51ol0ql6ZiFJpNKZMSpXjEFTawnv5lYTxyDDD6fktV
         bOWQ==
X-Gm-Message-State: AB4q+uFArua/XpK6i0o/EzbeJUEZs/FAvzNhwTsjUWsqxPy7j1Cv1kzj
	nMfUZTus40C9r0j7H4fa2grbQcud5jx1Wrm1i3OubWNjApFvIt5CSRn5
X-Gm-Gg: AZFdTZc1QikhpLKHPYyceITKDt07zA4W4jeFZjJ9NSGXkpHF2Qd7GGlkVvEmQlrek4E
	NLttBKROigGQSB+zsD+k7Sl3DgWFgA9WcH8yugviQgcQQ9oW9hAJq4BiNHfU5Goh1F56aLhT25e
	T0ve0nJ6npNkmrORHqCQZ44QfMsGu0ZBX82yMdVbj8eOxMmGsc1JTXT0n8IpQx/OgIXEQhw+Nrw
	PXlWEmkPFuGLfhAuZ2EaMrjnLe8tbRT4ZOxkgmSptzXi5SqGU09GbS6eou85oTYHQPnhuAS3dAC
	pCy/FjmQSZ1bQKwp5zVcAmwrx4iu+0QLuysrQHJzamAmg4FR2ek02tiwJPxvv4Ns+Uw500Ji0Qy
	Zg32J4ajYAhVwKr3CFZll9N5DDvnMJQJMvL6ZYmoT23Xq14KpJ1m1IGczJU6mfUm+eUItf/+l7S
	n8bJ++cuplU1tHD2IDaR9s/9WbioUpzthtvFLM29uygrK9jVa4OcDjDCddRnpTACPNLM8KdGkF8
	JBGxS7k8Arr0C+1Qgm6t+bxLOokGZ0k0FvR0UJXGnIpNYHunQgb4LUXN3EiR1B3+pEtKf2QSISV
	VwhR9c6O9WAjb6yBPrXnRssQ+7ljmrdGREARiFp+D6SzLAjqy53ckmf/RsPs2nB3f88JaMvXTOM
	E4GJ4t5IW088ZOjmk7yDJkC5gIA9FZVAH41TvE5CD9GyREofu4Wj6Dag=
X-Received: by 2002:a05:7300:a14c:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a9a0d4ac4mr8277935eec.9.1797794664424;
        Sun, 20 Dec 2026 11:24:24 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a39374bsm17533390eec.25.2026.12.20.11.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:24:23 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andrea Collamati <andrea.collamati@gmail.com>,
	Qian Xiao <heyheyco@gmail.com>
Subject: [PATCH v3] iio: dac: mcp4728: Update cached channel data only on success
Date: Sun, 20 Dec 2026 11:24:22 -0800
Message-ID: <20261220192422.4019683-1-heyheyco@gmail.com>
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
so mcp4728_write_raw() can stage updates in a local copy and commit the
modified fields to data->chdata[] only after the I2C write succeeds.
Add a mutex to struct mcp4728_data to serialize accesses to
data->chdata[], data->powerdown, and I2C transfers across callbacks so
concurrent operations cannot race across the snapshot, transfer, and
cache update. This matches commit 098a4c37dc88 ("iio: dac: mcp4725:
Update the cached DAC value only on success").

Fixes: 7b24a034ad90 ("iio: add MCP4728 I2C DAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Qian Xiao <heyheyco@gmail.com>
---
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

v2: https://lore.kernel.org/linux-iio/20261220072708.3690592-1-heyheyco@gmail.com/
v1: https://lore.kernel.org/linux-iio/20261218000142.2516396-1-heyheyco@gmail.com/

Compile-tested only (x86_64 defconfig + CONFIG_IIO=y, CONFIG_MCP4728=m,
W=1, zero warnings). No MCP4728 hardware was available, so this was not
runtime-tested.

 drivers/iio/dac/mcp4728.c | 75 +++++++++++++++++++++++++++++----------
 1 file changed, 56 insertions(+), 19 deletions(-)

diff --git a/drivers/iio/dac/mcp4728.c b/drivers/iio/dac/mcp4728.c
index 1fe184d49fc5..12551c535d0d 100644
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
@@ -380,20 +392,37 @@ static int mcp4728_write_raw(struct iio_dev *indio_dev,
 			     int val2, long mask)
 {
 	struct mcp4728_data *data = iio_priv(indio_dev);
+	struct mcp4728_channel_data ch;
 	int ret;
 
+	guard(mutex)(&data->lock);
+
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
+		ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
+		if (ret)
+			return ret;
+
+		data->chdata[chan->channel].dac_value = ch.dac_value;
+		return 0;
 	case IIO_CHAN_INFO_SCALE:
-		ret = mcp4728_set_scale(chan->channel, data, val, val2);
+		ret = mcp4728_set_scale(data, &ch, val, val2);
 		if (ret)
 			return ret;
 
-		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
+		ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
+		if (ret)
+			return ret;
+
+		data->chdata[chan->channel].ref_mode = ch.ref_mode;
+		data->chdata[chan->channel].g_mode = ch.g_mode;
+		return 0;
 	default:
 		return -EINVAL;
 	}
@@ -458,12 +487,14 @@ static int mcp4728_suspend(struct device *dev)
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
@@ -474,14 +505,16 @@ static int mcp4728_resume(struct device *dev)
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
@@ -537,6 +570,10 @@ static int mcp4728_probe(struct i2c_client *client)
 	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
 
+	ret = devm_mutex_init(&client->dev, &data->lock);
+	if (ret)
+		return ret;
+
 	ret = devm_regulator_get_enable_read_voltage(&client->dev, "vdd");
 	if (ret < 0)
 		return ret;
