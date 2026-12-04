Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382850;
	b=V9ZXLShMbQFkVN1ypNFN02s9XY1h/tj9U9AA7dCHGTZtFiZ1qpHbuNl2skfDEvsIlMww
	 nDSNHZwBorv71Z9ozwi8/cprHd39wD71iJ9oqPfixmkJWSD6IJ+xoIi/0q5Zg83o3D+20
	 3s6/k69K5YszU9YNlTwjbfkn7rcWk40qomekSyUJW7p4Ka0kpfc0RRdONiBZAEmdj+qal
	 v4mC8LX+AiZe+i66dtO5wtiN4fnTpSi/rQDMhRU+48zxkFmz/RB2bLAQ1L19qBkJX4/yL
	 PbSX69QGWDzgbDqDEGZBMhWwv6sLDME8EeXgxYVTfAlELFdIWZLjRTO0H1icUEMmfEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qNbg7/tEJYcLsCJal1mLB/t4i9FCahOUCDaGfRn6ps8=;
	b=vPNb16+htd0RrzmQTkmU6GiLb0Iyn94cqoHe9ox3ogHwkGheNO6A19Uf0RR6Fn0XJbCh
	 Pbu634g+LVzpvCXHrEe4Q3obbGAHcvKvMGfvOi9rCt9g1gzdp5uiAN1lPB9UL/ZtPFMDi
	 KE9+pLk3o2p0ROVfxU4BMpLbwMYGPd7CfpryuzNxVAcUtBBDOnLYpbH2LdvGWCSNeAdOK
	 7MXELK9oPB5Cxm5x00fWi039t0qAL9AJq14QZ9E/Kd0D9U3rWa8z0PLDy3dP2ieKI7fR6
	 YKeObmes4oTsnJt4qxhX2RxnS1nwYliIrYdcr3Pvt1nInuGfZAgL48nu0pCUOGgvCDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drL0iR3Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F3606A335
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drL0iR3Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382850;
	b=N2zYzc+5XL7qg+KAxtaBiFOGuzeyPu/WWtBF6PB+493h/tvbxmbpgCYCDRnd2D+wuCiC
	 GZ2QT2B+zlutiG99BJsx2rXmBQiANakKSLPMpXLR2z73HAZcXtZM6LlapB01MAHZad23p
	 avy6+2Sv7zB1802243N+ikUr7i4LEbSKbOSHdmh40vQibE9DX5bqHO5Q15igm9GSTD91q
	 oqC3M79HmP7QwYv77uVApTqpLJ1BxL2LtMXSrLvOsLzEYO+NrA94yvNpY4SXodHcA5qFE
	 vG2tgUXPeRsFXnkng9JXgeipTuGxPsOGK5jj4ZpGvzlkhZInkZwgvORXbt/ClSXe5lQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qNbg7/tEJYcLsCJal1mLB/t4i9FCahOUCDaGfRn6ps8=;
	b=aiyxNemlkBt2LXnSmo4s/PMsNg6AgvVNXWWSDRf3jgBHX4PlbM9H+G5KozLeiZHvd9uc
	 NfYmgJ7wnsChp8VfJ9mNfuPQvGAhU5IrtqDR0JAE6ifhdPczF32dI3qsO8+wg0mlOJMx5
	 tC0w2NNK/6aTjEh2Hol9DYfoeHhD4iVboXIlapts/cYvDQycBmlT51VEcbdYFxlBd16PE
	 QNhNjOImTmuomwFYPVXNMyjpmbTAcxZbAw3z+eSacDnDnBe5Ax6SKaOBnsw7Uxf2cVYGv
	 Qgmw8qScUWwklz1zVgmcQz0c5ru1mskgCYQE5/BX3TYPEU2SYq/qMDZQkYVWwq8xegw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAB241F000CE;
	Fri,  4 Dec 2026 11:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382850;
	bh=qNbg7/tEJYcLsCJal1mLB/t4i9FCahOUCDaGfRn6ps8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=drL0iR3QzenuOnZKTRh7EYbga/HMoQj5CugzFUsplPJYNXFTVCDxFRxOh44hJubQG
	 RhgWZRR9lZi5ep62Drqv5KsgQyw4eupEjbNXh7rx+ShMwWub33T2sLBa2xIMsqvWTo
	 7lLy9i1gU/Fr+yQbqYXMoAblnZN+jmqee4egPMxeoXF2l5kDnItZCukeyQtg5xLjVb
	 qLvcJui6jttV/L1E7ah7O1fiA7NNbgseA+pREYCeJGBqnCmm/raPkqutHx4cRz+P2q
	 wZdYo2yhXqNODnAu1L2M2Yt7AxmZLg/+kv6l5NI63iVMWX1BjfQp9wTvmJKYJwx/LV
	 8EY7pSM5imQcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 074EE4DA67;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:57 +0800
Subject: [PATCH v3 06/18] iio: accel: adxl380: support mount matrix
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
Message-Id: <20261204-work-v3-6-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=1961;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=KHX2ONd6z2k/4JuvyXKGtlufu/02VeQpq5/JZS/7EIk=;
 b=D5GPXKkBAoPYKDDLf7qA6m3Nvk2QHnx38h58jU0CmF6s3f4rFMWSiUligqvVLw/QaLfnRyKM5
 eXo1yE5kLnZCUd+phR9zxFSoUz+AktsdVRtCXAAdx0kMc5kAp3qBInV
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
 drivers/iio/accel/adxl380.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/iio/accel/adxl380.c b/drivers/iio/accel/adxl380.c
index 03b1403035..435ba9d997 100644
--- a/drivers/iio/accel/adxl380.c
+++ b/drivers/iio/accel/adxl380.c
@@ -223,6 +223,7 @@ struct adxl380_state {
 	int lpf_tbl[4];
 	int hpf_tbl[7][2];
 
+	struct iio_mount_matrix orientation;
 	__be16 fifo_buf[ADXL380_FIFO_SAMPLES] __aligned(IIO_DMA_MINALIGN);
 };
 
@@ -1785,8 +1786,23 @@ static const struct iio_event_spec adxl380_events[] = {
 	},
 };
 
+static const struct iio_mount_matrix *
+adxl380_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct adxl380_state *st = iio_priv(indio_dev);
+
+	return &st->orientation;
+}
+
+static const struct iio_chan_spec_ext_info adxl380_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, adxl380_get_mount_matrix),
+	{ }
+};
+
 #define ADXL380_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = adxl380_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -1978,6 +1994,12 @@ int adxl380_probe(struct device *dev, struct regmap *regmap,
 
 	st = iio_priv(indio_dev);
 
+	if (!iio_read_acpi_mount_matrix(dev, &st->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &st->orientation);
+		if (ret)
+			return ret;
+	}
+
 	st->dev = dev;
 	st->regmap = regmap;
 	st->chip_info = chip_info;

-- 
2.53.0


