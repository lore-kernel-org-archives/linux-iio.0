Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703077;
	b=f9hOtRLPlCLZR+lZAcJEL2Y3JFWyoAyzfPTYMEViQW8r+PpWtgzMRaJ74eRHPQ2PNfsH
	 5NBahRE6tXNdO4D+GFLWYueM8Fq0kTgCEpjA35uT1sNT3wAFLaz/rrse7R+ugvHKC0fb1
	 kVhX6dycJYTatelBOckEq9h4NuFSqcua8cvPyqj2IM7akX99FlLwf6tZjbqfybPQv8o6L
	 7unUHbWI9o9xriK0+t0E+7BxMAxtrJUrQ82jUXMcb6k4ciyM0JTFPHRS4IxCYNPF6pnmB
	 g8RRNyl4jeq7DtwAQysJnzzLKwwezlGIswf7nf6E4Xa9N3qtjHSp4Q0OJON6a7Rtn6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703077;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=gSh1yGVIdahi5/dlo4CmB7LeBvmgUpa6ZQEPkBA9dX8=;
	b=iV8o3ZNbw0OnLbAgsN/Vc6byUw8QZRyGNS/ftdcZzcFpY/Li5F+fiZl7L3/ICcepj+EJ
	 Uu88vyv1paRiqHReGkPUyaBNhYqSvEc3s/nXbUwvj8j9Ov+toSy4R0j6miFq19tOM5FlD
	 GO2Ckghi6CiG/cL75Hqk/3hI6jdpPntrP/uKwBaKK6e8XKsUA7OpJBEVAbhu66S86W7nq
	 TpqqSKVJTiK6SElOlNj0UVxZmcRFnxd2N/FbuwjpPXBx1As18pV0nV+9fzQzjRgK6RzyZ
	 mn2toFRe6K2hwIqp+5sOAHaLAaOoR/P0/8uvCdHDHossJd1FY9GW/ZWZtBs8lpIpoMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=GA7dWl12;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=HO8B7QDD;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E35606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 04:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=GA7dWl12;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=HO8B7QDD
DKIM-Signature: a=rsa-sha256; b=GA7dWl12K0qgYnjGLuZGs6pQJ5JroKszQBH9vhCJgPQA0HYRCo+d1iJ+s/3FIEYfyXe7jxWZ59n13ScHOhuyeQ6p3AdVW+EpV2QglEYYTULnR2ZnV5V4C5EaDdr3R7S3ESPkPFSCF1HfTH8Ey2KFglVq62dmF+J4vbpS6f9XGC+U7YQ+rRjJ3UtocVLi4I+JKQxz329Shi/7wJs85xc28nJrTdFxp9d5fTVKeBSUlpzW/QJQpIDUAgW1w8TA0Mj2mgsSLUiTpJ2ZRpGbBnSeJ3lshaBdFBuWaql6peFv1gPjTkp7UCN/bOQ5om4HdNygwD0XGDbFHY+h0snF3CepkA==; s=purelymail1; d=jakkapong.dev; v=1; bh=s7Zltq1wmWYur4smvBT0p8OGtvprJ8qS9Z9mCH3iN0E=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=HO8B7QDD733Uk1u6o8GKqrVnbPh3xtzE4O6v/zf/+LlVX5owEf28OM5FUzwUJrhQaLejXq6s8uh0Wm0+q2Z8QN01AqoMKE+vfQbna6XkX1Es3JI/rDpqL4sAP0J2U2UrLZIi6jTCsg0NHAqhWF/VKOGxPZidb/ewod/WOuxdY1JeTwHLj6nAulM2SgCS24RdX8rFUvdtvUo6HcZADCehCupHzyJfrsvFW+ZrqPn6mqHtJCTodq3+OJNW7XUorOJpFjoI6lzbsJ37BdFfiC01Yt2QM8/A0tHlFcLIilwWbJmPHlokKTYDMYBxcJZmdyLa7m6Sdbr+y1wKGxVkJeopyw==; s=purelymail1; d=purelymail.com; v=1; bh=s7Zltq1wmWYur4smvBT0p8OGtvprJ8qS9Z9mCH3iN0E=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1996624943;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 04:11:13 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 3/3] iio: adc: mcp320x: Add support for MCP3302 and MCP3304
Date: Tue,  8 Dec 2026 11:09:02 +0700
Message-ID: <20261208040902.66513-4-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208040902.66513-1-me@jakkapong.dev>
References: <20261208040902.66513-1-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
ADCs with 4 and 8 input channels. They take the same command bits as the
MCP3204 and MCP3208, but return two's complement data.

The sign bit is not counted toward resolution, which is set to 12.

Datasheet: https://ww1.microchip.com/downloads/en/DeviceDoc/21697F.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    This is based on the datasheet (DS21697F) and the driver cross-check
    only. I do not have an MCP3302/04, so it is untested on hardware.
   =20
    AI assistance: I used an AI assistant (Qwen) to help read the
    datasheet and the driver and to draft this message. I checked the
    channel tables (DS21697F Tables 6-1/6-2, cross-checked against the
    MCP3204/08 datasheet DS21298E) and the RX bit math against the timing
    diagrams (Figures 6-2 and 6-3) myself. Build-tested (W=3D1, C=3D1) and
    checked with checkpatch.pl --strict; not tested on hardware.
   =20
    For v2, I also used Claude to help address the review comments and
    word the changes.

 drivers/iio/adc/Kconfig   |  2 ++
 drivers/iio/adc/mcp320x.c | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 23aff5d14da8..9b58d05e9d53 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1230,6 +1230,8 @@ config MCP320X
 =09  - MCP3204
 =09  - MCP3208
 =09  - MCP3301
