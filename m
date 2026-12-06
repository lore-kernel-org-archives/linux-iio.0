Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560091;
	b=GDDLMuqcqg8xlxEOKuHuYre+1A0L4pCTIfORJiOJJBjcsPrN/QbjLOXPP3+FDn0rFLaF
	 anuI2o7bmFboxg5Rh4BgZPmupKrb1CT1752yiS4VAi0rU+XQXOoliZmrOFA1PE2kHYmvx
	 JzE0vpQfJieCw0uLJdwa2pMyipfvpCzgx5pSBdvOwHrd1k7ecJXyzi17/FgWSSjXQAHK+
	 SpAYy/Pxgz6WzKb4VevjZ0+vRAOt2k9/bQvXw9RcvJCegNtzpSKsuk3IrOKjJgySelmKW
	 Lgh+6O5oe0lKs9OKmhM0pzK4nhztLB/R5RvLeyJzLgY84lXRjlprO62gA7EBA5BALBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560091;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A+43Ngp34qQ6Pwnw6V0uikrG+/eUrfHRHkaCmN3yD74=;
	b=vLeQPmxmTEfK93ZtIUXqYHfiZU35BozJxXrEbN3Egmwp0iPdIcEW1g2oMPkZ7o9c3ZeL
	 MR7Ku2QtdmqkL3GAk17MDBLVT1VkHFqIqYi04Kgu0rEe3Mop0e7R0e4IqPxkUhU8i9r2x
	 zps6vFNjy2YU6bGZEq6Q9wdZc4Lox5J9zZBP/TpQ1K/gFs3TABCfCQdir6i7eQy1eJdQ7
	 6RWi+P0wkCE02ymwSvRBVNNXhMCoJ2nAoS5r4Hv0fixowpwEXrAZKdZrFQZXYBK4JmVar
	 rBWxN8pzabFph+Xuj027pWnmy9gdjDRWK6JftYkXe16845B/11U0+Fh1fxNWXUuspUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAYRBYBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C63606A31F;
	Sun,  6 Dec 2026 12:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAYRBYBg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796560091;
	b=IQh+AnXR9DIuxii1X/IlvovhS68RYoSDC3AtaPEFV9f4RWpYJrNKk3Vyjar3ebw6EqYy
	 3SMN0PYyJvNmpHUGPtk9dXcduq4TnnAP1LQY5ulcWg6klRmtyHXX4/src/8qvaQKBD+qH
	 /Zk1GTEWYL9zCw3OryIVZPd1img1mRLsRk45Sec981K2KLkfQhBkS3xwbNIgo1CtOJV/7
	 iYsfY1Tl4eR1WG6NjE3v6JzsNlmnv6Q1eiZ05DNRIZAdwU63JcJsnXJUJthyqQYA8cZVk
	 Yi33lt0HGw4rPHYzQRzwTttC9lqp3Ukrbaztxr0Yu8xfrS7QXtFma5O2fHc8CQQcJew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560091;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A+43Ngp34qQ6Pwnw6V0uikrG+/eUrfHRHkaCmN3yD74=;
	b=eXNMf6GXDfWZY2T4+UhvdJnkwvwB5qZQ/l02ip8T4BYTD/Yu8Com2itddUrGXWJdgIp5
	 Ph9rYU8VVjXOmUHjslo6C4/khlMWFhqix7zWnaypQFD8UADo8Ao381xitZkhMqJl5mXwx
	 Y8rWczCttFwAdE+TqQ3Z1nbv0ThRFBzaoPQ84J9XxLNLdJHXBQQhxpS+aZzuART6HPRmg
	 86rv4+1nRs8bh/QRT5WojOuKGL1eF6CW2nxB7ZqE3v8HhlDRi635Z9S2E+H0UJfZB7Pci
	 cElsbqyzyP5q1k44b/6eeRM6e1aXzOnn1jFh3OT8jvPqzl8321bDawgzs7CKEPbU0eA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 065471F00A07;
	Sun,  6 Dec 2026 12:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560091;
	bh=A+43Ngp34qQ6Pwnw6V0uikrG+/eUrfHRHkaCmN3yD74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HAYRBYBgIoFMURYF2dMeJ4E0M8vdlC3Pi0XtfhKvtsvd0JjPTTqo++FEhWgHtdkFR
	 0vF4TauTpet4rGdm7HF671BYfP6aPZdcjLeGSIk7+wU34Lasf6pqQU+hxFAFTWGIlc
	 JlALD3VgigBLyg6RUvE7r1WBjiaRAGXJT4AKjnYGMVg6vUWFRtxLQ3DmyAfmyJEiqV
	 WGsBjoQtZvr0uLiCCxACvnv0e9ZZdz3uknriCC7EhF5LumivaGwqU1h/na3/++8YK6
	 mT5dwh2ZuquTskg6FhH+vOGLSIZpYloxNvj78yYw3/m5Xws571h3nW4S0SPdzpL5GF
	 qULF1NJJYeRWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B68C50765;
	Sun,  6 Dec 2026 12:28:10 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 12:28:07 +0000
Subject: [PATCH v4 1/3] ASoC: codecs: nau8360: set val_bits to the widest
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
Message-Id: <20261206-regmap-kunit-val-bits-v4-1-b8b9bac69d9a@gmail.com>
References: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
In-Reply-To: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796560089; l=1897;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=JtoiIZBSgQWLgUfHX+0oV8XepiuXh0sLdsFtw7Od4h8=;
 b=kC0x9DL0R5ah8rcrpTTaSdETGnh6YPmZnmhLMy2+/Hr5VUl06NvdmYcXWLmSKP0MJX+P7TdAP
 eYaRbUkY6wqA/1LhJtgdEq1sLQbNVrJpV3HJxGS+uiy6QScImM1oFzt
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


