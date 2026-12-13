Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150780;
	b=IDwxHSf9rJYZxVy3aLkDC1ZGRbix7T7ScDt1QC9b3qHp0MYtLVz9wuAEecBdgIxBQtct
	 8JMfB/BqG/sWHUMPodvQsot9k3UUjLtZsW5R65wizuXmgyunmsF1An6mKlQOriNomjACI
	 c6LsDsWXjoJu1QgDPyxKNxiY32OsGzNXp992BJk/zc4EKEOhfClHyHzLyVK10iH/QTdfp
	 WEefTqtzbBb8kpv0H7gN8TCAaRj85CZa16kfRUEuM4bYcr+7sZDGGUcCs5fZXLv4ls/J8
	 qZzoB6GLclMnTvPR1wJaZMl2O3+g6F3WALC29W1Rr2/huMWP6c1e3AdvohJEs44HEGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oKnDom8yyaPzKb2b1VpBQQKhBaGzLkKfEfRdfbhFqI8=;
	b=neOkUUWgffP6XXGkP0cKBWpZ/h0RGgd93OyVGIxGat5W/lm8hWTIjtXVpjfGNF1VJQOH
	 VN/qtFCdk2XnjA4Uhu0FlYXhPX7ZRGD24gurTfweCEQIbqcV39/fBCvZfGcFz1y0i4L1d
	 m7SClX8VDSmuulPFVYodwpND/3YeMaUye85TQBCmEvcvuo3ud51Wix1ef3FfxrHV93Dio
	 d3XxCXgHLoRMAAEJUanPvneY+hByNF7ZrmaJ8Ye51/5DDNRMsxJRTsuKOvBAbMm3M8Kbt
	 /20nTQGfHv+gbC9kxTsycqU1V9Yyk3Yji+AQPgze/E/OWhi4UOmEeUIUplj2Hik0EvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYz2zmUX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A26E606A32F;
	Sun, 13 Dec 2026 08:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYz2zmUX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150780;
	b=FiC2NWoNHjH4n/VoaJ2c4+vttxIKOABK296TC2pbDZoTG8fn4z6VP40JfxS1GMPUGNOY
	 K4kCxpnxAFogtPyWFV3OF9e9panmgMVJUYs4MDpdtBamU1iLS5g2Cqe/6nemEkdPIPTeY
	 zJON+VOoxWZOt+5j904fTM8aT7BBEIVJklDnP+jrOTI7k0IwX5PlWgCAkspFf0eDbcfpC
	 gNi+wKy2WDWAfle6DQ0RmH08eO0l7nsxn84V3j3/FVtAf/PkpYdXSrJBIC55bPTr1pjmq
	 4f8buHfSkUN8OjfKufXdkIoXtDqp9apxBFBuPUiPwFlsrxRA0iyl2g4Vm7Tb7zNzqLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oKnDom8yyaPzKb2b1VpBQQKhBaGzLkKfEfRdfbhFqI8=;
	b=vFvIrtx8j5fbg4ji/xfiNdvdwFv/5NQ1nmBO92L8I4I5I9LYY+KzEMS72A5TGil3bBgX
	 D5RoMr1J/52jIB/iafWn5iuqv8mWaTRBgEtoOSD4fEk6i3n/ZKI3TvaOASk20l8ijl7a3
	 rSpwB+oXX91nIHG2QPKleuOzNRlmDSlGwgCDyDDVSNv4J+LjLxavxDjnvZaZYxwjDcxax
	 VbDnqk65YvOIja6tFPCH7gwgm/8jCIJqf/dBVelBS3msDb9ZWv9xBV1XUnCA97BoIcBmC
	 qcs1FhdzKUoxb7Noo3mInqr/jxFgcoUULAX5d2mMtG1gn8biD5jqNl5AADKqpdQr7JA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3060C1F00936;
	Sun, 13 Dec 2026 08:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150780;
	bh=oKnDom8yyaPzKb2b1VpBQQKhBaGzLkKfEfRdfbhFqI8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YYz2zmUXzsuHaUeIfw4Xg4QFYD5bvDOwSA5J+DETzebnmtWh4s3Vvh7Q5isNDCBot
	 WGLQrQhVimNDAobkJYtLrYWl4bTwnREY09mIrWB8l2BSNeSDWxORjq0vGy6IqeMXOK
	 dXLdYPUz/diMYjcHIRRnmPpyVLgHxMyxom9mGbmimEldt1za6fpW46PI4QeVFgRpdD
	 +VP8okf8hxubKHF0TcZJmKmgYPNtZyJEwwrbR5vua0QDRwini/rlZXMTuDUd5GKGlp
	 KcHmv0ZTcIqL1J61irKRFYAHTKNzvMDC9LGwknsFMcjneJJ4haa5CRvigULJzuWVDN
	 Yb2kzxOpWvTIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE43753281;
	Sun, 13 Dec 2026 08:32:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:02:58 +0530
Subject: [PATCH 2/4] iio: adc: mt6359-auxadc: Fix the MT6363 and MT6373 VIN
 result register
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
Message-Id: <20261213-aries-auxadc-fixes-v1-2-36cddec191d3@yahoo.com>
References: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
In-Reply-To: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150777; l=3367;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Y2caGHsNtrv1gJnbPF49M838kDMbQAo2xW3aNG6xFhw=;
 b=YMmMMtoXKD40Z86RzqKyhm5TqMWwNTuSDQPJP7705+69pSoXTbgqjuctB5GGPZ4kHlk+SsdeG
 0ldaYnpS3IvARWsl4eArtDGEzBg12vaZPdQmHXKOI+mEF60IptnWsxi
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The result of the VIN channels is in ADC12, at 0x10d2, that is 37
registers past ADC0, not 45.

Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
Fixes: 1a4deda6c68f ("iio: adc: mt6359: Add support for MediaTek MT6373 PMIC AUXADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index 8fc7ba4d76b6..f9286038dc6f 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -48,6 +48,7 @@
 
 #define MT6363_EXT_CHAN_MASK		GENMASK(2, 0)
 #define MT6363_EXT_PURES_MASK		GENMASK(4, 3)
+#define MT6363_VIN_ADC_OFFSET		37	/* ADC12 low byte at 0x10d2 */
   #define MT6363_PULLUP_RES_100K	0
   #define MT6363_PULLUP_RES_30K		1
   #define MT6363_PULLUP_RES_OPEN	3
@@ -360,13 +361,13 @@ static const struct iio_chan_spec mt6363_auxadc_channels[] = {
 	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_VOLTAGE),
 
 	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
-	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in6_v, VIN6, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in7_v, VIN7, 45, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in6_v, VIN6, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in7_v, VIN7, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
 };
 
 static const struct mtk_pmic_auxadc_chan mt6363_auxadc_ch_desc[] = {
@@ -420,11 +421,11 @@ static const struct iio_chan_spec mt6373_auxadc_channels[] = {
 	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_TEMP),
 
 	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
-	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, 45, 15, IIO_VOLTAGE),
-	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, 45, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
+	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
 };
 
 static const struct mtk_pmic_auxadc_chan mt6373_auxadc_ch_desc[] = {

-- 
2.56.1


