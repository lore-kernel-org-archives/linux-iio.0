Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798910775;
	b=Sbn0eWmoeA2Lc7y1ofHZic/CR4nMesjxoIAgpt6i7Nr6ywSRGUwQIeAlIG3Qx9hGIOZi
	 SKgI10hc1SB/wejZ1Hli11MbwfHwwmqsH/e/YI0WCyTRVRM5z0+4+UyUfqE2aQLUbbdaJ
	 xZcnZiRiuy6Ham91pms3L6n3nMvpS4VnXXMW0YjGvt5YJ1H0GDE3I70yLLVd01QHcpNkm
	 bA7y0XjmYuXphhJTzwlfsaMClj7ijUYNbT4C9T/M0CDU6YjQJwTh5Ogius8dEqUFcPFhI
	 t/3UHT5/+CJ2lcRMMIUyVuVA7Di0GQPPaAsF7isovhlMLA+EjsD4B0TD2Ba4cQD13Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z3vf77CRZ64YHeVJ9YqgZV8xe3IXLpKl3pslpcmvjHU=;
	b=g9IAB0HoIkp8XMs5u4qm4mjcnn3GZK5M0C7puJNk/05OZ6/IVQu5C6spmQd9VmiqHxcV
	 JGfk2gi1eXf0fdGXLKiRlnXAU9zzYKQPBDI71TXvsFriFvfFtVSn/nI3pWYHkpaP/qhSH
	 KHCvb+5Yzjv0o5eRLV8nrt2PoAMX8ldwWVpqr7O5Eqv5pUVRn8qhhSGk8m23QolN6iGtD
	 eKP88Ul9uIS7jTldQdpeHakhfnGJx8rxbSe2oRf8OYPiS9prOkTaXKJ+3SlRn1uk9Yg44
	 HMhAo3z81ZmmvP2zGdY27fiyAu2NjqLkNXjVXChpTka//CNwye69ccFnAHiRtqDJWSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJfJqp8N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEE2606A686
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 17:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJfJqp8N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798910775;
	b=uF6a2hBiCkfztuLwwIKDr2XRPnScod2n/XCz+aDz/Mak2l3A9Eg+37WMKNS06om/7Yzy
	 7jTJy7W2xHZdlsaAFV7eRdYOf2PyW//WEMmqYw9HCRSnzNZGmkkLbIUh5S5qcJ23WWvuU
	 ScVlmGUK6HFk+UyTIg948ks9W6/v9+D/8/1LxF76g1iHEZchmWdfdQh/+UnJXzYvZlQq9
	 v6aja9JDL35b//2gAA4WGDSjqAaq+dzA2AnkiikF1+kWB8AWSlHaxOV/tDKeq7QlYXNy1
	 LS2XrqNpHwVDeEnpzpan+6Hwj60Ya6yh8qjZ3zCKcWEhImUXg5Z3FOdZTIRU3A7UKWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z3vf77CRZ64YHeVJ9YqgZV8xe3IXLpKl3pslpcmvjHU=;
	b=K5B2PEJBHRKc4smTzCDyRb7mKcoU2dNB8F0YEB7gUlvixCV6LLZDF85peyExyi0DIAmc
	 UZaME5QMXbrWqZ+KJU7E9K81uazVNfZ3l4s7JgtpFj8iNy/p/4j/CHzZtRRSapz8CDnFA
	 5f3L2dkyWdXwQL90VkREbjjnKTWQ/H5rsbdoQL2FJP79S3ygZgHWuV3tSKDvLoMA/shfZ
	 8oqSg7wJjspTI6GuZl2qJEIwntqasdvQjmMaQmcnRnlMgHqh6YYtqc5oW3gaLGZzWw9Jm
	 wyS9X+DAqSR/W5OsdivYTbWEBm7DA1a4YbtGEhPTv5sKjuVxxX4qT4DhfS/nkvX36JQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A61541F000D0;
	Sat,  2 Jan 2027 17:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798910775;
	bh=Z3vf77CRZ64YHeVJ9YqgZV8xe3IXLpKl3pslpcmvjHU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YJfJqp8Noj89dC2iQe4sWcEtL1R8DMzp7dVQg6PEdlQZfklv6KG4t9SE20daIwT65
	 CpCC9d4URXJiplNtrssQVIpK9WyXXOlBlMv+zxZgq6LJHYMkO3IBBi58nEUrlxPb6e
	 AANsn1bUcc8nkxSucX6KAwAxEtrdnzoKj0cU0FW42hHhaTOp/ExcEa+mTJq60oYr3N
	 sA/0AjqAnfFrtJDr/PWXgpFKsS5Vxlwy7hjZNswhE+NwlqhjS3m7WycGPgCWIk5CHr
	 hFuRsA45mTxvP8oZ57xPluSSkvPAx8AWFsJ4TdNmN3YHcoHRVx+KlMrHV0ukH1+CNN
	 J6VY39TxpMD1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3757C5967D;
	Sat,  2 Jan 2027 17:26:14 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 12:25:50 -0500
