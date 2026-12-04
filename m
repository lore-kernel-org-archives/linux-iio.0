Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382842;
	b=acn8GabFEH5QRSh4ZrPly6vZyqVpNhJivdilYOipLn+gS19V0SlQXgQQVL7aQSJgRhpA
	 NpNam2GHIBl0LPgZ4l/Zaw/RFCkeKEia1iyCGiD+F7QUEFR0FpeA6wq+avLy/aB8LZfcu
	 8GXCi1xRfbB3ANx1fyHCEk0WRVguCVs12Bsxoc9m3qRitRlUhHpYDYbIP+4yU+AxWrgme
	 PJUehSBj1AONkyp6e3NMxCAtol0KsLBqj+yOaGmh9Rq7nx66vE6zagJaPMUaBu7hzAh7x
	 GgUFHJbolOw/gx9giKqBBCPYqmiWMpf1sURt5pBxmSoNH8CIcKk66vJTDXKLRCI2FcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RCCScdHHlD9zucqEvHpHxukXB7bLSMy5+Ihj8bzbR74=;
	b=GHvA/bRBxR4EVGdHYRWWZG8DEMG8E8anQIXpw5qkfI6VKg/LvD0Vsf/jHO/9YdnKaWGD
	 RFGm2GjTp5XSrBNJBwKmFvFRqz9KL4KMrwN6Q7LBzfxn2VtyS+UG1uyOoyE7Ad6quOWuu
	 rd/5pHw0BPA3XgKvJ9ZXR3OO8dJhmhj9xb/y+5UeTPkx63bo0j0BAE4BptyXljqhP+HoX
	 YGV4Fc+S23uTkgQ1bv8LtcKiE65KCpK+WRQkFuaXX/HiA1IabONsLU7vXXYWjC204q3RE
	 lMis48OYzrO1akn1Gka3KEkI4R5e5grGocqVczXAMFdfhKXzoN2R+R0u6Xuk/BYh4ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GW/2oZVp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38B7606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GW/2oZVp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382842;
	b=NQkQJWFwVeFdZJd1MO0B1CXWKyIAcG4i/wfas4reN7xKA9uHpOWrBgvFmqMzq2cBhFhK
	 ywDcyDxhZP5jMnbmDpLJyX5OpzHIQKTQWWeHhitocFvwOhs5NIICvRNs+pXGrIPYiPJHT
	 SxLW1iGDshQ4pS889Q1D81papVb4IUY8iH4mvv8lLdqPuAVo7hAuAVgnLONtz1v4sdMUh
	 8Uqmie29FzkMdj64WBexHP0QI9jzrp2R6S9OlTUos+w5kBNgOUhDwkji9lBXNeGf6dDoM
	 mhn6P2+w2wS9rk4foxavHtcC9FaKRuomMn7HgZmqrCvOpXK6wxXG9Fl/pOPGPLQKKMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382842;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RCCScdHHlD9zucqEvHpHxukXB7bLSMy5+Ihj8bzbR74=;
	b=Mg3asgv5V297Sci5uiKPWCKnOduR9FJAV/erCDO/OMp8Zyby805ztACVeluGnozpaLXK
	 dknb8ZcEnlPE8R73+TZxzFZrOZd9RmKyGsRS1f6KnKF3pC3SRyrJSGewmleiKqOQxa321
	 i29kz2VC8J0Ke7sLJt77RxMSUJFp9+gxGaTVhdH34jXSZuB7gAeUu0pstfcZiIiPs+cb8
	 rnp7c4TWqZ2u9uFAXdqmR70FoD6eGfMBqsRptkk+kgQod86CBERVDWWaxHOvWqSfquuqF
	 oOsqAdfiYOzBjvU/epwsl3GZs6vcf36Kih6pjAbC1XLTFySgZgvQRD5z8i/lPpjQIDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D203D1F00931;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382842;
	bh=RCCScdHHlD9zucqEvHpHxukXB7bLSMy5+Ihj8bzbR74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GW/2oZVpBKHiqUJerDGfTcCVu4LtlyBSRrPJI9DcbZ0Yi7p02vHEM4IWUD7mBoypb
	 1RXukqQG/fDJVH2NmSWAExn8laI6f6O3QLJt57kgRJ8jNak5tm5Z7DZ+0YYWuhHCnX
	 qo2+yMAkwrfo+gOb/bW3mVTBGOp618a//cma/EKUX1NxG1CFCatRIa3S4ea30hHLF1
	 uLEbwNjPOgnq/l4x+hKLIPpU3Vo/1pZXO+PllKIZkFFBI/H4pa6IraTS8Vfe/mcSF6
	 tZQ5TrNhx2kNkDYgLgVIqjbnXFWdK/mqL5gpywUJdPRsl3Zj4LkqCZRwvW2woz0Bap
	 lNOTZ9paMuUOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62B1A4DA57;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:53 +0800
Subject: [PATCH v3 02/18] iio: accel: adxl345_core: support mount matrix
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
Message-Id: <20261204-work-v3-2-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2062;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=wNgmSRJmaGgh+OM0UrzBUqMHBgJmpJOBZobPFxe4FPg=;
 b=8JGkRMEDfBKK1PbyzhtyAOz1SN9oa1nsjYnNz44cn2uQMCJ671bBBETQ1U+rxe3tfB0+3geYV
 eQ5AE6JZyiQADYnZCoDKGrZd3V8ilN2eCtck4HSY5/SZaTVUXMcpnfa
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
 drivers/iio/accel/adxl345_core.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88c..98885c3e94 100644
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
@@ -1902,6 +1918,13 @@ int adxl345_core_probe(struct device *dev, struct regmap *regmap,
 		return -ENOMEM;
 
 	st = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &st->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &st->orientation);
+		if (ret)
+			return ret;
+	}
+
 	st->regmap = regmap;
 	st->info = device_get_match_data(dev);
 	if (!st->info)

-- 
2.53.0


