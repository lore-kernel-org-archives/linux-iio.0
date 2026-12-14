Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247981;
	b=pSMNFsluo8APEErBxKw6b8ltD5xfjAgVZ/KuzSGDwfVXiRvzT32g7xeDgNjLc3K4o3tf
	 sbpyl6niqcPO7ema9H0zh1jLseYJJ6860HRaXFm1+eBoHdlShZQ7pydsYler+9qcfJqOG
	 BbUKV6287Ckyploh5Eob965Plkz7JLDmxQCwNSOT5VT7AqfDH6uvjqM18YiZ3UL+S8xNp
	 uXMgF56fp7KrJJBEeaRRaERlJnFpSv8Ikpsm/5J8cqgegLaV+mUEIuv5oz866DUSk480Z
	 ldH53PBAXRjHR0tIYe1USLwLH2tNc6KJTO8/IRh+QjqfxzFhqpubEBpckzWzAX8ixWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KR4cAM20A3JXMoPxElweOJcc7KXTFAwjkfjYpEpOYt0=;
	b=jvwAkcnKOok6uZ+XQfrmj6iR42nSGmv7Y4fQlh4SNu68SgzoEJy3uFJDMEg2O/HgMMmO
	 OnEmIaNelASK1O5H4ubW8/u6P9MIiykskdRBLB98PUwfnW4GEU51ncKGZXU4IKSdqrKxq
	 VD3wsJTjO5jV/OmESb8NnnRrFxGLdYyJrSPzHLwUK1kiWHszVMcbfGVwPTWav8X36YZWX
	 sKO/CpiUExNJRBIiS9zpFlpRO+An2pAlKbBpQgEfeFVFY26qWimXNAG73W2pex6OVP/aE
	 YKxQcxtTV/FyFZITZAmd+FqHOB3KwLu4xJDhoirBJc7QrHrVqcvF3gmSn5n9g+Jvnjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiaLAvQC;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8691B606A6A7
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 11:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8691B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiaLAvQC
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso26503295ad.2
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 03:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247980; x=1797852780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KR4cAM20A3JXMoPxElweOJcc7KXTFAwjkfjYpEpOYt0=;
        b=KiaLAvQCUyjJ3ZxgVFlwY4iDxZ8OYKKeqnn0LPRxzH/sOtywbYJrY/5zXKPj1MUv5y
         csq4PKx3cOAexmMU7vFVqN+4R2C1wFXrX5UjFUZijIoypvjQLlIq7/TuKGbvHHJdMPFK
         jpiGS21HjgltWDnDk4PUsqw3xax77C/aXbEAtQMZM43KfrkrFGeXZGNap38jBGVZXE6E
         FEvf++jkMwOKnu+VN+z92vExSkPwP/51EEmoBVRz1tPL5BX7iUxA/nBepLV1XJF91ivl
         fQoMjCELIMxGVBukeMjOEV2HshQ7CtOoYBOR1J4yZvRet4aKaPR/02wh7ybds31TK3Bd
         HIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247980; x=1797852780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KR4cAM20A3JXMoPxElweOJcc7KXTFAwjkfjYpEpOYt0=;
        b=cyN+cO2+wbC0k/hJt6di0tOt8ELefbtg1/vahXzR4sFZXAX/qKdNqpX2g1laH2I0yw
         b1Gxde7IQoTLIYv3TT67+HQI7MVvLl/czboAj9zLIpcjq+WsjQmlLDVIGBAVs6ywIDIU
         uolYH8MEkcILFlctvvNPrfuPOAv+/x2b5zeJDFf/TF32afSK5LKwEtmN+HtKwBY3GuM0
         W01nxavdbcq66V62CrW9MXbRUa95pWhO0O7nMYhzU4qxXiFODaj8hQNW6I4/2q+yZx84
         k0q+cKPQCHyfYV9c3UXgtlluP1usH5PAJbM3/2WsZjTm5dTw+8q14foljF2BiugnuGei
         S1HQ==
