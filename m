Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982303;
	b=Ehg54jbE0rCejSByhr4m8GDKk4QLSw0TodxLolZBUx72OQyb9OmPW88jVjY4NyHL3rcR
	 fWs2CLHFwjQm71aG3NA4Ax6PQq01sAHFkIO15melscSA6MCSAWMqBOy9BFirYorwneTpk
	 PNeMeA7eDWs6GvwOtaZr9NDI5es9lxdWLOLFNnXozJLY3iNrIoPzzgvka2h0MwGF8WvOz
	 dwPxqP3BhLDPJwyqnS9ScsVrEHgfaTM3z3AMtLmyJEIAC9QOb8ArjkerV0nnyM6aO0TNr
	 aUlT3tfvwwZg5om09rFJjlX6MIbdChULKLp2N3BGTEMHxqlT9SfsbpaivUELqX826Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jyG1nkYrDXcVawUzfE6G7yogNfd2oENaTRmsWFsKu0Q=;
	b=JsLcxN+nSUCVorGN50W2NrCa6D3J9KKtqzDhbAIRfXPs80hc9uQFsQgxwvDK3JjfIner
	 S+BS4M48ZtcfuJIqgVkS1pwGqqoTA9eKVtY271o0YEtmpwXWxeh8LjD17fc4qgSF92bj4
	 vP4A2wVyTHmnEcYGGv0Kt8krMfEu9mebP+ym/bAuHGTA3rzMK0O7iOokZpyqveJr2pCnU
	 fVcYHqn+yRoXwNOm25ihzkqoH+i1L2PPDgAoPDPdrAv7eiaDkalx8UdcyK7MGEI6xcUAT
	 6+Quvb5zkFVYsJu6lb4n4pHhDRIFbfkZrIM8CeJtk7PjiBT1ntcwVV1VXjJoO40dsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+h+phmu;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8E3606A323
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 19:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C8E3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+h+phmu
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso8569011eec.0
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 11:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982302; x=1796587102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jyG1nkYrDXcVawUzfE6G7yogNfd2oENaTRmsWFsKu0Q=;
        b=R+h+phmuHTk1pkNc/hbPyhfxEr6hFLBavJqTWClK1fMl7UA2h8GHXe7AI5f2DnDott
         69EO33d8RlAB7gxP5ORXwH5obTZeXEtGmFJserKkuiu1XPYxVzXxjajNrtTKU0Sb6Red
         y9HyZ5juMzC3dYaPBp70NSwQ2qzgX7AXgkkBGqwxU+kB4emciHjgJyUyxvUghO1Lpqqc
         aakBWBumehrzEVn4aZ0qEd6XErROhPyoKbPx3fD3x7h7ROowDaWct7Ffw+9lT2fh/br1
         wPs9x8Qcpw+p8yi05tNH7VPSrI50SX1VtCxs4xEWQn+QG6R0VX+LJt/nozxbELidsCcN
         Jdbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982302; x=1796587102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jyG1nkYrDXcVawUzfE6G7yogNfd2oENaTRmsWFsKu0Q=;
        b=wF9zWz+cLKY8zj9+2JsT9cWmY8iPpMK02xcw1ik1iHfzn3VNtghiEHOqZsllU5T8pc
         3E3xfZV8q7N4PzwpsNYNBnztfpTK6GSwYoVzU3pOdFEEk7da1xZQFIESONIYQmnNbHrW
         6xNc5OUEq+yzBQju5QXMggvKdHVl2i3okgt3Oxy0e0z1JdsFDwyfeUaqhC9fLdI9spbc
         tnqAPKLwQQiJ5eDEpxdWYFcFggKzy9qu3H/EbX+byxT6/kKMisyh0nEWBqPfjmFOacgd
         fCR1YBjCj6VQkKeVYQKzHQ0v881XGAse0AH+5Go2HnEW2t+WcFKtAVZPpI1kOBOzGOfQ
         3Nyg==
X-Gm-Message-State: APuU4Z/Qqx4XHkUgqtCcyA90ZdrkiwM2LcW6sn6iH6Du1u1qU0YKIfek
	56uOdXTVDlzYz93mv5IgGKZWGvWVzFtBehHfu2IHjmJL20oXOaeCLgMCAA4yL4etVQ==
