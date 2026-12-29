Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578577;
	b=QCIO6ik/LdWBDupckYlix2vHGFtnrAY6lM2xDhQxR9PpvzWvqnPzJNUEfPn7vNreGWqw
	 4qKhohi3yjSmE2H7UQ7TL+cMlghPMqznh8Rk1V7U6jGOzYCORH8KkXGKBWm/69WMYnQcu
	 uZ/TXnzi4HNsHfunqN8ba+hBX9t/H4fHCRUFvy+BLEhqnPfHu5g066ItzbNJyrqDlMX3R
	 i5gtviWn8QgtPEcBpnG5Lt4Yk0cYr/G+MlGymqB2m2vpVsLR9yXHJ1bvOBETXrP1hgSpd
	 2XEd9q1M+JNY05hfC2Lldqg3bW7sURSYUdSUidGzkt+UQjoGMtQiQYrPysa4Zf4V++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5WzLM7sr7O1Uf1rJLmw8cAViCJzzfqcUvz4BnwYGwzA=;
	b=lCYHUnVDcmOEPedhg4JFCPvjjavIyKW0sdNUy8OhoVaH+Yl07/7pKdO38PAGtH1lKhsG
	 t7mvKU7fiFJjVAxjikoVVRbqmN69qnKnkTfP6F2sm5z/gZQmfhVt5LzfBno2YAocgYLhJ
	 L6Am71u+b7bKwWXuXo1AnGE6r8McZgz0ET9V0hTPyOq6Wk6NoWoPvDK4MjN7pjVfx/HhD
	 QV4BlASW586JiL/XyFe+sw00bWnZDonNdZbj17BviyOxvMT4/5BXmm0plW1bTHYr4+mI1
	 kr5PrWJdQI1gcAvKcdFtzAUN7Mepvjv8hPWHfgbskEmL7lwDlyi+ASGaPWls8yS5v5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BuRepFEW;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD486606A335
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 21:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD486606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BuRepFEW
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa8523538so7389587eec.1
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 13:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798578576; x=1799183376; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WzLM7sr7O1Uf1rJLmw8cAViCJzzfqcUvz4BnwYGwzA=;
        b=BuRepFEWSx7TDxGF2pbehwHt7fsNMR6n53D7AkpEtvWlaTJKTBaAG9OLxz0BEV+iHD
         AR32vT6ywPYZZ/CtfWJKIm0YPE7FPA850rRuujlnDqTVbUUGLYPTW+vBU1guCAQ9P45D
         j25VZik7O0UmrV9Y9KwGQNBI94YTRZAsKiW9U03v+iln0t/MBgI5bT1tI/GVXpE83hMC
         lWAP5d68L6RQE9o+4lJWiU60OI7k9B3tPAmgFrgCnBli697BvOhbdCLv/0dVlZ4mm4lS
         cQfiiCQTZTAFORYUlPpfwBiXlkfdxEEWXeKgpNuTkxsrbZ3+1JwojfVf2SXBCwxikj+i
         OCqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578576; x=1799183376;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WzLM7sr7O1Uf1rJLmw8cAViCJzzfqcUvz4BnwYGwzA=;
        b=fWl847uNn15DRRBV3PG6+Dx8UUGBXscaBvQEOiCE3O6gotScsL6P/JK5wthlxEDT1l
         B2b346wXrfXMFoY3F4k6PnTMydKl7MkXTPQzMdxNGbWAGt021rrcM5OqiITnJwzRwKil
         cXr7Je3BdV3WLmNjIazv05SHfO8rHyo55qle94MQMogQBxkq6c9GrUlQvE71KUbTozEl
         XBRrYaYagf5cIbjhkl5HSqfB+/GiwF9MTYqIpsuPn0sysJu1OUEXgFyoM3fbJWIYlC3e
         F5SzTHH/Uz7uF5p05Cy7GX3SMLMxtP6a7UWE/8ukrAzkCRf47V3qJOdpLAQs2SxOEkRk
         R6qg==
