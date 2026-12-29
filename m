Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537735;
	b=u2LaOBmjaYMqiAE+cjcXRj2GJ72TOv/RSdShF6f0CyARSbUXwD79Sq4i2DDTBUbkpITC
	 Wt9SbChY6VnSG2tMxMv8cW7dKRlpI3eSFYTYaYvJmNtVILlNhwO0u0cVjUQ7eK+ZIBAWF
	 1sCEWtp9rXXQKFMue64sZAw1yz0QtqUBwURDMBY2POssMAJaRt9Afv3D7rNcNDoUdZUnl
	 QQy3fhyWK9Qtiq2Qx+eH4SJpmVHb6DNLTMyZqR0Vy2q0gmE2OafGGbEAwcGT7f+7sGc4O
	 NQSfPwI3nZ+NJXOjaPF+auXHijQ8WlzeyZGLSaBN65Gt88IBEE3bb7RnQUEAAY5gxGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9S7CPN3Dhlh/UtWQVoGsdnC/b8+q4bwRqJUxMc83Yas=;
	b=xXTeFQN4ep/fCeZd5DxUP6VrE2GoYXq+fByI+dSly7/FztC4tc09h/ZW3ZZ9NTzt3vfr
	 Qh/aR1NDhYjPj+jd8FlY7e82vw7fs530P2L5lJtDbq8LGyJbeidl6dMpWad2Y9nlCAT9/
	 HT3obXvr62O3+topk5pBqy7rN86/umLJD6WT0AVzNCSUm1AhtBYfHbi2BHvoNJ7TQytg5
	 vx5RlQ38ANEOoJZHKjoVAr1UAHcpx9uxYJ4nH3/Ctnv6XZWZyeydY5FAQ6M9biWLKSOxm
	 2ACAuWKAFSp1Xv6R/f6LCEL1FAuKGfAzhoE9VfAD2soQtZo460cXUAWLRi2qoHSOl8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxuxXSs3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD22606A330
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 09:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD22606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxuxXSs3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so7253189c88.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 01:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537733; x=1799142533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9S7CPN3Dhlh/UtWQVoGsdnC/b8+q4bwRqJUxMc83Yas=;
        b=nxuxXSs3Vi34vRQ5be+huuXepoyEOks2dssZKjeXnVf9iLO64YyVy1gMIJB6nFgOT1
         yH0sjEJ4Dv5y4FujCJnEJrGHtgHJww1gXfA3tleQDuieFNTMS+dyWeyu78BitqluGTbs
         8nEHwmHlcN1soQt9jD9itvkQBUtTGfmBY1FhSJH354ejBDeI7r1ajA0wvo+gkqDJzuQJ
         /8PbPsKzXN91nSGd0hcnAuDS9LcsjnKHIgxK0XdX6nshCIMHHe9S8v2zT3yGm1FXRKnT
         mkjQXKJZSn5b3SQMllVQV1U2VhdH+6qtY0ic2cXJiajKhMFzv4Ky4lGILhoUPB0rqv5t
         nadA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537733; x=1799142533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9S7CPN3Dhlh/UtWQVoGsdnC/b8+q4bwRqJUxMc83Yas=;
        b=PTVrfVFkr9xhhaqOft9TC05PFoObPyh+NV+Vz7iOO2TQUoX02LKZni8yUU2bD4IA0m
         0mmn/kBYtrskG9wR1qzH1cMsP5IWC+Vdla1RpDPuOTfNlChJXggPFNdlrAbXHWXKuALC
         /RO7LOt12r55136zv+P1CvHlSqbc+963FRn/h2TfvrJbSo3Zvvlh6pfhca7fjgZ/BjZ/
         OKoyqutVZLd1ZIBN6S3/jz9bUjg70y8Ypwu0A3sxy1tFRws1nFCUcOGh0sjurWMWgTWt
         IXXcuXeLLxc+RMH5jKZ0n0OtJSO6h3CIPxXJ174kptrwAU9NzoRAkCabFEmxo+DG7t3H
         65eQ==
X-Forwarded-Encrypted: i=1; AL+hErFTMHR/NdT3ft/owOgCr27/hO34dmUx8bC+qm+R5lc1eRDThR2Adiu22mtkkm2HLz0KnbOMdP/jkRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE45uStjNpENi02Ndfcu8wjDTSQUlI2lkMTijHEtXSjM31wHJwM
	dgWSL1n8gFx2+1XT8+V1Q1B+MGZmSYMEewAcvCwy5SxuTpXeKExP+gRl
