Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674313;
	b=bzbXnRt5t7Ys/fGzGzMU6szbCQ3CBYhCE/tPxon8G05O0hmwLUf4iJ76y008/hcERInX
	 ldYUEZahpRFbP400L3cMpKLOY3P1Uon0rsckHOz7utIG7qtJ+D4WM2Hg7lWwZZgE7pL7c
	 G4CVq9kHZTqNtDp3hPzTVXP1rwBHhhHr8+BUkXKBdd01/C6w0rLM5d7D4FlfueO3UcqA0
	 lv5S3GUYtfJ9Xy6S79q8dpg/q2OatvtPnSjfkgMEAxB0G/GK2wQd25PI6bwjqYQUKpE53
	 r7WrtG5qXUY6EFxrXYJPN5M8r70T/sO63jV0lYC2y3HDbqTxOE0z54RntxSYLslzn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674313;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=gp2PIyEH4YZg1K/E+ZCSvJF/Xaol/fHVbk6YMNv4WnI=;
	b=pcDY67R7cSAyeaBnOh4DeTw7JC4nhR/eAHfw9ic3nNKCv8JBSn6okktj2VYKtpTh02za
	 2JoOb6BeDRhjfA0J6igoOQDPJvUEmOMMHGX8+TAUhZRly2Q4tkrCg8mKA8HLFsVF3jrQW
	 5y8BYxrD7u+Ru8osKbbDQYp1eon/K4aYOHok9hLBbK1p6YtmIsFQmAEig3xlHExPh2TSb
	 jNSFLKrpcDlMjXbD3euENnHgRI+zTRQA5OlNJ2DbClNi2PzxZYO1Qz6p0cVVKHlL6x0Px
	 QvCCJHY+ycCRFK6gktz4BlKz9wQIDdKFkbRLE/XPUR2i9AKHMaX8cebvmpPxUmgQXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=Kbon5L2E;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=o+IQyjAF;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EF4606A331
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 09:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EF4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=Kbon5L2E;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=o+IQyjAF
DKIM-Signature: a=rsa-sha256; b=Kbon5L2ERbbedCWW5wMt6crli1Z0CnAx0M8rmky7p0LuzELpsc1jnAkBI5wbApjw3g7TYNLfnDvbhVjeWsiZn1D+Sx4ygF5KZQNC0HoEAlPbbREhu3NGTF/GoFqQ2sH9hSoLmGIwOXhLeGK8JbTN98vmUoaEtxQosMZg9vA0F3O39hJT/KaG0M1skOuXjlU4UhfAyTglfnIo5rHrnaeQJb8QuAH8T/oa3m9bIxnXRl7wah0RDRMEmdXqyaiJ9CFFwa50V0/7g4cPrmf78CrTANv/Z/FSsZly3lPvRHzd00D0+HEB9XUG2tkJo1NIJAYDHfjyP9NUDaZ/B7Wf//9OJA==; s=purelymail3; d=jakkapong.dev; v=1; bh=bjc4MFeUKyp8OvfEi1Rh5TZrS4HaR2B6tEabT5kfUfo=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=o+IQyjAFZyuN6iWVi375M5YGWcFKNDGCt1OxamHqM9kP/XR5RD3wmCTEnEzgpvX/tt5xIHWDlMTJnJbiB4Q0x04To3fZbPvkU31K73k5uDHGhXjotNSt7V/KpVtVwxf6YAmZtQkmGb0kyjaahCIl7VtyUvh0++/u14tbT6pBnA4txMrdI9h0mdZPaRysmEDN5Zq78A/y/CwuoXI9NknA2ryEEOi9edQifEo2A41bIwOw/f+WxqS672eod2XOLh1BSqj7DHpV9Zm75GJZfh9NyLJQj9kOktl8+Yanuj+ymlVY/pZ+Z1Co9SUFaybsRmMloj6W0yu1x1blMCoqml0vGA==; s=purelymail3; d=purelymail.com; v=1; bh=bjc4MFeUKyp8OvfEi1Rh5TZrS4HaR2B6tEabT5kfUfo=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2127185855;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 09:58:28 +0000 (UTC)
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
Subject: [PATCH v3 3/3] iio: adc: mcp320x: Add support for MCP3302 and MCP3304
Date: Sat, 19 Dec 2026 16:57:52 +0700
Message-ID: <20261219095752.9193-4-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219095752.9193-1-me@jakkapong.dev>
References: <20261219095752.9193-1-me@jakkapong.dev>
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
    Build-tested (W=3D1, C=3D1) and checked with checkpatch.pl --strict.
   =20
    v3: the Kconfig change follows the grouped list of patch 2; drop the tw=
o
    comments on the chip info entries (Jonathan).
   =20
    AI assistance: Qwen helped read the datasheet and the driver and draft
    the commit message. Claude helped with the review changes. I checked th=
e
    channel tables (DS21697F Tables 6-1/6-2, cross-checked against the
    MCP3204/08 datasheet DS21298E) and the RX bit math against the timing
    diagrams (Figures 6-2 and 6-3) myself.

 drivers/iio/adc/Kconfig   |  2 +-
 drivers/iio/adc/mcp320x.c | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 47400f6bb307..ff7f233befe0 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1223,7 +1223,7 @@ config MCP320X
 =09  digital converters:
 =09  - MCP3001, MCP3002, MCP3004, MCP3008 (10-bit, 1, 2, 4 and 8 inputs)
 =09  - MCP3201, MCP3202, MCP3204, MCP3208 (12-bit, 1, 2, 4 and 8 inputs)
-=09  - MCP3301 (13-bit differential, 1 input)
+=09  - MCP3301, MCP3302, MCP3304 (13-bit differential, 1, 4 and 8 inputs)
 =09  - MCP3550, MCP3551, MCP3553 (22-bit delta-sigma, 1 input)
=20
 =09  This driver can also be built as a module. If so, the module will be
diff --git a/drivers/iio/adc/mcp320x.c b/drivers/iio/adc/mcp320x.c
index 9b3f4fc058e2..1ae67d671baf 100644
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
@@ -343,6 +355,16 @@ static const struct mcp320x_chip_info mcp320x_chip_inf=
os[] =3D {
 =09=09.num_channels =3D ARRAY_SIZE(mcp3201_channels),
 =09=09.resolution =3D 12,
 =09},
+=09[mcp3302] =3D {
+=09=09.channels =3D mcp3204_channels,
+=09=09.num_channels =3D ARRAY_SIZE(mcp3204_channels),
+=09=09.resolution =3D 12,
+=09},
+=09[mcp3304] =3D {
+=09=09.channels =3D mcp3208_channels,
+=09=09.num_channels =3D ARRAY_SIZE(mcp3208_channels),
+=09=09.resolution =3D 12,
+=09},
 =09[mcp3550_50] =3D {
 =09=09.channels =3D mcp3201_channels,
 =09=09.num_channels =3D ARRAY_SIZE(mcp3201_channels),
@@ -467,6 +489,8 @@ static const struct of_device_id mcp320x_dt_ids[] =3D {
 =09{ .compatible =3D "microchip,mcp3204" },
 =09{ .compatible =3D "microchip,mcp3208" },
 =09{ .compatible =3D "microchip,mcp3301" },
+=09{ .compatible =3D "microchip,mcp3302" },
+=09{ .compatible =3D "microchip,mcp3304" },
 =09{ .compatible =3D "microchip,mcp3550-50" },
 =09{ .compatible =3D "microchip,mcp3550-60" },
 =09{ .compatible =3D "microchip,mcp3551" },
@@ -485,6 +509,8 @@ static const struct spi_device_id mcp320x_id[] =3D {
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

