Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020216;
	b=ny6IbB6PFKg3iWwWFRaQLQG6PDmZx8YZJ5n8CXtTLt2uVKgK7PYArhlDGmWdGhSHgjoR
	 9AObuQqLj4YrEkQbbaDiO3TOW4336uKNTt6VD1h1FpY+2wTR0DrdIB6Ow8vNvLrU7mHuD
	 d1i/gG1I9+DFi+ADk5Wj2Hre7mHGrQb6RJLn4XLm9nWd06i2WfDei1HS2RShg0eIUlZ32
	 oFApAWznsMhOyy6gG9JJ5qahcOuEa3vZwFf9fFQ/wWZrtcZHxUWSdJ4J23bPzBZM6Magi
	 Hv41mC+UulFEKLhYJG71b1UM7GRuGNaa1qmYRQZhHlkRPCwF3czTpxAs30X5tnIQ5pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020216;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1nkWpORmcDYsz4tpOqVcZ/RI+OYe4CK9YUQkiQmamgs=;
	b=TaHQJ6JxQOV/vqaeHa+38dYwAkPTcj2mBO2b6Dhv3YriOLZjZBbCKz+uNZGDdHjsGA6/
	 QBTDDSaRR37/rMPO5X0OdNSi1eWGAYtA6GFv3zrodUssIWqXs1DtWMeBpHLkjcoNqHCqj
	 7PJakYF/i09xjBdVmqaMCBviz1dhb4mpLkpLMt1NKM7QMu57E85nZ0yatRUhVeBqIiHWN
	 Id4LQRsS9AY0iYkydUpWrt7x09CMQysmHemH90YaJAG8ImTlk8LWMfRY60QNtAXj5x6Dg
	 wfD4TTwBawneQyDdxkAU7VSX++/E8y6XbJMyDQKR0/B2u5lcB+MSqwgTdyAfg/az1pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvE4IbQu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C3F606A33F
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvE4IbQu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020215;
	b=XBL6akPKzWn19AesV/ZqXmkO+dAig+MPrV77VCDVHFbO4kdKIn1rVxfp3vgrxAhVHm/l
	 zSB3lsGmnTQj2neE77omA5xbyhOqJLzpgTNwGkghUJ2a+h6UO7ME23Xv1OO4J+IjD26ln
	 aYHpj/6wUwmCWV5RXf/Jbheb3pOwhZ+/WrmE72t3ufZmWM1my2kBtRtVqFHDhcJVTPOCd
	 kHfm3X/9ZkpLvDpZL7Zdlql6AxMiwbAkFk2v3ln+ps0uLu/16nv/lxLJri+S+sMncaQQV
	 4K23bTe+D24bpX6kbBkxP+ud2AW88QfXBMNbVNsbAq+Fo77DNclTq5Lr3818H+RI8fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020215;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1nkWpORmcDYsz4tpOqVcZ/RI+OYe4CK9YUQkiQmamgs=;
	b=eSQxdol4exWEJUHm2JVYZxrLNfLgZxYIN5AgkSUYAVlVedH5WeG0b4zUgO6SN6coWcQ3
	 FTOLbrb13yErC2mE0cpJpv0sgVSu4lw+bgSLm93gDeEXM6VDdsRUBpedxXiBUkicfgOnV
	 tBl7mUF/kWeh56pV24dqOhacGgG8UXsLZaJk3XxYDzBuhL41koBjwEUAOPOfh3jOolXmy
	 Lo0wHZHwP1cQlj96Yw8Py+p9Bcf+IAWtS97s8Mm2HzvPhfyN01IGfSvu+MGLB7jg4dT/f
	 BOGLxTQYCkZq1Mz5PGDH09IpGeGfG+rzF5zU0v2FMTihYTW8GYHeU/EWXCHg91VGDHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2DC11F00927;
	Mon, 30 Nov 2026 06:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020215;
	bh=1nkWpORmcDYsz4tpOqVcZ/RI+OYe4CK9YUQkiQmamgs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EvE4IbQutEsGOMzhMEik2Dl2J8QlbxpeUHG0/+QZesEIsCIrbA2dmWohxtdQybJTr
	 mbwZK1VQdlSb8wnnf6p6LUrL31cAWup+cqLid7/1qCz6PUtRU3mfJMrkOjoJ/1PZPU
	 A4/oiKyrTNKNfcDNGX2rowb+x2aZG/tHzbuewQK8hr/yA68N8Lv/x4Q2T8LY0YKnHV
	 lmoyC5EBKVHryzLlTC3h9HEnmkiMaiCvfJj0YFE7zsE4gyakG4vNuApaYVYGCqv1Fq
	 tnXa9s/ascJ5qOX8QMFrRDJdlHwzHl+NS+izApOwiJHE7ziS8a8MX1gUi8oJMBHIcI
	 RLaNwocbd1cWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6DE74E702;
	Mon, 30 Nov 2026 06:29:55 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:35 +0800
Subject: [PATCH v2 06/18] iio: accel: adxl380: support mount matrix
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
Message-Id: <20261130-work-v2-6-9eccecc71702@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=1882;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=Zzd3Lqd5elw8xatNclP3p0lsUYFjC24Cd4jjuYnuITw=;
 b=aH1wpjSE9yyjcyagM1HxAKqGll8wisggXQMrb4kh6dHtL6sdAPUu/qK8u8jtALpzCwydZXqLC
 uR3GXhMD70HBqB3ewsa/0SiBYDut8yoNlxPB8tl7PXmUgjurubXZYcf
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
 drivers/iio/accel/adxl380.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/iio/accel/adxl380.c b/drivers/iio/accel/adxl380.c
index 03b1403035..ca94303a49 100644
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
@@ -1978,6 +1994,10 @@ int adxl380_probe(struct device *dev, struct regmap *regmap,
 
 	st = iio_priv(indio_dev);
 
+	ret = iio_read_mount_matrix(dev, &st->orientation);
+	if (ret)
+		return ret;
+
 	st->dev = dev;
 	st->regmap = regmap;
 	st->chip_info = chip_info;

-- 
2.53.0


