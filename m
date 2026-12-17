Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510182;
	b=mgZaiNgvtxqvuo46kDHdpGUpircqyDr/vbyYHBXxHY8kyWSveWA7pXjmWobc9kyDCU5Z
	 jcCcjukeobBUWH/0hhNKqEwRzMrSZmDemeyJnS8K1iFZp/kV0ltB1HULE1VeGBdQn4Jks
	 VLFTFk1MopGboGQ2t5HkMUer0RprFJddGlKS+HT9IwVyGC+zDF372rYsF/tRFnQo1aE5i
	 A2w2aIgVJVbXlPHy9TkD0z1IrJ61JJO/WWbpw5IiP3G3oqA8jx8n5u1mq1ELK8lluq54x
	 YdoZURKZnRjn7V5ORgDRgitWXr78D43tpomx+oWaqyitLzXZBu0lIji7B6q+sQ5UywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ufoK3hS7p9+KQSLwfn/yE0qZzVRPzt7yccTcdvyV8S4=;
	b=F/WTxYE6CJPAGT02xpbEEqyIWyNzLT/JaMPIc9SLXgGhySBSA8dR7H8Hd1gVZuVvoWqd
	 gnfU0o4tlDcHfMjUy79wtiMSHSOHwBr7ZNIksrMDa/DS/VLkTHRUH/4RJyz1PPiAizEOj
	 2cM78LQH7DYh03z/Ef+05Sdw9QEHA4qiweUg4On9G7JQdZwKq3jS2RlVSHIXPrVwi7VQD
	 jjs2GNh3bxsqchjDiKWs0wJCCSfgnG+tgeFTiqK9S81tus0zKwSusW5uzwU8ca/oyifDf
	 Sb4oQIi0u17naXhTJruIGeEALqVOTHa0QCwyxXbYDQEDAdEoJl1+v5bMQr9P3RIRJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWdRpcG2;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48FC606A32C
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 12:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWdRpcG2
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so638168a91.0
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510181; x=1798114981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ufoK3hS7p9+KQSLwfn/yE0qZzVRPzt7yccTcdvyV8S4=;
        b=UWdRpcG2U/X/K+YxucODf4kv1OQ4JMJjyKbJAghrRGrNmdImc8A3oWu71RLHqCwMSJ
         UPUupyCQ68CwmmnzNv4iVOdWy2r61ZYRj+KPkIgAlV3raoYTF2WMAI/5S1GjMnPMALmG
         +J4oKhHj32GXIP28lH5C4xuCYZDsG+BYHIpMiA4ol4tvebw5JPu8TwHZ61ZfNMUbMJ3e
         tkLwQtq10QiXYQN5kXbcCjTRcn1jtTX2TEO2LzZRnzm/nFdlqTTaRn8/XrzXUh9Pq76h
         o0C7dT+uMBbujMRNIEIgvDzDlX4BTUucENXwkkLHUQUqZKU8bYzy2vudFDEviUv8Vqh8
         SiNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510181; x=1798114981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufoK3hS7p9+KQSLwfn/yE0qZzVRPzt7yccTcdvyV8S4=;
        b=Oja0GjS4vuxH9zR/eQj1qtol1JTBQN+PbKKV4G5XMK0tk9KZ/tXVRNVbVhVaclO14Q
         cnkbIETsEysesdwRlXoA2JcGJ8UL00JgV2NGqx/Z+nGlpNsuZ/zZ7jYYDBHMSNfxwgPD
         /Pn2pF7qHKo+0Dg3fN7E0sUcSpocoyAJxgs9txIUTwvBxvZo336BeqIUD1kdDhmTtlYW
         lB5OYAvzNxsx4MqaJJx2whg0C8iz9kptVAJixR7pnJm0RoCjbeBJqMe3X9b0XlwEan5V
         m/w/grr3o4xEwvaHWkeIqJY1+9lFKy+vMsEungAdKSOmtYp8SEdM+bOJZnSom282AQi5
         rcpg==
X-Gm-Message-State: AB4q+uEhq19wfGW9JnTA9R+aeDiMM5MY/K2nw26Hge9VYSxpPVB37Q07
	zCNwsDOCf6bQjaapXdhyvcsPNmZqMK17KJEhjxZqU9oUKz7HIVrqRfXn7eHaIQY=
