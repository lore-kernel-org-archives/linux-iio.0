Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382857;
	b=I8Sge1K+bAHpkUnx3rWqj124kqfZ+181v+wmOjvoSneWJMIDQqOlMRd3Q513+tyYCpAb
	 Dop6KzPCFdlSIc108eO8elmcIgL2MQea3q/Zu28oTfjICA2gX2K1ATXq43kLIX6GZuMAD
	 0Zc+d3UEZMGSlcoN2sT/9tNdTwaald0eXlHuSh1NZ4ZmkdaBAHogM568hes6733Ai7eW2
	 ZxaaibKIyJFY8qTqcanbNlJZ4bsgqmjLvR2BTsLYCt7N8Wlkr/mIJJ2DOYJDUetQnip37
	 7gRRZsqximU8tj8/7ZP3M5Ct5PQjTpQsATLcxujdyMhNnFRCdUGZNvCi9RfQ17PKgug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yl1MD2iul97Rxij0Zv86aEUkqBDMLD/D3WYaC6E0tWE=;
	b=B1xRmC2IMN2a7dOYJFDgVPlmB9och1tymYedsUxNKiTtbQto2IUtnxZddRD8wjFC6oz/
	 f7qvyRO/opVCgimH8b69grzC9buaHIHolyMf2+PDHAc757My1k+M8jIvA00kAJZzFEapc
	 52oa8LaHOv9M2X3qQKDHO0KLSM/cWM8BCkc9S7W6tKPo4PARhnbIrUACF99X/G0YIAqK+
	 xigvLRrHxemA0PgLfSP3z5kTMInvPktL2KSIz/zfWgFCbg147lpWaYhCSj9wJ1R60qYPS
	 dkmmBjhGN7/z88pMChZcY+nL5Xmev/xHaonB0m7ZMcgUXsskMgrlJgQfcdaXA9oBqAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y7h/YEsn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA746606A332
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7h/YEsn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382857;
	b=ku1OYnBZh20JfFkQw7bSzklc+vZ+sAJthTf5aTgfAUE92zZFzhuIYyDcmri2I4m6iX14
	 mbKlK/njwtt1C7fy4jxxIcnN2hijd4rPXcUWYOiy87/r6T+8Co9kYmGm0K3oB9X8HxXCL
	 NYZ8FLXhM9ulV8C7/4UptGhUhdFPK2fA9IUOuWKTVDpLdSbRfR/p+pyyv3kfJ42CL0CIx
	 Sh/nxIs12MiJX9rtAo3Wy+G6vZkuXKeq+7+ju4cSDr0ZcuqCbLI/52qojGVj/vkY71eJ7
	 Oh/RRzPYgHKP/SIgQH+IRm9WP6z5bzOimok/q6e8N6EgKr1Y/RovxllwwJ5WhZERonA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yl1MD2iul97Rxij0Zv86aEUkqBDMLD/D3WYaC6E0tWE=;
	b=ikRoZyQ5AWoasWQ1uaSL71+ZQnyN7sDbSfg6K+EWZ9t/fulyuOfw/I69CskkNQlGVayc
	 io0z9IOyB33fWst8EPX0G/joV7H+zcDqssUne0/C7V0g4zjDJguJjxsWvtXNbM7fTrHS8
	 AvpLPnd+7YWp+/9fo3UYvAhMUAHYWz7RO4eWyqh4MRcV3ExTw+woAizu/uKDsfc7qTR1k
	 BVSsQ28bOUhWuW+GWjzaJSJU8IyPgBMa9rIkkrHqtC/Ml9oDFcXKakkLVhkWHNaJ2xVnn
	 WWGfKci0SmMzQk3cpV09HzEkJ1tGLO+alHvl/TUL3Rv/+POKM7jHOs/8npc+WsyelfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20E4D1F0093B;
	Fri,  4 Dec 2026 11:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382857;
	bh=yl1MD2iul97Rxij0Zv86aEUkqBDMLD/D3WYaC6E0tWE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y7h/YEsnOR6mD0NgIGYfku2bs565A2RoHO1sGBYL3pX4H0K9JIcHQ+6rjmB5Yihlc
	 AjsCSCwFXziTxFQOwAhHVVw4KLNsosYsRoFcr4ZYs9jvDzcFeFj6zKej2r+y62Hhqs
	 /T0h69p8mNefUJ96xyiXZZkBgI4yfWNmy/H9dIt9uwsj5Cqphbe3/S6idliLSKJoxI
	 XnYD+VOQ2GGrdeCPz8pscKv9Ohis1OX+zCJWb7AGgM0yztzPFWqdXhyT5+gzqbxg7G
	 15bVzevBIboZkmDQIXonITw0BbFa4thDm5oPjzqTH0MKKlHrhUpIruShkMgY6noCzr
	 sywZA5IH/B59g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CF954DA8F;
	Fri,  4 Dec 2026 11:13:49 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:07 +0800
Subject: [PATCH v3 16/18] iio: accel: mxc6255: support mount matrix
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
Message-Id: <20261204-work-v3-16-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2021;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=EZ/3r6LeZ0osz3t28l4EoxYGb+Vx5S3MI9Ypv2noROU=;
 b=+9C4orjhhXFTAST3dwp3UzTCKUvHZ7cjMgJ/qyMG/f7s+W9Wk4HwthBrOAE9I6tUV/mS92VdB
 n3HFQc7cg5hDIlyPXT27V+KHskt5nBl6OfrjVwRgEWNOdLVA5UuZO7V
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
 drivers/iio/accel/mxc6255.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/mxc6255.c b/drivers/iio/accel/mxc6255.c
index a9f41cf27a..e14ca1509a 100644
--- a/drivers/iio/accel/mxc6255.c
+++ b/drivers/iio/accel/mxc6255.c
@@ -42,6 +42,7 @@ enum mxc6255_axis {
 struct mxc6255_data {
 	struct i2c_client *client;
 	struct regmap *regmap;
+	struct iio_mount_matrix orientation;
 };
 
 static int mxc6255_read_raw(struct iio_dev *indio_dev,
@@ -76,8 +77,23 @@ static const struct iio_info mxc6255_info = {
 	.read_raw	= mxc6255_read_raw,
 };
 
+static const struct iio_mount_matrix *
+mxc6255_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct mxc6255_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info mxc6255_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, mxc6255_get_mount_matrix),
+	{ }
+};
+
 #define MXC6255_CHANNEL(_axis, reg) {				\
 	.type = IIO_ACCEL,					\
+	.ext_info = mxc6255_ext_info,				\
 	.modified = 1,						\
 	.channel2 = IIO_MOD_##_axis,				\
 	.address = reg,						\
@@ -130,6 +146,13 @@ static int mxc6255_probe(struct i2c_client *client)
 	}
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
 	data->regmap = regmap;

-- 
2.53.0


