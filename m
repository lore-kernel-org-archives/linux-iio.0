Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000642;
	b=aWFmCKaN9HaphvSOY8jeBb3juzTKydfAmepqv4wPdAxqRmLOS0PebqIM9j/lm7AdQZ0J
	 dRo3s8E0Dm3zE+2ejBesUt5zoiO486PXBUe5NooST0y86jB2dis4l7whW25kxd9tu4giS
	 Tj3fhddDcE3G3NK+Ab+YVByJiM/Q1mzB9W9vgT3mUrEzyPTFv3FQMHehZBtdGkSzqzn45
	 hKV/yWdf6ZarHj1lOFO9h0B+M60V3wNGO9J62WBrs8lytp7Kc+A26xb8KLoQ0w4tWb8jc
	 3qx6o5x/umUjp1LvE6gFWmxXm/vVh+1FmU7qigO9f/0gluezmco8X66N7Cjys8g9Z4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+x4/IuXtyehvQLOoB7tw+f2P+ibWCkGI/0az8o3uDpU=;
	b=4p8qapJLQkniopnvzVrS390Jd4VyFcHrUgsVZzvGdrQCAeuG2sIx1a1/hx9ZuYtMERvi
	 9pCeeV6JpS6Xr0g651X5GwoHAlFXsbxF8Q97/XfhERJDs1r7oYpORPd6tAH4WJP0FvdqL
	 PhW1J3W/N+eeKqUpqw9BYV/b5R96xGgC1pJZ32ZgPU3nMz1WuV5RzTR9WbHyq7s1NKMJb
	 lzkPjU6FO0qrADZthychz004vEjTC1mWyOcFLaJ/peCjBTJ5/hGmcJ3lZ/6BqVwu/22C2
	 vLe+RtQJk6xqMl3kdaBFk1prYxAVOmwzqtVnmGT4kJQjPTpCF8Fbn59+Jai4Cnl4STQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfMoNIgI;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D231B606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 14:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D231B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfMoNIgI
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so1975446eec.0
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000641; x=1797605441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+x4/IuXtyehvQLOoB7tw+f2P+ibWCkGI/0az8o3uDpU=;
        b=vfMoNIgI6AN8WiTMpC2EFlmTzW8Kb0d3yn+Vbv+VVfGDoqcblPE4MFIDA5JqFO4m45
         GqWQOg0kLCVxvXm2GcsoRy1QygXLZV6U/8mFz+D+KuposQH3gNxfy3NNQjGzDO7gimkW
         3q47xf1fbAzJJ6gqrwBDI2xtjWcSIwGU6dNH9K7zSGIZaDxknXUZj2rRSiO6Vo5Itx3Z
         QHMOq9mfwizpTt8gvp1gBHlc19iRL9/lkvExdOR4WORLpH/WB6xh4kdiuRLLGa0BG4qH
         Zp9utkqmd6yVw3UxpCzc2FofYS8Kd/KgQeJOYnBXtS0bDYgYTE4UNe5x74wDlEPqxvix
         mI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000641; x=1797605441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+x4/IuXtyehvQLOoB7tw+f2P+ibWCkGI/0az8o3uDpU=;
        b=JifJN/ElWf6+YuahSTvJ9/MpiyHDTFlbz+/fqVUIwk0oBC7BE362nY+l8G6IHczPQm
         +zi3ijQUBaEGDBTapV14cLqaUxp5G9r17J+oOJiPuEjF22njWtFxEZvFSgwiy1n6I5Si
         xfdLxnr6gFd36sSmkWLLUZPXdJU86qiTcQyO053SVrwYqXDfpbepsZNJMs66KTCCW4Jo
         6llOjFrh+4ogggXul2QbQ41gSq1dIPb9qkI0uMFMvpdGtHXyl0LKlpjiRMTWkc7mv7oz
         99UVNjSGQg993Z1fOD2KrQp4YqZpVoAanE/myWq7zLAVP5RIEZ9yGon7BllTbxY2M3LT
         8QFg==
