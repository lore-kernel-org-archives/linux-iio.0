Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798821470;
	b=PZs/KctJNPjpU1XEepD+XK/uAm20akGcIbIUkdQGMM26TYxab4AEsXfdG/xNcvUUXQAM
	 B/cZIvPUrUXherwXk1kdEkVFNEN2on0bOhuNew8QdfXR1JNj6nyl/NjIOUCAeTzPnE/q9
	 lB7jfcXHmBWlvxIrbC04H9SPpTJFZLjMPKQrpCsKhj03/JxOLdjKrnvzA75h97AWTPQt6
	 dD1oetTD2G7pdQQ/3mWSemndie/EQknUUCn2YDHXsbzGJahDZHTqhao++uVAYMAi+8nht
	 ++LgTwNC4+yPYmybKVHwI7g3s4E/sYeTDrca+nxbbg9orAhrhxctvo3Lr4Qgza3HhxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821470;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5vTWLnEAwSu+aTVLdHzzzJfheDcl3aElGQVkda+bDHk=;
	b=BwfpL1vpbSl9DIdlm42ET4UJnMg/1osuVPMoujN1pEq8XYjxdqt6CwuWrkXDytgfBrrM
	 IKMn4zMzH/xPc3HU55AqOyPcbfPXSjxPIxLJDKbyBYsjFGmROJzz/5Wj2rJHaWqDoqbvC
	 hkOgTrHZi9rDjONknYoRxIQxUcX5vEyz36OSY/iA9LgBEQ9MIbdtf0WGyhytP8P8CWjQA
	 dQwy/YG1pAQojqLn/lHLHjdFtLdtbAqAcra1Ui3JN8gdKrq5o5WjNpoIsotA1Qb4hEBvA
	 9spZ5kgk6IT+ZWYoGB9RnjKfpEZoPMoh92My5YCrR5UqVr/plxwrJIMjaycg1V0kA1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETy2MDNB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA86606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 16:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETy2MDNB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798821469;
	b=PezP+N2fCunKfaMpsVakuT6xqwU45GgsFJJ/5zFhW8IHwACy1+VqCYq3gNN7BRTbV4bu
	 Zs27WSvJPKM4KxG80GMDqAu7CdnQ9clZZjM13iOa1hx5BQNE3DMrNA0BjGg3vtCbqpxRq
	 Y/0X3vtiZ+tFe0+y2cJFrbpqr0OtcSN/CobzEw/MXfSNarr+rBlQEetVgW+jxxI2biYZf
	 ts+pZPQBT+dx3j9HVRSB98wOPIqGwxMPuTqJthikrjS0MyL0bwtimbIVTTyCpEozqmNhC
	 P/3l617VUJfoS91kTIsMhoV/SXNlxFlU3ZJ2AeTIU/lN5upGZDsN8QaMf0d5FUJz0Jw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798821469;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5vTWLnEAwSu+aTVLdHzzzJfheDcl3aElGQVkda+bDHk=;
	b=LAC3fdh+9KQ5VasQLba5m81QUORSeSDonhB0OMPk/SlKWvRTk+ytnPurVK059rZWijw0
	 2Rj3duVOyWPAh0exVMyW9jGaE56Pa1LcdmZRrlaXcknA97+5qlOormHeivEfxjaejM1TZ
	 6XEbJ8EtLgOR18BLrDxlMWM8MoeEVDRqqRkRpT/5Jvw3GIARBvETpKdca/FsniB3jyXUE
	 vIGSYst3hVxrQ2Dh3yCVfTQk4nHYlR7rv+xaU3gUppWHvCeu+ZruRxbsQAo3h5A+j+daj
	 UttI/Q9H+l9yLRj8Ky+QBjGGqkClXBGra93mStUwZjI5LU/tYAVNw7moTztataaaKlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02DFF1F000C4;
	Fri,  1 Jan 2027 16:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798821469;
	bh=5vTWLnEAwSu+aTVLdHzzzJfheDcl3aElGQVkda+bDHk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ETy2MDNBfuWuMrdifmBW1n+oL2+vz9WChwlJ8wcpAo/whUxQHlwbQ5hCdfNzEdVE0
	 ybdXpkBYWmkHGdO0Hbd5bs6ODQlAzEyubu/9niB2xydFrOETIt1v1/zPaQfcCh1xyx
	 dqPXRspfLoJRdlnsu/X60MBD4ZatC0QhkRz8ZwpLzbQmo5ZsAtf2Wc/pxJlce99ZkR
	 q8Ey0zgkdtv4vu+upc/TAEbgD6IjSkIYjnBjv/INIE5hSVHsgs72LnTdHwuB+Xt80v
	 JLnFsn3N6cuS+6ZHoIDxLZ1fVWJX0/4QC0xasDdSts7xWVdOFK5tMPj2Y4jxmYqgX4
	 QxNHAYU6tYCBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54D57550EB;
	Fri,  1 Jan 2027 16:37:48 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Fri, 01 Jan 2027 11:36:49 -0500
