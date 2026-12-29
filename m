Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578573;
	b=U77kNCAr9Bz5ntqPwVHGm5CPRx8BPUeS2D9IhKxnHTRq4VHgX/0kEAb4PT7hO6RkUsfR
	 r+PjUW6eTPdbbfTgOdNx0h44cehjH++n2x8eo1xB7mGDr3y5WmAWvHPfSaH4cBfel5aru
	 FoeqaVrZrHr5hgvullV8bzdZ0eWZcZnhFvUPagAEXF19bwK9sE902nJZgMTXdYx3F9Z/G
	 bsc6hBKzBu8QKPvRupe3Nh5CjakM6BX49ifN4eu0Jkke3FB9skMILLvgUOpm3UUACRPmO
	 C4H4+dUZYCp05FaHhBaP3oJ7BxZmf0D4Dv3C+nG69tXTmXphXWXoobkfgXu8ReYbebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8wttfTJ05hyOV+ey59mdzc0sZlF5PjSTw3NvHK92yS8=;
	b=XQvmUzisBiD2NacI7EBhww6z26I3SAxhKijQ3I/RpZ/Quh/xWZ59T+iZgTrXjzr/EFxk
	 VpRCliXW0xdOntPb/Doysf/2UPnW/xPfcJxRyegUGq4+iU6Qmf9LS+RtXZ9/ATkyFdcTB
	 FhFD9Z28w8eIYC5boO/j8aKUSP8akzRKFMNV98tK5yIFjlFv0Za8cy1cxQQOK7FwvD5LO
	 XxD30iW+XUgEROWoSvWFUpN3ylezI4peOdVDj1tu6tiKxkyyUQUzW9wUSfDXRN6b5Xaum
	 kNPo0ExtXL2LIZxCfEBVX/j71NtipR8xECdN5ffwO2tU6f17g15YdVQPdBoiW02R+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxR2iePh;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB496606A683
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 21:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB496606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxR2iePh
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1d5710a9e76so1406861c88.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 13:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798578572; x=1799183372; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8wttfTJ05hyOV+ey59mdzc0sZlF5PjSTw3NvHK92yS8=;
        b=QxR2iePhZZMxABOD1zfOp/dXmfl94C/LiA+QqXbeCMZsfRGTEPRQxG4c7M7YvDXOUM
         RkcW96aYVtUyuzTnjvmQcmXWPNbP53umeficbnniKdEoVLVrr0odzFXeQyN8uUWeFP+j
         XXSk/vDvoenNLtkYil9ooaOEuVXQKwn73KEEs7lBs2tzzCOaNpYvoLcHolJ3alCZvk/N
         guo8tmaojfEXXUWn4ZdqxegBnFXx86cF1Ug8so97sUtp0pINd8Npx0VASUEn7Q2HniKF
         /eLd3gZcZ42Z8Pi7QxgweLkssoU3xOyMelp46Rp2F7cg9CcsdG15ozN3lZL8ntBHvlXE
         hssQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578572; x=1799183372;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8wttfTJ05hyOV+ey59mdzc0sZlF5PjSTw3NvHK92yS8=;
        b=Fn5FovNTZxO+f8+ZRVkr9MGYU0Url/joD6RtR0TI0bfTBF3sWAN+kUxeI3R5JRm7Rd
         b0whA7IpogU0qZdQ2dvvwdDFPGqeAmSsO3+CiAQOSt3sIpSnCNYVLrms3hD6wuST/9Jh
         NMdvR3bLuJnNIjxqNaqJywiDdmT1Fjd9t1uYe86Xg9y7Wrp2zfRSTjMffjx2UOXVscIn
         604hP5vc6k1QVH/n1e2fMwYpThUvBy2a5KjoRRwPgjMRZ5n90Nwf6cS1ZRSTbcRRFeil
         MqTkUEfU7BSYdokziUpClZjGAFWya8IVdGrZ9YnhWjdIB4c0ymLYUtzpN1AsFUqIKmGd
         8uNg==
