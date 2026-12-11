Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003057;
	b=iB/qA7aJcJ1+4r/LKbl7RXMNcBcOCZ159b8cQ7urR/20rXEDRSf75uGfcAmlqTj8Dy7T
	 sEFuvzyguHk3pMv3a+dDB3SBs+nDKRZVuAyWmsjfydZGtJ3+HjbgPQszNLTOmwI2viCL9
	 M0ygS2yqvafypoxumZb2iifLEFtyi1AJXfWZlvlvkgkZJf9rBfVnNiimTbCQVtjPfr1FD
	 +Occ1+WynaPeUqRzq0Wg8f0sRCWRq4xMqhTIzix1aLLAyKMUQgGRfYIIkHPH83SMwP8XI
	 3LsAkAxtUZrZkRk3ZJlBDTSPlFMyFV4EYFBMkXNO9nR4bgwY5Y80dMQb8mSvMch/uFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H1MEYy3uprpOG7UCwzeRxFE3ZKrd+Ombsb/nJDdtIVY=;
	b=r2N7rKZ0nHer18bLrk1FsofJLYXIHBPZ564lsMCr8Si9aVGsvskh9BoXH9LSk9JeBvt0
	 0rruUvp/TregsoxNJ53jqEu0nL2BHbfGYiUFvN0CfF7MIiv61QKLRX5SVcOPXxCO5iofi
	 oQOQhqSyhaSGqITP5B38vvf3DKAbN37wBqTJ5M5UCYb/rsa6333+qvEn6FrmYFiqojlFd
	 KSkpTy2UlXjxqTFQntu4b0Ph7LLBU48kIiHRcIPaBeOXsdK1TBUgOT4FYxYinmJrHN4Xm
	 SZdKGnGJIJAEHS0z9Ow4X2mENd3c5biJyPVT/FYNxzi+45RC1FMRkF5MrUeOHa/FVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZREK6b+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE50C606A31A;
	Fri, 11 Dec 2026 15:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZREK6b+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA2221F01562;
	Fri, 11 Dec 2026 15:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003056;
	bh=H1MEYy3uprpOG7UCwzeRxFE3ZKrd+Ombsb/nJDdtIVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dZREK6b+D5z029x3G2obTeI2rbR/Qo+RNnIwU6XAGa9nF14bfo2COec44CSCyf4YK
	 gHmkHvsc7S0MjqWDv26+y9OXeeIiobCX9exGRtO/2zE7UuY+1+31+GrE/d/FIIm8bN
	 JPYvk81RKmdADFsEhqyhOntJ3/1OM0WkEFmTimW8Tq5cwPfc33tdnn2sN+QaIqKr7J
	 IA8Wabum9fJcM6yVPdPqG5K08lN5rNY7DkjBP5+ZxnZO4ujtgJyInUrzYaQE0uvASB
	 jURGitQaxeJvF1ScJtp9NwOTg/uCLou+Ge/rNx6/RbCKjhd49dZINqGhpF4M5rQepD
	 mjMtRtQtyftYA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/12] iio: proximity: hx9023s: Wait for async firmware callback on probe failure or remove
Date: Fri, 11 Dec 2026 15:29:16 +0000
Message-ID: <20261211153035.4095032-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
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

hx9023s_probe() passes devm-managed data to request_firmware_nowait()
without synchronising with hx9023s_cfg_update() on subsequent probe
failures or device removal.  If probe fails or the device unbinds while
firmware loading is still pending, hx9023s_cfg_update() dereferences
freed data and regmap.

Add a completion signalled on every exit path of hx9023s_cfg_update()
and wait on it via devm_add_action_or_reset().

Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file parsing functionality")
Closes: https://sashiko.dev/#/bug/linux-fab76b8c-543d-4995-a9b2-515c1ccb942b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/proximity/hx9023s.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 4731d646c8e6..de2441feafe4 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -12,6 +12,7 @@
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/cleanup.h>
+#include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/errno.h>
 #include <linux/firmware.h>
@@ -135,6 +136,7 @@ struct hx9023s_ch_data {
 struct hx9023s_data {
 	struct iio_trigger *trig;
 	struct regmap *regmap;
+	struct completion fw_done;
 	unsigned long chan_prox_stat;
 	unsigned long chan_read;
 	unsigned long chan_event;
@@ -1073,19 +1075,29 @@ static void hx9023s_cfg_update(const struct firmware *fw, void *context)
 	if (ret)
 		dev_err(dev, "regcache sync failed\n");
 
-	return;
+	goto out;
 
 no_fw:
 	ret = regmap_multi_reg_write(data->regmap, hx9023s_reg_init_list,
 				     ARRAY_SIZE(hx9023s_reg_init_list));
 	if (ret) {
 		dev_err(dev, "Error loading default configuration\n");
-		return;
+		goto out;
 	}
 
 	ret = regcache_sync(data->regmap);
 	if (ret)
 		dev_err(dev, "regcache sync failed\n");
+
+out:
+	complete_all(&data->fw_done);
+}
+
+static void hx9023s_wait_fw(void *context)
+{
+	struct hx9023s_data *data = context;
+
+	wait_for_completion(&data->fw_done);
 }
 
 static int hx9023s_probe(struct i2c_client *client)
@@ -1131,6 +1143,7 @@ static int hx9023s_probe(struct i2c_client *client)
 	if (ret)
 		return dev_err_probe(dev, ret, "channel config failed\n");
 
+	init_completion(&data->fw_done);
 	fw_name = "hx9023s.bin";
 	device_property_read_string(dev, "firmware-name", &fw_name);
 	ret = request_firmware_nowait(THIS_MODULE, true, fw_name, dev,
@@ -1138,6 +1151,10 @@ static int hx9023s_probe(struct i2c_client *client)
 	if (ret)
 		return dev_err_probe(dev, ret, "reg config failed\n");
 
+	ret = devm_add_action_or_reset(dev, hx9023s_wait_fw, data);
+	if (ret)
+		return ret;
+
 	if (client->irq) {
 		data->trig = devm_iio_trigger_alloc(dev, "%s-dev%d",
 						    indio_dev->name,
-- 
2.56.1.987.g2ec0ab4260-goog

