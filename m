Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180646;
	b=BrE71WwmuBNMHsfRe7t3GsXL1qPrGHS1K7I53wBFgSDJ9e88ffXjUGTrl1XHtAjwNYvn
	 uIjrGiUzDEUJq7QMp8xxrD03IAIKmAXUdk4NPEsGAAIQeGO+E1OJl/PP3A4wzFL/Bk36E
	 vVv/o/P12pgaP4KF0ei6PJY1JcSYxWP5/bSfZjRC0L/5/suikKuvjWFy3ufewdlLcvFgi
	 7DeTVVq63OtqoZVyFuYo+5aij2W16ws0/GCD5Kjy4gciIlnJpUCuX3GlkMFZVlK2TPg1J
	 IuPw9COEsjB7w1X3RRnj1iUulM5rE36jV6dWiOmZ3pnDRsP5MSc4Rac/Pz7L+P/e90g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180646;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=sRjNiLYyA3YW6BS10pOgNF4fLLtWGzWyGEsogSC1KIo=;
	b=fGli7TUdYzHumZLrvCVEbi1Pil9o0PnBMO3WPD5GKZUIEqgZPtZtHYSl2yeI8UBhz9Pa
	 qT1stWhj48uhE/VLSKHkga+Kiu2skfSLDmW0WMq/swmkyXHq9H0scwFCBH9ko9vJmPBjR
	 mgadHf64q48S78qx1YyZ2Qyc6pUMsiGd+G9yvn3N2EJuPOgCrzZkHUbBF6c5qmFMfcLK7
	 NPgpp1xDKptTACXjZQJKJD8b3UyXjKgW82D6hV/LNAtDbuWtajg8Gqu5PHoguCTr/U3lm
	 7RCRMslb+hCOYHTNaTWQxxe/Ejpu0dlM21SKArnjRLBGkLCxCQ2CMJYFRntr9yygnRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4cY567t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC215606A31D;
	Sun, 13 Dec 2026 16:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4cY567t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180646;
	b=QqYFPzYARo3c0obEpDNN1CnuInqZ76ga4WHLM+KzZuEn3yvFAPoMTDy0I+RJ2GJyw0cM
	 YsTe/mzR4wKCo0vSQbOfC9VSJRBNlK7A1ttS/tmAjIYAV0+7G8Miplw6YB4ccpElLWTrl
	 d7hmFiMjGlJUFZGsYky9d/vASbvC/fJGvziJ1LdZChCFWn2OPzc5h51VLLla8JZOXv7S9
	 6AieRtWwgK+wWJWk2Kmnek0uTKGTP1vmkUCmfaI/+nDVv+9q7PAL5JG7QyCTWUsrWCFl5
	 aVcCi2dijjxn0GzTV6OLnjY9131xa/QIGFTlGiOQaZpPEMwdVPQysyZkz7tbil7yYeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180646;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sRjNiLYyA3YW6BS10pOgNF4fLLtWGzWyGEsogSC1KIo=;
	b=2x6tRZIXaqiHwiBMdeW5B1scA04ydWyvfFzi7Q2qL1bSwDUj/yHEuwy1TAvJRhL0mfd0
	 30H8ch3VJC34bwbzJ2vzYPopVLGuJh8fzHRZgAOwkb+UsHvZ6tIyZmEraw9bnu/eSeYmg
	 PxeGPVCAk845NnlRlJa1/572qCMGVLCISrqPctENjzccBm+db5eu2CEQS/t0eaTMLv0hg
	 N6zrwgrWPitSoj4eRweySLm3u2DRegqVKjriDNjJZo18fzpSXuYnzkmkrx/EnttDBGFl1
	 rECnkUvr3KoZbMAg/Mo2g3QujR3TvdlfyjuiZxln4cir5S3RSzfgyF4uvDL6n0X4ogA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7890C1F01805;
	Sun, 13 Dec 2026 16:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180646;
	bh=sRjNiLYyA3YW6BS10pOgNF4fLLtWGzWyGEsogSC1KIo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q4cY567tF5oRFujNhko26aX04Txh49PPoSChbVT3GSje4zdQEr9E1nePRDEqg+Vda
	 QwP1x5521eXqXiM9k+u1kAKdOTJPvE3zB0QVt1y7MHFVcUmiHpV6DnK+oeUFFzyU5h
	 WQ3nf5sLjdt5tftrnDdOjXjJZaUtYFbSE/rvD+0XEbBTS+Gji8RfI7mRTEKE9Z+DEA
	 tK7vhgmyXr79L3BLEHLWrGPN4lah4l7nyL855CjnKpWXQ3sue9N1NoHp5xt819iMte
	 D7IbvutaqGNXhd6lQpnzkoKBDYWuz2/pAM2mauiVHNM30pXKGQ6fXM/gD4b2xRaJki
	 a3OP5tifFm5xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED79853596;
	Sun, 13 Dec 2026 16:50:43 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH v2 0/5] iio: adc: mt6359-auxadc: VIN, temperature and
 descriptor fixes
