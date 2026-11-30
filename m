Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020222;
	b=M10FUme3bB0pXJnTuR/aLRjSUrNiHeisQq7dL07SkYNCdo3jLUlaKasGjFU9WVVysN18
	 +aQxMrL0hmR4f0NDGSC9C/EkBalQ+mSjGYfgqw5RlBxk5tTg0nF+MJ5lyDpEN78jekjN0
	 wxibHtXlKZcZ5d3SEKJxMTUmh8UprfPKuSbYSQ5jXb9rtGX0a7GP/rbZtii2pmgB2lJxR
	 8QuiQc4qviVhX2cqmViVQ6+RuwPzXOWM+K+4k/MH4BpS2VfozTDOGVEVFynIWwwjOe75y
	 Jd1yckr+V2UI6VmKQq0odKpdm0pB3J0ZWZ/yQ0T+XFAP64OctwlpUVX1/zVUh0pqnMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020222;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J2/mfSeW3q13qkqjGywdc6iE4W8NA0OSm/xvIGk3UWA=;
	b=Z1p8FXVCHKw7tqCatbU4gzRuiEbAzP6LqgfYjNEM3BW0gQMj8Bk1lVsyy/m6QQ76FkZv
	 kpu3h/6rwnmF1qo/q9J5JbxfkPHVVJnuI2doSJQjLXX8CcDCgh14X/on9z1mjpMXN9xDr
	 omGgxis9ZfFVImHDgASwlRAv2xWyVaUKbmYN7wrymSVeKI1B7ptxtE5hS4xBheIA02Lqp
	 vh4xgc9daPSHwRGeqgmm7Pnw+vOPYe/bX6zNkkbG2lv3UupELsJEp16SmuFHVfJhZb72a
	 jwKy9/E0sgxIyWuht6RusU/Rvqm+dBblJ7//4SiqUuH//lGX1slDvVcgbqLiZ9VRLuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Au+KCq0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4238606A6AA
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Au+KCq0L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020221;
	b=NxIrnJVhKgNdWC7K49zbkd5SmTB3ln700mqygZn9jLYiHVcADhTs/ZPHK2/3KF69aekE
	 tdF7qzYxopXxZqynO+te7wQd6ebTrv34cOwANliAD16mKpIersgVwAJxsSwx27DWCn8E8
	 sCSpQOOPYmmeT8Bb98lzqUaqkl8VX7RQXS8u2Yzz4E/68JvsJ9NNNSNDrezB/Uoy6Gcyn
	 0K9MYQEmKNkD5VFXwxTNpVQfQW870H1MFCEYeJuIs9hyFiBLrOU16TmrHZgcs/PQT7BDG
	 9RcTTT1MZDbSeaumNAqwyQqLYNwYetGXRKRZ93QgGRiSgiIF+4nyH/SmE/NOKGlbruA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020221;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J2/mfSeW3q13qkqjGywdc6iE4W8NA0OSm/xvIGk3UWA=;
	b=cLSbpva5xBYWE1zxATvVhPcMQJprb/I+gKR9PD4CdP/loajacRadXrxR7jliAxRuWZ2l
	 4sYmSUzx560hLjuszisJHTixYApj84z4nK2kZdVnIDSj4CQ8Pa2RHFCMwIdP0yvGO6vXl
	 wEp7P5mesP6yo2xO8xMCEjKb19e7pKYCOT/ykoPaWLD4SCQWa1+m9IwBOlfKidDvnqutc
	 o0o59CFO7UbwbatxytTNjgN4L1MngU1QBrvqUGfgQs4tZVYGXZ9wH1HCdM87p8CgghGPd
	 a4fMqSjd6iy99CoBmODO0bajyqHw+SaTNE17/72aO2S1zMsng9W39QIFagDoxbuKh4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF19B1F008A0;
	Mon, 30 Nov 2026 06:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020221;
	bh=J2/mfSeW3q13qkqjGywdc6iE4W8NA0OSm/xvIGk3UWA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Au+KCq0Lm3vR54xsajz2HnGJLHYiyFcDNOUGdRejXXGqqqyFayDV9UtrTcS+60y4u
	 rYu98GHTjgcRAVOJm7c/H5A0QwXN2IPHvkalWKOt7AYbh94c7U1rF6u/VvY5SxSjRp
	 vh6JCD1h7Sw/mtcxqLe4+bjvIRmU7Zvi/CJu399FfXyJh8W5h+vsJtd9CG8rG118h1
	 ohZ0cy0b229KIqca2Y7RTvWn3nL7b0o29UcTIk6VNCPDRh3SkQ8y1UpY22UheJ2g7X
	 +kdjZlVzPXSVdLze8eLh0eFMM5bv7byZdYuKEK0P/8Wga9ichI6uBePtURuVK0XoWo
	 e/14UUgMc42vQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BC504E71A;
	Mon, 30 Nov 2026 06:29:56 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:41 +0800
Subject: [PATCH v2 12/18] iio: accel: dmard09: support mount matrix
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
Message-Id: <20261130-work-v2-12-9eccecc71702@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=1795;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=hJIeuJTti2YLRvvGPI6QH8nDocXEVNMzIQOPAU8R4cU=;
 b=MHDrqS2WYFo1npu21uISIIC44jIpPL9O7Imh90N8ktoiDTyYHBbivRQFRMtG/EmG+rkqESxnf
 bcalzARfE14AFzQAuDTptliKLgs1Kp0zZCCubSHt6DaCUbzxfJf9ooD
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
 drivers/iio/accel/dmard09.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/iio/accel/dmard09.c b/drivers/iio/accel/dmard09.c
index 6f0497ab61..7990072b13 100644
--- a/drivers/iio/accel/dmard09.c
+++ b/drivers/iio/accel/dmard09.c
@@ -30,10 +30,26 @@
 
 struct dmard09_data {
 	struct i2c_client *client;
+	struct iio_mount_matrix orientation;
+};
+
+static const struct iio_mount_matrix *
+dmard09_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct dmard09_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info dmard09_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, dmard09_get_mount_matrix),
+	{ }
 };
 
 #define DMARD09_CHANNEL(_axis, offset) {			\
 	.type = IIO_ACCEL,					\
+	.ext_info = dmard09_ext_info,				\
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),		\
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE),	\
 	.modified = 1,						\
@@ -106,6 +122,11 @@ static int dmard09_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+	if (ret)
+		return ret;
+
 	data->client = client;
 
 	ret = i2c_smbus_read_byte_data(data->client, DMARD09_REG_CHIPID);

-- 
2.53.0