X-Forwarded-Encrypted: i=1; AL+hErGYNJ18cMIx4VpWNTc3xqTt0FmEAnJkVSZPnxGA+VnmMzHnaAHRWB9X55Ed8yLmQ7H2ue0iTYP3rho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvrbmT9H92KYNxMDEBnbkqvaLwLNPMIiguKFxBPiI8AxZLt7G0
	L5xw7Pfn/AzeIizU2iCNwzkwqpyKPBLgG2QPhGYG3oM086ha2mTuMse1cPcnES+FmlLfc1wd2f4
	+vHm0P8U0RN2dkA==
X-Received: from dlgu13-n1.prod.google.com ([2002:a05:701a:cc0d:10b0:1c4:f7b8:8e9e])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:8162:20b0:1b7:743c:39bc with SMTP id a92af1059eb24-1c9b8f0cd0bmr22153188c88.14.1798578571586;
 Tue, 29 Dec 2026 13:09:31 -0800 (PST)
Date: Tue, 29 Dec 2026 13:09:22 -0800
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
Message-ID: <20261229210923.3313101-2-scollyer@google.com>
Subject: [PATCH v3 1/2] platform/chrome: sensorhub: Reset FIFO state on EC_HOST_EVENT_INTERFACE_READY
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
the AP stays running, its 32-bit microsecond timestamp counter restarts
from zero and its sensor FIFO interrupt defaults back to disabled before
emitting EC_HOST_EVENT_INTERFACE_READY. Without resetting the host-side
FIFO timestamp tracking and re-enabling FIFO interrupts, timestamps go
stale and sensor FIFO events stop arriving.

Handle EC_HOST_EVENT_INTERFACE_READY in cros_ec_sensorhub_event() under
sensorhub->cmd_lock:
- Clear overflow_b, filter, future-timestamp statistics, and batch
  spreading fields (preserving batch_state[].newest_sensor_event so AP
  timestamp monotonicity is maintained across the reset), and reset
  CROS_EC_SENSOR_LAST_TS.
- Re-enable the sensor FIFO interrupt via
  cros_ec_sensorhub_ring_fifo_enable_locked() when FIFO interrupts are
  active (tracked via sensorhub->fifo_enabled so a reset during suspend
  does not re-enable interrupts while suspended).
- Handle history_len == 0 and large elapsed gaps before computing
  dy * M_PRECISION in cros_ec_sensor_ring_ts_filter_update() to avoid
  signed 64-bit overflow after >18.3 minutes of AP uptime and stale
  y_offset when the first post-reset IRQ has timestamp 0.
- Hold sensorhub->cmd_lock across FIFO info copy, batch spreading, and
  CROS_EC_SENSOR_LAST_TS updates in cros_ec_sensorhub_ring_handler() so
  concurrent events cannot race with the reset path.
- Set notifier.priority to -1 so cros_ec_ready_event() (priority 0)
  refreshes EC protocol state first, and unregister sensorhub->notifier
  before disabling the FIFO in cros_ec_sensorhub_ring_remove() so an
  in-flight reset cannot re-enable interrupts during teardown.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 166 ++++++++++++++----
 .../linux/platform_data/cros_ec_sensorhub.h   |   3 +
 2 files changed, 130 insertions(+), 39 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
index a2fe7be96ba7..c166fe1729e5 100644
--- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
+++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
@@ -9,6 +9,7 @@
 #include <linux/device.h>
 #include <linux/iio/iio.h>
 #include <linux/kernel.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/overflow.h>
 #include <linux/platform_data/cros_ec_commands.h>
@@ -117,22 +118,14 @@ void cros_ec_sensorhub_unregister_push_data(struct cros_ec_sensorhub *sensorhub,
 }
 EXPORT_SYMBOL_GPL(cros_ec_sensorhub_unregister_push_data);
 