X-Gm-Message-State: AB4q+uH7hkVhabXB+qwsKYWCRvRN9IkrUaG5u35eUqcyR+4a1+04s1pD
	CfJkjCvQvQEfBpQBd5X7taUbPWouJAO07QLf6lF/+ze8GEgLj9Xqn7dSa9N84YkFdA==
X-Gm-Gg: AZFdTZflOF21fS55y/xWB6lZZGKBHoVOD7XOlKmDyv+U3dJ6wWaTWDzfRDFeDyfQu9B
	OLTJs/na4m0WVL0SeXX2Jwpl8exPtLdzQLXDjuGIq0PWwCTWUpD61ZeTcfC6051MlszQdLRaHa3
	ISKHTBumNxMC+sUnkKCdLhG1yPzMrivjbk+MHmZLWUBVZsREgl/0FSU2S/08cGc40oF0qCuFQL6
	ETGO3weoiF0xl3XXHpjtmSBtyz/GXyXo6C1YloCpPRgSWRs8npGDGGBmRYcq2rxmIoQWW1nagdr
	ghnt/A6URW88zY1kPYlKNi5TzDki6py9TFDHDKZukgOojnAlvaVwgJ8Up4whjHXuH5V5j7KuvzX
	MBfIQrtBC18Efy/UTaiSNPsYcOAos7RTIl/YOLXB4kvv1nCZs6z+zz9D+fAxX1FHqY798sgZdgR
	Oa8P4Wu0l0QtEuiti3q8N9yCaGmVRXXlB0//xZ2sSyAtrYaU6ia18vrDGoMJd52HuUGasO1dCUb
	8i0MqlpXMmZ6eFpxYM5UC6ZpIAysOBO7G0XduEGahJI0xNsO+WgpSVxNaR5OdC5BKH4cDU0lDeS
	FEK4M62+22/F+hv32KcbskZdYZ/3DE5uVWMfjoumOxFneX8edm8kq0eYPLMzS0CYsHb8
X-Received: by 2002:a05:7300:1894:b0:386:b826:3f9 with SMTP id 5a478bee46e88-389e35bba23mr2927320eec.7.1797000640673;
        Fri, 11 Dec 2026 06:50:40 -0800 (PST)
Received: from localhost.localdomain ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm9714409eec.3.2026.12.11.06.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:50:40 -0800 (PST)
From: Nikhil Gautam <nikhilgtr@gmail.com>
To: linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	Nikhil Gautam <nikhilgtr@gmail.com>
Subject: [PATCH v6] iio: chemical: ccs811: Make sampling frequency configurable
Date: Fri, 11 Dec 2026 20:20:31 +0530
Message-Id: <20261211145031.6897-1-nikhilgtr@gmail.com>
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

Preserve unrelated bits in the MEAS_MODE register when updating the
drive mode, and cache the selected mode after a successful register
write. Expose the supported frequencies through
sampling_frequency_available.

Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
---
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

drivers/iio/chemical/ccs811.c | 145 ++++++++++++++++++++++++++++++++--
 1 file changed, 139 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/chemical/ccs811.c b/drivers/iio/chemical/ccs811.c
index d126ee12ffe5..5f4fe94687b8 100644
--- a/drivers/iio/chemical/ccs811.c
+++ b/drivers/iio/chemical/ccs811.c
@@ -9,7 +9,7 @@
  * IIO driver for AMS CCS811 (I2C address 0x5A/0x5B set by ADDR Low/High)
  *
  * TODO:
- * 1. Make the drive mode selectable form userspace
+ * 1. DONE. Was: "Make the drive mode selectable form userspace"
  * 2. Add support for interrupts
  * 3. Adjust time to wait for data to be ready based on selected operation mode
  * 4. Read error register and put the information in logs
@@ -54,6 +54,7 @@
 #define CCS811_STATUS_FW_MODE_APPLICATION	BIT(7)
 
 /* Measurement modes */
