Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826451;
	b=VvBMtvK5AeMUei4JQWKO5E8sQIxDtErnJxBXJiJptYxvNq4qZ+Q86U1d0ryFd+SJLOMv
	 +D44+UPk0Sy0DaXhxuxMt4IHqXWwR477AEvcKyckFjxQKZ6Sxhx/Yrhh5+ecvPTbz/J+W
	 QB9LyVXKp19pXzPwspkC/OQWLs1OoNe6KB66fMZcOzR0njMAYgubFaQIUt4d1fEBdHO0a
	 pBn5jrMGYgfaP3w4TK11/SpJDs6qqDir7Sfmhw4S2z5lkE4AbFfd6Yy4fN2aFvMwpaKwH
	 r8tYHMoZpyPTYsIT+e/WlskILni08FA6FwDtySC6eJR0GAod9zFjS/IYxQLqOHPedVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826451;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bf60ETDd17ozEe3YI4vZTkdKtBvaOeEJkxz/tfbT+cY=;
	b=y+woxQVz4Sk6J5mZIXxtxS7hh0+NLgUX0wayAFf3kWedVXAQE+i84u8XKNdRrYM0DEDp
	 DF2OzCC/cGgvS/UVrgE3XBL0anhW/oPR8g2+FaBPT9Yw8Aia7T5jzMGnDMmz3FLvHhuIt
	 6zmoc1EFYa613K3rRweDzATUKbz9Cn/s2sZedPXbsTV3S41Ch5aUn4hVkF4LNFu8mT5zg
	 pImGGBMhcdrwYIU2wmO4PtbEUf8cKj2wbDdA9aXBOZbz3/fQphgpePBG8RrS+EyKB97xV
	 +Vewb0zwVZJBj/KIMXaVLNJ0I4iOuvuCEhwCuuAxHLEfJaxGXlPtjMZnUPv2AoVMzDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k9WVCEe9;
	arc=none smtp.remote-ip=91.218.175.75