Subject: [PATCH] iio: common: ms_sensors: use guard(mutex) for locking
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-iio-ms-sensors-guard-v1-1-67379e4b7600@mailum.com>
X-B4-Tracking: v=1; b=H4sIACDWN2sC/x3MPQqAMAxA4atIZgON4O9VxKHYqBlsJUERxLtbH
 L/hvQeMVdhgKB5QvsQkxQwqC5g3H1dGCdlQuap15AhFEu6GxtGSGq6n14D9Qt5RPfvQdJDTQ3m
 R+9+O0/t+tETZBWYAAAA=
X-Change-ID: 20270101-iio-ms-sensors-guard-9f1a015cad68
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798821467; l=4140;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=j4ijox2EqSQpt2XwIo2ZjbQv1Mtru+/4dmrr8fw/OvM=;
 b=mrpExBObLwX5VVVsr6RsTacg85+UWHRQNuK4hx40537eNOYl2D1aveTapOZT5zULOwGWfQ3zE
 55eqyOdFor8Dmlt3VzQO4R0FxaYxo82eVylzliYp/zi74k2GO0kEK2i
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Use guard(mutex) instead of manual mutex_lock() and mutex_unlock() calls
to clean up the error paths.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/iio/common/ms_sensors/ms_sensors_i2c.c | 27 +++++++++-----------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/common/ms_sensors/ms_sensors_i2c.c b/drivers/iio/common/ms_sensors/ms_sensors_i2c.c
index 1960a2ce82a8ba4895738a6cda67a6950077d272..076a8f12eb23bd0cdc66f9aec2a8f5ec9cae144b 100644
--- a/drivers/iio/common/ms_sensors/ms_sensors_i2c.c
+++ b/drivers/iio/common/ms_sensors/ms_sensors_i2c.c
@@ -5,6 +5,7 @@
  * Copyright (c) 2015 Measurement-Specialties
  */
 
+#include <linux/cleanup.h>
 #include <linux/module.h>
 #include <linux/iio/iio.h>
 #include <linux/device.h>
