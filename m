Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697754;
	b=Ej7vagCu9U66o4Jj58C3Hc7+2VPn6vvQO1HNejMuQWAs5QK6qSiAu5SnAUSXIVuespU4
	 rA7Xf055/UCGI+OKpfTFaufqZJU2/NcLMWFiwg1X+HD8PzJ7sk7ey3pkXdTm3ryGaK9AE
	 HXJ5ZJy/NyfOcbrEgfmXrZjRTFOPGEE74MWw19EYA/RlNIbRIb54r70RAg8roHK5KTrt5
	 7+Mel36FKFqQW4Aw1q7mFt+rIRV/88ux6cyro7/ycUkQnmKjTSFl3BpUHfzcbjlumgXlT
	 pRlRfsXIK6+idQdW1ZVKY262gSuUA7aKzCQZJ3SHFgSe4QiapK4DHvPhpkboYZzUIKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697754;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=76bQ5L07eCn7INd1LyI3EjBv32uZPeQq8JckWhAfMkY=;
	b=20+SHoQcBwxBPUehYdzXAAhXhzCDcqh7Dykej23pV2vJNkQkEnKLRcIWOBDI+x1XYnWp
	 osBodtTd8bm0oOvVy235MalCSy5DP8LVJMb6pilzXKRjBjvKWSmOiAwzKKU9ZWMU1vefc
	 NriW8+S4ggUafOMTA8yQQSbhS08igGmN555pn7BkR5IQASIf1NHoOxglWMLQRKQyzoki3
	 i7A7KS21dU2bS9XHFhHTBRGUKa8aK9+LKvm1PCj6Kz2/A3GuKNDaUp2D6rhSdDpDJ+h9h
	 ERvtDbm6kypu80gJ5ce6/REjfxYC8JDfDcMNdkGDROlL/2WuZ7Gd9zqaOET9tG3BAuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEJ1zwYl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7955606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 02:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEJ1zwYl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796697754;
	b=VSnbqwN1O9z19Z/MEkA7u16HNJjXLgdAYUFUgPncBw6fDWyp9ywygrfA2cEPN8wHad4t
	 WRqOK3ArfKDk9rmbzVAdwPap8DNhQeEsMnSGa0ha0Vmm7VgnOGX3uaY7w60Jjglq9r19s
	 +BJ+uQqh9NYSkDnxjDHv6GQrLTB8yUmTqcFf1Zb+AABYEDDBsZjJQg1AbnKmj6gTAF3dN
	 71XEF/7OdAHS0TVB3xMPIJh96/7+YCa2JDDNhacUXMZNHhFQmKcNlbCVlwsvBUr1UFmLC
	 fq6BddG2Mz86ACRxoA17ClZg/dD6HzDmSGIJ23/2DLsqM/GboQV5sLvmPN8KqvMVJsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796697754;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=76bQ5L07eCn7INd1LyI3EjBv32uZPeQq8JckWhAfMkY=;
	b=yN+3/YyFd47Pu9ANae+oiTujl1W0i3jEviLGLze1btAYz9rEu2C62rfPAUbC+psKQuG2
	 knyymFOASXVTiyo/+3iR86RUHSFZEiwQIDI7PI1pqYTWJZJGgsk/r3L4CvS3RROdq11N6
	 TdZSHi1c9c7+FubspLhopml6dB4fWUlB2IicMJ+vdJEr2JNIbmbIN4A9+oNIUDsQwFUbt
	 xjsajaKcXSW8N7Ec8MHqndWEDKGEiPhcUczGocgknm2+li9BHZU2yVgSEIXYqfyEaVFC+
	 hn7ZvgrcdDI7hF1PZKQJz0SbFmJoacbZ02nc3Rdn7ySMcG5kbdaKn5Lkhrp/0bPtzcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA0181F0092B;
	Tue,  8 Dec 2026 02:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697754;
	bh=76bQ5L07eCn7INd1LyI3EjBv32uZPeQq8JckWhAfMkY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AEJ1zwYlsXEuhxuKffOhUaVKLfKPL9zKe3nASVGt6JKaal/BRwCsFhMXBjdO8pZz0
	 jMu/Ukpi8orTJtGF6t79n/UUZME0jw0jYJP6CkK2Is3/ZRiVITt8gEj/IdoqnBO+ph
	 mvaTwGyN4g5lPlthhFHIkhF4M9gCPrarKZNIdybD2cD68NMt01YnhvOgujPLgu+OMf
	 BHnpaJnwViw+9e7EOr8pTf8VRFZL3KjyKyrHN8O0Z7KCDMF5Zvwfvoet1lSVOV7Atv
	 UnLLOtUa3O9bhAw0gDFwCugoBSiHLCqv7TYVPfOelbQtAkrM8emGD0CcK/HONK7nIZ
	 1W+ok8U0eSlGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B1DA510CE;
	Tue,  8 Dec 2026 02:42:33 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Tue, 08 Dec 2026 10:42:19 +0800