Date: Sun, 13 Dec 2026 22:20:42 +0530
Message-Id: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4Xs2RraaqOe/A/Doe4utiZS0gKBE
 P7dFu8eX+bNzAqJo+cEt2qFyJNPPnQZ1KECdLZ7sfCUGVStjFRSC1t0YcfZEorWzxmoZYt0Pl0
 MacjFPvIe5N6j+XEan2/GoSwVw/k0hLjsr5Ms3t+DSYpaaINEjPIqSd8X60I4YvhAs23bF9tgZ
 4XGAAAA
X-Change-ID: 20261213-aries-auxadc-fixes-dfeacd5486d3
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180642; l=1928;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=yZJTN6n82+0binMWGKiJ1XdiUwiasG17M8+RvkViXKY=;
 b=a1NLM6G8fa2L9E2+FHX0J2r3Oa9ovMfbZUPgwpE0SFhB9yhRTgUgn+U+2OxOBZ+0XywxZvMSz
 jXmXCBqjRzPA+FP4xKaEPniwKYNxpUlW3G5f/sUmzVt7PUqVG89EM9e
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Fixes for the MT6357, MT6363 and MT6373 AUXADC support, found while
reading the board NTCs of the OnePlus Pad (MediaTek MT6983):
- the MT6357 dcxo_v channel has no descriptor, so reading it writes to
  register index 0 and a scale read divides by zero;
- the VIN input select register is missing from the MT6363 and MT6373
  register tables, so reading a VIN channel indexes past them;
- the VIN result is read from the wrong register;
- the MT6373 buck temperatures are read at the MT6363 offsets;
- the VIN pull-up stays connected when a conversion fails.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Changes in v2:
- New patch 1/5: reject channels without a descriptor (Sashiko).
- 2/5: the commit message describes the out of bounds read (Sashiko).
- 5/5: keep the pull-up result in its own variable instead of reusing
  adc_stop_err, and check the conversion error first, then the pull-up
  one, after the block (Andy). Add a Fixes tag.
- Link to v1: https://patch.msgid.link/20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com

---
Venkat Yadlapati (5):
      iio: adc: mt6359-auxadc: Reject channels without a descriptor
      iio: adc: mt6359-auxadc: Fix the MT6363 VIN input select register
      iio: adc: mt6359-auxadc: Fix the MT6363 and MT6373 VIN result register
      iio: adc: mt6359-auxadc: Fix the MT6373 buck temperature registers
      iio: adc: mt6359-auxadc: Disconnect the VIN pull-up on errors

 drivers/iio/adc/mt6359-auxadc.c | 55 ++++++++++++++++++++++-------------------
 1 file changed, 30 insertions(+), 25 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-auxadc-fixes-dfeacd5486d3

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


