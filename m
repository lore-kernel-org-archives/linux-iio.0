Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382860;
	b=0zRcwOZYsxNl+ZChJbD9oaaE4Mh8CKGd5Pjjjx2tsBJBQVfS5m+/BPssQrBpE/yPJJIg
	 c9fazH2zpbCfZXib2bqv4GwGSQgjExlukxMe+Z9WUcdFAgrYH8IYyBtgojD2J9rRRfQ64
	 OzMnJ9/XwARTAv+5CbJQwNkS0Vkl8pI810knVdDz+j6xEnSKpsbHzryW6MlrwiX5c2P6J
	 FvPeeiuwoyZqWP+9k18B5W3ViqdSi5XXbhKsbn0W22lZfRu9I9T1oWGUndEKJfGUEx88M
	 44Rckhx9gD7Ik/9knECUqqHzdOJcwFxoTgy0UPWqLoBTw7y/t3ZeP5VuxCJH0QnWgmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382860;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TO+4jAzDBbySra+qc3ZvvSjFmrA06QA4MqfXXWKPkzc=;
	b=vIagmtuKC81P4oDzp+lwoQijqzT7e9OCJkhS+k/xJpBm1TGgUbpaCw2n/+mXvvkLU4lz
	 kJD8XwswCSTMEr2pBZFWyKHGDugtBmKMMAu6pC9HhDpJaOv2twR5PNNp4iu1PtAIUGgMS
	 j2OaRQ+lbhX0z8+QqQBNDoKGRoUkFCF+cK8D8Iu78F+V4+EW/8VG9zMlnaayky/4+Nw44
	 F//RvvMs3juEzMJzySzg/cmqsJCrCILwFmfuHe8IOt1DJhqfOwohiIPIQDYZwHCjgtP6B
	 LRwchGat3L2oVrwkTROW6bgYL/sipJtw9Y3Uk25qnhV2ttcbAzmMWvx4nPYx90jWz9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPojM8fc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67DB606A336
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPojM8fc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382859;
	b=AFeolFKl/HAjh4K7iHlcXtHQO9lnvciP6xsXpg4NgHJ7osUEJCJqVFFeEoHBh8Zh6ZFg
	 FIGPT4hL8Gj1QJDPjvDVq4E9vLzUJ5j70q0mYIawi+JpSLNtidnWOV58JtLTi83bWH3xN
	 8/fu8N7uUoxy4fs7gVvNqHWz684862WBDQ6mLOrZ9AGzAGAliRy3McVHbJZwO4FDVdcuY
	 vVwEYqQK83cPKzf4X/TXJFixb5tC30LcRiDKJbXuKZbqzNFNao3CA+VRV711+9+NIz12H
	 NG6ocOrG9iVKMVYq59HtCGSAjnEJ+pP2fh6/MGnyYpgCxX1De6THxLY3uTgKkXAAK0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382859;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TO+4jAzDBbySra+qc3ZvvSjFmrA06QA4MqfXXWKPkzc=;
	b=WVruo14fQUVsofQiBYfupSiEvYdwi+kIR7c2B98wgkQKMSp0giWgeOZ1r6cWkRPCFoQ+
	 NHC/2IyElfcCAqgBkQdzvyrX5U7qcueLhG/DEJpQvBpgKQAKHiGuhHanPxoLVTKG/cwoa
	 owEwSnGluFEEqsb5Rzc2enOhFGgvaB6lst/abW/03qdmbw0AlYVJNhuUlGPEbqGZ+b+Yk
	 qLBgcdXS1e+8XX++xxiVIwrEDhDkEfR/3geCfGloO9UFXVQrmscjrRadVvKMIqg4LsuVN
	 eM33SJZDGkpZ+hJCT6KcVDGd/77SfHl7WS7t3syva0rjSPYDRGW/KZI6hlMzb3VogIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EDA01F00936;
	Fri,  4 Dec 2026 11:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382859;
	bh=TO+4jAzDBbySra+qc3ZvvSjFmrA06QA4MqfXXWKPkzc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lPojM8fcosns4Hz5iop3sCwYNEwSMdXegX56gll58brfZPzoMPI4X3tu0Pi8Pj+dO
	 i45i8X3H8+1VIxahRvEEPWTlJD9KMxefEPZKGevkYz1il4uiPQZJiT5XpwqdNDUMgF
	 I5PSDGWge9tPFnofF0ZIkdqIYqaqtFAFL5Bjdfs1M8S4vT3V15DgdG6ZLMOWbf2zku
	 aFsgBfOJbb2Pu9DUyFNikND4+YXw8KNa2lCDZLAf16pVb2p6JAluPSvBaocJ1AKGgU
	 icoU7orfKHjeej8s3wL53pIqrXPDxHJDM4k3WMJn1vGRscwfGsfVCtcFCZAxfPk4Aw
	 hcZljkveE/CBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B393E4DA93;
	Fri,  4 Dec 2026 11:13:49 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:08 +0800
Subject: [PATCH v3 17/18] iio: accel: sca3300: support mount matrix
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
Message-Id: <20261204-work-v3-17-c7b74b9bc63f@hexin.host>
References: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
In-Reply-To: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2468;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=QXL/baRy899oym5X7RLZ7E3120ry8lQ8UwdACRWIkgc=;
 b=h56Bz202FVDesPQdor2DsdTYoUOBu6kz1KceM66VKZtkAAsfzfVtSJ87MucZSFw06IVYY79m9
 j4gplADM3+rCL8TakySwXJJYXeEUjDRxLK9EXKSeR5aLWlO6VA2nVO1
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI
_DSD "mount-matrix" or the devicetree property), so the orientation
reported to userspace is wrong whenever the sensor is not mounted
axis-aligned with the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/sca3300.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iio/accel/sca3300.c b/drivers/iio/accel/sca3300.c
index 67582cc341..a5eeded322 100644
--- a/drivers/iio/accel/sca3300.c
+++ b/drivers/iio/accel/sca3300.c
@@ -56,8 +56,18 @@ enum sca3300_scan_indexes {
 	SCA3300_SCAN_MAX
 };
 
+static const struct iio_mount_matrix *
+sca3300_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info sca3300_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, sca3300_get_mount_matrix),
+	{ }
+};
+
 #define SCA3300_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = sca3300_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -184,15 +194,26 @@ struct sca3300_chip_info {
  * @chip: Sensor chip specific information
  * @txbuf: Transmit buffer
  * @rxbuf: Receive buffer
+ * @orientation: mount matrix describing the sensor mounting orientation
  */
 struct sca3300_data {
 	struct spi_device *spi;
 	struct mutex lock;
 	const struct sca3300_chip_info *chip;
+	struct iio_mount_matrix orientation;
 	u8 txbuf[4] __aligned(IIO_DMA_MINALIGN);
 	u8 rxbuf[4];
 };
 
+static const struct iio_mount_matrix *
+sca3300_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct sca3300_data *sca_data = iio_priv(indio_dev);
+
+	return &sca_data->orientation;
+}
+
 static const struct sca3300_chip_info sca3300_chip_tbl[] = {
 	{
 		.name = "sca3300",
@@ -619,6 +640,13 @@ static int sca3300_probe(struct spi_device *spi)
 		return -ENOMEM;
 
 	sca_data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&spi->dev, &sca_data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&spi->dev, &sca_data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	mutex_init(&sca_data->lock);
 	sca_data->spi = spi;
 

-- 
2.53.0