X-Gm-Gg: AZFdTZfNMyfOlnm54nK+xY6eVHMHgl2xX7lcWswr8pjuG87gUzjis0xQkZ6lGkC2ILR
	Gj0Hs5RXW1TcNJamwyFa+ii4XIzNLtu3p59+sfIOameYw2pCKC88xlF6IsVX+kDhyO9PmeTmqEY
	z/cLdWAkx0VigkJGhtmQY5pb/oud9wW+7CoGGZbhHRf7/PanlzZ90Qdp3h7RHSGDNJhLyPVc8AR
	HabFBJUdS4rmaw1bk6NpEJAVS+EY9OL2bR22K3TTh7JpjF8bY8Ll5LrEw6wUggVMyBQyx7uZAiD
	RfnmhP7rIiOm1BWK6fTpttbqYo4yXqrK4mMgu+9uQANNkXmlWiys8+tOQ39SsW1FvPH6Gtm2W27
	dbPIF/qM/WnKOoMngAcKxJbR1uM68Hahj/6DvmmCvMxEtLNTcKIWJoEKYVmpnDd+pOs0aZ78yS+
	16sITjaAMf/kPk66Lzj6SuoMFxRsmpvsGYF3cKhpZYTaQ2CBEONSoaryMpW2PxPNCH43L25i7Zl
	UbKH9A1HFDFyAN45O/YQQlZXGo2KSmvrEDlSqbj83POzzVNuvMnnFGzeYloRkPwgV36f6+zwE+V
	ys31RmX2l+vRUO6Mec32lYgbacg5qciS/cTo1chOTkZBJS6FvRgf+4FehrTYeVPkORaFziYR4tV
	wNVk5D+KEN6Muew==
X-Received: by 2002:a17:90b:2e90:b0:3b8:ade5:7aa8 with SMTP id 98e67ed59e1d1-3b97013b26fmr839336a91.18.1797510180996;
        Thu, 17 Dec 2026 04:23:00 -0800 (PST)
Received: from localhost.localdomain ([101.0.62.222])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm16440699a91.13.2026.12.17.04.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:23:00 -0800 (PST)
From: Nikhil Gautam <nikhilgtr@gmail.com>
To: linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	Nikhil Gautam <nikhilgtr@gmail.com>
Subject: [PATCH v8] iio: chemical: ccs811: Make sampling frequency configurable
Date: Thu, 17 Dec 2026 17:52:54 +0530
Message-Id: <20261217122254.13881-1-nikhilgtr@gmail.com>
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

Changes in v8:
- Convert the data-ready polling loop in ccs811_get_measurement() to
  do {} while (), and drop the + 1 from the tries calculation : Andy
- Make tries unsigned and declare it on its own line : Andy
- Check i2c_smbus_write_byte_data() results with if (ret) in
  ccs811_setup() and ccs811_update_sampling_freq(), as it only returns
  0 or a negative error code : Andy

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

 drivers/iio/chemical/ccs811.c | 160 +++++++++++++++++++++++++++++++---
 1 file changed, 149 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/chemical/ccs811.c b/drivers/iio/chemical/ccs811.c
index d126ee12ffe5..436e7b902ab0 100644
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
+	if (ret)
+		return ret;
+
+	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
+
+	return 0;
 }
 
 static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
@@ -188,14 +228,62 @@ static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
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
+	if (ret)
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
+	unsigned int tries = period_ms / 100;
+	int ret;
 
 	ccs811_set_wakeup(data, true);
 
-	/* Maximum waiting time: 1s, as measurements are made every second */
-	while (tries-- > 0) {
+	/* Wait for up to one measurement period of the selected drive mode */
+	do {
 		ret = i2c_smbus_read_byte_data(data->client, CCS811_STATUS);
 		if (ret < 0)
 			return ret;
@@ -203,7 +291,8 @@ static int ccs811_get_measurement(struct ccs811_data *data)
 		if ((ret & CCS811_STATUS_DATA_READY) || tries == 0)
 			break;
 		msleep(100);
-	}
+	} while (tries--);
+
 	if (!(ret & CCS811_STATUS_DATA_READY))
 		return -EIO;
 
@@ -215,6 +304,17 @@ static int ccs811_get_measurement(struct ccs811_data *data)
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
@@ -249,6 +349,25 @@ static int ccs811_read_info_raw(struct ccs811_data *data,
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
@@ -293,13 +412,32 @@ static int ccs811_read_raw(struct iio_dev *indio_dev,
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
@@ -460,7 +598,7 @@ static int ccs811_probe(struct i2c_client *client)
 		return -ENODEV;
 	}
 
-	ret = ccs811_setup(client);
+	ret = ccs811_setup(data);
 	if (ret < 0) {
 		ccs811_set_wakeup(data, false);
 		return ret;
-- 
2.39.5

