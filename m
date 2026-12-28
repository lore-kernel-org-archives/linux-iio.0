Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493609;
	b=k/z2/B72v26EvpkPSAFylmZGI7qxYrYUVtAk4aTNikUEnY/fT/Y3D/cfNmUxxoOkZUoQ
	 xPXdNI4Q4gVmnEDss1CmtYbEa+mNE5aVIlt80Y47i+RkSkXiyClQSelKGjvsIShAJ0e1X
	 aWEQ/M3xFuEERjOd26R6EabxvkBcqDs7lGFXJ/mnv0a3BaJJ16009Ur4J2Wdbrg5RovqI
	 xOKcJFCS22zSWqPsRhnMHqXuM6zfw2ceWZVLfRB3aVknohDEX7DXQteYK2hbhXXxEG81G
	 jUfSfLPDS7uYVWIvJxu6HqC2+DjUJwQXb5GmKWfIpzz6QeLbE/5YfFU7hkMmpmSfztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493609;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d2HUc19CWYBA8Qc7rwiVI4wrJ3Gl534bpwixWV0c1do=;
	b=3o+wx6SzJiQhRnUwtDtL+sFidB5Fv3r1dH3SkANvSpeC8/FQYdrnlvwg4f7iF4ttlJdL
	 vCaFIGJQMFmGTUukwf6nR1nbiLodTsqHnK6UEeuoj3yQhF2AfTufyJz2Lh319jXOTm27q
	 0eabQ1jfijKPeXwfjKKetTQSFqSHc41jZ3eWoxiWu6tsysiGW8twWkyxIzxtvQim7FuNb
	 fxOdRmeCh6HXldBfe4Rq+DLjRr7PlUK/qRYdk9nlKw6mIlM9KHXmyzDbGfhq8UsvNdphj
	 fHM3VsqtPk2PQfpt+4p+wIVWBrCa+nsoPRgv6L90PKBqrnxIeQ1mChzz1ojg927LSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MR0hcqhL;
	arc=none smtp.remote-ip=95.215.58.6
Received: from out-6.mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B47F606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 21:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B47F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MR0hcqhL
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QQiKGSN6PVXHk27Qht5QJRMht7VFrCg9U/nCYoRHjdM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798493606; v=1; x=1799098406;
 b=MR0hcqhLSgxtI1bRRwOSum5T8gAWbPYJzIVtWoDJOHfG0EEA8Y7Iz/jMB4OqYPvjU4rF3cTo
 r0+G9ddcCNJuAfv0LSuEasUoOUn+WbbLbEP/qgQjJO5h9m/gFIAA6SCqYzGECZ+B64F6O5q0Eoo
 O9h98G5QX64si8EYMhgIyBo8=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f7eb4215027e6e58;
	Mon, 28 Dec 2026 21:33:26 +0000
X-Mizu-Trace-ID: f7eb4215027e6e58
X-Migadu-Flow: FLOW_OUT
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
To: Roan van Dijk <roan@protonic.nl>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: [PATCH v3] iio: chemical: scd4x: cache measurements to improve performance
Date: Mon, 28 Dec 2026 21:33:17 +0000
Message-ID: <20261228213317.32187-1-vadim.fedorenko@linux.dev>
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

diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
index 23a326fb62a7..6db8b648d049 100644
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
 
+	readings_stale = state->readings_time ?
+			 ktime_add_ms(state->readings_time, 15000) : 0;
+	if (ktime_after(readings_stale, ktime_get_boottime())) {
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