X-Gm-Gg: AZFdTZeQRpqqKwti7FXmEQ4msSDvYp83wXOoNdIRgB7qGEmNFpCSLsOS4N6Y9VorknR
	OkXL/kIrcfQptN6jO2u7WvnbY8tKgwsX/f9/4Ur8fR22FtkWoE43XHOezpglAv2gWxrg2CjLNz8
	2ZEVFgo9L7GKW36VWwMPGU/qIxrgNDNC4Fzmg7Mt5inXJ0DkXr1RPaRkNV75r3rW0/Nmbxd39aC
	utZWOIGDhBcMjrKv2G+1L5g+ngS6MBSH4/OM6LBMIh/Z71QWVCZ9Gd63VCOLnAYoBDs0n7IiY8f
	LInZVzZG+HG0Ud6GXzPbeGlpc6/GL5X/sksR/l+ji4V7taAo2ye7K6zVnv4sdAglz+2l25vIEeJ
	NNdqbjgN4TyYjYfQQU5EMYO2tVeIbAxMJ192mXdo9t4RoGVbEeJktlLdln5DQ25743aBXaXDQc9
	qCHKW8/0aOe87gYl1UlAP/ZFZ3CRJYo3d5u9NPSMfZgbWkMFOoX4ookHG1o4UYYIOBb7WstULZL
	pAl9aQMfTHYuEPTJO0Gl+pyHeOwTapfutzlPQjr57VsWHe6g/oVo6v9DY33GOYGglw8ArLqcxjt
	y5btvCMsyDqVo5vv4shNuTshNGP7jRpC6hBCGBa5Suj/gTda6AKuhG6ov5yUYlCeNy1MjKB+ygS
	3fw35AzbVv8oY+RcmmmUz
X-Received: by 2002:a05:693c:60d4:b0:37e:fac6:7ef1 with SMTP id 5a478bee46e88-38571120627mr31531050eec.39.1795982302160;
        Sun, 29 Nov 2026 11:58:22 -0800 (PST)
Received: from ryan.localdomain ([106.202.105.81])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm60838925eec.18.2026.11.29.11.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:58:21 -0800 (PST)
From: mohammedryn <mohammedrah1289@gmail.com>
To: linux-iio@vger.kernel.org
Cc: Lorenzo Bianconi <lorenzo@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: [RFC PATCH] iio: imu: st_lsm6dsx: Add ISM330DHCX 4000 dps gyro scale
Date: Mon, 30 Nov 2026 01:26:58 +0530
Message-Id: <20261129195658.198953-1-mohammedrah1289@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The ISM330DHCX supports a 4000 dps gyroscope full scale with a
sensitivity of 140 mdps/LSB. The shared st_lsm6dsx scale table tops out
at 2000 dps, so users cannot select the additional range through IIO.

Select a dedicated scale table for the ISM330DHCX gyroscope. Include
FS_4000 in the full-scale mask so that selecting any of the existing
scales clears it. Leave the output data rate bits outside the mask.

Check the OIS control mode before enabling FS_4000. ST AN5398 documents
that CTRL1_OIS.OIS_EN_SPI2 reads zero when CTRL7_G selects primary
interface control. In that mode check CTRL7_G.OIS_ON. In auxiliary
control mode check OIS_EN_SPI2. Return -EBUSY when OIS is enabled.

Link: https://www.st.com/resource/en/datasheet/ism330dhcx.pdf
Link: https://www.st.com/resource/en/application_note/DM00653793-.pdf
Signed-off-by: mohammedryn <mohammedrah1289@gmail.com>
---
Is checking the OIS state when selecting 4000 dps sufficient for
this driver, or should the range be restricted further on boards
where a separate auxiliary SPI controller can enable OIS later?

Tested on a Raspberry Pi 5 with a SmartElex ISM330DHCX breakout on
I2C bus 1 at 0x6b. The driver change was backported to the running
Ubuntu 6.8.0-1056-raspi kernel for this test. With OIS disabled, sysfs
accepted all five scales. Switching 2000 -> 4000 -> 2000 dps wrote
CTRL2_G values 0x0c -> 0x01 -> 0x0c. The I2C trace showed reads of
both OIS control registers before the 4000 dps write, and direct
reads returned raw samples from all three gyro axes at 4000 dps.