Subject: [PATCH 2/3] iio: proximity: srf08: use guard(mutex) and
 scoped_guard() for locking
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
Message-Id: <20270102-iio-guard-mutex-series-v1-2-53fb28228eef@mailum.com>
References: <20270102-iio-guard-mutex-series-v1-0-53fb28228eef@mailum.com>
In-Reply-To: <20270102-iio-guard-mutex-series-v1-0-53fb28228eef@mailum.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Andreas Klinger <ak@it-klinger.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798910767; l=3864;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=NhioDNetfhV5AfJszJtryIi+BW0WXlBIXtrHu+dY854=;
 b=1r2qCOTcpjBeBr1d0FMzF+TGWdAsCHPUFhKa06DwfZWTX3q2GaNQIz0uDBghqUWdkY+/e7C95
 JsLpTiz4VT3DxBgb/UyRStGhyDMKoO5cFfkY/EQZOAu1kbyzjt20S2j
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Replace manual mutex_lock() and mutex_unlock() calls in srf08 with
guard(mutex) and scoped_guard(mutex). Right now, functions like
srf08_read_ranging(), srf08_write_range_mm(), and
srf08_write_sensitivity() have to repeat mutex_unlock() before every
single error return. Switching to guard(mutex) lets the compiler drop the
lock automatically as soon as each function exits, while scoped_guard()
keeps the buffer push in srf08_trigger_handler() neatly wrapped without
jumping over a goto label. This trims repetitive unlock boilerplate and
ensures future edits cannot accidentally return with data->lock still
held. Include linux/cleanup.h and linux/mutex.h explicitly.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/iio/proximity/srf08.c | 27 +++++++++------------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/proximity/srf08.c b/drivers/iio/proximity/srf08.c
index 35eb3fd7e700c42043b55abbf7ff55dd58112111..1fb02f2f2946e7b4acc120d4790862a14d070273 100644
--- a/drivers/iio/proximity/srf08.c
+++ b/drivers/iio/proximity/srf08.c
@@ -12,10 +12,12 @@
  * https://www.robot-electronics.co.uk/htm/srf02tech.htm
  */
 
+#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/i2c.h>
 #include <linux/delay.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/bitops.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
@@ -120,13 +122,12 @@ static int srf08_read_ranging(struct srf08_data *data)
 	int ret, i;
 	int waittime;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	ret = i2c_smbus_write_byte_data(data->client,
 			SRF08_WRITE_COMMAND, SRF08_CMD_RANGING_CM);
 	if (ret < 0) {
 		dev_err(&client->dev, "write command - err: %d\n", ret);
-		mutex_unlock(&data->lock);
 		return ret;
 	}
 
@@ -154,7 +155,6 @@ static int srf08_read_ranging(struct srf08_data *data)
 
 	if (ret >= 255 || ret <= 0) {
 		dev_err(&client->dev, "device not ready\n");
-		mutex_unlock(&data->lock);
 		return -EIO;
 	}
 
@@ -162,13 +162,10 @@ static int srf08_read_ranging(struct srf08_data *data)
 						SRF08_READ_ECHO_1_HIGH);
 	if (ret < 0) {
 		dev_err(&client->dev, "cannot read distance: ret=%d\n", ret);
-		mutex_unlock(&data->lock);
 		return ret;
 	}
 
-	mutex_unlock(&data->lock);
-
-	return ret;
+		return ret;
 }
 
 static irqreturn_t srf08_trigger_handler(int irq, void *p)
@@ -185,7 +182,7 @@ static irqreturn_t srf08_trigger_handler(int irq, void *p)
 	if (scan.chan < 0)
 		goto err;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	iio_push_to_buffers_with_ts(indio_dev, &scan, sizeof(scan),
 				    pf->timestamp);
@@ -268,20 +265,17 @@ static ssize_t srf08_write_range_mm(struct srf08_data *data, unsigned int val)
 
 	regval = ret;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	ret = i2c_smbus_write_byte_data(client, SRF08_WRITE_RANGE, regval);
 	if (ret < 0) {
 		dev_err(&client->dev, "write_range - err: %d\n", ret);
-		mutex_unlock(&data->lock);
 		return ret;
 	}
 
 	data->range_mm = val;
 
-	mutex_unlock(&data->lock);
-
-	return 0;
+		return 0;
 }
 
 static ssize_t srf08_store_range_mm(struct device *dev,
@@ -355,20 +349,17 @@ static ssize_t srf08_write_sensitivity(struct srf08_data *data,
 	if (i >= data->chip_info->num_sensitivity_avail)
 		return -EINVAL;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	ret = i2c_smbus_write_byte_data(client, SRF08_WRITE_MAX_GAIN, regval);
 	if (ret < 0) {
 		dev_err(&client->dev, "write_sensitivity - err: %d\n", ret);
-		mutex_unlock(&data->lock);
 		return ret;
 	}
 
 	data->sensitivity = val;
 
-	mutex_unlock(&data->lock);
-
-	return 0;
+		return 0;
 }
 
 static ssize_t srf08_store_sensitivity(struct device *dev,

-- 
2.47.3


