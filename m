Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755755;
	b=kapIiGQiP3UUWvzELD1Zx8YT3oTmykgw4sWKgej201VP6nskF0uXjJ5sasm7B48qbOCy
	 uFckLTKiyuR51TiAk0/vab89jzGbg6BxnYUSO0uC/mY6GoDIrLLmD48OymadkHd4HqgMK
	 6hWdqSIigF6b+hrjlpxyopSARrqK9DA0jSS13z9NrWS4IyYrkS8U4UfVAPZomrotx+iMC
	 0v1jc0cpcLK4zAElQPe5ZRsSlMlBQlOp6vUGPNJ+gjKqEObxkSbRXJKFqRRG2GGgEzM3Q
	 MmYxF6awhtWV5jEMIOsab8BBHhR24GL+g+Iwcm4DJMmasAhwwFoFMvBLq2ADC9GfWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755755;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kX+fWZ7wt33UAZCerQ1q0+K/QAcExv7PU0z7RnoZ2mY=;
	b=Yjd6e3Kj78Y+if9q1PBVYO4WXHaqCETXLNIf+wKUEyQxT8Xj0uSOoWZvBNDwts7W6drt
	 Ag5ZwUQINGdtSTXEtz/a/HbFi3qv71ntSy9UIS+AQHHQLNVMljnsQAxOhZqDLLMzkiI2u
	 abVZeyEdHt5Gm5mW1pOCBOh+AENbWLGotRqIN2WoYPlFkLLAAjAeCUr7N0AYWdVICYeZ5
	 /kJsJHBHZOBKm8A7Oc9pfCS9Ak/aafw7JlHp1Ko0ol0DPl35pOLXZuUo8K3nOGnint6jU
	 FeKoL0XYBOK6NTZkeJVRleCAdUeZBsIhUJWzGNwiGfrQK5cvQ+NhQTtVpFaTaO4UU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cuDhWqkY;
	arc=none smtp.remote-ip=91.218.175.121
Received: from out-121.mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F445606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F445606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cuDhWqkY
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=z9JGnNovAIV4iSIhmDB2h9rCt1nqiKIMYhcLoRLYOMo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798755752; v=1; x=1799360552;
 b=cuDhWqkYO6CGY7ToxdAqlyCE8FeEDV8QUdVSTKZiDfx+mrRIpkS2s5jAZOyFQGs21NXYMZU5
 wJspmaet8uwo9sx5k9zGG/weF6s7DWc1JEtBrg0KvdDcWm12AwIAWLIbTLYrZzOCF1DQXII0yz2
 Z4C/7IZDG/76dNBuqfF9gOaA=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5e5b1776d6c4fcc3;
	Thu, 31 Dec 2026 22:22:32 +0000
X-Mizu-Trace-ID: 5e5b1776d6c4fcc3
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Fri, 01 Jan 2027 04:22:22 +0600
Subject: [PATCH RFC v2 3/4] iio: accel: bma180: use mount matrix helpers
 from core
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-rfc-iio-core-mount-matrix-v2-3-64ac5debb4b0@linux.dev>
References: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
In-Reply-To: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 hexin@hexin.host
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798755743; l=2665;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=z9JGnNovAIV4iSIhmDB2h9rCt1nqiKIMYhcLoRLYOMo=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QP2YvxMWH2Lr+ZrOq7jHSfInWFAeJ+htxGawhzEdl6Ey8Gp9HyG5WPrStB56teyRZBRGRpoEZ/7
 Z9sIbmCuaZgk=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

Use the mount matrix helpers from iio core
and remove the driver-specific orientation member
and mount matrix getter.

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/accel/bma180.c | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/accel/bma180.c b/drivers/iio/accel/bma180.c
index fb10e5c2897c..6f2508f8f14b 100644
--- a/drivers/iio/accel/bma180.c
+++ b/drivers/iio/accel/bma180.c
@@ -132,7 +132,6 @@ struct bma180_data {
 	struct i2c_client *client;
 	struct iio_trigger *trig;
 	const struct bma180_part_info *part_info;
-	struct iio_mount_matrix orientation;
 	struct mutex mutex;
 	bool sleep_state;
 	int scale;
@@ -625,15 +624,6 @@ static int bma180_set_power_mode(struct iio_dev *indio_dev,
 	return ret;
 }
 
-static const struct iio_mount_matrix *
-bma180_accel_get_mount_matrix(const struct iio_dev *indio_dev,
-				const struct iio_chan_spec *chan)
-{
-	struct bma180_data *data = iio_priv(indio_dev);
-
-	return &data->orientation;
-}
-
 static const struct iio_enum bma180_power_mode_enum = {
 	.items = bma180_power_modes,
 	.num_items = ARRAY_SIZE(bma180_power_modes),
@@ -641,15 +631,9 @@ static const struct iio_enum bma180_power_mode_enum = {
 	.set = bma180_set_power_mode,
 };
 
-static const struct iio_chan_spec_ext_info bma023_ext_info[] = {
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, bma180_accel_get_mount_matrix),
-	{ }
-};
-
 static const struct iio_chan_spec_ext_info bma180_ext_info[] = {
 	IIO_ENUM("power_mode", IIO_SHARED_BY_TYPE, &bma180_power_mode_enum),
 	IIO_ENUM_AVAILABLE("power_mode", IIO_SHARED_BY_TYPE, &bma180_power_mode_enum),
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, bma180_accel_get_mount_matrix),
 	{ }
 };
 
@@ -667,7 +651,6 @@ static const struct iio_chan_spec_ext_info bma180_ext_info[] = {
 		.storagebits = 16,					\
 		.shift = 16 - _bits,					\
 	},								\
-	.ext_info = bma023_ext_info,					\
 }
 
 #define BMA150_TEMP_CHANNEL {						\
@@ -931,7 +914,9 @@ static int bma180_probe(struct i2c_client *client)
 	data->client = client;
 	data->part_info = i2c_get_match_data(client);
 
-	ret = iio_read_mount_matrix(dev, &data->orientation);
+	ret = iio_register_mount_matrix_from_fw_ext(dev, indio_dev, NULL,
+						    IIO_SHARED_BY_DIR, false,
+						    IIO_ACCEL);
 	if (ret)
 		return ret;
 
@@ -1132,3 +1117,4 @@ MODULE_AUTHOR("Kravchenko Oleksandr <x0199363@ti.com>");
 MODULE_AUTHOR("Texas Instruments, Inc.");
 MODULE_DESCRIPTION("Bosch BMA023/BMA1x0/BMA250 triaxial acceleration sensor");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO");

-- 
2.56.1

