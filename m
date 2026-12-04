Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382841;
	b=IKZ/Yb98sOtPmv7ZtU89uo024TibuN+EQ9TIpkjwMthuvefwPiofOIFnaJ2hM6iMkkG+
	 LAaiy8rOPVcB7K1qnd6/ehV36PdJxqrl9zzEqKq6W3QDEe6+S4RUnTYxz0I3bSuE42mBN
	 WnMsMR39sCLpuezxe33EBiFMeFN00oLjtTI/j0sjXbZu1E9hVrb2X7t0xJLPz77Xv7xCf
	 K2jkdt9Q/e9GowJRwrlble0+EHWtrxbz8up64XpI3vKIPjm8JiXmvdJRDY5AhglXIIdl3
	 Wx49mOO6z+gAWQDNYk3u5hYycBtEtCaIODCB9mxO2wMh4PzG4oJI2qHNID2HWHAXPAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8hRyq8WZ7VzPAEARgz3WSUH9J71u1sKYxsfznC5zUpw=;
	b=o6lYVO1hDgsT3CvEcEor7n/M7iyr0YkHnKKN1HB/2vwbsc0XnWTcUBi4YlZ5LPPvk3Bi
	 xeDBFIzYYbJTk0Ij6BiN+5vR33cKh5uKmYbgLm+BtZrRdAEnfr5MEu0VEQ9fZVxakIC5J
	 Q9YD9Z/f6agnz4r2ab7nUAHfUTZOZDhNKDOcpaLCpIigr5HqV3HEKXhO3IBMhkRrkp7O0
	 18vCYTbSsWyCADKRQjM1Y3SA5lHDkow9ZbFofY31VtfKgiHmg9o/GYDzwP5wQ05zuo4jf
	 PcU50+EiHhLLYS0Rmeg5JHSqhwzbW7+JXXeGZSowNYsRdrVAHFh9e3qVOvZPPAyHO3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOAlUdac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFA3606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOAlUdac
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382840;
	b=lAWb6UV8i8QvDUHCZoU/rDaQT2RQyIq2fJCT69eZG6mNUt3h/zAnItZkzYr+chBo3Yfm
	 EK0Q57aJ6CC7vEWGAiJbpQfm9wf0jzMgF4N6zuEkhyjE+bIhqptf8jzswGTzgaz6X8Ioi
	 tdqP9B0WawJl6pMPHPbIb/PTJ8vnWpz4uMK2Ko+wr/xqahS+sG+UEOP58zu3G1D1cD7Ni
	 1DAajx5h1FSM4LehTApiknMpAdemrOTgV3EDuHr1zS5kZMk0wEkgGocrTV/AHtqG6FD5N
	 HCaDaQIwSvugMHM3V8bKP2LGio7wYs1CgszrCwA7fVECVtpD9b9UB5fpjZRirdhmJMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8hRyq8WZ7VzPAEARgz3WSUH9J71u1sKYxsfznC5zUpw=;
	b=A5gCvMvgmNcGZalc4sXUd5F7s927NQECpIQFSeQjsfGWoRcG6COBqx4SRZtb53XS/nql
	 9ax69EPnu/YCxNB17EiEF43gEXV1nvWRka5ak2SZ84Fti5lpcbyt4Rhn5GuqfpFjTDVmc
	 OmTW11snGphJM76TQkagHRrVlX5i0b+Qzn7uX/gIJNsAN9VZqNbkRCBFAESSoHrPaLzpm
	 Fhi6vDHzpEoel5Gl6+/Q8emU+6baKa8k0RgxyMQqR2AHvhtMaVky06Vcbx3ngkfuH3ZS3
	 aw4ifEVfINsgKkgdq3eljhpjBQrG8W9AC93n+Yit8HhoF775GkcFpGZcMgFpbSFALlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 077541F00933;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382840;
	bh=8hRyq8WZ7VzPAEARgz3WSUH9J71u1sKYxsfznC5zUpw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BOAlUdacNQ0Gnhl0nRTelka/zal5UD52pFiNZYhQ94WGNyRr0OovIetrWZs3szX4a
	 svxOQQGcMGAg1PnJJRuuFfdO+2TmR7kVIMmp42DCps9OGgY9EjcqN5MJz7GXbst0CS
	 v5/6fnPGZNkqmgdgFmwoKmnEI95v3/BEFViz/GCtLa0g7PhohKgKwI8sV9+y983kxP
	 rFK8rgSo8SkWBvM5AdKFjvP1E1ugnenj1bXMqcs+u+cTJKDv7gyVgFAzI32wAcSiV5
	 XeKpGs+sXlpuyG1ryrPT5zKCxUaX5gu+tAaPkETejJhMkCUcGCUeS+qgBFqASUcPuh
	 fCkU9rt9lFM4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8AF654DA5B;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:54 +0800
Subject: [PATCH v3 03/18] iio: accel: adxl355_core: support mount matrix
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
Message-Id: <20261204-work-v3-3-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2088;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=SI7oatpi6Vwy4o+Nh8UIe8M+n13YW1E5G2/JIsRdekk=;
 b=27Zg+LYxe5IXqtp5lDK68KR87039O6WBycxRuT0BmYGQ/27n4aY1ILwvqx/uj2NG1eYrEcTUV
 8Lv4PXr2xU7C+ELIyO6KqxbJuPaswBW6AtIJxZQFv3TbjMbGymVASx0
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
 drivers/iio/accel/adxl355_core.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/adxl355_core.c b/drivers/iio/accel/adxl355_core.c
index 080c9f6f9a..78fac75811 100644
--- a/drivers/iio/accel/adxl355_core.c
+++ b/drivers/iio/accel/adxl355_core.c
@@ -228,6 +228,7 @@ struct adxl355_data {
 	int calibbias[3];
 	int adxl355_hpf_3db_table[7][2];
 	struct iio_trigger *dready_trig;
+	struct iio_mount_matrix orientation;
 	union {
 		u8 transf_buf[3];
 		struct {
@@ -707,8 +708,23 @@ static irqreturn_t adxl355_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
+static const struct iio_mount_matrix *
+adxl355_core_get_mount_matrix(const struct iio_dev *indio_dev,
+			      const struct iio_chan_spec *chan)
+{
+	struct adxl355_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info adxl355_core_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, adxl355_core_get_mount_matrix),
+	{ }
+};
+
 #define ADXL355_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = adxl355_core_ext_info,				\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -792,6 +808,13 @@ int adxl355_core_probe(struct device *dev, struct regmap *regmap,
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->regmap = regmap;
 	data->dev = dev;
 	data->op_mode = ADXL355_STANDBY;

-- 
2.53.0


