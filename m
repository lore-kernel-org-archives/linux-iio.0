Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020207;
	b=mUwD0kOUWrrOEOn3IbE6nSSZqCHZLQfWYD+zsv0W9JDkN5cs0etHSvo2p7U6Am9L2+mb
	 MoDhP7krG2tcgMBSXB5nbIDpZ2ZWJ0a2y389VCJ3+Iz+6k1IjueRPzn173zX9hy7DlxRq
	 aYZQqBkdLOvw800yKpzDQg3iWIfqTKS18/MR3mTXPb6GJ7CB2UItL3jDBVfI1PcJ04zV8
	 ArB3hY9UOleOYDg/asQXfGwWb09k3wV+NJFbENA8hiVmi11/Cc4VipchSXNiWFNBm7W1c
	 QWc1HqhIPMy1hcfTsIhoCb+nKPygnWKIEmUnRKeX3hUH6h5YzBCvo9Kai9a2IrPI7iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020207;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PkbSoSltQMz038bPSsgnxDlkZZ1rJcfLm5ssO8VHEIw=;
	b=SWR9FwR/AkRp2Dfrvyc9TtQkbzeR7LWchRVS1Xu2q0X7G14M+sNXxrbqvoSDZqtlVF/x
	 GYM3y/g2Okb9iHULEud31jvp/nCXp8bOtQFKgYOWyEGGQ+LqscpbHVYckvxCRbbB+9O8a
	 EoU5PQo2wkOrI68NMPfnBjYETo8NPhLIbhilisBmGLreA0qtpZu8TSqsYBp/uvwnh/CGx
	 Wux3ugnXXsiAKitfE9PWEeWvFglI2SjA0QVvoNVVozrMU34YGLoUVTkl6idqU8+FIeRfX
	 ZBOM5ecyhlJsjOdzizL/tPawqCCRPd+vv2oWLLz/E7MEOPT2WrQzduZkn1xrT3It/Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWfDZvSt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBFC606A33E
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWfDZvSt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020205;
	b=k4r9toau2ZJGpNz5TYUfUc++6+i4O2DIAQGatFeiCQnUl2MF6009IAEN8XCV9pVvRc6Y
	 bCTTeAMgs5ATzzPBM1lWObUkKMZWHjy4Qy/XCfR1NnpA+ELwspO49MVKToFuVbcxNaAoB
	 dFprcILB5qrLNSsGignP+0W0njmNp2EVYOKcADsV+qFc7u4jHdk7aMd79HyyAtbPYZxVI
	 gPplPLrBr5xw0bsjLm+VFLVfVBN7ntKrlrbL11jfdE1HHRYS8EbkEkByCPtmvVBBkoCuJ
	 evSk6PtR9wW/PSWn61bRs2OZxaokvicdSZd5ntpr24b+Y9bfoLTibqpH0GBO8D8Hg1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020205;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PkbSoSltQMz038bPSsgnxDlkZZ1rJcfLm5ssO8VHEIw=;
	b=uyY1pj7zldlX7ZtKG2oSbPGpF0L+2ZfGmpE5JH2l6FAOu9Y8QcRDXQpVQsjX0dDom4Id
	 1XMUIGrpPsIMzUbJ3J3FJwmyh0s1pBM1hY5W+4EnIwW6LIFg1ISffyDEI+fftHxe79emp
	 OtoOXVNXaR3aHnypt5aLuGbwE9dcVPnY4qkN9mfd97NrwPpjUs4wNq4WZ/lyjrsYvm/WD
	 WnI3eAlhh3obsfKzkU6m4ppSP0teH9WxNAsL3Jkjqxob/M5+seF/FkuqZsB9FBdDLKsen
	 bmj3cVKqQZ/Bb7Q23kd17sXIwbCcsijKt3g7J3E2/DvJqQQtRfaygbs1yP8sGc5oCWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CF091F0089B;
	Mon, 30 Nov 2026 06:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020205;
	bh=PkbSoSltQMz038bPSsgnxDlkZZ1rJcfLm5ssO8VHEIw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aWfDZvStYWzDI+6zOYt/KeLdiEESREPkqrKRpGs7KZsT2GUP1/3xFYxu7k8pINCMU
	 pQFTM0x5FRNFSfZK8vZBry4LmhhlDQV0VsuRV4PTAARGaq+KDNl8YZ3hUW4UshaYFJ
	 mZlKbUxcoCe4BRttfT3JVVdRBXEnVI/NVCqQJQMwrnzOKwuUCzAxSsuxUl+I2u0U9I
	 RIVSJRGtSId5cg4Dcl+jnCKR/YgrBbDYVLDD3P/mvuwIIIvGmqEFbLTC2URwfKLtfC
	 +EVhLrFGTACrkte+0zQ4M4HKcygdPTkfk1Rrmx2S+f34AMVutpQUn8jQSaKjhD4AN2
	 b68Oy5Cgcx+vA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 143DB4E6F2;
	Mon, 30 Nov 2026 06:29:55 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:31 +0800
Subject: [PATCH v2 02/18] iio: accel: adxl345_core: support mount matrix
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
Message-Id: <20261130-work-v2-2-9eccecc71702@hexin.host>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
In-Reply-To: <20261130-work-v2-0-9eccecc71702@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=1983;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=vcTY1vlFzuv2SoiK0vM4PDoEL2iTZjUx/nyTNgT40dc=;
 b=OfFW9s4CRbjvx1sXZ2JZqOJ5J9NXNYPzzPrCkvAFz0QSeykQncI6KAVS4MN6H+R0miKrgGE4Z
 eHvQjh6Kw7oB2DlOOvg4si2wGPlpJSD3/KGPS/0acOD0mGCBo+6shyZ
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
 drivers/iio/accel/adxl345_core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88c..44816b48f6 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -203,6 +203,7 @@ struct adxl345_state {
 	u32 tap_latent_us;
 	u32 tap_window_us;
 
+	struct iio_mount_matrix orientation;
 	__le16 fifo_buf[ADXL345_DIRS * ADXL345_FIFO_SIZE + 1] __aligned(IIO_DMA_MINALIGN);
 };
 
@@ -248,8 +249,23 @@ static const struct iio_event_spec adxl345_events[] = {
 	},
 };
 
+static const struct iio_mount_matrix *
+adxl345_core_get_mount_matrix(const struct iio_dev *indio_dev,
+			      const struct iio_chan_spec *chan)
+{
+	struct adxl345_state *st = iio_priv(indio_dev);
+
+	return &st->orientation;
+}
+
+static const struct iio_chan_spec_ext_info adxl345_core_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, adxl345_core_get_mount_matrix),
+	{ }
+};
+
 #define ADXL345_CHANNEL(index, reg, axis) {					\
 	.type = IIO_ACCEL,						\
+	.ext_info = adxl345_core_ext_info,				\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
 	.address = (reg),						\
@@ -1902,6 +1918,11 @@ int adxl345_core_probe(struct device *dev, struct regmap *regmap,
 		return -ENOMEM;
 
 	st = iio_priv(indio_dev);
+
+	ret = iio_read_mount_matrix(dev, &st->orientation);
+	if (ret)
+		return ret;
+
 	st->regmap = regmap;
 	st->info = device_get_match_data(dev);
 	if (!st->info)

-- 
2.53.0