The core, I2C and SPI objects built with W=1. A host harness with
simulated registers checked OIS rejection in both control modes,
I/O errors, the four existing scales and preservation of the output
data rate bits. OIS-on behavior and angular accuracy at high speed
were not measured on hardware.

AI assistance was used to trace the scale path, draft the driver
change and changelog, and build the host regression harness.

 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h      |  4 +-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c | 67 ++++++++++++++++++--
 2 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h
index 767aadfe7..1df14b20a 100644
--- a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h
+++ b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h
@@ -154,7 +154,7 @@ struct st_lsm6dsx_fs {
 	u8 val;
 };
 
-#define ST_LSM6DSX_FS_LIST_SIZE		4
+#define ST_LSM6DSX_FS_LIST_SIZE		5
 struct st_lsm6dsx_fs_table_entry {
 	struct st_lsm6dsx_reg reg;
 
@@ -413,6 +413,7 @@ enum st_lsm6dsx_fifo_mode {
  * @name: Sensor name.
  * @id: Sensor identifier.
  * @hw: Pointer to instance of struct st_lsm6dsx_hw.
+ * @fs_table: Full-scale settings for the primary accelerometer or gyroscope.
  * @gain: Configured sensor sensitivity.
  * @odr: Output data rate of the sensor [mHz].
  * hwfifo_odr_mHz: Batch data rate for hardware FIFO [mHz]
@@ -427,6 +428,7 @@ struct st_lsm6dsx_sensor {
 	char name[32];
 	enum st_lsm6dsx_sensor_id id;
 	struct st_lsm6dsx_hw *hw;
+	const struct st_lsm6dsx_fs_table_entry *fs_table;
 
 	u32 gain;
 	u32 odr;
diff --git a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c
index 90f87a808..ffae3e727 100644
--- a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c
+++ b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c
@@ -178,6 +178,28 @@ static const struct iio_chan_spec st_lsm6dsx_fusion_channels[] = {
 	IIO_CHAN_SOFT_TIMESTAMP(1),
 };
 
+#define ST_ISM330DHCX_REG_CTRL7_G	0x16
+#define ST_ISM330DHCX_OIS_ON_EN		BIT(2)
+#define ST_ISM330DHCX_OIS_ON		BIT(0)
+#define ST_ISM330DHCX_REG_CTRL1_OIS	0x70
+#define ST_ISM330DHCX_OIS_EN_SPI2	BIT(0)
+#define ST_ISM330DHCX_FS_4000		BIT(0)
+
+static const struct st_lsm6dsx_fs_table_entry ism330dhcx_gyro_fs = {
+	.reg = {
+		.addr = 0x11,
+		.mask = GENMASK(3, 0),
+	},
+	.fs_avl = {
+		{ IIO_DEGREE_TO_RAD(8750000), 0x00 },
+		{ IIO_DEGREE_TO_RAD(17500000), 0x04 },
+		{ IIO_DEGREE_TO_RAD(35000000), 0x08 },
+		{ IIO_DEGREE_TO_RAD(70000000), 0x0c },
+		{ IIO_DEGREE_TO_RAD(140000000), ST_ISM330DHCX_FS_4000 },
+	},
+	.fs_len = 5,
+};
+
 static const struct st_lsm6dsx_settings st_lsm6dsx_sensor_settings[] = {
 	{
 		.reset = {
@@ -1748,14 +1770,35 @@ static int st_lsm6dsx_check_whoami(struct st_lsm6dsx_hw *hw, int id,
 	return 0;
 }
 
+static int st_ism330dhcx_check_ois(struct st_lsm6dsx_hw *hw)
+{
+	u8 val;
+	int err;
+
+	err = st_lsm6dsx_read_locked(hw, ST_ISM330DHCX_REG_CTRL7_G,
+				    &val, sizeof(val));
+	if (err < 0)
+		return err;
+
+	/* OIS_EN_SPI2 reads as zero in primary-interface control mode. */
+	if (val & ST_ISM330DHCX_OIS_ON_EN)
+		return val & ST_ISM330DHCX_OIS_ON ? -EBUSY : 0;
+
+	err = st_lsm6dsx_read_locked(hw, ST_ISM330DHCX_REG_CTRL1_OIS,
+				    &val, sizeof(val));
+	if (err < 0)
+		return err;
+
+	return val & ST_ISM330DHCX_OIS_EN_SPI2 ? -EBUSY : 0;
+}
+
 static int st_lsm6dsx_set_full_scale(struct st_lsm6dsx_sensor *sensor,
 				     u32 gain)
 {
-	const struct st_lsm6dsx_fs_table_entry *fs_table;
+	const struct st_lsm6dsx_fs_table_entry *fs_table = sensor->fs_table;
 	unsigned int data;
 	int i, err;
 
-	fs_table = &sensor->hw->settings->fs_table[sensor->id];
 	for (i = 0; i < fs_table->fs_len; i++) {
 		if (fs_table->fs_avl[i].gain == gain)
 			break;
@@ -1764,6 +1807,13 @@ static int st_lsm6dsx_set_full_scale(struct st_lsm6dsx_sensor *sensor,
 	if (i == fs_table->fs_len)
 		return -EINVAL;
 
+	if (fs_table == &ism330dhcx_gyro_fs &&
+	    fs_table->fs_avl[i].val == ST_ISM330DHCX_FS_4000) {
+		err = st_ism330dhcx_check_ois(sensor->hw);
+		if (err)
+			return err;
+	}
+
 	data = ST_LSM6DSX_SHIFT_VAL(fs_table->fs_avl[i].val,
 				    fs_table->reg.mask);
 	err = st_lsm6dsx_update_bits_locked(sensor->hw, fs_table->reg.addr,
@@ -2326,11 +2376,9 @@ static ssize_t st_lsm6dsx_sysfs_scale_avail(struct device *dev,
 					    char *buf)
 {
 	struct st_lsm6dsx_sensor *sensor = iio_priv(dev_to_iio_dev(dev));
-	const struct st_lsm6dsx_fs_table_entry *fs_table;
-	struct st_lsm6dsx_hw *hw = sensor->hw;
+	const struct st_lsm6dsx_fs_table_entry *fs_table = sensor->fs_table;
 	int i, len = 0;
 
-	fs_table = &hw->settings->fs_table[sensor->id];
 	for (i = 0; i < fs_table->fs_len; i++)
 	     len += sysfs_emit_at(buf, len, "0.%09u%c",
 				  fs_table->fs_avl[i].gain,
@@ -2637,6 +2685,7 @@ static int st_lsm6dsx_init_device(struct st_lsm6dsx_hw *hw)
 
 static struct iio_dev *st_lsm6dsx_alloc_iiodev(struct st_lsm6dsx_hw *hw,
 					       enum st_lsm6dsx_sensor_id id,
+					       unsigned int hw_id,
 					       const char *name)
 {
 	struct st_lsm6dsx_sensor *sensor;
@@ -2656,7 +2705,11 @@ static struct iio_dev *st_lsm6dsx_alloc_iiodev(struct st_lsm6dsx_hw *hw,
 	sensor->hw = hw;
 	sensor->odr = hw->settings->odr_table[id].odr_avl[0].milli_hz;
 	sensor->hwfifo_odr_mHz = sensor->odr;
-	sensor->gain = hw->settings->fs_table[id].fs_avl[0].gain;
+	if (hw_id == ST_ISM330DHCX_ID && id == ST_LSM6DSX_ID_GYRO)
+		sensor->fs_table = &ism330dhcx_gyro_fs;
+	else
+		sensor->fs_table = &hw->settings->fs_table[id];
+	sensor->gain = sensor->fs_table->fs_avl[0].gain;
 	sensor->watermark = 1;
 
 	switch (id) {
@@ -2951,7 +3004,7 @@ int st_lsm6dsx_probe(struct device *dev, int irq, int hw_id,
 		return err;
 
 	for (i = 0; i < ST_LSM6DSX_ID_EXT0; i++) {
-		hw->iio_devs[i] = st_lsm6dsx_alloc_iiodev(hw, i, name);
+		hw->iio_devs[i] = st_lsm6dsx_alloc_iiodev(hw, i, hw_id, name);
 		if (!hw->iio_devs[i])
 			return -ENOMEM;
 	}
base-commit: 7083dbb93943f4a468d35bbdb4f1d523a3069f2b

-- 
2.34.1