X-Gm-Message-State: AB4q+uGKValRQuleYo0GGUj/FECHiBmYQI7i9Qxq87uPWzboOuIppXP5
	8DU3YHE2eyxtFk48cXCkX46+vf6eB6aI3krj14nKgDV2TTF2FZDC8aXVRZoGOdtD36bk
X-Gm-Gg: AZFdTZeNoXLVH5j7d537v4GGL+zg7WS2dTxMULc+f4ugY/pZQZh4H2DIR8spkGCtPsH
	mcpZDLJ1T1dBbvXg9Co3J/IzvHeAe49AsiyOCT+FdBG9qA8/Pq3mxKfIUbWz+uJCkQ9atJFyiPh
	k3MZ2u9lgqhCddbQwABy0Evwyz9thWHvNEepkDIn2/b0PNibrmUXEfPJAcULVJokAuLk9ggMJxq
	khHrt0xf2gANLkxhtQ7yCkhqc4PGUlHWJ/gfGLM/8cXRb//P1U123Dd1k0VtYv7kg90wBL7wuG+
	frczf0YXl4nXxDKBYIsYMHUdIs4FBXAYbNaMfEI5mJpgwvZUBcw8AOBnlxFuRcV/IW00L3T6KL6
	peRbijJP62o0b2HPkziU3nLy+OBAbT+qCLeayH3RlTIi51q8rUh8k7m1kNBPAKzuOOBtyYv0R1A
	ShTqqAT8SMGfK7h/E95Zcxqv3wnPKlgM5Bp6RB6iN8Db298ATB46/3NCtAlMpo5zAv3VkLAQI4g
	Z96Bzbh6ghGcdAlYYd44snl+DPv3161hwggJOxuxgm+8hD9NbfxUI52c8z1aS1dN0+E8eUPMMVs
	YVF37BQa4bfLqfnoMwPOuCqIWTuaOwYjg+CJ73ND/prs8932ECNuUpSwGMrRVH27JWvLj6//hgY
	FpDYQncMtm+7pGw==
X-Received: by 2002:a17:902:f542:b0:2e9:460e:ca4e with SMTP id d9443c01a7336-2f4a92125d7mr51941135ad.1.1797247979665;
        Mon, 14 Dec 2026 03:32:59 -0800 (PST)
Received: from localhost.localdomain ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f58sm41007985ad.21.2026.12.14.03.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:59 -0800 (PST)
From: Nikhil Gautam <nikhilgtr@gmail.com>
To: linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	Nikhil Gautam <nikhilgtr@gmail.com>
Subject: [PATCH v7] iio: chemical: ccs811: Make sampling frequency configurable
Date: Mon, 14 Dec 2026 17:02:51 +0530
Message-Id: <20261214113251.15956-1-nikhilgtr@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Allow userspace to configure the CCS811 IAQ measurement rate through
the IIO sampling_frequency attribute.

Support the three IAQ measurement modes with sampling frequencies of
1 Hz, 0.1 Hz, and approximately 0.016667 Hz, corresponding to
measurement intervals of 1, 10, and 60 seconds.

The drive mode in MEAS_MODE sets the measurement interval of the whole
device. ALG_RESULT_DATA and RAW_DATA are both updated at that interval,
so it applies to all four channels, and it also sets the data-ready
trigger rate. Hence expose it as the device-wide sampling_frequency and
sampling_frequency_available attributes via info_mask_shared_by_all,
set on every channel so in-kernel consumers can also query it on any
of them.

Preserve unrelated bits in the MEAS_MODE register when updating the
drive mode, and cache the selected mode after a successful register
write.

Scale the time ccs811_get_measurement() waits for new data with the
selected measurement period instead of the hardcoded 1 second, which
would otherwise make direct reads fail in the 10 and 60 second modes.

Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
---