-/**
- * cros_ec_sensorhub_ring_fifo_enable() - Enable or disable interrupt generation
- *					  for FIFO events.
- * @sensorhub: Sensor Hub object
- * @on: true when events are requested.
- *
- * To be called before sleeping or when no one is listening.
- * Return: 0 on success, or an error when we can not communicate with the EC.
- *
- */
-int cros_ec_sensorhub_ring_fifo_enable(struct cros_ec_sensorhub *sensorhub,
-				       bool on)
+static int
+cros_ec_sensorhub_ring_fifo_enable_locked(struct cros_ec_sensorhub *sensorhub,
+					  bool on)
 {
 	int ret, i;
 
-	mutex_lock(&sensorhub->cmd_lock);
+	lockdep_assert_held(&sensorhub->cmd_lock);
+
 	if (sensorhub->tight_timestamps)
 		for (i = 0; i < sensorhub->sensor_num; i++)
 			sensorhub->batch_state[i].last_len = 0;
@@ -144,7 +137,6 @@ int cros_ec_sensorhub_ring_fifo_enable(struct cros_ec_sensorhub *sensorhub,
 	sensorhub->msg->insize = sizeof(struct ec_response_motion_sense);
 
 	ret = cros_ec_cmd_xfer_status(sensorhub->ec->ec_dev, sensorhub->msg);
-	mutex_unlock(&sensorhub->cmd_lock);
 
 	/* We expect to receive a payload of 4 bytes, ignore. */
 	if (ret > 0)
@@ -164,6 +156,30 @@ int cros_ec_sensorhub_ring_fifo_enable(struct cros_ec_sensorhub *sensorhub,
 	return ret;
 }
 
+/**
+ * cros_ec_sensorhub_ring_fifo_enable() - Enable or disable interrupt generation
+ *					  for FIFO events.
+ * @sensorhub: Sensor Hub object
+ * @on: true when events are requested.
+ *
+ * To be called before sleeping or when no one is listening.
+ * Return: 0 on success, or an error when we can not communicate with the EC.
+ *
+ */
+int cros_ec_sensorhub_ring_fifo_enable(struct cros_ec_sensorhub *sensorhub,
+				       bool on)
+{
+	int ret;
+
+	mutex_lock(&sensorhub->cmd_lock);
+	ret = cros_ec_sensorhub_ring_fifo_enable_locked(sensorhub, on);
+	if (on || !ret)
+		sensorhub->fifo_enabled = on;
+	mutex_unlock(&sensorhub->cmd_lock);
+
+	return ret;
+}
+
 static void cros_ec_sensor_ring_median_swap(s64 *a, s64 *b)
 {
 	s64 tmp = *a;
@@ -297,10 +313,32 @@ cros_ec_sensor_ring_ts_filter_update(struct cros_ec_sensors_ts_filter_state
 	/* y is the offset between AP and EC times, in ns */
 	y = c - b * 1000;
 
+	if (state->history_len == 0) {
+		dx = 0;
+		dy = 0;
+		m = 0;
+		goto seed_history;
+	}
+
 	dx = (state->x_history[0] + state->x_offset) - x;
 	if (dx == 0)
 		return; /* we already have this irq in the history */
 	dy = (state->y_history[0] + state->y_offset) - y;
+
+	/*
+	 * Empty filter if we haven't seen any action in a while or if the EC
+	 * and the AP disagree on the elapsed time (dy, in ns), for instance
+	 * when b was unwrapped to the wrong overflow period after a long gap
+	 * without events. Check before computing dy * M_PRECISION to avoid
+	 * signed 64-bit overflow when dy is large.
+	 */
+	if (-dx > TS_HISTORY_BORED_US ||
+	    abs(dy) > TS_HISTORY_BORED_US * NSEC_PER_USEC) {
+		state->history_len = 0;
+		m = 0;
+		goto seed_history;
+	}
+
 	m = div64_s64(dy * M_PRECISION, dx);
 	/*
 	 * Clamp the slope to the maximum expected clock drift. Interrupt
@@ -323,18 +361,7 @@ cros_ec_sensor_ring_ts_filter_update(struct cros_ec_sensors_ts_filter_state
 			state->history_len = 0;
 	}
 
-	/* Empty filter if we haven't seen any action in a while. */
-	if (-dx > TS_HISTORY_BORED_US)
-		state->history_len = 0;
-
-	/*
-	 * Also empty it if the EC and the AP disagree on the elapsed time
-	 * (dy, in ns), for instance when b was unwrapped to the wrong
-	 * overflow period after a long gap without events.
-	 */
-	if (abs(dy) > TS_HISTORY_BORED_US * NSEC_PER_USEC)
-		state->history_len = 0;
-
+seed_history:
 	/* Move everything over, also update offset to all absolute coords .*/
 	start = min_t(int, state->history_len,
 		      CROS_EC_SENSORHUB_TS_HISTORY_SIZE - 1);
@@ -882,10 +909,15 @@ cros_ec_sensor_ring_spread_add_legacy(struct cros_ec_sensorhub *sensorhub,
  * cros_ec_sensorhub_ring_handler() - The trigger handler function
  *
  * @sensorhub: Sensor Hub object.
+ * @info: FIFO info snapshot from the MKBP sensor FIFO event.
+ * @new_ts: AP timestamp when the FIFO event arrived.
  *
  * Called by the notifier, process the EC sensor FIFO queue.
  */
-static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
+static void
+cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub,
+			       const struct ec_response_motion_sense_fifo_info *info,
+			       ktime_t new_ts)
 {
 	struct ec_response_motion_sense_fifo_info *fifo_info =
 		sensorhub->fifo_info;
@@ -898,6 +930,9 @@ static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
 
 	mutex_lock(&sensorhub->cmd_lock);
 
+	memcpy(fifo_info, info, sizeof(*fifo_info));
+	sensorhub->fifo_timestamp[CROS_EC_SENSOR_NEW_TS] = new_ts;
+
 	/* Get FIFO information if there are lost vectors. */
 	if (fifo_info->total_lost) {
 		int fifo_info_length =
@@ -998,7 +1033,6 @@ static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
 			}
 		}
 	}
-	mutex_unlock(&sensorhub->cmd_lock);
 	last_out = out;
 
 	if (out == sensorhub->ring)
@@ -1042,8 +1076,6 @@ static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
 
 ring_handler_end:
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] = current_timestamp;
-	return;
-
 error:
 	mutex_unlock(&sensorhub->cmd_lock);
 }
@@ -1052,12 +1084,54 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 				   unsigned long queued_during_suspend,
 				   void *_notify)
 {
+	struct ec_response_motion_sense_fifo_info fifo_info;
 	struct cros_ec_sensorhub *sensorhub;
 	struct cros_ec_device *ec_dev;
+	ktime_t new_ts;
 
 	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
 	ec_dev = sensorhub->ec->ec_dev;
 
+	/*
+	 * Reset FIFO timestamp tracking and re-enable FIFO interrupts after an
+	 * in-place sensor hub reset.
+	 */
+	if (cros_ec_get_host_event(ec_dev) &
+	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {
+		int i, ret = 0;
+
+		mutex_lock(&sensorhub->cmd_lock);
+		memset(&sensorhub->overflow_b, 0, sizeof(sensorhub->overflow_b));
+		memset(&sensorhub->filter, 0, sizeof(sensorhub->filter));
+		if (sensorhub->tight_timestamps) {
+			/*
+			 * Reset batch spreading state while preserving
+			 * newest_sensor_event so AP timestamp monotonicity is
+			 * maintained across the reset.
+			 */
+			for (i = 0; i < sensorhub->sensor_num; i++) {
+				sensorhub->batch_state[i].penul_ts = 0;
+				sensorhub->batch_state[i].penul_len = 0;
+				sensorhub->batch_state[i].last_ts = 0;
+				sensorhub->batch_state[i].last_len = 0;
+			}
+		}
+		sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
+			cros_ec_get_time_ns();
+		sensorhub->future_timestamp_count = 0;
+		sensorhub->future_timestamp_total_ns = 0;
+		if (sensorhub->fifo_enabled)
+			ret = cros_ec_sensorhub_ring_fifo_enable_locked(sensorhub,
+									true);
+		mutex_unlock(&sensorhub->cmd_lock);
+
+		if (ret)
+			dev_warn(sensorhub->dev,
+				 "Failed to re-enable FIFO after reset: %d\n",
+				 ret);
+		return NOTIFY_OK;
+	}
+
 	if (ec_dev->event_data.event_type != EC_MKBP_EVENT_SENSOR_FIFO)
 		return NOTIFY_DONE;
 
@@ -1069,11 +1143,9 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 	if (queued_during_suspend)
 		return NOTIFY_OK;
 
-	memcpy(sensorhub->fifo_info, &ec_dev->event_data.data.sensor_fifo.info,
-	       sizeof(*sensorhub->fifo_info));
-	sensorhub->fifo_timestamp[CROS_EC_SENSOR_NEW_TS] =
-		ec_dev->last_event_time;
-	cros_ec_sensorhub_ring_handler(sensorhub);
+	fifo_info = ec_dev->event_data.data.sensor_fifo.info;
+	new_ts = ec_dev->last_event_time;
+	cros_ec_sensorhub_ring_handler(sensorhub, &fifo_info, new_ts);
 
 	return NOTIFY_OK;
 }
@@ -1162,15 +1234,27 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
 		cros_ec_get_time_ns();
 
-	/* Register the notifier that will act as a top half interrupt. */
+	/*
+	 * Register the notifier that will act as a top half interrupt.
+	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
+	 * protocol state before this handler resets and re-enables the FIFO.
+	 */
 	sensorhub->notifier.notifier_call = cros_ec_sensorhub_event;
+	sensorhub->notifier.priority = -1;
 	ret = blocking_notifier_chain_register(&ec->ec_dev->event_notifier,
 					       &sensorhub->notifier);
 	if (ret < 0)
 		return ret;
 
 	/* Start collection samples. */
-	return cros_ec_sensorhub_ring_fifo_enable(sensorhub, true);
+	ret = cros_ec_sensorhub_ring_fifo_enable(sensorhub, true);
+	if (ret < 0) {
+		blocking_notifier_chain_unregister(&ec->ec_dev->event_notifier,
+						   &sensorhub->notifier);
+		return ret;
+	}
+
+	return 0;
 }
 
 void cros_ec_sensorhub_ring_remove(void *arg)