+=09  - MCP3302
+=09  - MCP3304
 =09  - MCP3550
 =09  - MCP3551
 =09  - MCP3553
diff --git a/drivers/iio/adc/mcp320x.c b/drivers/iio/adc/mcp320x.c
index 9b3f4fc058e2..bac7a73752bf 100644
--- a/drivers/iio/adc/mcp320x.c
+++ b/drivers/iio/adc/mcp320x.c
@@ -20,6 +20,8 @@
  * ------------
  * 13 bit converter
  * MCP3301
+ * MCP3302
+ * MCP3304
  * ------------
  * 22 bit converter
  * MCP3550
@@ -34,6 +36,7 @@
  * http://ww1.microchip.com/downloads/en/DeviceDoc/21034D.pdf  mcp3202
  * http://ww1.microchip.com/downloads/en/DeviceDoc/21298c.pdf  mcp3204/08
  * https://ww1.microchip.com/downloads/en/DeviceDoc/21700E.pdf  mcp3301
+ * https://ww1.microchip.com/downloads/en/DeviceDoc/21697F.pdf  mcp3302/04
  * http://ww1.microchip.com/downloads/en/DeviceDoc/21950D.pdf  mcp3550/1/3
  */
=20
@@ -43,6 +46,7 @@
 #include <linux/module.h>
 #include <linux/iio/iio.h>
 #include <linux/regulator/consumer.h>
+#include <linux/unaligned.h>
=20
 enum {
 =09mcp3001,
@@ -54,6 +58,8 @@ enum {
 =09mcp3204,
 =09mcp3208,
 =09mcp3301,
+=09mcp3302,
+=09mcp3304,
 =09mcp3550_50,
 =09mcp3550_60,
 =09mcp3551,
@@ -105,8 +111,10 @@ static int mcp320x_channel_to_tx_data(int device_index=
,
 =09case mcp3202:
 =09=09return ((start_bit << 4) | (!differential << 3) |
 =09=09=09=09=09=09=09(channel << 2));
+=09case mcp3302:
 =09case mcp3004:
 =09case mcp3204:
+=09case mcp3304:
 =09case mcp3008:
 =09case mcp3208:
 =09=09return ((start_bit << 6) | (!differential << 5) |
@@ -160,6 +168,10 @@ static int mcp320x_adc_conversion(struct mcp320x *adc,=
 u8 channel,
 =09=09*val =3D sign_extend32((adc->rx_buf[0] & 0x1f) << 8
 =09=09=09=09    | adc->rx_buf[1], 12);
 =09=09return 0;
+=09case mcp3302:
+=09case mcp3304:
+=09=09*val =3D sign_extend32(get_unaligned_be16(adc->rx_buf) >> 3, 12);
+=09=09return 0;
 =09case mcp3550_50:
 =09case mcp3550_60:
 =09case mcp3551:
@@ -343,6 +355,18 @@ static const struct mcp320x_chip_info mcp320x_chip_inf=
os[] =3D {
 =09=09.num_channels =3D ARRAY_SIZE(mcp3201_channels),
 =09=09.resolution =3D 12,
 =09},
+=09[mcp3302] =3D {
+=09=09/* same channel layout as the MCP3204 */
+=09=09.channels =3D mcp3204_channels,
+=09=09.num_channels =3D ARRAY_SIZE(mcp3204_channels),
+=09=09.resolution =3D 12,
+=09},
+=09[mcp3304] =3D {
+=09=09/* same channel layout as the MCP3208 */
+=09=09.channels =3D mcp3208_channels,
+=09=09.num_channels =3D ARRAY_SIZE(mcp3208_channels),
+=09=09.resolution =3D 12,
+=09},
 =09[mcp3550_50] =3D {
 =09=09.channels =3D mcp3201_channels,
 =09=09.num_channels =3D ARRAY_SIZE(mcp3201_channels),
@@ -467,6 +491,8 @@ static const struct of_device_id mcp320x_dt_ids[] =3D {
 =09{ .compatible =3D "microchip,mcp3204" },
 =09{ .compatible =3D "microchip,mcp3208" },
 =09{ .compatible =3D "microchip,mcp3301" },
+=09{ .compatible =3D "microchip,mcp3302" },
+=09{ .compatible =3D "microchip,mcp3304" },
 =09{ .compatible =3D "microchip,mcp3550-50" },
 =09{ .compatible =3D "microchip,mcp3550-60" },
 =09{ .compatible =3D "microchip,mcp3551" },
@@ -485,6 +511,8 @@ static const struct spi_device_id mcp320x_id[] =3D {
 =09{ .name =3D "mcp3204", .driver_data =3D mcp3204 },
 =09{ .name =3D "mcp3208", .driver_data =3D mcp3208 },
 =09{ .name =3D "mcp3301", .driver_data =3D mcp3301 },
+=09{ .name =3D "mcp3302", .driver_data =3D mcp3302 },
+=09{ .name =3D "mcp3304", .driver_data =3D mcp3304 },
 =09{ .name =3D "mcp3550-50", .driver_data =3D mcp3550_50 },
 =09{ .name =3D "mcp3550-60", .driver_data =3D mcp3550_60 },
 =09{ .name =3D "mcp3551", .driver_data =3D mcp3551 },
--=20
2.47.3