X-Gm-Gg: AZFdTZcEcqLyOtBz6RLpV0E9fgBRxsghAPbau+deNK0HJnCInFWRKV9mUIQeOLyOZXl
	E7qCDQYyR0jZvSz24zZSXlpwR/0J3KI0szsqeIDrc6g+FYC2lrf7kxTWAI+qZb0s73IT6Ih36sV
	n7CO3zOoL2Nx642yskP2n6wQIsvydk3bSKlSy39ioes0MejBYlKjA7mPmtqL6gvom/3t/l4+EH6
	M8KNNim5CEN7V3gllDHXwdknU7dBNM0gWR2abwgAVfEEYScelhsE04DXF2ftoqfKrGnrtZKEVxA
	4PfkourgUgkiG2+aM1cTyIxtzFXdDEAp9BUNBLZXWuwNjfJR2ZBmz6d2NAR4pDj7lc95/mWD36W
	cbiQmamK5qFBhGumYQVIv2t5Cm2GP8pP223raqGr8Brqa4WSgGp6trr9tOHFg+EWaHAQmmnuIIH
	qaC9+tT2gywGsIzbYsZFTyX3I7VivH57KrOwHa42+1HJM1tx9FxSByVKcrW5ttJ6hLR4Po5Q8UV
	phELv39RxSpmjvpQkcSKS9quesk5QC26SW++HR9gvlJHWjSMFM5DO7ywx9PxssNSbhDaPSDydPI
	yPC0UCqJiQWmUUhzxl+Uet7q3ICpvKThc5MdeQq3WDw5eukR8bTugUwhZARAAsPyMhg76xO/eP3
	j+y8r7Mhc38G61RkaxesMTw==
X-Received: by 2002:a05:701a:cc8b:20b0:1bb:cd1b:ced with SMTP id a92af1059eb24-1c9b6885df3mr19311708c88.11.1798537733219;
        Tue, 29 Dec 2026 01:48:53 -0800 (PST)
