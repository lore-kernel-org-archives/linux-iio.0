Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622776;
	b=NLjeWh7RqfHGvdUdx0s3S21ybN3SPfyQmN8aT2kOaH1oRJgiTeAxDFIc2me3d7/b8/2v
	 7pxbeq3YtZjizWs2hPh2Mnd+JvmwWdJPs8iYc2B/Ro8c2cHATaH++PUC+imJ9rifaeary
	 Cf05gvvbV2zIYOoIDMdpQTHairlPsMOSQ/MjTI3x0VRXUgSX09fnN2YqwHNECrhZyqnrF
	 225gpU2UHxyQbFod6bB1QGTuVQ+842rLF51nfWMnJDujHHDLZRpfmjx61P2/t7rqqRM8d
	 RHWKHpiGuLoJ+jI5qMKq9VCY6bBx33nY5SQq5+PP7T+7/bEsd3lviCmD68/lOxhgnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=edAt8nD8Y9bwlKT1DX4T9korvVtYt5M1LxnOnqB8Gjk=;
	b=HDsdE4mtMcgmTVT1eB8/yzSwuFjQ7g3371JfI9s39zIHwXd++FpcxcitgXE03br4H2a1
	 XjKue93dTJJNclMCCXCXtaeiLL13gD79x24C6rakCJviVZNEWekpvHxq4BSLt1iLyYAGm
	 BeVkyZseiSLI7bfO3YM7T7EBF06UXAWxy3ZTnWD/uJxAb6aEysMIlZSiJ/u9cZaNptf87
	 gqRRI9C6bXldbajBjZ8Qh1+mhO9tGPgu1w9OzuYInn5JBNuLo/9BBHkPgfAaYWp/8DH5L
	 HOFRJex4moHM0b9fy2mxmSv7js74pnkyVGs/88H4MDeaQBLnjD00eE7AHPqQP/j/H5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzPi9Z6r;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF95606A683
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF95606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzPi9Z6r
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d6231bbce7so1938894c88.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622775; x=1799227575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edAt8nD8Y9bwlKT1DX4T9korvVtYt5M1LxnOnqB8Gjk=;
        b=KzPi9Z6rA/NzSNQdcKgx/APGXA6MSIvOTTZAKV9rbN4eSDXNXahZ3ZP6SjgoJCxvV2
         RKuQXdn27kMx8GmP3hz7NHN0IFCfDDizgkpyLbdHx9qcEAcHasBywK8WHVHeZYkolLxH
         XeLwhm50zeyavFt91QBL4JMcSvER4AFPciR2WBY8wObg6yNoIda+H1vSGqaUFlx4aVLF
         ZRfuX6jOGP2MOTmrwLbQC0E50+5Fb3YIeiPFbBWQPEHZdeZ1eBrU64b360ULYg0ezd4j
         w1FN0gT7EFXsQJhjnqJH8PF8JVALQwDq/SqvhOQkLPMbF4teVDWVxMSFGr6eKUPafNuD
         olHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622775; x=1799227575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=edAt8nD8Y9bwlKT1DX4T9korvVtYt5M1LxnOnqB8Gjk=;
        b=KJp7qnyqwTjZ00GovK1gGFyp2IN8MQgSQ6lcIccOBIKVGoC0+ll9dHHHBy/UUGRpaJ
         YpSzwL9yFgKfpVXRvJArzX2rWkM9OlZD9uF3uZgYPpQspVzl68vRhpEkI66WL7HoGpHw
         NpECdwiA921RSIRjr9P3vA825D+K1yIjTCIwr1WmJ6w5BfFECHxiUiXGvEkt+wg0TzRH
         ct9dmJCpT3Ne2UqTxAIQmjwRub0X3ikZxjjrtplLjl1WxPuxCeDrYxJb0uNM67mraNL/
         s+veMLh6Oin3cDpVl+naUC6yLyl+571PAcMQTXGDb5fRAZHsz3k7soiwJUPAZJRIDMLw
         ZXeA==
X-Forwarded-Encrypted: i=1; AL+hErH6UFo4jm0vJ0sEtIm+uNTASFCiXl+oltA3HHkbI29FRfaQDO43AGrPpkr9+j+d2hpT7krKD/+CQsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJQ8oGv+h3hlrKpnYzYuI6cC0vybo1fjrQ9FburbuTbz3PYh3Z
	8/H2XwGHJKz526imXw2ETl5vuhz7gDJ4A9ntRkr76fHknG+ftGf8iKDTQgpsWCo9hh8=
