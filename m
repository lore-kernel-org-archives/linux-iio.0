Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382210;
	b=GUCfDJalS7ukN7Nc041xg3oy8Y3+CUQt/AZ4h+w5dfIK12n4d0JsNbcRyWFAZ+JMg3SI
	 EoG1XdMN7X5iIYkqoxkhucREPdQn+OskBuPHm8aUWVDeFS61AtbxCWv4AU6oDcPvj+lMv
	 yEsN7MmDjGeSH0XUNFb/59PH4QNhu1VETca7lxK305QxFOVaiqn9oc+PPLXJnZ7tCrEWF
	 Tlq2o166y3vQxq9wbS9klTz7PPJ8U8xXz59GG/Mf+vTNnWDBMtFvg5e5aGWcx6UCbgq2l
	 Z1rBQpo3MRO/IVONzAeJZttdbLUmpLF2FUhwbzyHTsNz64rSsiJhQt6QvEizVohQGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382210;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=XJ7VV9Safd0wbbFevh0zPkJlQz09xuKt3LEMqr1ywBA=;
	b=d0ej8BPS12XKi3eDT2LBsiajW8xquLr36FuVWDLeHomeCApB/TcF+LlWWnpXvouDiDqe
	 fX0N8F2WL/DmKA40pRzhUG8dJI9ApiHNpveV6n57K2Y/HWxR/HXDT5ZT4pffCVPHE6Rpl
	 6/dNtj99p3wyfKy5LQlLGZSjgqDBARFkBr62xIPaihOfnhsR7egxDe3dskZe+nedpEu9K
	 Lrznh0aMZb7BvlLt04NWlf77wJ7euI1omxqeROSEOXtq9xcgE888klJ0bKLxFL+SCZEo7
	 U8DT/tIMQizUxd5l9SGY4smJh17YNO/ApttX4xJY8fCoIIHabrwU9JXohIl+gyBWpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=AN+srW+w;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=GVmsUO6o;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F57E606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F57E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=AN+srW+w;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=GVmsUO6o
DKIM-Signature: a=rsa-sha256; b=AN+srW+wJVfaeaBm6kU4Yzm9EpQTqwt8gIyrYamSkK+oRRds0pFNuGtBnpRjE+jO1zd7H+x6JB60zahhmjwcGDRw6SJUikaaEAR+RXL+vEcZjaAnhbJWRhJLpBiKip4qsYczdpXcsX5/ZVVXLhjJ+4YQwitPFF7xm/RZzB79LGlB8XUMuW51KAW6CZ6l8MCvZuECKWdJj6FMB1pnUTBsEyf86cYi11a0sBjPPF2Wz0eSqj9lOReRD6DS4e/mPL/Ojc3zlHGcT3lBRo3d2cL4I3aZWmpz1T036IRaWx2FcCIKemdxRAM+CwkXnzIxQ7cC0UdkFB4TGqw8bh263oroag==; s=purelymail1; d=jakkapong.dev; v=1; bh=6sx2HBlkrO465sX9U1lGf3cF2YiaBZWKCDBr9IHWc0E=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=GVmsUO6oS14ocAalww1n0Kc0SdxbZSciLlMNbFjiM6NCtW6pKJEDvwCBYLcjU3qoPgDLaLazr7D6e4RUCTPGrikAJKIj5880MVdAXfI79cBU1TzKBZaYc7I+58kHhhfgf2vdskZXim4G45/llXbz2LifJGm6MzL6U/v3Irs6ikvDBffKsllhXSNFhXmucxjgv45aq/1oAgY7BPK8CsAXAkrSKKCxkjlakz3UM3RuDvPkbPtzxeqy0D1zIQyslzNoQG+fzJR0B0DYgCgIGLytG1dF2zs5oPDuoopVBdIg35+jhLRJDKVX2Paxqwtgp2DLPbw+BTcnKoFMHfY9Hfehgg==; s=purelymail1; d=purelymail.com; v=1; bh=6sx2HBlkrO465sX9U1lGf3cF2YiaBZWKCDBr9IHWc0E=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 383624876;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 11:03:27 +0000 (UTC)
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
Subject: [PATCH 2/2] iio: adc: mcp320x: Add support for MCP3302 and MCP3304
Date: Fri,  4 Dec 2026 18:02:14 +0700
Message-ID: <20261204110214.40106-2-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204110214.40106-1-me@jakkapong.dev>
References: <20261204110214.40106-1-me@jakkapong.dev>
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

