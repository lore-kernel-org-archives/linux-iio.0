Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068703;
	b=XUtI2DRikKKpj62ub26XWWhiVDDILLFcagzGhcnBXCpHaq36aBsUCDh+kZs5+6wzbpsv
	 YOtueHcX5HBpl4W/Q7mrJ1eDlUDmsTBsB137evL+mxuNPJM9UtNSuYK4nZEsqr7YV4wFu
	 sCiq7uHiOr2rvMbqgifsbeXHyzOfles7/Eonl4Tt20oeW7DeXJx0bPs1B6GDhZLHyKdCB
	 COeXozGCS4PhwSYi4trI0w3G+UXOA01dWtH+OcDAhdMV1/f/auUrFwuwLAt8HQoYrH6cj
	 HZcHXpmMHPF4HLF2AXxSHDltXloI4sIu/n80HPZdZj24ls+hshdl7S5cQYEyh13WVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2T/3kGBmdeojhTwVBkDkvzvOHB7B/+yqvvVB4frj3ZU=;
	b=iQfIJac8HHOMs8LIgzdDCBEtj3wXRZFPKNOcQ0mC8MDrzFHc/c5MYLlI4ltOrXtNEfkB
	 R1WX2cMsVTK89bne8z1yxUo7w80cbT1EbOh/Sks7dJinPTSQHW7GCbjI0tYUa+NFgqqxY
	 y2exqH+2oymV4hv0InRJskm/49PQ47PhP+U8ISE00TIvhHPPH9xz+Hrad913xrvJxtuY5
	 dqA4dI70KIpGc8fTowD1/c0wpVLpO2iCYp2HANd4O/eDoPzRxw04hmA2v+B/cC2v3BPru
	 eZgnTH1Ae9ABnAnEeiukW8bIh9Q8+KWa7eP1xUQ64F9C5ovPkN8KiuCOHld6PJs9ovA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xUcmGYVK;
	arc=none smtp.remote-ip=91.218.175.230
Received: from out-230.mta0.migadu.com (out-230.mta0.migadu.com [91.218.175.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5C0606A31A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 23:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xUcmGYVK
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MYD93ItAeqW6U2kNM5wFB0/GNCE++sQCBmdxjiqIICQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798068700; v=1; x=1798673500;
 b=xUcmGYVKxUEgRgLMj+IsCSKj0haiN91oCPh033ZJcry0nEAkyIeFIz8FME8wTlLnBu2CjuQB
 /1swOr95/igNA0Fa+FU7wcJrkls7DGJJ0SwawmwAaX+ie9S7mKDZ9nQeLqqRJH+ZS0waqpeQkIJ
 NC1jpspErZIl4DRTzSXwMD4s=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cfd4edf7edb56df9;
	Wed, 23 Dec 2026 23:31:40 +0000
X-Mizu-Trace-ID: cfd4edf7edb56df9
X-Migadu-Flow: FLOW_OUT
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
To: Roan van Dijk <roan@protonic.nl>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: [PATCH v2] iio: chemical: scd4x: cache measurements to improve performance
Date: Wed, 23 Dec 2026 23:31:29 +0000
Message-ID: <20261223233130.309793-1-vadim.fedorenko@linux.dev>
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

Cache all values for 15 seconds to avoid extensive readings. The basic
usecase is to report last measurements to sequential reads of channels.

Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
---
 drivers/iio/chemical/scd4x.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

v1 -> v2:
* change jiffies to ktime_t boot time to avoid stale data readings after
  suspend/resume and empty reading right after boot on 32 bit platforms.
  Based on review from Sashiko.
* explicitly invalidate cache on every CMD_STOP_MEAS/CMD_START_MEAS and
  on every interrupt trigger
---
diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
index 23a326fb62a7..b8265d8b6ab8 100644
--- a/drivers/iio/chemical/scd4x.c
+++ b/drivers/iio/chemical/scd4x.c
@@ -28,6 +28,7 @@
 #include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
+#include <linux/timekeeping.h>
 
 #define SCD4X_CRC8_POLYNOMIAL 0x31
 #define SCD4X_TIMEOUT_ERR 1000
@@ -68,6 +69,9 @@ struct scd4x_state {
 	/* maintain access to device, to prevent concurrent reads/writes */
 	struct mutex lock;
 	struct regulator *vdd;
+	/* time of last readings in jiffies */
+	ktime_t readings_time;
+	u16 buf[3];
 };
 
 DECLARE_CRC8_TABLE(scd4x_crc8_table);
@@ -114,6 +118,9 @@ static int scd4x_send_command(struct scd4x_state *state, enum scd4x_cmd cmd)
 
 		/* execution time for stopping measurement */
 		msleep_interruptible(500);
+	} else {
+		/* invalidate cached values on stop/start measurements */
+		state->readings_time = ns_to_ktime(0);
 	}
 
 	put_unaligned_be16(cmd, buf);
@@ -317,13 +324,29 @@ static int scd4x_wait_meas_poll(struct scd4x_state *state)
 
 static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
 {
+	ktime_t readings_stale;
 	int ret;
 
+	readings_stale = ktime_add_ms(state->readings_time, 15000);
+	if (ktime_before(readings_stale, ktime_get_boottime()) &&
+	    ktime_after(ktime_get_boottime(), ms_to_ktime(15000))) {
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
+	memcpy(buf, state->buf, sizeof(state->buf));
+
+	return 0;
+
 }
 
 static int scd4x_read_channel(struct scd4x_state *state, int chan)
@@ -672,6 +695,7 @@ static irqreturn_t scd4x_trigger_handler(int irq, void *p)
 	int ret;
 
 	mutex_lock(&state->lock);
+	state->readings_time = ns_to_ktime(0);
 	ret = scd4x_read_poll(state, scan.data);
 	mutex_unlock(&state->lock);
 	if (ret)
-- 
2.43.0