X-Gm-Gg: AZFdTZeT6D8XFKdWUz2s5zl5krRioNZlkhs0+U/c4nN+odLBcJeaD0i4CbYoDs1YjWT
	kgVvEo2Su/h51oNOfVqYFY6xhxwUOqjh7jhQx7MJArXqfFjaduJQ9GAk9K7uNg6ptHWDMnXBUen
	ji2cBuXfKkaAa+yT69mpFxMUI/7GNICxU9SyoDlow/+V93vo9aGCCp7V6cLGuvkMrbfK9RZXpB9
	8RkUb46u0XdxKmwBlTGEtB28+LvIOyuqGIZoSQbOXCVLY8WZCv4HzM3pTV4y/W5rPVfx69d6du7
	5U2oLg0VkO94QaNagQFqDU5FHXDclHXj8bZR8ghpYuYlQhfGGebaaFVXdPMyIxaGY24mefUAaLA
	dqxRgdcBvJ9sg2LLKiEGMyArCFxHhM6C0xc4eGhRJXsH3M5uOxunrWouNEHFKNVS+wmChob8bCP
	cxVm8PMaTPVkUl+21tyDOihEnpAi23J9GazP35IoR0dwpo9Ur1Gxkc2ABeTd7jZGqWXM+fdGpP4
	vhQ2WSPEH6iArdPz20sm+mZoUpXRvYql3cZUS+9POpDhvufs6Yyz+bg4l+24fSERAc01w39MyXi
	eaBKsyAGdpUMcB0fiHBnkCr6WQMeSUpT1ZPxMRQV6183qcUdJu5djNDT3Px0e92J7LsFPMniY8s
	OVPCH9wjFbtahK4NOZYnde3MkAUjksWA0YOkv6taWdWf98/3ybeYh/vaD1yGlN7PkBIAigS3iLL
	TkWQYi5fzVeAkZ7HXqS0lYUcaKpgnQJg27LRZPtS0/
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr39211593eec.7.1798622774703;
        Wed, 30 Dec 2026 01:26:14 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.26.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:14 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>
Subject: [PATCH v5 3/3] iio: accel: bmc150: use guard(mutex) for mutex handling
Date: Wed, 30 Dec 2026 06:20:48 -0300
Message-ID: <20261230092048.59286-4-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092048.59286-1-grondon@gmail.com>
References: <20261230092048.59286-1-grondon@gmail.com>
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

Replace manual mutex_lock()/mutex_unlock() pairs with guard(mutex) from
cleanup.h in the functions where the critical section covers the whole
function body. This simplifies the error paths by removing the explicit
unlock calls before returning.

bmc150_accel_trigger_handler() is left untouched, as its lock scope is
expected to change with the DMA-safety rework of the scan buffer. The
remaining open-coded sites either cover part of a function or unlock
through a goto label, and can be converted separately.

Reviewed-by: Stepan Ionichev <sozdayvek@gmail.com>
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/bmc150-accel-core.c | 67 ++++++++-------------------
 1 file changed, 20 insertions(+), 47 deletions(-)

diff --git a/drivers/iio/accel/bmc150-accel-core.c b/drivers/iio/accel/bmc150-accel-core.c
index 91642c4..d2a0e46 100644
--- a/drivers/iio/accel/bmc150-accel-core.c
+++ b/drivers/iio/accel/bmc150-accel-core.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/i2c.h>
 #include <linux/iio/buffer.h>
@@ -600,18 +601,15 @@ static int bmc150_accel_get_temp(struct bmc150_accel_data *data, int *val)
 	int ret;
 	unsigned int value;
 
-	mutex_lock(&data->mutex);
+	guard(mutex)(&data->mutex);
 
 	ret = regmap_read(data->regmap, BMC150_ACCEL_REG_TEMP, &value);
 	if (ret < 0) {
 		dev_err(dev, "Error reading reg_temp\n");
-		mutex_unlock(&data->mutex);
 		return ret;
 	}
 	*val = sign_extend32(value, 7);
 
-	mutex_unlock(&data->mutex);
-
 	return IIO_VAL_INT;
 }
 
