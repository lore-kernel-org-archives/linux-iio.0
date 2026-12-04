Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382854;
	b=RkMVJMxi+1r/VAUOaAEqsFVKlO3mzSUHYO3wrlUjWRuKXEaFCFmLorVJP454sTpK29BO
	 P33APUEIpXeib9h7sVJwP968XMKXWEXAGvkXffrDwNvvs4Ybipu8e+GqtEUtK17CM17kE
	 +7IfN4UZQGlOPwG8XrgKZE2E+vVhfOeVkGVmq4vGOnNNncEkLqeXrTMYq838F/+CmjGef
	 ntRo74vsLzLblLUffy9nU2cX0L/R4h0eJt9bmMfmCu0xOzWg9FG5mIn2v6bLVW9QuH95M
	 3g2QH8/CwuQiW2GI0Z7jwf0ezT2Ycxd9MRtnmoVEmduqG8wnZU///yVmYeaJkjB1Cgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cUj1528u0I7pxkVXVFE9aIvAEfd9RO3DXFlv/EvrLys=;
	b=vwz51GJwgThlH5YAakJvzHfuDuqHG10dFlkW7bIAt0v6u9wNZSjtQL2kcoxvt+i84BMm
	 X6CGrr1p2eBV9F2iUEmRpxOWrZ/ECbzzV8m4ApNORCZ8BZPMhxkK+ZhxnobtqxNGTFH/+
	 7gF7Gg3r8JtKMQT1GrSdS1BeVkWHzrMZESTrRMMNkiMAI0gOvEhNJFK6ycLxHuoB+CzGE
	 YJ24h/kxDjzfapU6eACiYyaFsExwKt+iX3EX8sJUAfx6Pd8UgaYZBWJPEikZSnvrY0QpH
	 +7e5APZFcAhW+w1Zib9187riuCbIkfrx4wKTQsw9SLGDluiOE+z4XeZAtZdcA2eQuPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Au2VUjfV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3B8606A32C
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Au2VUjfV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382854;
	b=r27STEJNXUWEUgsXAqrKLV36Rgr5dL90RoIeI/7d4M3ZmtP0PL3p5EBNF7IU0492VIgH
	 xPUiw68KyB25kY64im9f6vr4hQFzpDttYCYizG1GfhhJO4J/mumfJYMX+njNkhWICoWay
	 A35yH0Ub5ZBsjJgaKaoQ1QUkE40HOd/0YkchvA4rhPx/vQiw4AgPDqzbkbW+vfrZCrAMv
	 XGZCoRo26WYM1hGtxrFEgWTMU/00WUq1//0XbOcJ3N0nNtb6KIv+wGu9eDxAlKdS8pdDa
	 JuozWQvalBRkZ+ZOoBa1MgeHSTF4ZVMc7UaG7NqYwOT8wg68/p5tpeIvh73o5dBaT6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cUj1528u0I7pxkVXVFE9aIvAEfd9RO3DXFlv/EvrLys=;
	b=fz71u43MLBAvMHAqg2AyIGP6beU2yHpPSsYhiElQdBBQnjOVCq6PzRBfmEWzPM8hGdDP
	 GVjv+5YmoQGd2zopvsMXArCxGMrY7XVM9d7IHrqXgm8HbHUYRf+yYFAbxt3Zlprda6Ohc
	 xCylUNDjSGAPztCwQFJwUx7UdOCKstciaB52KDebTVdiClBFb9XUHVAxKUeVW0PcJmFTC
	 F6lVIAmcOYRxBlDWdTXBlmOV9fMofnfn7SWUwMrGdfLPMIkBgDe7WjObyV69yUaoG6sVL
	 XLaJ1yjBri547OI0wkhs8d/RLd+sJydPSxJrLBPAjOpcyONln08og7qTNfvi6QJtT2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BAB11F00931;
	Fri,  4 Dec 2026 11:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382854;
	bh=cUj1528u0I7pxkVXVFE9aIvAEfd9RO3DXFlv/EvrLys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Au2VUjfVyTCdSj6oaGPnDkSLzzqiRHX0nYdQ73AD6wWS7gUq/OvIqFUMZXQosRER/
	 Cm9XYxPqA8ySR3NnAUwbYb/8aLiU+T+NA10LaB0iZTX3QFKgZWT9yK6IDFbOt3Wj8C
	 Brf9bGPMJecmvKjLi3qLLfJBK9gAmCPxgpUZ43hYgK8JEJTVq8eNZbtSSVLOpnTy30
	 obcaIcCGvCFy6cX4O8t0jUhDa3r9Foeho9/7mlhm9LIoiFgoWdKNqKNMujMow1+QQC
	 Gc7a+0jvxfk+BfurQlLksy+JelGM8waoDYCAsb+5Ies9tZJWzsFnqpKreDcgcJT40k
	 Q+SXl65g9+5fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB4CB4DA7F;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:03 +0800
Subject: [PATCH v3 12/18] iio: accel: dmard09: support mount matrix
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
Message-Id: <20261204-work-v3-12-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=1885;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=hyTgnrgN0GaS1t5xkMjXL3Xg/oMziHUNA/rJ5bYpZT0=;
 b=ejxP7q2+neuKtxl4tv9SXE3+B66wG9wuT61yBtfdwkB6av46QT/TaUQYvBRM1kiT33SrQvydw
 aR4pNMdbaInAV83er2YT9JBHJTc3SrQ+kPDrA7RdWNcyo+jTpJ6XAWx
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
 drivers/iio/accel/dmard09.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/dmard09.c b/drivers/iio/accel/dmard09.c
index 6f0497ab61..8c308836f0 100644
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
@@ -106,6 +122,13 @@ static int dmard09_probe(struct i2c_client *client)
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
 
 	ret = i2c_smbus_read_byte_data(data->client, DMARD09_REG_CHIPID);

-- 
2.53.0


