Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180647;
	b=XE6iwP08DbADUSd584iQLBo2iIfvdgUQIPEYGUx4TYnltG5ALfkAZHywxJHv4/aiJpth
	 YMV5TEUHZw2qbcDheZXxp/1zYTtgJM1v9Mo7zW/oDy8nNAzQerWia/dyMHolJgYrA/PNw
	 LoysJHRc7RLisZXT2mks167LSAaRa7dzUqL9/DjkR51quKmlan0aRKNK0zaf1B1WpLNs7
	 BCwZuYMl+1b01v8zfkHKil8HNnZ5xeAF5SlvgBLUzWA1tvl6Bs/C+uyNYFrWKvf7+koRW
	 4G0dMYIMdl12F61ewDGo7fwdqVI5EAwnZYGw8Q07gKt+cUzqCbfAyEgZ4TRFPwnXvUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180647;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ljSTTyUi3kLdLD5tAar2er/tdeyEHMNdtveqP+0/X8o=;
	b=bKjgAdrLTTHy3COQ9scbnEhpcPazhhrn8h+rtnowvq79/YcNzfOe1ijT6pAnldXJGZU6
	 uHDfygO5Ob6wo9V0AWXI/2ahvpw3s3m7j/D6CIkV+3IC/68I8OugNUlxK5J7lQfyrK5oT
	 T5RZsWqa4LstbqPhp/tznwWm2E9yiQ6BMuLdwXJ6pRpVDC3ycBDvguwYxFHNue/8B2wyJ
	 VUzcQM4Tm/4w6Clhx20B0OE3wvrw8+BO5WYem7hu13yH6hmkDD+0IJMnuFw9xCM/DtJwT
	 tuW1RcujT7iIglfpHG3fZVjwnPG9bZW/mCz0GikhI5y1dy0jFugDVBTiwTAXaxYaEKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSiEa4GJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B030360A2615;
	Sun, 13 Dec 2026 16:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSiEa4GJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180647;
	b=UKewYvZSVX0ycm2I8WrL2wj2qIQgGbUsmmGpGIBltFIUnJrHfxtW3mRbFRUnRxzBPWIX
	 yWSuUei/kPx/IABJqYcTt01ZhQR/nksd97dWotqnCAzxqsOkLgdXlib3CaVwJZC8iOo7c
	 QloTzSUerSf4WCq3+XHCm9sQskGdEmcXlK5bI3fuTDCUj8DjZqgFm4nBBGdJgkusz+4DY
	 bptlxHqm1udnsxZeIJ2mXLl+4ssld2zRgyD1COn3QGpBgR2fK1jN4N9NvEHqKPmTBn+J1
	 ezWHL+Qq0Wv57c/ERYNmOc3XvAVHJAwIrC4z7LU2FW5Xv/SjnW4feBBI598+hnsVE6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180647;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ljSTTyUi3kLdLD5tAar2er/tdeyEHMNdtveqP+0/X8o=;
	b=bzdSgyvuZY3+g6aVyXLiKI1Y0yMLa5HRHfweXXRbxcTpXL7gwa3Swy+whlaRrMo1Jn0n
	 JL9OEoYAwjrdAppiGAVwQ4YD6dYWTO1uzaXMjuTE/ahHXCvFdrqqGN0os0luiRaO4Y5B8
	 W8lC32iC6+AniB47/EjoCr8JWvNSTiKpx9ayccoc7eGM92Byq1jXh8UK1rsiJQ9pavPOW
	 2JFyvl53W9WXbIA43NwPXkJQNCKzHDKr1lYo7u+bT4ECsJXQc1XWo6JzMxHOR5i7q4lBa
	 OV6TpDng4wWYfUmSr8CwnGbxPRB2HDB1zwQBmB+uEiR9D/5S0gyCkM29R3TzC44Fp1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 318C51F01567;
	Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180647;
	bh=ljSTTyUi3kLdLD5tAar2er/tdeyEHMNdtveqP+0/X8o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cSiEa4GJIJpOqJpQarJYJmMa5yqw7CZIjX7LQ2FZToO/yF/id1C4LexEaHsjtyaEm
	 K0wQ3XNmHW4wbUkYvpiZicGHnBiy4LBT8ZbG4MvdASyNxXBF6K7VV5OnY0gsdKWpkl
	 LBvuO/AkBYv4lWgihh2C19hQR8iy8jnBoRtbgcgUxuDFLUwDIJOsAykwJJBG+DsT93
	 xpJluX96qj73Eu70YNJffuMovDvoOP0LdoPBSNhR/0HmrXV3pe8WbXl+lWte69Wjwi
	 0Mixan1yD8qMq5aK+aMcN4NkGt4EMyGqs3oSpngu3+FrQJvyydvTHoO2CJeKIjDNtg
	 PhCY3NpuEjzzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85E5A535AC;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:45 +0530
Subject: [PATCH v2 3/5] iio: adc: mt6359-auxadc: Fix the MT6363 and MT6373
 VIN result register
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
Message-Id: <20261213-aries-auxadc-fixes-v2-3-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=3325;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=gBKNoWtrOKc4rgMW5pDMy2cfes4F2bc9AcSRL9lJfCk=;
 b=CZ+HYJnQ4kUPA8na0VhlZh3SyMgnICaQxEI0yvFRnE1h6u1rHqJYg4mM0ezGWhG8LLmqd3BFv
 GA6OXl+a6PKDVgWW9Nhg5uvju3ciZT8BqVsdUDExmJh6/aI+6ALyLBO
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
index d15f78d7645f..d384615b6077 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -51,6 +51,7 @@
   #define MT6363_PULLUP_RES_100K	0
   #define MT6363_PULLUP_RES_30K		1
   #define MT6363_PULLUP_RES_OPEN	3
+#define MT6363_VIN_ADC_OFFSET		37	/* ADC12 low byte at 0x10d2 */
 
 enum mtk_pmic_auxadc_regs {
 	PMIC_AUXADC_ADC0,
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