@@ -624,25 +622,22 @@ static int bmc150_accel_get_axis(struct bmc150_accel_data *data,
 	int axis = chan->scan_index;
 	__le16 raw_val;
 
-	mutex_lock(&data->mutex);
+	guard(mutex)(&data->mutex);
+
 	ret = bmc150_accel_set_power_state(data, true);
-	if (ret < 0) {
-		mutex_unlock(&data->mutex);
+	if (ret < 0)
 		return ret;
-	}
 
 	ret = regmap_bulk_read(data->regmap, BMC150_ACCEL_AXIS_TO_REG(axis),
 			       &raw_val, sizeof(raw_val));
 	if (ret < 0) {
 		dev_err(dev, "Error reading axis %d\n", axis);
 		bmc150_accel_set_power_state(data, false);
-		mutex_unlock(&data->mutex);
 		return ret;
 	}
 	*val = sign_extend32(le16_to_cpu(raw_val) >> chan->scan_type.shift,
 			     chan->scan_type.realbits - 1);
 	ret = bmc150_accel_set_power_state(data, false);
-	mutex_unlock(&data->mutex);
 	if (ret < 0)
 		return ret;
 
@@ -807,22 +802,17 @@ static int bmc150_accel_write_event_config(struct iio_dev *indio_dev,
 	struct bmc150_accel_data *data = iio_priv(indio_dev);
 	int ret;
 
-	mutex_lock(&data->mutex);
+	guard(mutex)(&data->mutex);
 
-	if (state == data->ev_enable_state) {
-		mutex_unlock(&data->mutex);
+	if (state == data->ev_enable_state)
 		return 0;
-	}
 
 	ret = bmc150_accel_set_interrupt(data, BMC150_ACCEL_INT_ANY_MOTION,
 					 state);
-	if (ret < 0) {
-		mutex_unlock(&data->mutex);
+	if (ret < 0)
 		return ret;
-	}
 
 	data->ev_enable_state = state;
-	mutex_unlock(&data->mutex);
 
 	return 0;
 }
@@ -847,13 +837,10 @@ static ssize_t bmc150_accel_get_fifo_watermark(struct device *dev,
 {
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct bmc150_accel_data *data = iio_priv(indio_dev);
-	int wm;
 
-	mutex_lock(&data->mutex);
-	wm = data->watermark;
-	mutex_unlock(&data->mutex);
+	guard(mutex)(&data->mutex);
 
-	return sysfs_emit(buf, "%d\n", wm);
+	return sysfs_emit(buf, "%d\n", data->watermark);
 }
 
 static ssize_t bmc150_accel_get_fifo_state(struct device *dev,
@@ -862,13 +849,10 @@ static ssize_t bmc150_accel_get_fifo_state(struct device *dev,
 {
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct bmc150_accel_data *data = iio_priv(indio_dev);
-	bool state;
 
-	mutex_lock(&data->mutex);
-	state = data->fifo_mode;
-	mutex_unlock(&data->mutex);
+	guard(mutex)(&data->mutex);
 
-	return sysfs_emit(buf, "%d\n", state);
+	return sysfs_emit(buf, "%d\n", data->fifo_mode ? 1 : 0);
 }
 
 static const struct iio_mount_matrix *
@@ -908,9 +892,9 @@ static int bmc150_accel_set_watermark(struct iio_dev *indio_dev, unsigned val)
 	if (val > BMC150_ACCEL_FIFO_LENGTH)
 		val = BMC150_ACCEL_FIFO_LENGTH;
 
-	mutex_lock(&data->mutex);
+	guard(mutex)(&data->mutex);
+
 	data->watermark = val;
-	mutex_unlock(&data->mutex);
 
 	return 0;
 }
@@ -1027,13 +1011,10 @@ static int __bmc150_accel_fifo_flush(struct iio_dev *indio_dev,
 static int bmc150_accel_fifo_flush(struct iio_dev *indio_dev, unsigned samples)
 {
 	struct bmc150_accel_data *data = iio_priv(indio_dev);
-	int ret;
 
-	mutex_lock(&data->mutex);
-	ret = __bmc150_accel_fifo_flush(indio_dev, samples, false);
-	mutex_unlock(&data->mutex);
+	guard(mutex)(&data->mutex);
 
-	return ret;
+	return __bmc150_accel_fifo_flush(indio_dev, samples, false);
 }
 
 static IIO_CONST_ATTR_SAMP_FREQ_AVAIL(
@@ -1236,31 +1217,23 @@ static int bmc150_accel_trigger_set_state(struct iio_trigger *trig,
 	struct bmc150_accel_data *data = t->data;
 	int ret;
 
-	mutex_lock(&data->mutex);
+	guard(mutex)(&data->mutex);
 
-	if (t->enabled == state) {
-		mutex_unlock(&data->mutex);
+	if (t->enabled == state)
 		return 0;
-	}
 
 	if (t->setup) {
 		ret = t->setup(t, state);
-		if (ret < 0) {
-			mutex_unlock(&data->mutex);
+		if (ret < 0)
 			return ret;
-		}
 	}
 
 	ret = bmc150_accel_set_interrupt(data, t->intr, state);
-	if (ret < 0) {
-		mutex_unlock(&data->mutex);
+	if (ret < 0)
 		return ret;
-	}
 
 	t->enabled = state;
 
-	mutex_unlock(&data->mutex);
-
 	return ret;
 }
 
-- 
2.56.1

