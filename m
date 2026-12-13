Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180646;
	b=O7+tv1/zdnsUE5d/WaY7p8RA2d/GsF43xarVsWfIdzRWEMPHCP91cbPMRvrhtXfviAiR
	 XBXsJoBV5z5iuad+wZT+z8jXrf8OJJCDg9vkJCUWqp2NLqgfeKvS8iGiU1oI/yWFcuHex
	 MVT5qOnpVUyl3ZbVI12hO16G/vtLws8HjTaV+RQvsJQX7Xmz1lBXz5uKLZWZx43vzOynF
	 jCum+jKdObC8WTEBeyz5qflh5XdgPfdjsuIYiYj+MhSo++Q5OoCcDRcSN3DLb93xfYoXG
	 5gq+hMzunjjgRFvT0P8qkeTP4eoLxuzrshqWwGR2XOOwlV3+f2fCfRb67YlmfT2xPjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180646;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cX4DHiLZOI8sb8bimDvd2QUUoqo6AyxO5QfqEpBzT+c=;
	b=U2Bi2eHR6gwQyYAIZQibR7ducA7YeLdnUpIyTTDS70q15HXWprm2XiunVCdGgSMuv2fF
	 sp17l9u1JXedaL/XRXUte07Q2eh0i52sgsVQUJWBq2+O9x5N2jcIpQDvAIhHo6fzG7dKq
	 xl95MZ0c0BWZ9CtqAHzfQux7MhkR7NgfsxZAeRTwq59Qfj3CHKwmkY837TlV0RPwVMTUb
	 ZlOQBtWrND9pQMbJJsef3XvNKJTFnSNL30I3U/BOulkQbkm8L/Y2VUxKQehoZm2w/gDz4
	 FSYdsh2rWugPsp5JO3Eh+lWPtCfbvJwFtd5ekDmHgV/HefCktiBDoxjXhpBMxCyM9xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRVc0N3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC23B606A336;
	Sun, 13 Dec 2026 16:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRVc0N3k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180646;
	b=Kl4mpd9GUcFFAB7iqtYLLphi6YdyjQpK9TctFF2Cq+57vDQluEYwoAQCWKDf3+wmKO9B
	 nRfvP1NFf1JJKFSFmMzBSjYNXAvyh2u6FdGMQZtCjbByql479OAJZ/YoR+nq+9BMe/dh/
	 YOettEpcldktagcZOmz/4BIXFVp7JTUkKXaQ2CMd9HscHS66roUaMwf4R03ojbq8mQJcA
	 9okzV+jWDgXDFfBX69Dqz1q3mLZx8uleNngU8cErnlqE8gL+EmB7lUznoGTBBEFfMXLkC
	 5QPkUKD9/OKIRCeshz+1389H0eX2ZdPDRqK0/wGjekR/WLub+W6PDb05M637xAUZNGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180646;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cX4DHiLZOI8sb8bimDvd2QUUoqo6AyxO5QfqEpBzT+c=;
	b=0QSlniDycYU5l83zaYCgbjBY5zdSM2kvsAA5j6H5Gt+tNk6VTU8Rj29DhvMcGeOMCOOF
	 DYFRrZXTtyMK/FPTWJlcmqbSWjnsPemVmSrvTtw7O///u+S7sSI+NQSmfjbUmF4qP1vEi
	 Ib2Zxk9N9fe4Pk8ICnUi5bfpcqQDyTCXg2oUaEmRGSNzyDId+fEuGqL9Ujm8ICyAzERB5
	 wsQw05hGOEYugkAn+jngxusUqF0sVZ9n0J7wx8PhkJl/oOzYi2cCH1bK/PYcIO0G1tM5T
	 6aLo4DjjeomB1dThtbZ9+jFDsD62fJq1kVSIf6XgSq0uHiU3Al0ceV0ZX8GyMBq871w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4EB91F0156C;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180646;
	bh=cX4DHiLZOI8sb8bimDvd2QUUoqo6AyxO5QfqEpBzT+c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PRVc0N3kpMCDgGo08hMsXrS+QMchEqYv151PeMwgzDe7J1YjxkT7/ir2FoJZYmHtR
	 D68rRhTaqL5irAYZ8Z3/7nI62vYr06R/v4tRRENGprNcgGaxu5/7kTQIrk3bHzKx2D
	 ZHl8n9QbHAYq5fYNe+PlxULy9hUR+tp4YAu+hjIw6P5b06cZGqTv4/NX2djXZLtJoS
	 Si71YT+jtThC5MEnBHPw02209ja7MUK7StOuxN94oylA++pLPLS+pj03zxipTWKGdQ
	 QZXCc+kiaxNWtXrB1VtywPgvV4sTpVtUTM9YEDceWguazbWEtxOAP4EL4ZqGbXYtjI
	 JjHIHz8/tg/UA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 253F7535A7;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:43 +0530
Subject: [PATCH v2 1/5] iio: adc: mt6359-auxadc: Reject channels without a
 descriptor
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
Message-Id: <20261213-aries-auxadc-fixes-v2-1-ff69f02bb14d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=1299;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=UD4e7detmPNyp63zzJAEIJ2Th+FegpTdCvFLtqr2VgY=;
 b=NDtCKtQlufHWlaQ3/sRFPGfWh1HS0nmXQunY3XnrO3NNpt02VTIA3lAR85PIA4BWSiIRBiWu9
 ppn6b+Lr3wvBVQCjncm65CfxM80RhCLGJB64JilB0MiNBbuttCGnfGe
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6357 channel table has a dcxo_v channel, but the descriptor table
has no VDCXO entry; the MT6357 has no such ADC channel. The zeroed
descriptor makes a raw read write the request bit to register index 0,
which resets the AUXADC, and a scale read divide by zero.

The channel numbers are the DT ABI, so the channel can't be removed from
the table. Reject reads of channels without a descriptor instead.

Fixes: 3587914bf61d ("iio: adc: Add support for MediaTek MT6357/8/9 Auxiliary ADC")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/iio/adc/mt6359-auxadc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
index 433af32a9381..180159f3ce52 100644
--- a/drivers/iio/adc/mt6359-auxadc.c
+++ b/drivers/iio/adc/mt6359-auxadc.c
@@ -768,6 +768,10 @@ static int mt6359_auxadc_read_raw(struct iio_dev *indio_dev,
 	const struct mtk_pmic_auxadc_chan *desc = &cinfo->desc[chan->scan_index];
 	int ret;
 
+	/* A channel the PMIC does not have */
+	if (!desc->r_ratio.denominator)
+		return -EOPNOTSUPP;
+
 	if (mask == IIO_CHAN_INFO_SCALE) {
 		*val = desc->r_ratio.numerator * cinfo->vref_mV;
 		*val2 = desc->r_ratio.denominator << chan->scan_type.realbits;

-- 
2.56.1


