Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180646;
	b=pKWVkZox4zIDwIbHA94ufNS7YBbDNDqrBcTbuqoogPrVZk4QcAGgNsTedCmSu4JkxiG6
	 vPg8691dJKT6i7846mBgp3GX2iAnPVl2SrntUcHkIxU298lteL0mJtmRMSIjG9FVzeOip
	 B58UkmXMHSHax/a73xgqeHeSHec8+HvzyWQajzKAfs0gpHxNK9mP8Aax6FaPl1Kzvh4wZ
	 +nnbVjVlN3l2vPYqOrNwvN2+BnM0cRzjci5aubEEZSfqhXkzitYY8gJ+xo7Nu4kpZPtlC
	 l1GJSiMUDVEBTS3r77omU/RYFwHmyWbt7hFncxYbcSV29CZ5BOe0JggQPKX5dY6Ei8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180646;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3V5EZeBVpPTDvGcOOCcx+r8/7IO/cma4V+n10q15BL8=;
	b=Ff8rR9b3DmJhF6OWjdrm8Jbr7bhweAfTFmj/2THrEM2YXccjjylmECWRF8qqImhuNKC3
	 JgvyE8EfBASv0iYYbaNqaEUdGXv1qqvBXUI+mdTLxlUcFD7VCCrnHAdFlX10kNQFr+Nli
	 STiQ3Spsx0mAhcaHdn65qUh32nEmX4TudmSG1qIoL2yrZbgDYXHqSH2bstXaEvIHvITMN
	 LtKXXr/XkYb7PSjivfZ5gu+/CMgHOIU6px1PbBTMlohxKheXZvZCxbxN0eCK8teGiFJdm
	 j6DFhDbUk+Z5G8dgm3Zl4SURNY6RQcmP6lGxX6vN3KawnroeRgfdtJWnM/KLoDuZqzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpdkGdWe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5251606A339;
	Sun, 13 Dec 2026 16:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpdkGdWe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180646;
	b=nzsj5NwEErI1ZNY2mKO2/5d1GgOziLXl2zeyH3NBk8/xnUXsHe7A43PfhvUmTmlGrZCJ
	 nBYsRJ/34ZdWWVeifjx5j9a+i3kBFUUNySJjgG5oM16uECAH5U3O1wOzi5XtpL7+qc5Ua
	 OI6xLG4JR4CYcf2ssjo9OVE8/Rx1ksO6JtChftoFdy5IkRFOczB2UHEHZO9/JJ0ThqqCz
	 dlWy0rxhpRGHtdWeyMZQ5eBZhWCJ8sboQLXiTW6HplrneSzb4AP1SIAfCmYo+0ORT7Sqx
	 hgbjFA8xgCOnK6kljBW0QeXBtE/FqepwaI3rvOqAUlncFIIo1Vl2LcSOlRvZlFjONSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180646;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3V5EZeBVpPTDvGcOOCcx+r8/7IO/cma4V+n10q15BL8=;
	b=1HOx2EFu8reXqOH0Bpe+n1L5SiacpexpfEMnWZVCHuDF7sY+yQGWyD4KiVAtlMIdtZLn
	 AVxRV+48HrwjVSPNSruq0W3zxfy3GNQxjZAugEmpHD7hKlwFu7yVc9ARzLyVFZKWdx9re
	 TZhm09WfPtLpzr9UvY3+UhWTBXekzja14FNFrFNqnwDtLcCPS3xdRyyN/jS+Ushn8zPts
	 Ikb5iMTW7iZ3Y//YaA1rhqLRYweoXi6jGJ5aRDG8z6GifNn4JZwTr3WAlVG/32A0t4Yun
	 7NZ02x2lF6b9D1cdLQV0HUBrmF6lkIiuUH2rYMHW9+9H/bX8JRcdCwri80Rm6OdaA/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C8631F0157F;
	Sun, 13 Dec 2026 16:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180646;
	bh=3V5EZeBVpPTDvGcOOCcx+r8/7IO/cma4V+n10q15BL8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CpdkGdWeoXCNHTOgX0L+L/Mj8aZ264IR4Kvr3sAuX3sTMi5okOzvLC17tvqj+RORT
	 LKahcPCwsRVT/PDfULzf8MbFKnHLpUpMPauMWQ83TrqheF6NpG106MksenS/+GzthP
	 LNzx07RnHTewYzewgaEsKRookjK8oZhPPuxAPArhJRITtBxdPFU1SMENn/b30nybQd
	 d/Ben77HzJ29f1IT9d/5aXwnjE6FzFAtpPmqjZgZNecA9jrolLgZluejJRFdpAVmdK
	 mn3cIjKAWBXIw1aV4ikfz7AY7a6pu1nSw4XBBurzqU6FTAMDK/lRnQj6KtsRr6tmYJ
	 Gg5o1OszaCeaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB4D1535B4;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:47 +0530
Subject: [PATCH v2 5/5] iio: adc: mt6359-auxadc: Disconnect the VIN pull-up
 on errors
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
Message-Id: <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=1917;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=dYCxW2dUYzXurb9Iwuq4NNGpfcnHnTTqpPwsciBlej4=;
 b=li/yDxpBgQ6FLGsaaj/DO/RD2LqNL9CgkgzSlFEniUMn9zU92i/xrnznu4alD0reZOwVgAgjY
 Fg7EuVz/bIBDDV7HUM8TWxVBhWiP8lquSEWyzpznWrLTPFcWIe5WYvl
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

When a VIN conversion fails, the pull-up stays connected to the input,
loading what is connected to it. Disconnect it in all cases.

Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index a0f02a1acf8e..2a86b91121bd 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -702,7 +702,7 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
 	const struct mtk_pmic_auxadc_info *cinfo = adc_dev->chip_info;
 	const struct mtk_pmic_auxadc_chan *desc = &cinfo->desc[chan->scan_index];
 	struct regmap *regmap = adc_dev->regmap;
-	int ret, adc_stop_err;
+	int ret, adc_stop_err, pullup_err = 0;
 	u8 ext_sel;
 	u32 val;
 
@@ -736,20 +736,19 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
 		adc_dev->timed_out = true;
 	}
 
-	/* If any sampling error occurred, the retrieved value is invalid */
-	if (ret)
-		return ret;
-
-	/* ...and deactivate the ADC GPIO if previously done */
+	/* Disconnect the pull-up even if the ADC did not complete. */
 	if (desc->ext_sel_idx >= 0) {
 		ext_sel = FIELD_PREP(MT6363_EXT_PURES_MASK, MT6363_PULLUP_RES_OPEN);
 
-		ret = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
-					 MT6363_EXT_PURES_MASK, ext_sel);
-		if (ret)
-			return ret;
+		pullup_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
+						MT6363_EXT_PURES_MASK, ext_sel);
 	}
 
+	if (ret)
+		return ret;
+	if (pullup_err)
+		return pullup_err;
+
 	/* Everything went fine, give back the ADC reading */
 	*out = val & GENMASK(chan->scan_type.realbits - 1, 0);
 	return 0;

-- 
2.56.1