Received: from not-op-Victus-by-HP-Gaming-Laptop-15-fb3xxx ([2409:40d2:54:87a2:b8ce:da1f:a9b0:f8c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102560134c88.11.2026.12.29.01.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:48:52 -0800 (PST)
From: Akshat Chandra <notmissinge@gmail.com>
To: jic23@kernel.org,
	linux-iio@vger.kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Akshat Chandra <notmissinge@gmail.com>
Subject: [PATCH v3 2/3] iio: chemical: Add support for Sensirion SGP41
Date: Tue, 29 Dec 2026 15:17:55 +0530
Message-ID: <20261229094756.105166-3-notmissinge@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229094756.105166-1-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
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

Add an I2C IIO driver for the Sensirion SGP41 sensor.

Support raw VOC and NOx measurements, temperature and humidity
compensation, sensor conditioning, CRC validation, and runtime
power management.

Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
---
 drivers/iio/chemical/Kconfig  |  11 +
 drivers/iio/chemical/Makefile |   1 +
 drivers/iio/chemical/sgp41.c  | 571 ++++++++++++++++++++++++++++++++++
 3 files changed, 583 insertions(+)
 create mode 100644 drivers/iio/chemical/sgp41.c

diff --git a/drivers/iio/chemical/Kconfig b/drivers/iio/chemical/Kconfig
index b22afa1f6d59..43ef284c879c 100644
--- a/drivers/iio/chemical/Kconfig
+++ b/drivers/iio/chemical/Kconfig
@@ -210,6 +210,17 @@ config SENSIRION_SGP40
 	  To compile this driver as module, choose M here: the
 	  module will be called sgp40.
 
+config SENSIRION_SGP41
+	tristate "Sensirion SGP41 gas sensor"
+	depends on I2C
+	select CRC8
+	help
+	  Say Y here to build I2C interface support for the
+	  Sensirion SGP41 gas sensor.
+
+	  To compile this driver as a module, choose M here:
+	  the module will be called sgp41.
+
 config SPS30
 	tristate
 	select IIO_BUFFER
diff --git a/drivers/iio/chemical/Makefile b/drivers/iio/chemical/Makefile
index 2287a00a6b75..7619aa3d2be7 100644
--- a/drivers/iio/chemical/Makefile
+++ b/drivers/iio/chemical/Makefile
@@ -25,6 +25,7 @@ obj-$(CONFIG_SEN0322)	+= sen0322.o
 obj-$(CONFIG_SENSEAIR_SUNRISE_CO2) += sunrise_co2.o
 obj-$(CONFIG_SENSIRION_SGP30)	+= sgp30.o
 obj-$(CONFIG_SENSIRION_SGP40)	+= sgp40.o
+obj-$(CONFIG_SENSIRION_SGP41) += sgp41.o
 obj-$(CONFIG_SPS30) += sps30.o
 obj-$(CONFIG_SPS30_I2C) += sps30_i2c.o
 obj-$(CONFIG_SPS30_SERIAL) += sps30_serial.o
diff --git a/drivers/iio/chemical/sgp41.c b/drivers/iio/chemical/sgp41.c
new file mode 100644
index 000000000000..3f83be060dd9
--- /dev/null
+++ b/drivers/iio/chemical/sgp41.c
@@ -0,0 +1,571 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Sensirion SGP41 Gas Sensor
+ *
+ * Copyright (C) 2026 Akshat Chandra <notmissinge@gmail.com>
+ *
+ * I2C slave address: 0x59
+ *
+ * Datasheet can be found here:
+ * https://www.sensirion.com/file/datasheet_sgp41
+ *
+ * The driver supports the following functionalities:
+ *
+ * 1) Read raw logarithmic resistance values from sensor
+ *    --> useful to pass it to the algorithm of the sensor vendor for
+ *    measuring deteriorations and improvements of air quality.
+ *    The values can be read from the in_resistance_voc_raw and
+ *    in_resistance_nox_raw attributes.
+ *
+ * 2) Compensation values for relative humidity and temperature can be
+ *    configured through the output attributes out_humidityrelative_raw,
+ *    out_temp_raw.
+ *
+ * 3) Conditioning runs before the first raw measurement, once per second
+ *    for a total of 10 seconds.
+ *
+ * 4) The sensor heater is turned off when the device is removed or suspended.
+ *
+ * 5) Runtime PM suspend the device after 1s of inactivity.
+ */
+
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/crc8.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/i2c.h>
+#include <linux/iio/iio.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/once.h>
+#include <linux/pm_runtime.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+
+#define SGP41_CRC8_POLYNOMIAL	0x31
+#define SGP41_CRC8_INIT		0xff
+
+#define SGP41_COND_ITERATIONS	10
+
+#define SRAW_VOC	1
+#define SRAW_NOX	2
+
+/* The datasheet defined a maximum power-up time of 0.6ms. */
+#define SGP41_POWER_UP_DELAY_US	600
+
+/*
+ * Command definitions for sgp41.
+ * sgp41_common_msb represent the common msb of
+ * both execute_conditioning and measure_raw commands.
+ */
+#define SGP41_COMMON_MSB		0x26
+#define SGP41_EXECUTE_CONDITIONING_LSB	0x12
+#define SGP41_MEASURE_RAW_LSB		0x19
+#define SGP41_TURN_HEATER_OFF_MSB	0x36
+#define SGP41_TURN_HEATER_OFF_LSB	0x15
+
+DECLARE_CRC8_TABLE(sgp41_crc8_table);
+
+struct sgp41_data {
+	struct i2c_client *client;
+
+	/* Device has a single external voltage source vdd. */
+	struct regulator *vdd;
+
+	/* Protects sensor state and I2C transaction. */
+	struct mutex lock;
+
+	/* Prevents repeated sensor conditioning after successful completion. */
+	bool conditioned;
+
+	int rht;
+	int temp;
+};
+
+/*
+ * Measurement command payload containing humidity
+ * and temperature compensation values with CRC bytes.
+ */
+struct sgp41_tg_measure {
+	u8 command[2];
+	__be16 rht_ticks;
+	u8 rht_crc;
+	__be16 temp_ticks;
+	u8 temp_crc;
+} __packed;
+
+/*
+ * SGP41 measurement response containing VOC and NOx
+ * resistance values with CRC bytes.
+ */
+struct sgp41_tg_result {
+	__be16 voc_res_ticks;
+	u8 voc_res_crc;
+	__be16 nox_res_ticks;
+	u8 nox_res_crc;
+} __packed;
+
+static const struct iio_chan_spec sgp41_channels[] = {
+	{
+		.type = IIO_RESISTANCE,
+		.channel = SRAW_VOC,
+		.extend_name = "voc",
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+	},
+	{
+		.type = IIO_RESISTANCE,
+		.channel = SRAW_NOX,
+		.extend_name = "nox",
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+	},
+	{
+		.type = IIO_TEMP,
+		.output = 1,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+	},
+	{
+		.type = IIO_HUMIDITYRELATIVE,
+		.output = 1,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+	},
+};
+
+/*
+ * Provides the sensor with needed humidity,temperature
+ * compensation values using the formula described in datasheet
+ */
+static void temp_rht_payload(struct sgp41_data *data,
+			     struct sgp41_tg_measure *tg)
+	__must_hold(&data->lock)
+{
+	u64 ticks;
+	u16 ticks16;
+
+	ticks = div_u64((u64)data->rht * 65535, 100000);
+	ticks16 = (u16)clamp(ticks, 0u, 65535u);
+	tg->rht_ticks = cpu_to_be16(ticks16);
+	tg->rht_crc = crc8(sgp41_crc8_table, (u8 *)&tg->rht_ticks, 2,
+			   SGP41_CRC8_INIT);
+
+	ticks = div_u64((u64)(data->temp + 45000) * 65535, 175000);
+	ticks16 = (u16)clamp(ticks, 0u, 65535u);
+	tg->temp_ticks = cpu_to_be16(ticks16);
+	tg->temp_crc = crc8(sgp41_crc8_table, (u8 *)&tg->temp_ticks, 2,
+			    SGP41_CRC8_INIT);
+}
+
+/*
+ * SGP41 has an integrated hotplates that must be
+ * turned off when no longer in use.
+ */
+static int sgp41_heater_off(struct sgp41_data *data)
+	__must_hold(&data->lock)
+{
+	u8 heater_off_cmd[2] = { SGP41_TURN_HEATER_OFF_MSB, SGP41_TURN_HEATER_OFF_LSB };
+	int ret;
+
+	ret = i2c_master_send(data->client, heater_off_cmd,
+			      sizeof(heater_off_cmd));
+	if (ret != sizeof(heater_off_cmd)) {
+		dev_warn(&data->client->dev,
+			 "i2c_master_send ret: %d sizeof: %zu\n",
+			 ret, sizeof(heater_off_cmd));
+		return ret < 0 ? ret : -EIO;
+	}
+	data->conditioned = false;
+
+	dev_dbg(&data->client->dev, "heater turned off\n");
+
+	return 0;
+}
+
+static int sgp41_run_conditioning(struct sgp41_data *data)
+	__must_hold(&data->lock)
+{
+	struct sgp41_tg_measure tg = {
+		.command = { SGP41_COMMON_MSB,
+			SGP41_EXECUTE_CONDITIONING_LSB },
+	};
+	int i;
+	int ret;
+
+	for (i = 0; i < SGP41_COND_ITERATIONS; i++) {
+		temp_rht_payload(data, &tg);
+		ret = i2c_master_send(data->client, (const char *)&tg,
+				      sizeof(tg));
+		if (ret != sizeof(tg)) {
+			dev_warn(&data->client->dev,
+				 "i2c_master_send ret: %d sizeof: %zu\n",
+				 ret, sizeof(tg));
+			return ret < 0 ? ret : -EIO;
+		}
+	/*
+	 * Delay for every conditioning cmd execution: 50ms.
+	 * For maintaining the 1sec gap we add 950ms delay.
+	 */
+		msleep(50);
+
+		if (i != SGP41_COND_ITERATIONS - 1)
+			msleep(950);
+	}
+
+	data->conditioned = true;
+
+	return 0;
+}
+
+static int sgp41_measure_raw(struct sgp41_data *data,
+			     u16 *voc_raw, u16 *nox_raw)
+{
+	struct sgp41_tg_measure tg = {
+		.command = { SGP41_COMMON_MSB,
+			SGP41_MEASURE_RAW_LSB },
+	};
+	struct sgp41_tg_result tgres;
+	u8 crc;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	temp_rht_payload(data, &tg);
+
+	if (!data->conditioned) {
+		ret = sgp41_run_conditioning(data);
+		if (ret)
+			return ret;
+	}
+
+	ret = i2c_master_send(data->client, (const char *)&tg, sizeof(tg));
+	if (ret != sizeof(tg)) {
+		dev_warn(&data->client->dev,
+			 "i2c_master_send ret: %d sizeof: %zu\n",
+			 ret, sizeof(tg));
+		return ret < 0 ? ret : -EIO;
+	}
+
+	msleep(50);
+
+	ret = i2c_master_recv(data->client, (u8 *)&tgres, sizeof(tgres));
+	if (ret < 0)
+		return ret;
+
+	if (ret != sizeof(tgres)) {
+		dev_warn(&data->client->dev,
+			 "i2c_master_recv ret: %d sizeof: %zu\n",
+			 ret, sizeof(tgres));
+		return -EIO;
+	}
+
+	crc = crc8(sgp41_crc8_table, (u8 *)&tgres.voc_res_ticks, 2,
+		   SGP41_CRC8_INIT);
+	if (crc != tgres.voc_res_crc) {
+		dev_err(&data->client->dev, "CRC error during voc measurement\n");
+		return -EIO;
+	}
+
+	crc = crc8(sgp41_crc8_table, (u8 *)&tgres.nox_res_ticks, 2,
+		   SGP41_CRC8_INIT);
+	if (crc != tgres.nox_res_crc) {
+		dev_err(&data->client->dev, "CRC error while nox measurement\n");
+		return -EIO;
+	}
+
+	*voc_raw = be16_to_cpu(tgres.voc_res_ticks);
+	*nox_raw = be16_to_cpu(tgres.nox_res_ticks);
+
+	return 0;
+}
+
+static int sgp41_read_pm_managed(struct sgp41_data *data,
+				 u16 *voc_raw, u16 *nox_raw)
+{
+	int ret;
+
+	ret = pm_runtime_resume_and_get(&data->client->dev);
+	if (ret)
+		return ret;
+
+	ret = sgp41_measure_raw(data, voc_raw, nox_raw);
+	if (ret) {
+		pm_runtime_put_autosuspend(&data->client->dev);
+		return ret;
+	}
+
+	ret = pm_runtime_put_autosuspend(&data->client->dev);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int sgp41_read_raw(struct iio_dev *indio_dev,
+			  struct iio_chan_spec const *chan, int *val,
+			  int *val2, long mask)
+{
+	struct sgp41_data *data = iio_priv(indio_dev);
+	u16 voc_raw;
+	u16 nox_raw;
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		switch (chan->type) {
+		case IIO_RESISTANCE: {
+			ret = sgp41_read_pm_managed(data, &voc_raw, &nox_raw);
+			if (ret)
+				return ret;
+			switch (chan->channel) {
+			case SRAW_VOC:
+				*val = voc_raw;
+				return IIO_VAL_INT;
+			case SRAW_NOX:
+				*val = nox_raw;
+				return IIO_VAL_INT;
+			default:
+				return -EINVAL;
+			}
+		}
+		case IIO_TEMP: {
+			guard(mutex)(&data->lock);
+			*val = data->temp;
+			return IIO_VAL_INT;
+		}
+		case IIO_HUMIDITYRELATIVE: {
+			guard(mutex)(&data->lock);
+			*val = data->rht;
+			return IIO_VAL_INT;
+		}
+		default:
+			return -EINVAL;
+		}
+	default:
+		return -EINVAL;
+	}
+}
+
+/*
+ * Allow userspace to configure the relative humidity and
+ * temperature compensation values through the IIO sysfs
+ * interface. These values are used during sensor measurements.
+ */
+static int sgp41_write_raw(struct iio_dev *indio_dev,
+			   struct iio_chan_spec const *chan, int val,
+			   int val2, long mask)
+{
+	struct sgp41_data *data = iio_priv(indio_dev);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		switch (chan->type) {
+		case IIO_TEMP: {
+			if (val < -45000 || val > 130000)
+				return -EINVAL;
+
+			guard(mutex)(&data->lock);
+			data->temp = val;
+			return 0;
+		}
+		case IIO_HUMIDITYRELATIVE: {
+			if (val < 0 || val > 100000)
+				return -EINVAL;
+
+			guard(mutex)(&data->lock);
+			data->rht = val;
+			return 0;
+		}
+		default:
+			return -EINVAL;
+		}
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct iio_info sgp41_info = {
+	.read_raw = sgp41_read_raw,
+	.write_raw = sgp41_write_raw,
+};
+
+static int sgp41_suspend(struct device *dev)
+{
+	struct i2c_client *client = to_i2c_client(dev);
+	struct iio_dev *indio_dev = i2c_get_clientdata(client);
+	struct sgp41_data *data = iio_priv(indio_dev);
+
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = sgp41_heater_off(data);
+	if (ret)
+		return ret;
+
+	if (data->vdd) {
+		ret = regulator_disable(data->vdd);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static void sgp41_cleanup(void *arg)
+{
+	struct sgp41_data *data = arg;
+
+	sgp41_suspend(&data->client->dev);
+}
+
+static int sgp41_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct iio_dev *indio_dev;
+	struct sgp41_data *data;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	i2c_set_clientdata(client, indio_dev);
+
+	data = iio_priv(indio_dev);
+	data->client = client;
+
+	DO_ONCE(crc8_populate_msb, sgp41_crc8_table, SGP41_CRC8_POLYNOMIAL);
+
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
+
+	/* Default values for rht and temp. */
+	data->rht = 50000;
+	data->temp = 25000;
+
+	/*
+	 * VDD is the only managed supply and may optionally be
+	 * controlled through a regulator.
+	 */
+	data->vdd = devm_regulator_get_optional(dev, "vdd");
+	if (IS_ERR(data->vdd)) {
+		ret = PTR_ERR(data->vdd);
+		if (ret == -ENODEV) {
+			data->vdd = NULL;
+		} else {
+			return dev_err_probe(dev, ret,
+					     "failed to get VDD regulator\n");
+		}
+	}
+
+	/* As per datasheet the vdd,vddh must be between 1.7 V to 3.6 V */
+	if (data->vdd) {
+		ret = regulator_set_voltage(data->vdd, 1700000, 3600000);
+		if (ret) {
+			dev_err(dev, "failed to set VDD voltage\n");
+			return ret;
+		}
+
+		ret = regulator_enable(data->vdd);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					"failed to enable VDD\n");
+	}
+	fsleep(SGP41_POWER_UP_DELAY_US);
+
+	pm_runtime_get_noresume(dev);
+	ret = devm_pm_runtime_set_active_enabled(dev);
+	if (ret)
+		return dev_err_probe(dev, ret,
+			     "failed to activate/enable runtime PM\n");
+
+	ret = devm_add_action_or_reset(dev, sgp41_cleanup, data);
+	if (ret)
+		return ret;
+
+	pm_runtime_set_autosuspend_delay(dev, 1000);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_put(dev);
+
+	indio_dev->info = &sgp41_info;
+	indio_dev->name = "sgp41";
+
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = sgp41_channels;
+	indio_dev->num_channels = ARRAY_SIZE(sgp41_channels);
+
+	ret = devm_iio_device_register(dev, indio_dev);
+	if (ret) {
+		dev_err(dev, "failed to register iio device\n");
+		return ret;
+	}
+	return 0;
+}
+
+/*
+ * If the regulator is available, transition the sensor to
+ * idle mode before disabling its power supply.
+ * Otherwise the sensor just goes into idle mode.
+ */
+static int sgp41_runtime_suspend(struct device *dev)
+{
+	int ret;
+
+	ret = sgp41_suspend(dev);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int sgp41_runtime_resume(struct device *dev)
+{
+	struct i2c_client *client = to_i2c_client(dev);
+	struct iio_dev *indio_dev = i2c_get_clientdata(client);
+	struct sgp41_data *data = iio_priv(indio_dev);
+	int ret;
+
+	if (data->vdd) {
+		ret = regulator_enable(data->vdd);
+		if (ret) {
+			dev_err(dev, "failed to enable VDD regulator\n");
+			return ret;
+		}
+	}
+	fsleep(SGP41_POWER_UP_DELAY_US);
+	return 0;
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(sgp41_dev_pm_ops, sgp41_runtime_suspend,
+				 sgp41_runtime_resume, NULL);
+
+static const struct i2c_device_id sgp41_id[] = {
+	{ .name = "sgp41" },
+	{ }
+};
+
+MODULE_DEVICE_TABLE(i2c, sgp41_id);
+
+static const struct of_device_id sgp41_dt_ids[] = {
+	{ .compatible = "sensirion,sgp41" },
+	{ }
+};
+
+MODULE_DEVICE_TABLE(of, sgp41_dt_ids);
+
+static struct i2c_driver sgp41_driver = {
+	.driver = {
+		.name = "sgp41",
+		.of_match_table = sgp41_dt_ids,
+		.pm = pm_ptr(&sgp41_dev_pm_ops),
+	},
+	.probe = sgp41_probe,
+	.id_table = sgp41_id,
+};
+
+module_i2c_driver(sgp41_driver);
+
+MODULE_AUTHOR("Akshat Chandra <notmissinge@gmail.com>");
+MODULE_DESCRIPTION("Sensirion SGP41 gas sensor");
+MODULE_LICENSE("GPL");
-- 
2.53.0

