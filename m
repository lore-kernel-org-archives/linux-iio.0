Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180648;
	b=pBOMuvoqPMWLrpMlLFbbx1ksUi+UTSlBxpkblbqKGoL7mZ7o0+B6qKf9OkQR9qu5OGAl
	 kOL09l+iyzY8ZwIzOgOhMBWJjL2e//CX90lVXDFvS3ZJmmbidTEQXNjCpcbBpZ6sHWznu
	 xSxH24DpIe9h3UvQjYFKTJVDYZCOCvT6/ku5bjcXLF0OxAe7q0u5PvG+FgQ67o38HEsKa
	 HqVk/DrdFWug/mxBL2m1IOY6/cZ8nARhvPmOQrOslj4h4LnMpi2xW+zmW7lhWylU9x4Hr
	 oMj6MvCD7gp7+5d4TgUetwaykB1btN6ImPdE33hHWO+RIfO9wXkd3sTN4NVa6SQdTBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180648;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Oe7Ui+kdUjBBzTFb81XMKhTbaWISw6sAT0V8znNzQas=;
	b=cmf3+hPJuVfbmJe3svLDApu+n5SwsZNVjFWodnGpZ2nNcFLeQXumB7vRo9uPXOh05Kka
	 kMVTf5+/yeFBYz10RwG+VQxVOPV0oe1bShO5F10NMEmI25mys9dSChc7SmabqpgF7YTi+
	 EOOvU9YnIumRQX1R2rj6qYn6NgzrD5PhpJHZ496sa+3lgIGwNKZX9EnANFzRLQOx5EzRP
	 RwB9xfWVvyu7M/SnVGzql5yigJ3NejL7Xzm/OWPVFxL59XzySPG2UnrwVpki6MqehQpOC
	 AIe5+/q78RIL6VcwaPTawzOOjhKs5MD57uiTJQErsrRzz6RhYMg28ADijTHcAVp/bIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozGpl6aZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1121160A261F;
	Sun, 13 Dec 2026 16:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozGpl6aZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180647;
	b=fE4WHBPd2QAnbf1mJFuyABFrH1CGDG90ogtWWeWf+TGc51e+QAqCVNbWZnWeuYAut7WB
	 iogp2Fxi+M75+7MOJf+9Vp0u1KdADMYl4Om+lSQrgzo/OyoG9QTGYuD06eia9+1EHouzo
	 +3ogC1euJ7r+sE814zmNb6H4iZlMtZkAVxRoZ/6+37/thtWfAIA0OPNxMv2IKL+YlhfTy
	 UKFBav2V2SzdPDfNLgJKS5F9RjhGZwdeisxAHZKq151Io17TQeqzLAP+mVfdV+t7LJonC
	 DPy6aolISBEc3kcfy3UzAfrlAuOkstzvKK8hoL3Y/CJZEd7aH/yKBCK+EqF3zq33gnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180647;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Oe7Ui+kdUjBBzTFb81XMKhTbaWISw6sAT0V8znNzQas=;
	b=pQSSLWdxuMHJPfPBzZaucviYlkI3hr9uS2YhqVyTXHtSnPLVQlc7pG3OYmW4ThYuL740
	 B8xwDO/y2YxUQ80CODb4my8g9wzjPpqpv5OQGp7/rg8y7rl+tTU0llIqGzs2X6I8OYCFe
	 6x1MF7d+01C6ng598qc5J3TQo7UsRRcvGlEeNj5zHnrWiAJ9XEgY9xwmDYbPtaWxcK0Wu
	 q/HGEbMQ2ignvGZMIoadlegVl9UroLaKFPO9rjH0vK7s1+ClIe1hGPzJWYutOqnqYm04T
	 pkfvuzgZ6rQnAr/99YwG8vO9fFui3e60NUIay12OLk8Uo3LrSZ1KBN04iTi5NXTGAqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B1981F01572;
	Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180647;
	bh=Oe7Ui+kdUjBBzTFb81XMKhTbaWISw6sAT0V8znNzQas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ozGpl6aZ9oIxlARFZyatFWLSzEUXvTIIGodqLWCCAs0q5KMPKJ0SQ6owWaMKRuuzu
	 PCXJ2Pjemz4jrqEWoHOY4DtvGko5e9Vn0KKtxvdG3mYE+arQk1uIbKsVSJpqOuiWWi
	 tRnzjj4a3N7ASNia2nVDyU7z7PaV/nGu0gLNGU2hpp7puxGxIpMhFNE1Db4y6H4eeF
	 57CTHTB/NWoeWUlI0KvPbBE9gBHQOvZHOI4CKJZjUQouFAyP+80/qRsZqWr7dqmFT7
	 b5hzzaimDVTfaKN/cM0oz1wQ+EPyNX1DTLjYpnizWEnQv2dA8pCSBDG3KMBpkCMFt7
	 OJ4+qL6sE5IbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7657535B0;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:46 +0530
Subject: [PATCH v2 4/5] iio: adc: mt6359-auxadc: Fix the MT6373 buck
 temperature registers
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
Message-Id: <20261213-aries-auxadc-fixes-v2-4-ff69f02bb14d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=1376;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=J6diNjgmlguXDNrpIR46chopxj7+Yos4CI+lICzMC/c=;
 b=eyELRvUhUpla/WVtZ6mj6M17OaRw3/g8XcauVv8I1j61Ny0EzcOJGNdOZPIuxp3WyfHXAN7O9
 ESSjOTdxnfuAvWa0Xkc5L2SoNeju2cMEQHAZcIjkeiTyi2Pe77TaVje
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The VCORE, VPROC and VGPU temperatures of the MT6373 are 30 to 32
registers past ADC0, not at the MT6363 offsets.

Fixes: 1a4deda6c68f ("iio: adc: mt6359: Add support for MediaTek MT6373 PMIC AUXADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index d384615b6077..a0f02a1acf8e 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -416,9 +416,9 @@ static const u16 mt6363_auxadc_regs[] = {
 
 static const struct iio_chan_spec mt6373_auxadc_channels[] = {
 	MTK_PMIC_IIO_CHAN(MT6363, chip_temp, CHIP_TEMP, 4, 12, IIO_TEMP),
-	MTK_PMIC_IIO_CHAN(MT6363, vcore_temp, VCORE_TEMP, 38, 12, IIO_TEMP),
-	MTK_PMIC_IIO_CHAN(MT6363, vproc_temp, VPROC_TEMP, 39, 12, IIO_TEMP),
-	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_TEMP),
+	MTK_PMIC_IIO_CHAN(MT6363, vcore_temp, VCORE_TEMP, 30, 12, IIO_TEMP),
+	MTK_PMIC_IIO_CHAN(MT6363, vproc_temp, VPROC_TEMP, 31, 12, IIO_TEMP),
+	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 32, 12, IIO_TEMP),
 
 	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
 	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),

-- 
2.56.1