Subject: [PATCH] iio: accel: stk8ba50: support mount matrix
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
Message-Id: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eKSbIukRFMD3dxcXRNDU7NUM8uUxNTkRCWgjoKi1LTMCrBp0bG
 1tQBoe2zcXQAAAA==
X-Change-ID: 20261207-stk8ba50-mm-4156e69daeca
To: linux-iio@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796697751; l=3040;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=OzcbaerPst5ksOCzxBfsvHigDh9DLQanWEJ/kLMstKU=;
 b=vBZPO3gc/M7DbyizoHVvlg4y0W8n9UNBjdAyGqonwvOyRxbdqeJmRDMCKeL70hXzBKidnf9lb
 QSKGkEi8p6+CygYs/fnrNcSiBD65qvRLG6lwBVdo0zwcOtZOvtOCS4F
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware, so the
orientation reported to userspace is wrong whenever the sensor is not
mounted axis-aligned with the display.

Read the matrix once the private data is allocated: try the ACPI ROTM
method first, fall back to the "mount-matrix" property (devicetree, or
_DSD on ACPI platforms), and expose the result through
IIO_MOUNT_MATRIX().

This one is sent on its own because the firmware it is needed for is
unusual: it describes the orientation in _DSD "mount-matrix" rather than
implementing a ROTM method, and those tables are part of the board
firmware, so they cannot be corrected on units that already shipped.
The hardware is a Phytium D3000M tablet shipped in volume, with an
STK8BA53 accelerometer behind the STK8BA50 ACPI ID; it is the only
sensor on that platform that exposes the property.  Newer firmware will
carry a ROTM method, which the driver then uses without another change.

The other accelerometer drivers that ignore the property are not part of
this change; they can follow once the generic handling in the IIO core
is settled.

Tested on that tablet, sensor mounted rotated 180 degrees about X:
without the patch in_accel_mount_matrix is absent, so iio-sensor-proxy
falls back to a udev/hwdb override; with it the matrix from _DSD is
reported and the orientation is correct.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/stk8ba50.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/stk8ba50.c b/drivers/iio/accel/stk8ba50.c
index 6c1e286c0a..f64ed8d3d6 100644
--- a/drivers/iio/accel/stk8ba50.c
+++ b/drivers/iio/accel/stk8ba50.c
@@ -102,10 +102,26 @@ struct stk8ba50_data {
 		s16 chans[3];
 		aligned_s64 timetamp;
 	} scan;
+	struct iio_mount_matrix orientation;
+};
+
+static const struct iio_mount_matrix *
+stk8ba50_get_mount_matrix(const struct iio_dev *indio_dev,
+			  const struct iio_chan_spec *chan)
+{
+	struct stk8ba50_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info stk8ba50_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, stk8ba50_get_mount_matrix),
+	{ }
 };
 
 #define STK8BA50_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = stk8ba50_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -395,6 +411,13 @@ static int stk8ba50_probe(struct i2c_client *client)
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
 	i2c_set_clientdata(client, indio_dev);
 	mutex_init(&data->lock);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-stk8ba50-mm-4156e69daeca

Best regards,
-- 
He Xin <hexin@hexin.host>


