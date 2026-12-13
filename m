Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180647;
	b=ZeLq15hYbg/spWfes5q6U9MW3YWgXNVHNwZyKtTU9TZ5hvwMwMrkzDMmbPTEnTxES7iB
	 MwhOf6TYPIQsYOcMAOurTChj5lgV7ZqqXpFoooyshwklk40MlIT6uQyMkH3pprmYvaZ/f
	 iAxLVukQSymOgC61fhbWdEnJ+OHm+xVSvF6xVi5FlDacPsfGCecrs5VjIX44U+H0byp5X
	 C5CAb6LYlW9Nw8hbkfZSePKepkBX4bM+wxPltOZTJG/eyRdM39RHKUgTs++y+ZYB1UT3D
	 Vu3v8CHjxtze9samBOB8UJKnoc3j4Wdfbj6p+uq5ut+iDZByqVTT8OOcvI+X2XzndQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180647;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KWPDFqBWwUr7s2HdiLN2la4i8u3Z9dmaBrUnkIpAfrs=;
	b=Lhiq0Ux6jEABaIttJiCfHxPBR19NC+62Cm5W5WyTvnNzi3OwjMmfJbNh5avAbWUMATx8
	 VWWsF+hSuHjhEBbOEWn1JbLRAXs+SgFaHsq46Xpk5elofJSu35cp3GNlQ9cnMF4v+Nt5R
	 sQgLvAi5HjZ/KKNSt51vuvhMGFi8cIpaTOKZiDuXC64/bondJGwpUJogEdyS61lKKwY7Z
	 vxB9uuDrWVi7TH/ZwkwROiOiqSLTgRu548br8gUNFlwzBF7K1pR7fF07BB1L0xHPHUux7
	 sgMAUBKWc6dhJRzouTGPnvP/OSOe+g7h7Wmx5KE6mVYMJm8GBY23RUPOR99VopCBi1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2I+aXHD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CD960A2619;
	Sun, 13 Dec 2026 16:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2I+aXHD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180647;
	b=WO2Kertg4BTs8dhW7Z0T60CFdczT4GN7Fo6bxhyupVkhYll2rH66bhoPdX9CGsI2WqFn
	 GB2y0wjSJ91Bm8gMvn9FRMI6V4OtFe2IMKfCtPSx2NS3YedtY8diayhVl0v2v3OCpcINa
	 McV/vicUI5ENhz1weW95BOvvF4qu/DPFlblTs3MkBc3p2xAS3d4Nyo8VcPe8/3i+t2E9H
	 IXe1f8TKy59zsEh8OiZW9o4zr66cxzsu6OnHa8ZXC5Br/cuvHuROF8EFgGv9W4L6k/JFn
	 oPrELUysCgxx+/0WVOnzLilxesDS+cK7dFdKrOnxAg176bXPn313lvWdZIPSoP3blMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180647;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KWPDFqBWwUr7s2HdiLN2la4i8u3Z9dmaBrUnkIpAfrs=;
	b=Qg0sO9cAFQQyA/zhSnqeO5IlQyQMtO3B+Z9HW+ojCXeY6En2ebSGcS1bVLY+lm6ZulO+
	 0/Gq5YRymLgpBjkEg+fxGurRoInojhThVy0rw1gLk6eYYcSywlWgs1S3XHTFkSke9WRIL
	 LFbaSDg9IH/nmGkAeNIn9CfkwFLUiMNFHcNsjepocxugQVJNoaP3seCi+zw+hsgdIuztc
	 wmwexhArEqnTDl9Q94GhtlN8CoMmIOCANiTMJbl1oYky/cuZpWXxkTabD7mYwTi3A4Cy/
	 mB5PdYKwHf9cwl/Enh1b55ObAcXZA2mbJUIKICUj5lgh6FoODXdzCSrJkkIvNsRKxSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 063E61F0157A;
	Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180647;
	bh=KWPDFqBWwUr7s2HdiLN2la4i8u3Z9dmaBrUnkIpAfrs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E2I+aXHDXyzYHb6mQe5dAHhwEBlDoj2x8u5TiCj1CP0W08voaC/B+NKWH6KHI8QXz
	 5PKU5znLIuABuaZB7JP8/JmHn352RLmYJLU57asBAmwVkj5DePmgLf4EdrsTQm+Cj/
	 z5o5pNYvGWbp9dLr54zlza3rAsrUeSM/Ha0zs2Ka+O4zJMeNCj+iKDfgZ+7PDkW4CE
	 jURSTRcgmunfpRv8U6uQ7Qi3i1A9HiDB7Qn/LG5S5f4qkqdqyzzlhn6LI2NQoalSaB
	 7YWV6F6g5/KTy466AgOvACmS0nIz9Igx2u4r40DTI5kGXWlDCn+czIITZPdTyNM+eO
	 qYSqFJhhd+p1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53BCE535A8;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:44 +0530
Subject: [PATCH v2 2/5] iio: adc: mt6359-auxadc: Fix the MT6363 VIN input
 select register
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
Message-Id: <20261213-aries-auxadc-fixes-v2-2-ff69f02bb14d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=1070;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=hU2bb3Jie1LzibKyokjCdJWCYKMwA8U2GLo02Zo3lDs=;
 b=Oy3qqdrOBBdnTxZe3EgZy3zX2P+48y5Pl9fEnSLVAMzzZmruIYGhSNPcKX3s42U/ZzM0h9OCH
 4kKuMg5PMYvBeFGvVvtecClDeJJCBI2aIfNo6HfhS64myKuuA2EfWzC
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The VIN channels select their input in PMIC_AUXADC_SDMADC_CON0, which is
missing from the register table of the MT6363 and MT6373. The table ends
before that index, so reading a VIN channel reads the register address
from past the end of the array, and writes the input select and pull-up
to whatever register that happens to be.

Add the register.

Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index 180159f3ce52..d15f78d7645f 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -408,6 +408,7 @@ static const u16 mt6363_auxadc_regs[] = {
 	[PMIC_AUXADC_RQST1]	= 0x1109,
 	[PMIC_AUXADC_RQST3]	= 0x110c,
 	[PMIC_AUXADC_ADC0]	= 0x1088,
+	[PMIC_AUXADC_SDMADC_CON0] = 0x11c4,
 	[PMIC_AUXADC_IMP0]	= 0x1208,
 	[PMIC_AUXADC_IMP1]	= 0x1209,
 };

-- 
2.56.1


