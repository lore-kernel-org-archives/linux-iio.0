Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885116;
	b=uuCN690nnS5XSpSl4xMWrmdA6NGkCHLRQdP34/GA+y7he109MtOnMBFo0SVPyLEQoymO
	 Gt1RxKaTW81RqFFLj1+m1Mw+AbA9q7e1taDI+2FNVtMCBv7HjerurLC0+jiyOl+e0wNiw
	 2ddWdWXkzcvk1VHXfm/owarWlmxHWogeS5fL4QXytQr79lSymxvADqnRV8ABsAbfu9IvF
	 tI7KwCBqGuUBHhYLXF44p9yftbKTDpROeGzY3maB0Ufmp7/V6NX0706vBZedjFskOYa+K
	 1ii4EY7Y1M0cD8NJdbfB1Nu42Zt8uqm9zyfoEzc7umZU6c2tpTXHIo4L6fwX2RaHSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885116;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=szxFXrjuUITGAftjUTHz0/11KilBrRqJAZwJxfFqihA=;
	b=zTTNPzWx5lmcJ8qCq0yS+t+riaFsesRI971Lh+4MloZnfo6HI5TVXMkxanDY+jr+7Gum
	 PirPrj3t3CdLeF/jQs7XdPmCdFtyDu1H+PHaL3zxeGWQ8CEG+vJr2S6+81zRRUiERjjnG
	 snvgmdkcCubtGOL6aVt+m5QNttEcIGdZJ1jvslyZ6e4i4+KReiEWxXqgD9uJjN9Is9JjJ
	 Ou3bDV74teapE3n9Leq1oaFAWYl/HDeMSVsq7qFOdFZDAcKHt/No1GCNyI7jBCPJPKf58
	 eB0J/Keepl2oVZINKI3fFYytVuqgaIHU0OeNpdAxSpvWYSG5Q7yUiO702AwwObuGElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qT0C5XUk;
	arc=none smtp.remote-ip=95.215.58.250
Received: from mta1.migadu.com (out-250.mta1.migadu.com [95.215.58.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED76606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 20:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qT0C5XUk
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J0Gs8JrbG0iN1yWzK1YsW2X5rxS1HaZ20V82vLxaH8g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797885113; v=1; x=1798489913;
 b=qT0C5XUkH3HSLR+b0P6+4NzoiqaaK6ltKSRy/yIBA5DmUpzurN29AD9BNzgOPDoVHANW3a3B
 LKJXwpVob0XvzUztjcFc6FvQFvWHiNMoUSSP/4UZI7P0fBZEi8+Wz5JlzU+sAXs7ExoPqYa/lLA
 apc3HmLIal5e7oAESnQT9yr4=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a06223b64a983c84;
	Mon, 21 Dec 2026 20:31:53 +0000
X-Mizu-Trace-ID: a06223b64a983c84
X-Migadu-Flow: FLOW_OUT
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
To: Roan van Dijk <roan@protonic.nl>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: [PATCH] iio: chemical: scd4x: cache measurements to improve performance
Date: Mon, 21 Dec 2026 20:31:36 +0000
Message-ID: <20261221203137.5924-1-vadim.fedorenko@linux.dev>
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
 drivers/iio/chemical/scd4x.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
index 23a326fb62a7..63f5e851017f 100644
--- a/drivers/iio/chemical/scd4x.c
+++ b/drivers/iio/chemical/scd4x.c
@@ -68,6 +68,9 @@ struct scd4x_state {
 	/* maintain access to device, to prevent concurrent reads/writes */
 	struct mutex lock;
 	struct regulator *vdd;
+	/* time of last readings in jiffies */
+	unsigned long readings_jfs;
+	u16 buf[3];
 };
 
 DECLARE_CRC8_TABLE(scd4x_crc8_table);
@@ -317,13 +320,29 @@ static int scd4x_wait_meas_poll(struct scd4x_state *state)
 
 static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
 {
+	unsigned long readings_jfs;
 	int ret;
 
+	readings_jfs = state->readings_jfs;
+
+	if (time_before(readings_jfs + secs_to_jiffies(15))) {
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
+	state->readings_jfs = jiffies;
+	memcpy(buf, state->buf, sizeof(state->buf));
+
+	return 0;
+
 }
 
 static int scd4x_read_channel(struct scd4x_state *state, int chan)
@@ -700,6 +719,8 @@ static int scd4x_probe(struct i2c_client *client)
 	mutex_init(&state->lock);
 	state->client = client;
 	crc8_populate_msb(scd4x_crc8_table, SCD4X_CRC8_POLYNOMIAL);
+	state->readings_jfs = 0;
+	memset(state->buf, 0, sizeof(state->buf));
 
 	indio_dev->info = &scd4x_info;
 	indio_dev->name = client->name;
-- 
2.43.0

