Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382850;
	b=AkPUkGvvwXcGm+wblgMD1Nz3w3nH/LCZHE8kboBroflo53CWx2qxVdTBtOhnwcuq9Xn9
	 FutkJw+XOD5wwlCcF6LMi/AzwWS+sGXxJ/1YdYWl875YCFviTLuo4afA7lQTlu0+2RaB9
	 8OTg6nxlTI7+0VljKGwl4P+XgcNQKhw7LLXfum7VQO5zCFbP13zpI8LQfp0c9qe6mVvjz
	 cJTaD5ZIs6O31nj7PO4LJxI9Tr8qLsgViJ/Dah9non+Ctn8FUzMD1/eIrBDBMVzMLo0fa
	 qqI9Dw/igkW8eAZNDMEEH3G9nXzLH5BL5IGRnHgJ2j1lnwERV22S1RLPzBn23OeMo6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FcD+Q806sOY46zJaPwzUnvCs/56oKo0UVMyDQsA+D7g=;
	b=iHClgHuVKpQid5NB+i7DVNN/8A0uKxUkhzziyslVFsRK65qThJ8ULFO+/QuNXtpki0wF
	 sSOl/tPmvOJgKB9eiutAGy9JZd7bZnkMS8568wkzcbHNWDAQcvs3F5sMYtl0uIGHK1XOv
	 HL+r+iFd3aIs2vfgS9N91WQtn7YS+k0NraLtMH8fqpQXWOEVT/0sy2ET7j7MNHuGqmRMd
	 EaT7GcR8Q6y5LjnXLsNNZLRzZx4DetH8V20CPG9FICKImrA3asU/Y1wP1SoT8RcIcoi1p
	 QFcB1jm39FLUJC6dA1Z/w42NKYP88ioyIJha47lBMimonx0c0VeTfDs/1QWZgoYcauQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fStoqMl2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B44606A336
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fStoqMl2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382850;
	b=xzngDu24pqEApytJY+tZKLX/R+BOkjd2GWwluL7uB/PyVnY4BSVtiiXWsuviQH9T9mHh
	 GCA3QeYGHkvXCCnfBmOZ94ibIKJcduxAHBtDwqXTAIf0382kZUAdcA6+13BdWWSJabYaw
	 /3+5sURPaTXIAfgquu2mrMAHHoCpu3uXTbEsIaq/evO5jE4su8cUk8ftNdRs68OGYfBaV
	 O6fHT4Yf8JlfmuIS9RGm8Qd5SRcddoxO4a9CzLhvuuD7DboTfgFpuS6G89JX0hBT8vkdf
	 wbv+lsEK8T9dlFJE/hbNtIfirTxmC+pG+PylRa2CKGfKQ0ZzukrfFMJAXbP+W7gZiwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FcD+Q806sOY46zJaPwzUnvCs/56oKo0UVMyDQsA+D7g=;
	b=MIb4D3n7P64ykr0d+vmc+huuOfqjG1vc1F0ARiO1//o3y2Wp80BUYrYwDvbZNSKy0RK0
	 QjosOleYg+91XBXzvlLiQ7cCQQ9Fp07vbUAZPIL9/agaBRpbx06geLaYlc8bF+baaAWxh
	 0qda9yqu9L51X3d4QiJZI9k0dARK5NIICHsbmre5f8Pe2epFB2S0wigCGaMM1M73Fg1FU
	 Qi39SPkT8BSXC8HTCpPlHQtZNJVX/RrkUBpHMYOleV8McypaxjoHWMoJErgZRYQJtAE5m
	 P7vrypGIdSnc5KNlyRx6Lik6Gb2nZ0Xt1yogAALOL7NODfGZ1QoKZ1HFAECbZDzNI6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 885F81F0092C;
	Fri,  4 Dec 2026 11:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382850;
	bh=FcD+Q806sOY46zJaPwzUnvCs/56oKo0UVMyDQsA+D7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fStoqMl26YRrwTo6sgjcrMHQl8JGaHT08fc4mtiJgc0xvopS/G2l1CYx5yCCFDQcY
	 08ImAdrdSYonpCQSLFE6UcujwngUIrkPOQcm1Yfmy1z8TfvGaQnu6B8fBB1DcjYJ6i
	 dFP4DRK7DxEUZpPh2OXHJHZiQ1Ri8NJbgPAc5kMWFglFqr5BS7I/jUPhsb3DXbslnq
	 PQEd7rI85x1D5AWNtGdIjZS1X6MQvczaqW9VH0SRyuu6+Kx/vbuO5AZUSur8n0h30K
	 WEO06DxtNp5Q21RJXm9S83zb5XcYQTzAHxPR3Z7ENl7xLufCxH3tyMBd92S8GfmmPs
	 UZTu4ngHSGctA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4F314DA7B;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:02 +0800
Subject: [PATCH v3 11/18] iio: accel: dmard06: support mount matrix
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
Message-Id: <20261204-work-v3-11-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2325;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=DAjyh2SeK0xOaVn7gNDN2fcGGpD4JaNhhIwdZzaPiOI=;
 b=NvAXggjTMhiBrXhLtjSCRTGR5/+PBdBVi2rGmzuc4Kv0aAJJa7EJHkETEI9aIlm0/Ct/uWXrO
 tEYiVxkUj+OCDl0zK1SrchuZjKpHqwvLhD+ZZQv8XTGYRFSBR286xpn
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
 drivers/iio/accel/dmard06.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iio/accel/dmard06.c b/drivers/iio/accel/dmard06.c
index 82816fa443..b7b152cdc7 100644
--- a/drivers/iio/accel/dmard06.c
+++ b/drivers/iio/accel/dmard06.c
@@ -34,9 +34,19 @@
 #define DMARD06_MODE_NORMAL		0x27
 #define DMARD06_MODE_POWERDOWN		0x00
 
+static const struct iio_mount_matrix *
+dmard06_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info dmard06_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, dmard06_get_mount_matrix),
+	{ }
+};
+
 /* Device channels */
 #define DMARD06_ACCEL_CHANNEL(_axis, _reg) {			\
 	.type = IIO_ACCEL,					\
+	.ext_info = dmard06_ext_info,				\
 	.address = _reg,					\
 	.channel2 = IIO_MOD_##_axis,				\
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),		\
@@ -54,8 +64,18 @@
 struct dmard06_data {
 	struct i2c_client *client;
 	u8 chip_id;
+	struct iio_mount_matrix orientation;
 };
 
+static const struct iio_mount_matrix *
+dmard06_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct dmard06_data *dmard06 = iio_priv(indio_dev);
+
+	return &dmard06->orientation;
+}
+
 static const struct iio_chan_spec dmard06_channels[] = {
 	DMARD06_ACCEL_CHANNEL(X, DMARD06_XOUT_REG),
 	DMARD06_ACCEL_CHANNEL(Y, DMARD06_YOUT_REG),
@@ -140,6 +160,13 @@ static int dmard06_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	dmard06 = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&client->dev, &dmard06->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&client->dev, &dmard06->orientation);
+		if (ret)
+			return ret;
+	}
+
 	dmard06->client = client;
 
 	ret = i2c_smbus_read_byte_data(dmard06->client, DMARD06_CHIP_ID_REG);

-- 
2.53.0


