Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755753;
	b=jieklMZ4ejiV+lGJkYakbuSXGQ+I432qngNeJ6Ju4SGC7FMWUnWBE20VIXSjp2zpotKA
	 DhhsZ+yN/ZnBDOBDhQDoEPOaoY6EwLVkokcyxu6/b8P8DV8kmdyE2S6YuzsD6Eh9SKaY/
	 wyHWuhkIkgm+NSltInIQTQktOXs8uPSkpXDQkmMO3hdt+MMBRv54DotwVqPnHjuyyIotu
	 TI8QgUz6pBShbKyY8uaY8RxcaNg56FXk4HK80OrvgjmbXUz5X6cv6XosLR50SotorjnEo
	 tcxrO50+oc2S6Fa7A0jA3mqjO6VbZN4o1nOM6XS7OH6hce9sgl9Ue86m3XY27Nh2WNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755753;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dnfG5fIDVbU/YOZbKJsZaxnaGacET0fH9RnXDX14Gz4=;
	b=ZabVYVC/pyEujb0H7GhEojZEB64b2YHuHUASLPRlu+DEhXNh88hg3dHuq6BnBX8PERVz
	 TAA7/N/AV3NBn4nt8JMgYjylLwq9JhBlmYdvbBWpjIBuGe39KrgnOZ6pR6qsIfh3xgqcz
	 3wGJ/YE7MUc0TDrqBj5rLVHbxIgMLQmmm12nSadI78dEd52S8RKdzPGKyA4ptYVPCT8un
	 X64AjhA7ZgKV7jQJj03atuUpGl/ErAvPISvx5xZnTNLnRIiJkHlK8EaSfCp8xuGMd5t9b
	 YEHRXlZ3GnEYyKjmqCIX1Wpm7OslHMozf8Dh50nG+q8/9Hx/SpzHGpNdu+JB+xhonng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OLbc7W7B;
	arc=none smtp.remote-ip=91.218.175.118
Received: from out-118.mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612B4606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OLbc7W7B
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4zg4fYn2ZOWmPlS/IxFu68pkhRU4AfQcgL9jFQ9AHQw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798755750; v=1; x=1799360550;
 b=OLbc7W7BoajU8UvcPZWAbaIApho2yZRrvZ8xijOKibX+2O/v9tmRaKNdIJ2A8eQlNYIlzG7R
 n1xjLhE/HjluMujJIfbe4rq6MmfaT6Hi9Tv71wmzMQik8z+evNXQoG6t9wX/ufhWe4J26JT0Zgn
 RVldmxq1Li9V7LIjwRL4Pp1g=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1e1842b11cdb02f;
	Thu, 31 Dec 2026 22:22:30 +0000
X-Mizu-Trace-ID: e1e1842b11cdb02f
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Fri, 01 Jan 2027 04:22:21 +0600
Subject: [PATCH RFC v2 2/4] iio: magnetometer: mmc5633: use mount matrix
 helpers from core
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
Message-Id: <20270101-rfc-iio-core-mount-matrix-v2-2-64ac5debb4b0@linux.dev>
References: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
In-Reply-To: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 hexin@hexin.host
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798755743; l=2311;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=4zg4fYn2ZOWmPlS/IxFu68pkhRU4AfQcgL9jFQ9AHQw=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QPDwl/mqMuRFMhCM33EMATeVAxTEQCZjqvAbrodrYeqT5aUV1/4gXBpN6QP8ZrYbLcReUdpKMDw
 C6G8j6/k6rA8=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

Use the mount matrix helpers from iio core
and remove the driver-specific orientation member
and mount matrix getter.

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/magnetometer/mmc5633.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 26c99db1a13a..443cd2873061 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -95,7 +95,6 @@ struct mmc5633_data {
 	struct regmap *regmap;
 	struct i3c_device *i3cdev;
 	struct mutex mutex; /* protect to finish one whole measurement */
-	struct iio_mount_matrix orientation;
 };
 
 static int mmc5633_samp_freq[][2] = {
@@ -105,20 +104,6 @@ static int mmc5633_samp_freq[][2] = {
 	{ 6, 600000 },
 };
 
-static const struct iio_mount_matrix *
-mmc5633_get_mount_matrix(const struct iio_dev *indio_dev,
-			 const struct iio_chan_spec *chan)
-{
-	struct mmc5633_data *data = iio_priv(indio_dev);
-
-	return &data->orientation;
-}
-
-static const struct iio_chan_spec_ext_info mmc5633_ext_info[] = {
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, mmc5633_get_mount_matrix),
-	{ }
-};
-
 #define MMC5633_CHANNEL(_axis) { \
 	.type = IIO_MAGN, \
 	.modified = 1, \
@@ -127,7 +112,6 @@ static const struct iio_chan_spec_ext_info mmc5633_ext_info[] = {
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW), \
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 				    BIT(IIO_CHAN_INFO_SCALE), \
-	.ext_info = mmc5633_ext_info, \
 }
 
 static const struct iio_chan_spec mmc5633_channels[] = {
@@ -498,7 +482,9 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
-	ret = iio_read_mount_matrix(dev, &data->orientation);
+	ret = iio_register_mount_matrix_from_fw_ext(dev, indio_dev, NULL,
+						    IIO_SHARED_BY_DIR, false,
+						    IIO_MAGN);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to read mount matrix\n");
 
@@ -618,3 +604,4 @@ module_i3c_i2c_driver(mmc5633_i3c_driver, &mmc5633_i2c_driver)
 MODULE_AUTHOR("Frank Li <Frank.li@nxp.com>");
 MODULE_DESCRIPTION("MEMSIC MMC5633 magnetic sensor driver");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO");

-- 
2.56.1