X-Forwarded-Encrypted: i=1; AL+hErF9sDeTo8SGUGkX/r92nUpuv+frjKkNpmPh30jezfwEF1cGxRFBTML9rLnp/tHg/i1TPJFsW6f2SiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMz6OnBL0tHgEe82FMztbYjzPJ8bLjVZnX2B9Cm+1cj4hcRks6
	pS/Ys4pPkIgGt+I9LUVLfdKzMoq0QSn/MW9QDq5LTnED5+5X1deTLsxxusJFXGam1a1CdX082SL
	aZ2T3dSUgz8XMKw==
X-Received: from dycmq16.prod.google.com ([2002:a05:7301:790:b0:38a:adc2:db69])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr36545486eec.18.1798578575289;
 Tue, 29 Dec 2026 13:09:35 -0800 (PST)
Date: Tue, 29 Dec 2026 13:09:23 -0800
In-Reply-To: <20261229210923.3313101-1-scollyer@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229210923.3313101-1-scollyer@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229210923.3313101-3-scollyer@google.com>
Subject: [PATCH v3 2/2] iio: cros_ec: Restore sensor configuration on EC_HOST_EVENT_INTERFACE_READY
From: Scott Collyer <scollyer@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>, 
	"=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Gwendal Grignou <gwendal@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Scott Collyer <scollyer@google.com>
Content-Type: text/plain; charset="UTF-8"

When an integrated sensor hub running ChromeOS EC firmware (such as an
Intel ISH or similar auxiliary sensor coprocessor) resets in-place while
the AP stays running (for example, following a firmware panic or a
host-initiated ISHTP reset), the firmware reinitializes its motion
sensors to default settings with sampling disabled (ODR = 0), then emits
EC_HOST_EVENT_INTERFACE_READY. Active userspace sensor streams stall
until clients close and reconfigure the sensors.

Cache each sensor's sampling frequency (ODR), report latency (EC rate),
and explicit calibration updates (offset and scale in st->calib[]) in
struct cros_ec_sensors_core_state alongside the existing cached range,
and register an event_notifier callback at priority -2 via
devm_blocking_notifier_chain_register() in
cros_ec_sensors_core_register() for FIFO-backed sensors before calling
devm_iio_device_register() so early userspace writes cannot miss a reset.

On EC_HOST_EVENT_INTERFACE_READY, wait for physical sensors to finish
initializing by polling MOTIONSENSE_CMD_INFO while the sensor hub
returns -EBUSY, then replay cached range, calibration offset/scale,
EC rate, and ODR after cros_ec_ready_event() (priority 0) and
cros_ec_sensorhub_event() (priority -1) complete. Skip restoring ODR if
restoring an updated range fails so userspace does not receive
mis-scaled samples.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../common/cros_ec_sensors/cros_ec_sensors.c  |  15 +-
 .../cros_ec_sensors/cros_ec_sensors_core.c    | 189 ++++++++++++++++--
 drivers/iio/light/cros_ec_light_prox.c        |   8 +-
 .../linux/iio/common/cros_ec_sensors_core.h   |  16 ++
 4 files changed, 203 insertions(+), 25 deletions(-)

