Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795954691;
	b=Xj5BdnClm+5xn/yLhRVLVnvwRtKGyZN5ylMUZn1QCdNcFDuKZrdo9I8elbXlf/K9X172
	 xcOef87spcWrILiaS/J50m5zZUelm+T5LBpuFC3Z+CAhix36EjDTXNovzlT30nF+adJ9x
	 n6XSreeif461RIXYj7NsC9pmY4zw2YcxBL6W7Gg0xQu0Z29SY0sXfH/88JJBBbwkWf9XQ
	 PAttmz6bxpl1vrzU8yNiluJ0gk1VSC1bc0qHn7PDthC3rrf0AuOSeEKD2KhVZCixiSGRy
	 BSmbbMrigNTdbXpjUa7PdoZf3zW4uGvCTgFOWq8Pgim3qWU90kVvaP7yLnh5zJB6hJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954691;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A+43Ngp34qQ6Pwnw6V0uikrG+/eUrfHRHkaCmN3yD74=;
	b=UVm5x7kApOiLnJdZVGP6QYMa5zp+1dF+/wbBXsaBDXteEVOz0uTWk+XefG+vJ2AP2fzd
	 ODDA2EGBnVnO7B5a7KJCyuY65IOZGDtzgGmtbKEjnFeed6sN7KAJ+LthRNS7gwObhVsaH
	 2+TqvZezx25ltVZnFqYbS9GItyPWs782dAnieeuoN78PtHCY5xkSsizz1TdWLHytFm0CY
	 9PKpuegy26DkNS3CSGUatSxKuJtSLcXTYD3lYJGbsUMOQ0Z4CIXPN/OkKgB+2PMa+fyk3
	 DjWqd3LH9o7AUAkhex57r79gK3baY4XQnGKHnL/G7dx6rjeFlsYFECY0eaUt5Yw/1rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFoNRMMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE58606A323;
	Sun, 29 Nov 2026 12:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFoNRMMs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795954691;
	b=JXQO7JstmD7AQf0E3u5lm6ULHdCbh2nHRLqVkFak9CQnMhvsnO+Et4gSoFbKglloknOZ
	 wyOEypAemVsja3FLEc8KED9IWEtstvr+n0iB78GXdGcvx1RSNWQiit+x5ijGPWutNRj7R
	 Plf1PJT8jMndzXMxgJy92Iepwf1P4t54gA4EUD5Oa0iq/huqoxi4zbgMEtm29VegHMngL
	 PAKm+G13T50P+tb7hDy8SDPNVo2V/aiKyA+KSssp/vk6vD0v/ZHV+9rP5jvq6udpelpex
	 Far5BYCcvtwcz2aUklQ/H27MHDX3FP1rZN3vDeBLqepaaR84HlXdmgqjL2O1/oNiKQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795954691;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A+43Ngp34qQ6Pwnw6V0uikrG+/eUrfHRHkaCmN3yD74=;
	b=Oc9s6Ad7W6kJ5rVGWYoxqMykkEX4M1sTfk83FKPLyP9kJY7Qfxh/Un3Jffz4FmaHn8Hv
	 MFXpNyHSRS9ZtxnUnPlFzhycX2sj9LrKIQRWs+PHoGryW3HC507y5nLZOgeTbYlSk/ySF
	 5Ntb26UjtkdtuQwr2XKWxCpkM1v4Z+PzCk2uuBHkzRRQxmjAVj0K1WEWHZgSVAD3vJoTn
	 SE9SDLlHxmB09yHy4gomfk7jPoC0BgwHUIXHOod04ZyXwopCkHmKVQrzHIjCICWvIx2HZ
	 DYiCcYBjfd6KX9JDZPagA8aTs0AKKBO+qMRmhy75dUCU/enihlyLxXauVpwTU9TNU5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 66AF21F00897;
	Sun, 29 Nov 2026 12:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795954691;
	bh=A+43Ngp34qQ6Pwnw6V0uikrG+/eUrfHRHkaCmN3yD74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nFoNRMMsn8AZEDS1E0LM12JMBMUJqKblQ9C7+PT36sy9F1nsoLqihrP/36iulURJL
	 yyW0fLLUr09yRu4dsbSWDXhXe7Mc0anftnp0lZFXoMv1F23WtNrpATqis4ECTPa7av
	 mA27v+6Ejzpg1GAuzmv96dn/F+KGfzclb08Kx7qJVPGRlQLumKDxINOlz6aFzxOTGD
	 ko6wtxHI2eS/ZLrib1ZMN01IdaC7R2jfo6KCx1ICbVPbY1vw6Vewq5K1jgi2CytZO1
	 iP2OiFNeIrlRxg4uj/8BHxnorNpko4EjvYVfjiExItATTQChZLDeEvlYe/ca9eBukb
	 6ysQKKr698VJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E2AF64E478;
	Sun, 29 Nov 2026 12:18:07 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 12:18:05 +0000
Subject: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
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
Message-Id: <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com>
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
In-Reply-To: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795954687; l=1897;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=JtoiIZBSgQWLgUfHX+0oV8XepiuXh0sLdsFtw7Od4h8=;
 b=ySqMfD4OOZZ/UOCdkKwKIjzx0t/gjLrqe6pP8l3W9Ka13P7GhYLGellz1nPEFdHUQd4pJLjPT
 7U9yyYpd/TaAKoP4gASMPqrb7TnanoxEXsE2gKP/0pfLld915vrjQUQ
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com
Content-Transfer-Encoding: 7bit

From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

The regmap is configured with val_bits = 16, but the two DSP registers
are 32 bits wide: nau8360_reg_write() sends four bytes for them, and the
DSP messages written with snd_soc_component_write() use all 32 bits.

This works because the driver provides its own reg_read() and
reg_write() and regmap passes the value through unmodified. As regmap is
going to mask values to val_bits, set it to 32, the size of the widest
register. The size of each access is still selected in the driver's
reg_read() and reg_write().

Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
---
 sound/soc/codecs/nau8360.c | 3 ++-
 sound/soc/codecs/nau8360.h | 3 +--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/nau8360.c b/sound/soc/codecs/nau8360.c
index f0942739d7ab..d4cab3c8e29d 100644
--- a/sound/soc/codecs/nau8360.c
+++ b/sound/soc/codecs/nau8360.c
@@ -1918,7 +1918,8 @@ static int nau8360_reg_read(void *context, unsigned int reg, unsigned int *value
 
 static const struct regmap_config nau8360_regmap_config = {
 	.reg_bits = NAU8360_REG_ADDR_LEN,
-	.val_bits = NAU8360_REG_DATA_LEN,
+	/* Codec registers are 16 bits wide, DSP registers are 32 bits wide */
+	.val_bits = 32,
 
 	.max_register = NAU8360_REG_MAX,
 	.readable_reg = nau8360_readable_reg,
diff --git a/sound/soc/codecs/nau8360.h b/sound/soc/codecs/nau8360.h
index 71396747c0fa..3d9711804073 100644
--- a/sound/soc/codecs/nau8360.h
+++ b/sound/soc/codecs/nau8360.h
@@ -123,9 +123,8 @@
 #define NAU8360_RF002_DSP_COMM			0xf002
 #define NAU8360_REG_MAX				NAU8360_RF002_DSP_COMM
 
-/* 16-bit control register address, and 16-bits control register data */
+/* 16-bit control register address */
 #define NAU8360_REG_ADDR_LEN			16
-#define NAU8360_REG_DATA_LEN			16
 
 /* NAU8360_R03_CLK_CTRL0 (0x03) */
 #define NAU8360_MCLK_DIV_SFT			10

-- 
2.56.0


