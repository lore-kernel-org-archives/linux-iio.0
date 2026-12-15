Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372895;
	b=d8dL4eW6TAkiXIRY096WoT8EsYVsOwpBb0Gnf1lg+cR6mIm0ndHUPIm/i/xsmdpioRN3
	 nw+RUtEYBMTYenKC0BEcgEfxEqQjOr4PB7aL8iMWFBihaAOnsjDZrvHuTrnOteBQSLyGc
	 EOy7fLzKtrW7srJIlOwqCqFlSiYJgFQVtE6jKi5uIFvSlj3NWFP0Hx9MjLuwFmjbPoM1E
	 2svOW1zTH/Krmp7c/NMrP6XcOcSAwk/EijpvmXIUe1JEMx9mYHzCJJecGbPtu6nbDZzSv
	 bobgS5eTzJQ6byllDg3MLRroZLY6VNzOCOYj+F9269QilhZzitwM4043TOmhIpx6MmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372895;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HW5uCMNllycE/tOQQVy3sK8uwmXIYCekoyx1ekztBJY=;
	b=1k6fqecIJopU4UijWijiinB6Z/MaefPMSodXF6wj0fVi1trraoc6feck3D9shkC0+fjV
	 yx1hewtVDxo7SxiX9GwJCLzIpjJA6tQxc1XL3nteMQ4oUnbMnfO553+lcBucOlHKN5jXX
	 7T/hQ8/IoXNnrcv8BTWQNVhQcrTjZvby2m7TvEvqlrg+OYV2pMYenGI2YQpqidAYEPaq1
	 J8E+CutDI6jtZvErqAHJacxAp31viPVhnQJqWHdNLev06mn3uKF+/gWxXxzVZG/8sHU+p
	 wzGTsfH/Ta6BtqPekjTZ7AatD41IPP83Ik95IOBU0iYNiQqFPZxKSQyeFVGS+wHDPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GFS6WKpB;
	arc=none smtp.remote-ip=91.218.175.26
Received: from mta0.migadu.com (out-26.mta0.migadu.com [91.218.175.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EC2606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 22:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GFS6WKpB
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FoEkkySRdemCNvlgskkcKEXlUBMmEdJvayZAXywPm6c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797372893; v=1; x=1797977693;
 b=GFS6WKpB7SqEhxO9Rn17b8lUoeOuTZlU80kHFJdCVkeFJkWAobGkfs0SP0taaQt+h/Fjjoq/
 ecWni6jz1jwuIqPG7GEjzwSo7FeCz3hzwpga09Npv5YcBLajp+rcGFuoWhud0KoxiRBq9Dk4c2n
 fyoNCKMEHAgwSXMDfSDGDWpQ=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 098d2b8052ce5099;
	Tue, 15 Dec 2026 22:14:53 +0000
X-Mizu-Trace-ID: 098d2b8052ce5099
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Wed, 16 Dec 2026 04:14:09 +0600
Subject: [PATCH RFC 3/4] iio: accel: bma180: use mount matrix helpers from
 core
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
Message-Id: <20261216-rfc-iio-core-mount-matrix-v1-3-6401b319bd8e@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
In-Reply-To: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797372881; l=2184;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=FoEkkySRdemCNvlgskkcKEXlUBMmEdJvayZAXywPm6c=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QIUImwLcdBTKUQF6oqqGmaZci4E0s3QaiI16eT2uAJjHUB9Y7sfaAHs5GcFAVb44A9Yd/3mEVEq
 lL1+PtJGRFQ8=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

Use the mount matrix helpers from iio core
and remove the driver-specific orientation member
and mount matrix getter.

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/accel/bma180.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/drivers/iio/accel/bma180.c b/drivers/iio/accel/bma180.c
index fb10e5c2897c..780be5dc4d65 100644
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
@@ -642,14 +632,14 @@ static const struct iio_enum bma180_power_mode_enum = {
 };
 
 static const struct iio_chan_spec_ext_info bma023_ext_info[] = {
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, bma180_accel_get_mount_matrix),
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, iio_get_mount_matrix),
 	{ }
 };
 
 static const struct iio_chan_spec_ext_info bma180_ext_info[] = {
 	IIO_ENUM("power_mode", IIO_SHARED_BY_TYPE, &bma180_power_mode_enum),
 	IIO_ENUM_AVAILABLE("power_mode", IIO_SHARED_BY_TYPE, &bma180_power_mode_enum),
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, bma180_accel_get_mount_matrix),
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, iio_get_mount_matrix),
 	{ }
 };
 
@@ -931,7 +921,7 @@ static int bma180_probe(struct i2c_client *client)
 	data->client = client;
 	data->part_info = i2c_get_match_data(client);
 
-	ret = iio_read_mount_matrix(dev, &data->orientation);
+	ret = iio_register_mount_matrix_from_fw(dev, indio_dev, NULL);
 	if (ret)
 		return ret;
 

-- 
2.56.1

