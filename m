Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003091;
	b=geRA4xmT+1sk9yNrG30r/CUaDV3udq46cdTMashUBVQmNHpH1tmRtNfCvSlFoS1vo5IX
	 O9Ne63Rm1Y55UncozQrfCM5q+i8oxdQ5YrhpEzFKIWxiGfAbI+NdkhUXXGpUPHDmpPlYQ
	 kYKnnqNJUGqlATgpiq1sw+OZocSUpVts802OLXgoPFjzXwdsB1Dc/P5Fc5eRQVX0Hzuoz
	 L1gHfp9+5IhR5dCRnIrB1vKqLt85i4sre2+9SLh8r5jGUy4T3nP9YqSeve9wOOQ1Y7Yda
	 80QAWyH46YJQ7xDhrseU7UOik5zBwZmdZf9alWRtaNddiO4qcnxChYPqi1p2hi2I1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uszziP9tREbFnhQfqjkXkyLWPpwHjjQM2YRFJaxXOMI=;
	b=woBhJz3jZef0riaZr7wnwtIeQY2wydZ9VJ0Y3ll5ONCypYxTN1mg9HyEdsjYmPde1fJ7
	 NdRYbs4UNiV1wRHfoFm5BWz/c8FkYoDx/Kj1Kqt3qq6lzH8u/g9i5KpiK47Ph9wid7c/p
	 btBBWo+jnxKBhwPH6KlGxjEiV5OxL/TdDAJDM2iZil8KvWs3KTpivkHuK2+O8LwvmuhXv
	 WZ9m+eeBp2f2km5NGhY1ozKw6JkXzhKfOGbB2wIVV6kEPq7pFIxsJ0+oxHQn7/nAWL0oZ
	 1QuBoc3+cbU8YoTwAC0CzAyjYRBp3W8gb1meHnYCTI8RWiFahE7rYpb6LA4s/wcu2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqQ9FmQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3498D606A32F;
	Fri, 11 Dec 2026 15:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqQ9FmQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C691B1F01D6F;
	Fri, 11 Dec 2026 15:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003090;
	bh=uszziP9tREbFnhQfqjkXkyLWPpwHjjQM2YRFJaxXOMI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kqQ9FmQ4WG63drQ3WMRXdjMcHym5+u9Xf2WHIPbPIDUu5McMsv/dKPH9j2wD41qbM
	 KiLmwZ1yc10GMVc7TjyqASsV8P3U4s/AVdpsDx7Z7v9FzZgTY5cwMGMRPVZK25yyUn
	 uohZ1zY7QAiYARuPsWbVd4aXzxSdcDeNg43X4u3nqWX9u6nAOMdW5M9lUkl6wy/D+O
	 TP3KLB+VvowgI/+3tQSkxhAAOu7/YJ+jjaHCCCzhLKkv1KBSeZYc9F0Iaz6bNhdpt5
	 loOarOLA7MLyUao0ljjoJ48k/TLo9M1m+ehCoFO8er3H+RG7E3CniS3K6vRjaQ/KBB
	 MWpFicjDB39xg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Adrian Fluturel <fluturel.adrian@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/12] iio: magnetometer: mmc5633: Use DMA-safe buffers for I3C transfers
Date: Fri, 11 Dec 2026 15:29:20 +0000
Message-ID: <20261211153035.4095032-7-lee@kernel.org>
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

mmc5633_read_measurement() and mmc5633_read_raw() pass stack-allocated
buffers (data_cmd, status, and buf) to i3c_device_do_xfers(), which
violates DMA mapping requirements for I3C controllers that use DMA.

Move all three transfer buffers into struct mmc5633_data aligned to
IIO_DMA_MINALIGN, and read the measurement result out of data->buf
while still holding data->mutex.

Fixes: 6e5f6bf2e3f0 ("iio: magnetometer: Add mmc5633 sensor")
Closes: https://sashiko.dev/#/bug/linux-c8f21f05-b7b1-45d3-a70e-7b667715e085
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/magnetometer/mmc5633.c | 37 +++++++++++++++++-------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 26c99db1a13a..be980cb90bc2 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -91,11 +91,17 @@ enum mmc5633_axis {
 	MMC5633_TEMPERATURE,
 };
 