Changes in v7:
- Use info_mask_shared_by_all instead of info_mask_shared_by_type, set
  on all four channels, as the drive mode sets the measurement interval
  of the whole device. Update the commit message to match and explain
  the choice.
- Scale the data-ready wait in ccs811_get_measurement() with the
  selected measurement period, so direct reads don't fail in the 10 and
  60 second modes. Mark TODO 3 as done.
- Cache the table index rather than the register value, which makes the
  getter and the period lookup simple table accesses.
- Drop Andy's Reviewed-by tag due to the above changes.
- Both issues reported by Sashiko, as pointed out by Jonathan.

Changes in v6:
- Add braces around the IIO_CHAN_INFO_SAMP_FREQ case in ccs811_write_raw()
  to scope the IIO_DEV_ACQUIRE_DIRECT_MODE() variable. This fixes the GCC 8
  and Clang build errors reported by the kernel test robot.
- Drop ccs811_write_raw_get_fmt(), as IIO_VAL_INT_PLUS_MICRO is the default.
- Add a blank line before the final return in ccs811_setup().
- Pick up Reviewed-by tag from Andy.

Changes in v5:
- Add an index enum shared by the sampling frequency and drive mode tables.
- Make loop counters unsigned and use reverse xmas tree declaration order.
- Use a local i2c_client pointer in ccs811_update_sampling_freq().
- Drop the redundant ret variable in ccs811_write_raw().

Changes in v4:
- Move the changelog below the cutter line.
- Use a two-dimensional sampling frequency table with a matching
  drive mode table, and look entries up with simple loops.
- Use IIO_DEV_ACQUIRE_DIRECT_MODE() in write_raw().

Changes in v3:
- Reuse the sampling frequency array instead of duplicating frequency values.
- Separate register updates from locking and wakeup handling.
- Use a separate variable for the updated MEAS_MODE register value.
- Simplify the sampling frequency getter.
- Mark the completed drive-mode configuration TODO as done.

Changes in v2:
- Fix the Clang build error caused by guard() in the switch statement.

drivers/iio/chemical/ccs811.c | 154 ++++++++++++++++++++++++++++++++--
 1 file changed, 145 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/chemical/ccs811.c b/drivers/iio/chemical/ccs811.c
index d126ee12ffe5..c6e367ac3517 100644
--- a/drivers/iio/chemical/ccs811.c
+++ b/drivers/iio/chemical/ccs811.c
@@ -9,9 +9,9 @@
  * IIO driver for AMS CCS811 (I2C address 0x5A/0x5B set by ADDR Low/High)
  *
  * TODO:
- * 1. Make the drive mode selectable form userspace
+ * 1. DONE. Was: "Make the drive mode selectable form userspace"
  * 2. Add support for interrupts
- * 3. Adjust time to wait for data to be ready based on selected operation mode
+ * 3. DONE. Was: "Adjust time to wait for data to be ready based on selected operation mode"
  * 4. Read error register and put the information in logs
  */
 
@@ -54,6 +54,7 @@
 #define CCS811_STATUS_FW_MODE_APPLICATION	BIT(7)
 
 /* Measurement modes */
+#define CCS811_MODE_MASK	GENMASK(6, 4)
 #define CCS811_MODE_IDLE	0x00
 #define CCS811_MODE_IAQ_1SEC	0x10
 #define CCS811_MODE_IAQ_10SEC	0x20
@@ -64,6 +65,30 @@
 
 #define CCS811_VOLTAGE_MASK	0x3FF
 