@@ -1178,8 +1262,12 @@ void cros_ec_sensorhub_ring_remove(void *arg)
 	struct cros_ec_sensorhub *sensorhub = arg;
 	struct cros_ec_device *ec_dev = sensorhub->ec->ec_dev;
 
-	/* Disable the ring, prevent EC interrupt to the AP for nothing. */
-	cros_ec_sensorhub_ring_fifo_enable(sensorhub, false);
+	/*
+	 * Unregister the notifier first so no in-flight reset event can
+	 * re-enable FIFO interrupts after we disable them.
+	 */
 	blocking_notifier_chain_unregister(&ec_dev->event_notifier,
 					   &sensorhub->notifier);
+	/* Disable the ring, prevent EC interrupt to the AP for nothing. */
+	cros_ec_sensorhub_ring_fifo_enable(sensorhub, false);
 }
diff --git a/include/linux/platform_data/cros_ec_sensorhub.h b/include/linux/platform_data/cros_ec_sensorhub.h
index 96eaad22bae2..e9ee7934b6c7 100644
--- a/include/linux/platform_data/cros_ec_sensorhub.h
+++ b/include/linux/platform_data/cros_ec_sensorhub.h
@@ -126,6 +126,8 @@ struct cros_ec_sensors_ts_batch_state {
  * @fifo_timestamp: Array for event timestamp and spreading.
  * @fifo_info: Copy of FIFO information coming from the EC.
  * @fifo_size: Size of the ring.
+ * @fifo_enabled: True when FIFO interrupts should be enabled (tracks active
+ *		  state across suspend/resume).
  * @batch_state: Per sensor information of the last batches received.
  * @overflow_b: For handling timestamp overflow for b time (ec interrupts)
  * @filter: Medium fileter structure.
@@ -160,6 +162,7 @@ struct cros_ec_sensorhub {
 	ktime_t fifo_timestamp[CROS_EC_SENSOR_ALL_TS];
 	struct ec_response_motion_sense_fifo_info *fifo_info;
 	int fifo_size;
+	bool fifo_enabled;
 
 	struct cros_ec_sensors_ts_batch_state *batch_state;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