Received: from out-75.mta0.migadu.com (out-75.mta0.migadu.com [91.218.175.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AC1606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 18:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k9WVCEe9
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YWr64Nl2bz2s0Q67QjDYxDHazQfc2AH6Rd4ve6YLa5o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798826448; v=1; x=1799431248;
 b=k9WVCEe9SKR94rYtTH+06ek8mjwhCGWgt/Joczxr7CqA4kqLZaUuxyLIwXfkARvTg/QVKkLn
 5jqoOWM775YePpxYDZCWNpGGINly3VeeXcfu15RQ/VZDD6NJBbUjF+vmVbmtVJ85+zWL85JGOwJ
 wr1AOOzYCTRakUB7N0RiljOE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f1f2c00ecd3eaf20;
	Fri, 01 Jan 2027 18:00:48 +0000
X-Mizu-Trace-ID: f1f2c00ecd3eaf20
X-Migadu-Flow: FLOW_OUT
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
To: Roan van Dijk <roan@protonic.nl>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: [PATCH v4] iio: chemical: scd4x: cache measurements to improve performance
Date: Fri,  1 Jan 2027 18:00:42 +0000
Message-ID: <20270101180042.148676-1-vadim.fedorenko@linux.dev>
X-Mailer: git-send-email 2.43.0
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

SCD4x sensors cannot update measurement values immediately, and it takes
up to 15 seconds to sequentially read all 3 values. Actually, the sensor
returns all values in one command, but only 1 value is consumed at once.

Cache all values for 5 seconds to avoid extensive readings. The basic
usecase is to report last measurements to sequential reads of channels.

Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
---
v3 -> v4:
* introduce flags to indicate forced read of values.
* change comment regarding stored time of readings.
* change cache time to 5 seconds.
* add locking in suspend()/resume() code
v2 -> v3:
* change the logic around checking last readings time. Use 0 as indication to
  force-read values.
v1 -> v2:
* change jiffies to ktime_t boot time to avoid stale data readings after
  suspend/resume and empty reading right after boot on 32 bit platforms.
  Based on review from Sashiko.
* explicitly invalidate cache on every CMD_STOP_MEAS/CMD_START_MEAS and
  on every interrupt trigger 

 drivers/iio/chemical/scd4x.c | 37 ++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
index 23a326fb62a7..0af6f1a4e04a 100644
--- a/drivers/iio/chemical/scd4x.c
+++ b/drivers/iio/chemical/scd4x.c
@@ -28,6 +28,7 @@
 #include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
+#include <linux/timekeeping.h>
 
 #define SCD4X_CRC8_POLYNOMIAL 0x31
 #define SCD4X_TIMEOUT_ERR 1000
@@ -39,6 +40,7 @@
 #define SCD4X_PRESSURE_COMP_MIN_MBAR 700
 #define SCD4X_PRESSURE_COMP_MAX_MBAR 1200
 #define SCD4X_READY_MASK 0x01
+#define SCD4X_FORCE_READ_FLAG BIT(0)
 
 /*Commands SCD4X*/
 enum scd4x_cmd {
@@ -68,6 +70,10 @@ struct scd4x_state {
 	/* maintain access to device, to prevent concurrent reads/writes */
 	struct mutex lock;
 	struct regulator *vdd;
+	/* time of last readings in boot time ns */
+	ktime_t readings_time;
+	u32 flags;
+	u16 buf[3];
 };
 
 DECLARE_CRC8_TABLE(scd4x_crc8_table);
@@ -114,6 +120,9 @@ static int scd4x_send_command(struct scd4x_state *state, enum scd4x_cmd cmd)
 
 		/* execution time for stopping measurement */
 		msleep_interruptible(500);
+	} else {
+		/* invalidate cached values on stop/start measurements */
+		state->flags |= SCD4X_FORCE_READ_FLAG;
 	}
 
 	put_unaligned_be16(cmd, buf);
@@ -317,13 +326,30 @@ static int scd4x_wait_meas_poll(struct scd4x_state *state)
 
 static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
 {
+	ktime_t readings_stale;
 	int ret;
 
+	readings_stale = ktime_add_ms(state->readings_time, 5000);
+	if (!(state->flags & SCD4X_FORCE_READ_FLAG) &&
+	    ktime_after(readings_stale, ktime_get_boottime())) {
+		memcpy(buf, state->buf, sizeof(state->buf));
+		return 0;
+	}
+
 	ret = scd4x_wait_meas_poll(state);
 	if (ret)
 		return ret;
 
-	return scd4x_read_meas(state, buf);
+	ret = scd4x_read_meas(state, state->buf);
+	if (ret)
+		return ret;
+
+	state->readings_time = ktime_get_boottime();
+	state->flags &= ~SCD4X_FORCE_READ_FLAG;
+	memcpy(buf, state->buf, sizeof(state->buf));
+
+	return 0;
+
 }
 
 static int scd4x_read_channel(struct scd4x_state *state, int chan)
@@ -626,7 +652,9 @@ static int scd4x_suspend(struct device *dev)
 	struct scd4x_state *state  = iio_priv(indio_dev);
 	int ret;
 
+	mutex_lock(&state->lock);
 	ret = scd4x_send_command(state, CMD_STOP_MEAS);
+	mutex_unlock(&state->lock);
 	if (ret)
 		return ret;
 
@@ -643,7 +671,10 @@ static int scd4x_resume(struct device *dev)
 	if (ret)
 		return ret;
 
-	return scd4x_send_command(state, CMD_START_MEAS);
+	mutex_lock(&state->lock);
+	ret = scd4x_send_command(state, CMD_START_MEAS);
+	mutex_unlock(&state->lock);
+	return ret;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(scd4x_pm_ops, scd4x_suspend, scd4x_resume);
@@ -672,6 +703,7 @@ static irqreturn_t scd4x_trigger_handler(int irq, void *p)
 	int ret;
 
 	mutex_lock(&state->lock);
+	state->flags |= SCD4X_FORCE_READ_FLAG;
 	ret = scd4x_read_poll(state, scan.data);
 	mutex_unlock(&state->lock);
 	if (ret)
@@ -699,6 +731,7 @@ static int scd4x_probe(struct i2c_client *client)
 	state = iio_priv(indio_dev);
 	mutex_init(&state->lock);
 	state->client = client;
+	state->flags = SCD4X_FORCE_READ_FLAG;
 	crc8_populate_msb(scd4x_crc8_table, SCD4X_CRC8_POLYNOMIAL);
 
 	indio_dev->info = &scd4x_info;
-- 
2.43.0