+enum {
+	CCS811_MODE_IAQ_1SEC_IDX,
+	CCS811_MODE_IAQ_10SEC_IDX,
+	CCS811_MODE_IAQ_60SEC_IDX,
+};
+
+static const int ccs811_samp_freq[][2] = {
+	[CCS811_MODE_IAQ_1SEC_IDX]  = { 1, 0 },
+	[CCS811_MODE_IAQ_10SEC_IDX] = { 0, 100000 },
+	[CCS811_MODE_IAQ_60SEC_IDX] = { 0, 16667 },
+};
+
+static const u8 ccs811_drive_mode[] = {
+	[CCS811_MODE_IAQ_1SEC_IDX]  = CCS811_MODE_IAQ_1SEC,
+	[CCS811_MODE_IAQ_10SEC_IDX] = CCS811_MODE_IAQ_10SEC,
+	[CCS811_MODE_IAQ_60SEC_IDX] = CCS811_MODE_IAQ_60SEC,
+};
+
+static const unsigned int ccs811_meas_period_ms[] = {
+	[CCS811_MODE_IAQ_1SEC_IDX]  = 1 * MSEC_PER_SEC,
+	[CCS811_MODE_IAQ_10SEC_IDX] = 10 * MSEC_PER_SEC,
+	[CCS811_MODE_IAQ_60SEC_IDX] = 60 * MSEC_PER_SEC,
+};
+
 struct ccs811_reading {
 	__be16 co2;
 	__be16 voc;
@@ -79,6 +104,7 @@ struct ccs811_data {
 	struct iio_trigger *drdy_trig;
 	struct gpio_desc *wakeup_gpio;
 	bool drdy_trig_on;
+	u8 mode_idx;
 	/* Ensures correct alignment of timestamp if present */
 	struct {
 		s16 channels[2];
@@ -91,11 +117,15 @@ static const struct iio_chan_spec ccs811_channels[] = {
 		.type = IIO_CURRENT,
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ),
+		.info_mask_shared_by_all_available = BIT(IIO_CHAN_INFO_SAMP_FREQ),
 		.scan_index = -1,
 	}, {
 		.type = IIO_VOLTAGE,
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ),
+		.info_mask_shared_by_all_available = BIT(IIO_CHAN_INFO_SAMP_FREQ),
 		.scan_index = -1,
 	}, {
 		.type = IIO_CONCENTRATION,
@@ -103,6 +133,8 @@ static const struct iio_chan_spec ccs811_channels[] = {
 		.modified = 1,
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ),
+		.info_mask_shared_by_all_available = BIT(IIO_CHAN_INFO_SAMP_FREQ),
 		.scan_index = 0,
 		.scan_type = {
 			.sign = 'u',
@@ -116,6 +148,8 @@ static const struct iio_chan_spec ccs811_channels[] = {
 		.modified = 1,
 		.info_mask_separate =  BIT(IIO_CHAN_INFO_RAW) |
 				       BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ),
+		.info_mask_shared_by_all_available = BIT(IIO_CHAN_INFO_SAMP_FREQ),
 		.scan_index = 1,
 		.scan_type = {
 			.sign = 'u',
@@ -163,16 +197,22 @@ static int ccs811_start_sensor_application(struct i2c_client *client)
 	return 0;
 }
 
-static int ccs811_setup(struct i2c_client *client)
+static int ccs811_setup(struct ccs811_data *data)
 {
 	int ret;
 
-	ret = ccs811_start_sensor_application(client);
+	ret = ccs811_start_sensor_application(data->client);
 	if (ret < 0)
 		return ret;
 
-	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
-					 CCS811_MODE_IAQ_1SEC);
+	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
+					CCS811_MODE_IAQ_1SEC);
+	if (ret < 0)
+		return ret;
+
+	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
+
+	return 0;
 }
 
 static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
@@ -188,13 +228,60 @@ static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
 		usleep_range(20, 30);
 }
 