@@ -318,9 +319,8 @@ ssize_t ms_sensors_show_battery_low(struct ms_ht_dev *dev_data,
 	int ret;
 	u8 config_reg;
 
-	mutex_lock(&dev_data->lock);
+	guard(mutex)(&dev_data->lock);
 	ret = ms_sensors_read_config_reg(dev_data->client, &config_reg);
-	mutex_unlock(&dev_data->lock);
 	if (ret)
 		return ret;
 
@@ -345,9 +345,8 @@ ssize_t ms_sensors_show_heater(struct ms_ht_dev *dev_data,
 	u8 config_reg;
 	int ret;
 
-	mutex_lock(&dev_data->lock);
+	guard(mutex)(&dev_data->lock);
 	ret = ms_sensors_read_config_reg(dev_data->client, &config_reg);
-	mutex_unlock(&dev_data->lock);
 	if (ret)
 		return ret;
 
@@ -380,12 +379,10 @@ ssize_t ms_sensors_write_heater(struct ms_ht_dev *dev_data,
 	if (val > 1)
 		return -EINVAL;
 
-	mutex_lock(&dev_data->lock);
+	guard(mutex)(&dev_data->lock);
 	ret = ms_sensors_read_config_reg(dev_data->client, &config_reg);
-	if (ret) {
-		mutex_unlock(&dev_data->lock);
+	if (ret)
 		return ret;
-	}
 
 	config_reg &= 0xFB;
 	config_reg |= val << 2;
@@ -393,7 +390,6 @@ ssize_t ms_sensors_write_heater(struct ms_ht_dev *dev_data,
 	ret = i2c_smbus_write_byte_data(dev_data->client,
 					MS_SENSORS_CONFIG_REG_WRITE,
 					config_reg);
-	mutex_unlock(&dev_data->lock);
 	if (ret) {
 		dev_err(&dev_data->client->dev, "Unable to write config register\n");
 		return ret;
@@ -421,13 +417,12 @@ int ms_sensors_ht_read_temperature(struct ms_ht_dev *dev_data,
 	u32 adc;
 	u16 delay;
 
-	mutex_lock(&dev_data->lock);
+	guard(mutex)(&dev_data->lock);
 	delay = ms_sensors_ht_t_conversion_time[dev_data->res_index];
 	ret = ms_sensors_convert_and_read(dev_data->client,
 					  MS_SENSORS_HT_T_CONVERSION_START,
 					  MS_SENSORS_NO_READ_CMD,
 					  delay, &adc);
-	mutex_unlock(&dev_data->lock);
 	if (ret)
 		return ret;
 
@@ -462,13 +457,12 @@ int ms_sensors_ht_read_humidity(struct ms_ht_dev *dev_data,
 	u32 adc;
 	u16 delay;
 
-	mutex_lock(&dev_data->lock);
+	guard(mutex)(&dev_data->lock);
 	delay = ms_sensors_ht_h_conversion_time[dev_data->res_index];
 	ret = ms_sensors_convert_and_read(dev_data->client,
 					  MS_SENSORS_HT_H_CONVERSION_START,
 					  MS_SENSORS_NO_READ_CMD,
 					  delay, &adc);
-	mutex_unlock(&dev_data->lock);
 	if (ret)
 		return ret;
 
@@ -625,7 +619,7 @@ int ms_sensors_read_temp_and_pressure(struct ms_tp_dev *dev_data,
 	s64 off, sens, t2, off2, sens2;
 	u16 *prom = dev_data->prom, delay;
 
-	mutex_lock(&dev_data->lock);
+	guard(mutex)(&dev_data->lock);
 	delay = ms_sensors_tp_conversion_time[dev_data->res_index];
 
 	ret = ms_sensors_convert_and_read(
@@ -634,10 +628,8 @@ int ms_sensors_read_temp_and_pressure(struct ms_tp_dev *dev_data,
 						dev_data->res_index * 2,
 					MS_SENSORS_TP_ADC_READ,
 					delay, &t_adc);
-	if (ret) {
-		mutex_unlock(&dev_data->lock);
+	if (ret)
 		return ret;
-	}
 
 	ret = ms_sensors_convert_and_read(
 					dev_data->client,
@@ -645,7 +637,6 @@ int ms_sensors_read_temp_and_pressure(struct ms_tp_dev *dev_data,
 						dev_data->res_index * 2,
 					MS_SENSORS_TP_ADC_READ,
 					delay, &p_adc);
-	mutex_unlock(&dev_data->lock);
 	if (ret)
 		return ret;
 

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270101-iio-ms-sensors-guard-9f1a015cad68

Best regards,
-- 
Joseph Morse <still_@mailum.com>