+#define CCS811_MODE_MASK	GENMASK(6, 4)
 #define CCS811_MODE_IDLE	0x00
 #define CCS811_MODE_IAQ_1SEC	0x10
 #define CCS811_MODE_IAQ_10SEC	0x20
@@ -64,6 +65,24 @@
 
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
 struct ccs811_reading {
 	__be16 co2;
 	__be16 voc;
@@ -79,6 +98,7 @@ struct ccs811_data {
 	struct iio_trigger *drdy_trig;
 	struct gpio_desc *wakeup_gpio;
 	bool drdy_trig_on;
+	u8 drive_mode;
 	/* Ensures correct alignment of timestamp if present */
 	struct {
 		s16 channels[2];
@@ -103,6 +123,8 @@ static const struct iio_chan_spec ccs811_channels[] = {
 		.modified = 1,
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
+		.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ),
+		.info_mask_shared_by_type_available = BIT(IIO_CHAN_INFO_SAMP_FREQ),
 		.scan_index = 0,
 		.scan_type = {
 			.sign = 'u',
@@ -163,16 +185,22 @@ static int ccs811_start_sensor_application(struct i2c_client *client)
 	return 0;
 }
 
-static int ccs811_setup(struct i2c_client *client)
+static int ccs811_setup(struct ccs811_data *data)
 {
 	int ret;
 
-	ret = ccs811_start_sensor_application(client);
+	ret = ccs811_start_sensor_application(data->client);
+	if (ret < 0)
+		return ret;
+
+	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
+					CCS811_MODE_IAQ_1SEC);
 	if (ret < 0)
 		return ret;
 
-	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
-					 CCS811_MODE_IAQ_1SEC);
+	data->drive_mode = CCS811_MODE_IAQ_1SEC;
+
+	return 0;
 }
 
 static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
@@ -188,6 +216,55 @@ static void ccs811_set_wakeup(struct ccs811_data *data, bool enable)
 		usleep_range(20, 30);
 }
 
+static int ccs811_update_sampling_freq(struct ccs811_data *data,
+				       int val, int val2)
+{
+	struct i2c_client *client = data->client;
+	unsigned int i;
+	u8 drive_mode;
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
+	drive_mode = ccs811_drive_mode[i];
+
+	ret = i2c_smbus_read_byte_data(client, CCS811_MEAS_MODE);
+	if (ret < 0)
+		return ret;
+
+	mode = (ret & ~CCS811_MODE_MASK) | drive_mode;
+
+	ret = i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE, mode);
+	if (ret < 0)
+		return ret;
+
+	data->drive_mode = drive_mode;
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
 	int ret, tries = 11;
@@ -215,6 +292,24 @@ static int ccs811_get_measurement(struct ccs811_data *data)
 	return ret;
 }
 
+static int ccs811_get_sampling_freq(struct ccs811_data *data,
+				    int *val, int *val2)
+{
+	guard(mutex)(&data->lock);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(ccs811_drive_mode); i++) {
+		if (ccs811_drive_mode[i] != data->drive_mode)
+			continue;
+
+		*val = ccs811_samp_freq[i][0];
+		*val2 = ccs811_samp_freq[i][1];
+
+		return IIO_VAL_INT_PLUS_MICRO;
+	}
+
+	return -EINVAL;
+}
+
 static int ccs811_read_info_raw(struct ccs811_data *data,
 				struct iio_chan_spec const *chan,
 				int *val, int mask)
@@ -249,6 +344,25 @@ static int ccs811_read_info_raw(struct ccs811_data *data,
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
@@ -293,13 +407,32 @@ static int ccs811_read_raw(struct iio_dev *indio_dev,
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
@@ -460,7 +593,7 @@ static int ccs811_probe(struct i2c_client *client)
 		return -ENODEV;
 	}
 
-	ret = ccs811_setup(client);
+	ret = ccs811_setup(data);
 	if (ret < 0) {
 		ccs811_set_wakeup(data, false);
 		return ret;
-- 
2.39.5