+static int ccs811_update_sampling_freq(struct ccs811_data *data,
+				       int val, int val2)
+{
+	struct i2c_client *client = data->client;
+	unsigned int i;
+	u8 mode;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(ccs811_samp_freq); i++) {
+		if (val == ccs811_samp_freq[i][0] &&
+		    val2 == ccs811_samp_freq[i][1])
+			break;
+	}
+
+	if (i == ARRAY_SIZE(ccs811_samp_freq))
+		return -EINVAL;
+
+	ret = i2c_smbus_read_byte_data(client, CCS811_MEAS_MODE);
+	if (ret < 0)
+		return ret;
+
+	mode = (ret & ~CCS811_MODE_MASK) | ccs811_drive_mode[i];
+
+	ret = i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE, mode);
+	if (ret < 0)
+		return ret;
+
+	data->mode_idx = i;
+
+	return 0;
+}
+
+static int ccs811_set_sampling_freq(struct ccs811_data *data,
+				    int val, int val2)
+{
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ccs811_set_wakeup(data, true);
+	ret = ccs811_update_sampling_freq(data, val, val2);
+	ccs811_set_wakeup(data, false);
+
+	return ret;
+}
+
 static int ccs811_get_measurement(struct ccs811_data *data)
 {
-	int ret, tries = 11;
+	unsigned int period_ms = ccs811_meas_period_ms[data->mode_idx];
+	int ret, tries = period_ms / 100 + 1;
 
 	ccs811_set_wakeup(data, true);
 
-	/* Maximum waiting time: 1s, as measurements are made every second */
+	/* Wait for up to one measurement period of the selected drive mode */
 	while (tries-- > 0) {
 		ret = i2c_smbus_read_byte_data(data->client, CCS811_STATUS);
 		if (ret < 0)
@@ -215,6 +302,17 @@ static int ccs811_get_measurement(struct ccs811_data *data)
 	return ret;
 }
 
+static int ccs811_get_sampling_freq(struct ccs811_data *data,
+				    int *val, int *val2)
+{
+	guard(mutex)(&data->lock);
+
+	*val = ccs811_samp_freq[data->mode_idx][0];
+	*val2 = ccs811_samp_freq[data->mode_idx][1];
+
+	return IIO_VAL_INT_PLUS_MICRO;
+}
+
 static int ccs811_read_info_raw(struct ccs811_data *data,
 				struct iio_chan_spec const *chan,
 				int *val, int mask)
@@ -249,6 +347,25 @@ static int ccs811_read_info_raw(struct ccs811_data *data,
 	}
 }
 
+static int ccs811_write_raw(struct iio_dev *indio_dev,
+			    struct iio_chan_spec const *chan,
+			    int val, int val2, long mask)
+{
+	struct ccs811_data *data = iio_priv(indio_dev);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_SAMP_FREQ: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
+		return ccs811_set_sampling_freq(data, val, val2);
+	}
+	default:
+		return -EINVAL;
+	}
+}
+
 static int ccs811_read_raw(struct iio_dev *indio_dev,
 			   struct iio_chan_spec const *chan,
 			   int *val, int *val2, long mask)
@@ -293,13 +410,32 @@ static int ccs811_read_raw(struct iio_dev *indio_dev,
 		default:
 			return -EINVAL;
 		}
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		return ccs811_get_sampling_freq(data, val, val2);
 	default:
 		return -EINVAL;
 	}
 }
 
+static int ccs811_read_avail(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan,
+			     const int **vals, int *type, int *length,
+			     long mask)
+{
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ)
+		return -EINVAL;
+
+	*vals = (const int *)ccs811_samp_freq;
+	*type = IIO_VAL_INT_PLUS_MICRO;
+	*length = ARRAY_SIZE(ccs811_samp_freq) * 2;
+
+	return IIO_AVAIL_LIST;
+}
+
 static const struct iio_info ccs811_info = {
 	.read_raw = ccs811_read_raw,
+	.write_raw = ccs811_write_raw,
+	.read_avail = ccs811_read_avail,
 };
 
 static int ccs811_set_trigger_state(struct iio_trigger *trig,
@@ -460,7 +596,7 @@ static int ccs811_probe(struct i2c_client *client)
 		return -ENODEV;
 	}
 
-	ret = ccs811_setup(client);
+	ret = ccs811_setup(data);
 	if (ret < 0) {
 		ccs811_set_wakeup(data, false);
 		return ret;
-- 
2.39.5