diff --git a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
index 2839714f5bc8..e7ce8e2eaff2 100644
--- a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
+++ b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c
@@ -159,33 +159,38 @@ static int cros_ec_sensors_write(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBBIAS:
-		st->core.calib[idx].offset = val;
-
 		/* Send to EC for each axis, even if not complete */
 		st->core.param.cmd = MOTIONSENSE_CMD_SENSOR_OFFSET;
 		st->core.param.sensor_offset.flags =
 			MOTION_SENSE_SET_OFFSET;
 		for (i = CROS_EC_SENSOR_X; i < CROS_EC_SENSOR_MAX_AXIS; i++)
 			st->core.param.sensor_offset.offset[i] =
-				st->core.calib[i].offset;
+				(i == idx) ? val : st->core.calib[i].offset;
 		st->core.param.sensor_offset.temp =
 			EC_MOTION_SENSE_INVALID_CALIB_TEMP;
 
 		ret = cros_ec_motion_send_host_cmd(&st->core, 0);
+		if (ret == 0) {
+			st->core.calib[idx].offset = val;
+			st->core.calib_offset_updated = true;
+		}
 		break;
 	case IIO_CHAN_INFO_CALIBSCALE:
-		st->core.calib[idx].scale = val;
 		/* Send to EC for each axis, even if not complete */
 
 		st->core.param.cmd = MOTIONSENSE_CMD_SENSOR_SCALE;
 		st->core.param.sensor_scale.flags = MOTION_SENSE_SET_OFFSET;
 		for (i = CROS_EC_SENSOR_X; i < CROS_EC_SENSOR_MAX_AXIS; i++)
 			st->core.param.sensor_scale.scale[i] =
-				st->core.calib[i].scale;
+				(i == idx) ? val : st->core.calib[i].scale;
 		st->core.param.sensor_scale.temp =
 			EC_MOTION_SENSE_INVALID_CALIB_TEMP;
 
 		ret = cros_ec_motion_send_host_cmd(&st->core, 0);
+		if (ret == 0) {
+			st->core.calib[idx].scale = val;
+			st->core.calib_scale_updated = true;
+		}
 		break;
 	case IIO_CHAN_INFO_SCALE:
 		if (st->core.type == MOTIONSENSE_TYPE_MAG) {
diff --git a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
index b0204f34b702..a4a2b7caa87c 100644
--- a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
+++ b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
@@ -17,6 +17,7 @@
 #include <linux/iio/triggered_buffer.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/notifier.h>
 #include <linux/slab.h>
 #include <linux/platform_data/cros_ec_commands.h>
 #include <linux/platform_data/cros_ec_proto.h>
@@ -30,6 +31,7 @@
  * byte fifo and will trigger an interrupt when fifo is 2/3 full.
  */
 #define CROS_EC_FIFO_SIZE (2048 * 2 / 3)
+#define CROS_EC_SENSOR_RESET_RETRIES 50
 
 static int cros_ec_get_host_cmd_version_mask(struct cros_ec_device *ec_dev,
 					     u16 cmd_offset, u16 cmd, u32 *mask)
@@ -115,6 +117,8 @@ static ssize_t cros_ec_sensor_set_report_latency(struct device *dev,
 		mutex_unlock(&st->cmd_lock);
 		return ret;
 	}
+	if (st->param.ec_rate.data >= 0)
+		st->curr_ec_rate = st->param.ec_rate.data;
 
 	/*
 	 * Flush samples currently in the FIFO, especially when the new latency
@@ -207,6 +211,141 @@ int cros_ec_sensors_push_data(struct iio_dev *indio_dev,
 }
 EXPORT_SYMBOL_GPL(cros_ec_sensors_push_data);
 
+static int cros_ec_motion_send_host_cmd_retry(struct cros_ec_sensors_core_state *st)
+{
+	int retries = CROS_EC_SENSOR_RESET_RETRIES;
+	int ret;
+
+	do {
+		ret = cros_ec_motion_send_host_cmd(st, 0);
+		if (ret != -EBUSY)
+			break;
+		usleep_range(5000, 6000);
+	} while (--retries);
+
+	return ret;
+}
+
+static int cros_ec_sensors_set_range(struct cros_ec_sensors_core_state *st)
+{
+	st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
+	st->param.sensor_range.data = st->curr_range;
+	st->param.sensor_range.roundup = 1;
+	return cros_ec_motion_send_host_cmd_retry(st);
+}
+
+static int cros_ec_sensors_set_offset(struct cros_ec_sensors_core_state *st)
+{
+	int i;
+
+	st->param.cmd = MOTIONSENSE_CMD_SENSOR_OFFSET;
+	st->param.sensor_offset.flags = MOTION_SENSE_SET_OFFSET;
+	for (i = CROS_EC_SENSOR_X; i < CROS_EC_SENSOR_MAX_AXIS; i++)
+		st->param.sensor_offset.offset[i] = st->calib[i].offset;
+	st->param.sensor_offset.temp = EC_MOTION_SENSE_INVALID_CALIB_TEMP;
+	return cros_ec_motion_send_host_cmd_retry(st);
+}
+
+static int cros_ec_sensors_set_scale(struct cros_ec_sensors_core_state *st)
+{
+	int i;
+
+	st->param.cmd = MOTIONSENSE_CMD_SENSOR_SCALE;
+	st->param.sensor_scale.flags = MOTION_SENSE_SET_OFFSET;
+	for (i = CROS_EC_SENSOR_X; i < CROS_EC_SENSOR_MAX_AXIS; i++)
+		st->param.sensor_scale.scale[i] = st->calib[i].scale;
+	st->param.sensor_scale.temp = EC_MOTION_SENSE_INVALID_CALIB_TEMP;
+	return cros_ec_motion_send_host_cmd_retry(st);
+}
+
+/*
+ * Restore cached sensor configuration after an in-place sensor hub reset.
+ * When the sensor hub restarts, its firmware resets sensors to default range,
+ * calibration, zero report latency (EC rate), and sampling disabled (ODR = 0),
+ * then emits EC_HOST_EVENT_INTERFACE_READY. Wait for the sensor to finish
+ * initializing, then reapply range, calibration, and EC rate before ODR so the
+ * sensor resumes streaming with the expected settings.
+ */
+static int cros_ec_sensors_reset_event(struct notifier_block *nb,
+				       unsigned long queued_during_suspend,
+				       void *_notify)
+{
+	struct cros_ec_sensors_core_state *st =
+		container_of(nb, struct cros_ec_sensors_core_state, notifier);
+	u32 host_event = cros_ec_get_host_event(st->ec);
+	int ret;
+
+	if (!(host_event & EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)))
+		return NOTIFY_DONE;
+
+	mutex_lock(&st->cmd_lock);
+	if (!st->range_updated && !st->calib_offset_updated &&
+	    !st->calib_scale_updated && st->curr_ec_rate <= 0 &&
+	    st->curr_freq <= 0)
+		goto unlock;
+
+	/*
+	 * EC_HOST_EVENT_INTERFACE_READY may arrive while physical sensors are
+	 * still initializing on the sensor hub. Poll MOTIONSENSE_CMD_INFO
+	 * until the sensor is ready before replaying configuration.
+	 */
+	st->param.cmd = MOTIONSENSE_CMD_INFO;
+	ret = cros_ec_motion_send_host_cmd_retry(st);
+	if (ret) {
+		dev_warn(st->ec->dev,
+			 "Sensor %u not ready after reset: %d\n",
+			 st->param.info.sensor_num, ret);
+		goto unlock;
+	}
+
+	if (st->range_updated) {
+		ret = cros_ec_sensors_set_range(st);
+		if (ret) {
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u range: %d\n",
+				 st->param.info.sensor_num, ret);
+			goto unlock;
+		}
+	}
+	if (st->calib_offset_updated) {
+		ret = cros_ec_sensors_set_offset(st);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u offset: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+	if (st->calib_scale_updated) {
+		ret = cros_ec_sensors_set_scale(st);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u scale: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+	if (st->curr_ec_rate > 0) {
+		st->param.cmd = MOTIONSENSE_CMD_EC_RATE;
+		st->param.ec_rate.data = st->curr_ec_rate;
+		ret = cros_ec_motion_send_host_cmd_retry(st);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u EC rate: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+	if (st->curr_freq > 0) {
+		st->param.cmd = MOTIONSENSE_CMD_SENSOR_ODR;
+		st->param.sensor_odr.data = st->curr_freq;
+		st->param.sensor_odr.roundup = 1;
+		ret = cros_ec_motion_send_host_cmd_retry(st);
+		if (ret)
+			dev_warn(st->ec->dev,
+				 "Failed to restore sensor %u ODR: %d\n",
+				 st->param.info.sensor_num, ret);
+	}
+unlock:
+	mutex_unlock(&st->cmd_lock);
+
+	return NOTIFY_OK;
+}
+
 static void cros_ec_sensors_core_clean(void *arg)
 {
 	struct device *dev = arg;
@@ -365,25 +504,41 @@ int cros_ec_sensors_core_register(struct device *dev,
 {
 	struct cros_ec_sensor_platform *sensor_platform = dev_get_platdata(dev);
 	struct cros_ec_sensorhub *sensor_hub = dev_get_drvdata(dev->parent);
+	struct cros_ec_sensors_core_state *st = iio_priv(indio_dev);
 	struct cros_ec_dev *ec = sensor_hub->ec;
 	int ret;
 
-	ret = devm_iio_device_register(dev, indio_dev);
-	if (ret)
-		return ret;
+	if (push_data &&
+	    cros_ec_check_features(ec, EC_FEATURE_MOTION_SENSE_FIFO)) {
+		ret = cros_ec_sensorhub_register_push_data(sensor_hub,
+							   sensor_platform->sensor_num,
+							   indio_dev,
+							   push_data);
+		if (ret)
+			return ret;
 
-	if (!push_data ||
-	    !cros_ec_check_features(ec, EC_FEATURE_MOTION_SENSE_FIFO))
-		return 0;
+		ret = devm_add_action_or_reset(dev, cros_ec_sensors_core_clean,
+					       dev);
+		if (ret)
+			return ret;
 
-	ret = cros_ec_sensorhub_register_push_data(
-			sensor_hub, sensor_platform->sensor_num,
-			indio_dev, push_data);
-	if (ret)
-		return ret;
+		/*
+		 * Register before exposing sysfs via devm_iio_device_register()
+		 * so early configuration is not lost on a reset. Run after
+		 * cros_ec_ready_event() (priority 0) and
+		 * cros_ec_sensorhub_event() (priority -1) so protocol state
+		 * and FIFO interrupts are restored before re-enabling sensors.
+		 */
+		st->notifier.notifier_call = cros_ec_sensors_reset_event;
+		st->notifier.priority = -2;
+		ret = devm_blocking_notifier_chain_register(dev,
+							    &st->ec->event_notifier,
+							    &st->notifier);
+		if (ret)
+			return ret;
+	}
 
-	return devm_add_action_or_reset(
-			dev, cros_ec_sensors_core_clean, dev);
+	return devm_iio_device_register(dev, indio_dev);
 }
 EXPORT_SYMBOL_GPL(cros_ec_sensors_core_register);
 
@@ -445,6 +600,7 @@ static ssize_t cros_ec_sensors_calibrate(struct iio_dev *indio_dev,
 		/* Save values */
 		for (i = CROS_EC_SENSOR_X; i < CROS_EC_SENSOR_MAX_AXIS; i++)
 			st->calib[i].offset = st->resp->perform_calib.offset[i];
+		st->calib_offset_updated = true;
 	}
 	mutex_unlock(&st->cmd_lock);
 
@@ -835,6 +991,8 @@ int cros_ec_sensors_core_write(struct cros_ec_sensors_core_state *st,
 		ret = cros_ec_motion_send_host_cmd(st, 0);
 		if (ret)
 			break;
+		if (frequency >= 0)
+			st->curr_freq = frequency;
 
 		/* Flush the FIFO when a sensor is stopped.
 		 * If the FIFO has just been emptied, pending samples will be
@@ -862,10 +1020,7 @@ static int cros_ec_sensors_resume(struct device *dev)
 
 	if (st->range_updated) {
 		mutex_lock(&st->cmd_lock);
-		st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
-		st->param.sensor_range.data = st->curr_range;
-		st->param.sensor_range.roundup = 1;
-		ret = cros_ec_motion_send_host_cmd(st, 0);
+		ret = cros_ec_sensors_set_range(st);
 		mutex_unlock(&st->cmd_lock);
 	}
 	return ret;
diff --git a/drivers/iio/light/cros_ec_light_prox.c b/drivers/iio/light/cros_ec_light_prox.c
index b1c92de7922a..6a723eaa0fce 100644
--- a/drivers/iio/light/cros_ec_light_prox.c
+++ b/drivers/iio/light/cros_ec_light_prox.c
@@ -133,15 +133,17 @@ static int cros_ec_light_prox_write(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBBIAS:
-		st->core.calib[idx].offset = val;
 		/* Send to EC for each axis, even if not complete */
 		st->core.param.cmd = MOTIONSENSE_CMD_SENSOR_OFFSET;
 		st->core.param.sensor_offset.flags = MOTION_SENSE_SET_OFFSET;
-		st->core.param.sensor_offset.offset[0] =
-			st->core.calib[0].offset;
+		st->core.param.sensor_offset.offset[0] = val;
 		st->core.param.sensor_offset.temp =
 					EC_MOTION_SENSE_INVALID_CALIB_TEMP;
 		ret = cros_ec_motion_send_host_cmd(&st->core, 0);
+		if (ret == 0) {
+			st->core.calib[idx].offset = val;
+			st->core.calib_offset_updated = true;
+		}
 		break;
 	case IIO_CHAN_INFO_CALIBSCALE:
 		st->core.param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
diff --git a/include/linux/iio/common/cros_ec_sensors_core.h b/include/linux/iio/common/cros_ec_sensors_core.h
index 25af3bfbef42..fc18f7422c47 100644
--- a/include/linux/iio/common/cros_ec_sensors_core.h
+++ b/include/linux/iio/common/cros_ec_sensors_core.h
@@ -10,6 +10,7 @@
 
 #include <linux/iio/iio.h>
 #include <linux/irqreturn.h>
+#include <linux/notifier.h>
 #include <linux/platform_data/cros_ec_commands.h>
 #include <linux/platform_data/cros_ec_proto.h>
 #include <linux/platform_data/cros_ec_sensorhub.h>
@@ -37,8 +38,18 @@ typedef irqreturn_t (*cros_ec_sensors_capture_t)(int irq, void *p);
  * @type:			type of motion sensor
  * @range_updated:		True if the range of the sensor has been
  *				updated.
+ * @calib_offset_updated:	True if the calibration offset has been
+ *				updated.
+ * @calib_scale_updated:	True if the calibration scale has been
+ *				updated.
  * @curr_range:			If updated, the current range value.
  *				It will be reapplied at every resume.
+ * @curr_freq:			Current sampling frequency in mHz, reapplied
+ *				after a sensor hub reset.
+ * @curr_ec_rate:		Current report latency in ms, reapplied after
+ *				a sensor hub reset.
+ * @notifier:			Notifier to restore sensor state after a
+ *				sensor hub reset.
  * @calib:			calibration parameters. Note that trigger
  *				captured data will always provide the calibrated
  *				data
@@ -61,7 +72,12 @@ struct cros_ec_sensors_core_state {
 	enum motionsensor_type type;
 
 	bool range_updated;
+	bool calib_offset_updated;
+	bool calib_scale_updated;
 	int curr_range;
+	int curr_freq;
+	int curr_ec_rate;
+	struct notifier_block notifier;
 
 	struct calib_data {
 		s16 offset;
-- 
2.98.0.rc2.307.g244b56dba8-goog