+/* X,Y,Z 3 channels, each channel has 3 byte and TEMP */
+#define MMC5633_ALL_SIZE (3 * 3 + 1)
+
 struct mmc5633_data {
 	struct regmap *regmap;
 	struct i3c_device *i3cdev;
 	struct mutex mutex; /* protect to finish one whole measurement */
 	struct iio_mount_matrix orientation;
+	u8 data_cmd[2] __aligned(IIO_DMA_MINALIGN);
+	u8 status[2] __aligned(IIO_DMA_MINALIGN);
+	u8 buf[MMC5633_ALL_SIZE] __aligned(IIO_DMA_MINALIGN);
 };
 
 static int mmc5633_samp_freq[][2] = {
@@ -221,7 +227,6 @@ static bool mmc5633_is_support_hdr(struct mmc5633_data *data)
 static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void *buf, size_t sz)
 {
 	struct device *dev = regmap_get_device(data->regmap);
-	u8 data_cmd[2], status[2];
 	unsigned int val, ready;
 	int ret;
 
@@ -230,14 +235,14 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
 			{
 				.cmd = 0x3b,
 				.len = 2,
-				.data.out = data_cmd,
+				.data.out = data->data_cmd,
 			}
 		};
 		struct i3c_xfer xfers_rd_sta_cmd[] = {
 			{
 				.cmd = 0x23 | BIT(7), /* RDSTA CMD */
 				.len = 2,
-				.data.in = status,
+				.data.in = data->status,
 			},
 		};
 		struct i3c_xfer xfers_rd_data_cmd[] = {
@@ -248,9 +253,10 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
 			},
 		};
 
-		data_cmd[0] = 0;
-		data_cmd[1] = (address == MMC5633_TEMPERATURE) ?
-			      MMC5633_HDR_CTRL0_MEAS_T : MMC5633_HDR_CTRL0_MEAS_M;
+		data->data_cmd[0] = 0;
+		data->data_cmd[1] = (address == MMC5633_TEMPERATURE) ?
+				    MMC5633_HDR_CTRL0_MEAS_T :
+				    MMC5633_HDR_CTRL0_MEAS_M;
 
 		ret = i3c_device_do_xfers(data->i3cdev, xfers_wr_cmd,
 					  ARRAY_SIZE(xfers_wr_cmd), I3C_HDR_DDR);
@@ -260,7 +266,7 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
 		ready = (address == MMC5633_TEMPERATURE) ?
 			MMC5633_STATUS1_MEAS_T_DONE_BIT : MMC5633_STATUS1_MEAS_M_DONE_BIT;
 		ret = read_poll_timeout(i3c_device_do_xfers, val,
-					val || (status[0] & ready),
+					val || (data->status[0] & ready),
 					10 * USEC_PER_MSEC,
 					100 * 10 * USEC_PER_MSEC, 0,
 					data->i3cdev, xfers_rd_sta_cmd,
@@ -293,9 +299,6 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
 	return regmap_bulk_read(data->regmap, MMC5633_REG_XOUT0, buf, sz);
 }
 
-/* X,Y,Z 3 channels, each channel has 3 byte and TEMP */
-#define MMC5633_ALL_SIZE (3 * 3 + 1)
-
 static int mmc5633_get_raw(struct mmc5633_data *data, int index, unsigned char *buf, int *val)
 {
 	if (index == MMC5633_TEMPERATURE) {
@@ -316,21 +319,23 @@ static int mmc5633_read_raw(struct iio_dev *indio_dev,
 			    int *val2, long mask)
 {
 	struct mmc5633_data *data = iio_priv(indio_dev);
-	char buf[MMC5633_ALL_SIZE];
 	unsigned int reg, i;
 	int ret;
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
 		scoped_guard(mutex, &data->mutex) {
-			ret = mmc5633_read_measurement(data, chan->address, buf, MMC5633_ALL_SIZE);
+			ret = mmc5633_read_measurement(data, chan->address,
+						       data->buf,
+						       sizeof(data->buf));
 			if (ret < 0)
 				return ret;
-		}
 
-		ret = mmc5633_get_raw(data, chan->address, buf, val);
-		if (ret < 0)
-			return ret;
+			ret = mmc5633_get_raw(data, chan->address, data->buf,
+					      val);
+			if (ret < 0)
+				return ret;
+		}
 		return IIO_VAL_INT;
 	case IIO_CHAN_INFO_SCALE:
 		if (chan->type == IIO_MAGN) {
-- 
2.56.1.987.g2ec0ab4260-goog