The MCP3302 and MCP3304 are 13-bit output ADCs with pseudo-differential
inputs. They share the command frame and channel layout of the MCP3204
and MCP3208. The sign bit is not counted toward resolution, which is
set to 12.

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

 drivers/iio/adc/Kconfig   |  4 ++--
 drivers/iio/adc/mcp320x.c | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 82e2eb652e16..53be5911bf42 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1210,8 +1210,8 @@ config MCP320X
 =09help
 =09  Say yes here to build support for Microchip Technology's
 =09  MCP3001, MCP3002, MCP3004, MCP3008, MCP3201, MCP3202, MCP3204,
-=09  MCP3208, MCP3301, MCP3550, MCP3551 and MCP3553 analog to digital
-=09  converters.
+=09  MCP3208, MCP3301, MCP3302, MCP3304, MCP3550, MCP3551 and MCP3553
+=09  analog to digital converters.
=20
 =09  This driver can also be built as a module. If so, the module will be
 =09  called mcp320x.
diff --git a/drivers/iio/adc/mcp320x.c b/drivers/iio/adc/mcp320x.c
index 18cb957e7095..fe0c47ba582d 100644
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
@@ -54,6 +57,8 @@ enum {
 =09mcp3204,
 =09mcp3208,
 =09mcp3301,
+=09mcp3302,
+=09mcp3304,
 =09mcp3550_50,
 =09mcp3550_60,
 =09mcp3551,
@@ -105,8 +110,10 @@ static int mcp320x_channel_to_tx_data(int device_index=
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
@@ -160,6 +167,15 @@ static int mcp320x_adc_conversion(struct mcp320x *adc,=
 u8 channel,
 =09=09*val =3D sign_extend32((adc->rx_buf[0] & 0x1f) << 8
 =09=09=09=09    | adc->rx_buf[1], 12);
 =09=09return 0;
+=09case mcp3302:
+=09case mcp3304:
+=09=09/*
+=09=09 * rx_buf[0] reads SB, B11, B10, ... , B5
+=09=09 * rx_buf[1] reads B4, B3, ... , B0, X, X, X
+=09=09 */
+=09=09*val =3D sign_extend32(adc->rx_buf[0] << 5 |
+=09=09=09=09     adc->rx_buf[1] >> 3, 12);
+=09=09return 0;
 =09case mcp3550_50:
 =09case mcp3550_60:
 =09case mcp3551:
@@ -343,6 +359,18 @@ static const struct mcp320x_chip_info mcp320x_chip_inf=
os[] =3D {
 =09=09.num_channels =3D ARRAY_SIZE(mcp3201_channels),
 =09=09.resolution =3D 13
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
@@ -467,6 +495,8 @@ static const struct of_device_id mcp320x_dt_ids[] =3D {
 =09{ .compatible =3D "microchip,mcp3204" },
 =09{ .compatible =3D "microchip,mcp3208" },
 =09{ .compatible =3D "microchip,mcp3301" },
+=09{ .compatible =3D "microchip,mcp3302" },
+=09{ .compatible =3D "microchip,mcp3304" },
 =09{ .compatible =3D "microchip,mcp3550-50" },
 =09{ .compatible =3D "microchip,mcp3550-60" },
 =09{ .compatible =3D "microchip,mcp3551" },
@@ -485,6 +515,8 @@ static const struct spi_device_id mcp320x_id[] =3D {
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

