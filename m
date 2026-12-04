Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382853;
	b=PdwmyQjqZjfs81cfowONMKgqj4oAjHAa4XBQtKzEiCHsJ1bhM+NNGDQEJQ7kpLG+Z8eg
	 gLy7LuFCy3A5TZMEv7W15Sjn0IhT98OQMJCBVvIO+6xV7FCQJH32w76BeAk4rc4c4XgSh
	 AkN6PBJT1q4o+bKfSbCAGTNtHY08Xu4rQZXbnKAijo6ce0IMl9Y6qMf9F/LOlCjvetqvq
	 iHNZillp1g2Z122IcHDDkGpPnauQgjiCFjzcOB9De1ch9OQcTUXdqIv5BYjOiM7rPPEuh
	 Y/SVVGBCqtQsljEC6jBszSdCUC6U2EUkRtcHn2q/sseXboeI6F72opcBV+vx++a7dSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UhP2ZHH7IGHPRhLCRuGCQ9yuLrqh0aOsmWbIOzM1kKo=;
	b=C8XR13juCRuz2qP53jXoK6rqrIpTdF+H5ulRlLyOpcW1MEXpRzTJ5hDk99qIsZfYgRUL
	 y1kGL+WE53YmJbLKTeuGHUKxrQi2YlPyDq8JRj+ZonkcuBAbdOLCsv5t+fSnENZWDhKW2
	 yxqpySdixR+wAqkXxoukSE2GhUrc7rn6XWGij3Obx2wWCT30OP/sWZtkQkWEu8p2k9/UL
	 fFDJUzhiktzMhIBUviVL/ubmA4e68cC2tJr4FrAbdRTK469MkY2vAAp1ILnP8cHu5+Opa
	 /FRSHF9IQLZSsmFvSIp9ms3bwTNj7/Lfw8F/t+bB/rPz2XtXULGHKux99264WLpD2Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGF2kiNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201AF606A32C
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGF2kiNa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382852;
	b=MBLeHCO7QQotixtpeFm3qM84Ep0EGLPoP26/i0yaGlSSyd1gbyYnKH7hM7x4By9VJGo/
	 k5w4CNplmr/tfzpU/lY5VDtLIpCAuJI5EVCao+M9O21x6k9IPva7sI07el5BxI2vZiBle
	 ZFsbb8GGmYtTd5TtymlOwBgfb08sS4TTunnl6LFtT5bxtXqMYNwpVHEknicj3lgN139pY
	 cud80ZjKwXiDWmnQUvxr47Sxod4lxYkafqAayCMHPWI25jiptICh7yqiOloC8fq+Qh990
	 WCVK2OaZbFcGzJknpjzESCFnwlEccEKTn4T4T03U9nDdl23UAGqVsWLV+iacK6+Y41g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UhP2ZHH7IGHPRhLCRuGCQ9yuLrqh0aOsmWbIOzM1kKo=;
	b=V9JKGteiUYNnJ3iRTkL+32eCucNlLCpFgXh7XbQwhGx1sQYb/d7s/8i5td7k18hKbG7g
	 O6SE0NJsETKGPpGW9NWriQh4GkpfMfI15xQ0PgvNkvzuWvK/tu9ECbYdX2w0agD0cBxMl
	 mUoq4gWHcfyO6cvwwfi+1gQJIxahJKQeKCgx0ryg0QKbEaGO+TVvR1daQv7CSIp+9T4W4
	 8VTv/EeOxUYZFunuHWg9ar1M2RuMBG+NH+ntViUKfVggqYopQFQ+TqOs4SawrX0qDWX7B
	 kp6cuKh5btJs8fPvFdD44tA9qoFDbzvvCbDcaZjs0lCW8sJVejqcaRVUkBhbKC97jsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D81F61F0093A;
	Fri,  4 Dec 2026 11:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382852;
	bh=UhP2ZHH7IGHPRhLCRuGCQ9yuLrqh0aOsmWbIOzM1kKo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bGF2kiNa6neYTB941g4g8SM/E1pgDmDH7xh2VvWb/h1OEJMqXOaXiC0YEoBpO8Ozu
	 XEwnJ+nH/QHwTFZ+0UMdD2zjdBHp4iJSEJ56xCMAXyEwbl0FeLHNTX0B/Gxem62ZUI
	 scfzfaq+x0y3khb5+CCZ3GhWodAxTtG56gvOq0kKNsd1s5lEde4sHbn34z3H1kMMyp
	 Wv7iIki8hfnlI2QrqUgZW2F3+ZFh8KqgN7ZPCEEhWsfkirWPcgqtLY2IwdfuAROEta
	 Tfs7I8oPrKNcPuNJmaRyttEHj9JOh+b6SfOvTKqW9uXqyxxUnYgtKNLI9KQC4sWmw1
	 sfsAeq6rP+RqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 550124DA6F;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:59 +0800
Subject: [PATCH v3 08/18] iio: accel: bmi088-accel-core: support mount
 matrix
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
Message-Id: <20261204-work-v3-8-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2157;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=0k+oX4VnXaN00XJz0icEQyLoXgt57D2f9EPL6Gfs8TE=;
 b=/8dtp/9L0QFL6NOB0dKvUV7BSgflk0jB+1V7Lrel5+naCBzzVR5SKa+O8NDeUQcKdml/LlS+3
 cKJyjTJ5RjqDpSV6BngBapyK1cS8avWRq0AzwkiBTXTpbGfjQU6Sn9i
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
 drivers/iio/accel/bmi088-accel-core.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index c7da90af0d..33ec4f72b3 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -125,6 +125,7 @@ struct bmi088_accel_chip_info {
 struct bmi088_accel_data {
 	struct regmap *regmap;
 	const struct bmi088_accel_chip_info *chip_info;
+	struct iio_mount_matrix orientation;
 	u8 buffer[2] __aligned(IIO_DMA_MINALIGN); /* shared DMA safe buffer */
 };
 
@@ -433,8 +434,23 @@ static int bmi088_accel_write_raw(struct iio_dev *indio_dev,
 	}
 }
 
+static const struct iio_mount_matrix *
+bmi088_accel_core_get_mount_matrix(const struct iio_dev *indio_dev,
+				   const struct iio_chan_spec *chan)
+{
+	struct bmi088_accel_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info bmi088_accel_core_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, bmi088_accel_core_get_mount_matrix),
+	{ }
+};
+
 #define BMI088_ACCEL_CHANNEL(_axis) { \
 	.type = IIO_ACCEL, \
+	.ext_info = bmi088_accel_core_ext_info,\
 	.modified = 1, \
 	.channel2 = IIO_MOD_##_axis, \
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW), \
@@ -555,6 +571,13 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	dev_set_drvdata(dev, indio_dev);
 
 	data->regmap = regmap;

-- 
2.53.0


