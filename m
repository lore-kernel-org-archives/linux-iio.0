Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798482416;
	b=ZdKreNOIyEUjc+QREz1DVo15TVSuFTSg37YOMqttEXtpKEpsLcbFjIV+9HGn8nDL5CbQ
	 vnfYs3bhvX6loquhjcJozcPVlXARxCwXdrkwcV2umaG5zOsDC0XI9N64Rb3nC+PgCkLgv
	 OwoGLLitMWqnBLTVpOvUryXfIm2FRfMSwtnHM1k5SNt9GjD5fVoUdOs9cl9EWC2UQVgSD
	 N1i5zsGXZ1giY7eat8FCo7yEI74Td8Zg/i6WiggjFWRjta6SWrodK0kY2Td/KB0U4NddE
	 b1d+vDxa9tp6bqweQtTijEdG1+TYS4kmRwmWj1C4z07+iTT5zmFWzYvSTxS7tElTDog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482416;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=eCid0EKIvn5yXqDMd0qjpS3NAPVs7iOnr1wY34eLYm8=;
	b=oLtL80B2hrfKxbjkwPXDY8dFoZKlSNtvZycK/LtSKqUiuHirr/LYFvhsrn1NKCKD+B/o
	 r7ltGn4hgIoFHVI97/BG5TkdFgWMMYSuxHgwEtUVUTns1UEMfOqYufV0m8dS6odWirZlM
	 CJQmYBLY9/nMFF8FZCbyj0ETzwTmqSCbxAuw97MTcy9u//jkaRx0rCOVwphLneXGzDxH9
	 pDYeQFxECpAibLRJYW5P9MPfANRgmALJeZCj4RGp3e2vGELU6Vg5TwoUOvE7kYQ4QtByp
	 ZIhr4W1FFBtIO5CO1bfSou50OKevgYTib0axYDIZ8MbLOUw5aAhpHQ45HsqevtbcPOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=R4aXKZRA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FE4606A31F;
	Mon, 28 Dec 2026 18:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9FE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=R4aXKZRA
ARC-Seal: i=1; a=rsa-sha256; t=1798482401; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=QtFE7F/Nnp2PxLWS1UZl+CymIzT4y57eUMD1ONFx6GK6cPDLOLAc1YsP+VbEKK8VAgEiPuvstldlk1sK/H0Du6FnpksnE1rpv2jzwKFZyKLaIdn3UwOsxfIx3y/o2IfcPNKHSW/qFKQsiIPbIKutg+Sta1ot2oKu+B3Mf5kC2M8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798482401; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=eCid0EKIvn5yXqDMd0qjpS3NAPVs7iOnr1wY34eLYm8=; 
	b=culFzwMcHuwLEhq9vvnGSkhZkA2sXtI5CHmluTx+PAZYHPY2Gw8lJsrNaw5QOzmIjcg6xYPnJyo5ttlpjxJMZLdV9q6CtskCZe+/VJGX25fl4Xj47MJxZcHwXeZpqvfilS0b5DRanMxyr92oLi8E5vQCgMefW+FxyAkuFZNuffo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=R4aXKZRAe/Rgjp65HqbQjSrMKrXhWJcXGc3SYLfWK456OJizvP0THN5ieaL7EmbmISVfxUvt2XZUwB4ayRghsA89pC/OTzNe2hIfhS/JWDkpbSMxlt3AAbQZVCiqhNHFNNvJgqhMIzs0r2JaJ1S4nRB0J0R+08NLjRPS3FdCZAc=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=eCid0EKIvn5yXqDMd0qjpS3NAPVs7iOnr1wY34eLYm8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798482401269850.4071964003688;
	Mon, 28 Dec 2026 19:26:41 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: jic23@kernel.org,
	ariana.lazar@microchip.com
Cc: vidhu.linux@gmail.com,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] iio: dac: mcp47feb02: fix powerdown state read back at probe
Date: Mon, 28 Dec 2026 18:26:40 +0000
Message-ID: <20261228182640.2942317-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

At probe the driver reads the power-down bits of each channel, but it
derives the powerdown flag from the mode index, which is the register
value minus one. For a channel that is powered down with 1 kOhm to
ground, the default mode, the index is 0, so out_voltageY_powerdown reads
0 although the output is off. This happens when the driver is bound again
while the chip keeps its state.

It can also happen on the first probe after power-on. store_eeprom saves
the power-down register too, and the datasheet (DS20005375A, section
4.1.1) says that the nonvolatile configuration bits are latched into the
volatile ones at power-on. Probe then reads 1 for a channel that was
stored while powered down with 1 kOhm to ground.

Use the register value instead.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Opus 5.6 subagents.

Tested in QEMU with i2c-stub by powering the channel down in each mode
and binding the driver again, not on real hardware. The EEPROM case was
not tested, it comes from reading the code and the datasheet.

Fixes: bf394cc80369 ("iio: dac: adding support for Microchip MCP47FEB02")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
Changes in v2:
- Say in the commit message that this can also happen on the first probe,
  when a power-down state was stored to the EEPROM (asked by Vidhu Sarwal
  and Jonathan Cameron)
- No code changes

v1: https://lore.kernel.org/all/20261224102630.1988169-1-luciano@lucianonery.dev/

 drivers/iio/dac/mcp47feb02-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/dac/mcp47feb02-core.c b/drivers/iio/dac/mcp47feb02-core.c
index 30c23df6294e..a395e97a9cac 100644
--- a/drivers/iio/dac/mcp47feb02-core.c
+++ b/drivers/iio/dac/mcp47feb02-core.c
@@ -879,7 +879,7 @@ static int mcp47feb02_init_ctrl_regs(struct mcp47feb02_data *data)
 
 		pd_tmp = field_get(MCP47FEB02_VREF_PD_MASK(i), pd_ch);
 		data->chdata[i].powerdown_mode = pd_tmp ? (pd_tmp - 1) : pd_tmp;
-		data->chdata[i].powerdown = !!(data->chdata[i].powerdown_mode);
+		data->chdata[i].powerdown = !!pd_tmp;
 	}
 
 	return 0;

base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
-- 
2.47.3

