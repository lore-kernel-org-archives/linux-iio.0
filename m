Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440774;
	b=bicE743K6J2X6gP3JE/5viVJSY/Mu6D/W1pgvzoOuov0YrDlmXJ3pAxgQ72TuSMcuBuN
	 4aFud0mXMvSzBqWafqxz9qF8EuVXfZzhn+KqvN4dD9IqvDHREH8NnHyiFT9/8prCWzTbv
	 Ipc620qkv8FDgXmG5NK5W7bymNJxuDsL3khl353e4kSn++Dgr7p8Sd382LgVVGh9tTwSM
	 ND3FfJJfw9aMH2vkk2ll3m32F902+YH6HTCplQeqYPn4NTiqVe/Slw7YHyBYOo3hR6YXQ
	 PiKaaC86uHtSsfDVV7XeT+/PVxjbNjmkMK4CMLkFJgRY4xOaAxk9AGKuyJ9PLEXq43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/5VnjM1Q6GGnaKy5Al6BY0TDCH1Bn3R02uY2bZdTX4E=;
	b=PN3giVaXBpHbwLf8PUMLlvTRZ9ONMB0PDjW4R0Y3blBQ76/kimqFLDRhh0ILUEnwaRpr
	 3e4vjH+Q27k1sYashvlBkaNiEh1wfByqWSRWtzeTqLG9VXNtnDth8ZOfq2uGbSsGOr/Ys
	 1ftHOsBdJ7myDeXxxhqalzLBwMnzyvp7bbGVXWDOLZ6BazZu4vsYe0bT73vHDKUN41zNk
	 qPl4lAko86XKVHaeG9VR4XL3XLqBpEclFKrHzphM4s30LkXnqg/esRwSNVSwX5iYet0Bw
	 7gcnCIhp84FNSDQM1iL+TRxCN4L9vRB4QTPV3GoBxd+2XdQbLFNUoQSP/tilnB49Mdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo1kHp5I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2929606A322;
	Wed, 16 Dec 2026 17:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo1kHp5I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96B31F00936;
	Wed, 16 Dec 2026 17:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440774;
	bh=/5VnjM1Q6GGnaKy5Al6BY0TDCH1Bn3R02uY2bZdTX4E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lo1kHp5IFX7G3AANfmx38zHa+zpQMbqTS/1H+jrxJN47GsgnUTwBniP2/IPTA/3nf
	 YSQzieEdj8b8SPi7QNWrowNE/1w8Qf3qTu5uHPdP7p0L7I4hLTgA8h5+swuWSKfc86
	 DRNWskVSbyqOp/nQxEGHgz97VEx6LK2NoQ/JYytHs5Mz52k9Ks/ijSo0iyEdYA+MqF
	 9C387FkIw8949kmX7HUrKAaiGRDlzLlLf0jiCLAwMwvzl8n0u2/+CBXWOx/dUBC0OK
	 V2eKiiRaK4hujaA/o3LhbTnGCSbbPm+6dURkvRrwi1eoC9YYUoRYq76xpsZs3lhdS5
	 2wtaFJlLE9ZNg==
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
Subject: [PATCH v3 1/3] iio: magnetometer: mmc5633: Use DMA-safe buffers for I3C transfers
Date: Wed, 16 Dec 2026 17:05:34 +0000
Message-ID: <20261216170556.2647145-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216170556.2647145-1-lee@kernel.org>
References: <20261216170556.2647145-1-lee@kernel.org>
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

Move all three transfer buffers to the end of struct mmc5633_data with
__aligned(IIO_DMA_MINALIGN) on the first buffer (since all three I3C
transfers are strictly sequential under data->mutex), and read the
measurement result out of data->buf while still holding data->mutex.

Fixes: 6e5f6bf2e3f0 ("iio: magnetometer: Add mmc5633 sensor")
Closes: https://sashiko.dev/#/bug/linux-c8f21f05-b7b1-45d3-a70e-7b667715e085
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Switch from scoped_guard(mutex, ...) to guard(mutex)(&data->mutex)
   scoped across case IIO_CHAN_INFO_RAW per Andy Shevchenko

v1 => v2:
 - Place __aligned(IIO_DMA_MINALIGN) only on data_cmd at the end of
   struct mmc5633_data rather than on every sequential buffer, as
   suggested by Nuno Sa

 drivers/iio/magnetometer/mmc5633.c | 42 +++++++++++++++++-------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 26c99db1a13a..4f33b2f28226 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -91,11 +91,18 @@ enum mmc5633_axis {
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
+	/* DMA-safe buffers, serialised by mutex */
+	u8 data_cmd[2] __aligned(IIO_DMA_MINALIGN);
+	u8 status[2];
+	u8 buf[MMC5633_ALL_SIZE];
 };
 
 static int mmc5633_samp_freq[][2] = {
@@ -221,7 +228,6 @@ static bool mmc5633_is_support_hdr(struct mmc5633_data *data)
 static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void *buf, size_t sz)
 {
 	struct device *dev = regmap_get_device(data->regmap);
-	u8 data_cmd[2], status[2];
 	unsigned int val, ready;
 	int ret;
 
@@ -230,14 +236,14 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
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
@@ -248,9 +254,10 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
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
@@ -260,7 +267,7 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
 		ready = (address == MMC5633_TEMPERATURE) ?
 			MMC5633_STATUS1_MEAS_T_DONE_BIT : MMC5633_STATUS1_MEAS_M_DONE_BIT;
 		ret = read_poll_timeout(i3c_device_do_xfers, val,
-					val || (status[0] & ready),
+					val || (data->status[0] & ready),
 					10 * USEC_PER_MSEC,
 					100 * 10 * USEC_PER_MSEC, 0,
 					data->i3cdev, xfers_rd_sta_cmd,
@@ -293,9 +300,6 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
 	return regmap_bulk_read(data->regmap, MMC5633_REG_XOUT0, buf, sz);
 }
 
-/* X,Y,Z 3 channels, each channel has 3 byte and TEMP */
-#define MMC5633_ALL_SIZE (3 * 3 + 1)
-
 static int mmc5633_get_raw(struct mmc5633_data *data, int index, unsigned char *buf, int *val)
 {
 	if (index == MMC5633_TEMPERATURE) {
@@ -316,22 +320,24 @@ static int mmc5633_read_raw(struct iio_dev *indio_dev,
 			    int *val2, long mask)
 {
 	struct mmc5633_data *data = iio_priv(indio_dev);
-	char buf[MMC5633_ALL_SIZE];
 	unsigned int reg, i;
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
-		scoped_guard(mutex, &data->mutex) {
-			ret = mmc5633_read_measurement(data, chan->address, buf, MMC5633_ALL_SIZE);
-			if (ret < 0)
-				return ret;
-		}
+	case IIO_CHAN_INFO_RAW: {
+		guard(mutex)(&data->mutex);
 
-		ret = mmc5633_get_raw(data, chan->address, buf, val);
+		ret = mmc5633_read_measurement(data, chan->address,
+					       data->buf, sizeof(data->buf));
 		if (ret < 0)
 			return ret;
+
+		ret = mmc5633_get_raw(data, chan->address, data->buf, val);
+		if (ret < 0)
+			return ret;
+
 		return IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		if (chan->type == IIO_MAGN) {
 			*val = 0;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

