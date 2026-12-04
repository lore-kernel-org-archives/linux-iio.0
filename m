Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382854;
	b=cLJ6LwuZp4e6Ystz/kyXZYlb+Uu8OwOVzZlg/sFy2yBZ37BiRU0Ix8uQsxuRAjg6hY8w
	 oHCa9g20obqVLeTUKT0I7KcL0cnUydIN+Uc4b/aODK9L1K2cjWs1fql26mTnkH+860cFc
	 miNbjSAYxlsay+QLmDYT/EMtWCPuRSlujWCkaj2BOgfxHTv6jJAdPQID5bSUOl0IrC/lG
	 Jc2d03iCsipmZK6CzcDd4YCnI9A94RGhPx/WVJS7kgIVSWkB5QoYH7NsK9lqsQvhcOmY3
	 ZrwkxaNYQEsm5nMv1dDFeszNUqyPX9HoVlXHmJaNvV0/G5wJW2oNGbHph6qtyFSmjiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2FwzgLTtaI8B94Z4CzfS10Diuw2XNQjADzu9Y72DjeE=;
	b=0eyOPH3BF1SlnYNGsiRYjgiY4b0pXt4a6fCmY+Liny2Tw9qqrvpSb7/VLNIMDLxFexBC
	 YFp3Ux9Zd/HxTufODD1p4/ya1evSfbkZqD32E2PMO8KBtpbEgEfYSxtpdPqWJvwX1E3Pz
	 ZUwWDBRV+O30eB1fcqsjUPSd71p2TGA3xgKRXdWiB70xWNYHhgodqo8sLCi835p0xl6ka
	 DTvJRqa+FjWTsCmahTK7K0T8taqMHnZhe2WE16ztfFWQK3FbNWKZWBSlOfBY90OTHIbwb
	 kB0ARZaO96J8yIZi9xmOKyA/p6DXdAbyXjU1rdn4aNwbg04qKHcpyIVbbSfUFOKYDIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQAIh2tz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2545606A336
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQAIh2tz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382854;
	b=sKBk0TM/krwZIXgDLDJf8jP0FxxjGanm0R7ru6cE6932Zmx3rtkWcQk93kVb7e6nrYP/
	 JpDvNUM2s7w/yv8wPx998eN6SiJYgyY+vzHWm1oU6aJPRlQ64xs0H0YFWZnXDnvEpwak2
	 7cy3sU9A98tp2+udfn9U0IhtRGM3qOsTtaDSZ016mvnai3gpWyWWvlBy4EkFmpwjoWhYN
	 HPBCiUYZNdBeECWqEcOenSZKSE1zRjCy7mCAzadOJNszAFry5Cw9BZngLgLwW5KOiR7/O
	 PsYhXSLNf9QkNPRr7tsJtJoHvQxupl0U31CHdlIxIVsuqHbRyjCDJ3TKorpvmDL4Weg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2FwzgLTtaI8B94Z4CzfS10Diuw2XNQjADzu9Y72DjeE=;
	b=jlQLAvda1NUjLtImEDbwcMSrnozkH5eoOmJvt7MZDo7xQRcYlvJ95OqFAkCWx1rkJdGi
	 fNYYlj5UQbBq5I56v3F0ySpxz/BAN4/AVI4SVtyx+V3xdcBjMoC6rTtUerY6zydvKavZo
	 Hf8A9SRgn2zOkmA6zrnct4MESuw7/CoasI0gQt98SpF0vTB86T2NjovRBmJaPKPpE7+qS
	 tuEtmRBTMJAGrPJcRCNOQz9zKaWDPrgPKaDe/NhyEblAqHO/6U76CP0mWJQKT8pOrBAu9
	 wYnuT3PvZ7fOHICaQ9xrDTlYVne2RU+oGlJU8ezjbHc+Adfywyw+/WKL1pWf2Sl09/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 198501F00A02;
	Fri,  4 Dec 2026 11:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382854;
	bh=2FwzgLTtaI8B94Z4CzfS10Diuw2XNQjADzu9Y72DjeE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cQAIh2tzcilP91TJXmaA0plRhRUEwGGEVYNLFM8wBVvptE9ncDvbnL+ty8WiskLsu
	 i1vKnjNQGnJPPuVbp4n3bNx5sEBiNz4OjUxCYSISUYkERmQbP9Chxq4JCuNU0SLBez
	 0tweX6gV432mcEIfCQjttIlFXeD4uJkW94WZfxhx5pgyT5asJfwe7+A8UaYN7kdlBG
	 F6Oi3pIeo02Rz0HBHrSzXw0vR9JGLER4Yzrsnms+Z9eYslNOiGSQZB5dcpvbadGeS5
	 f4iyxFExqyCqWOosmtZYzu+vkJVinon0V8e/jtkQxdDxmqGb5dnGxl92iBe1uL4lao
	 PUSkB3hCDD5Xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0CA04DA77;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:01 +0800
Subject: [PATCH v3 10/18] iio: accel: da311: support mount matrix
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
Message-Id: <20261204-work-v3-10-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2138;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=ugdPQKh3kYkyQh30QvroqLnks0s+gha6ZoDyuHfqoqE=;
 b=C7bVx2PoTOb3xEFpHYGDtjNoGalHw4RhjJYCOydhMtCcoqUI9Ot6K2yXeh0kGXl41W8JG/6b9
 CZhsQtNw3N3ASTfk20EbFbgyS8OLRgSkxOk+y8HNzv+JzRyeBiNdWH5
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
 drivers/iio/accel/da311.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iio/accel/da311.c b/drivers/iio/accel/da311.c
index dcb69c8eaf..beee8bf508 100644
--- a/drivers/iio/accel/da311.c
+++ b/drivers/iio/accel/da311.c
@@ -77,8 +77,18 @@
 
 static const int da311_nscale = 9580078;
 
+static const struct iio_mount_matrix *
+da311_get_mount_matrix(const struct iio_dev *indio_dev,
+		       const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info da311_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, da311_get_mount_matrix),
+	{ }
+};
+
 #define DA311_CHANNEL(reg, axis) {	\
 	.type = IIO_ACCEL,	\
+	.ext_info = da311_ext_info,\
 	.address = reg,	\
 	.modified = 1,	\
 	.channel2 = IIO_MOD_##axis,	\
@@ -95,8 +105,18 @@ static const struct iio_chan_spec da311_channels[] = {
 
 struct da311_data {
 	struct i2c_client *client;
+	struct iio_mount_matrix orientation;
 };
 
+static const struct iio_mount_matrix *
+da311_get_mount_matrix(const struct iio_dev *indio_dev,
+		       const struct iio_chan_spec *chan)
+{
+	struct da311_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
 static int da311_register_mask_write(struct i2c_client *client, u16 addr,
 				     u8 mask, u8 data)
 {
@@ -232,6 +252,13 @@ static int da311_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->client = client;
 
 	indio_dev->info = &da311_info;

-- 
2.53.0


