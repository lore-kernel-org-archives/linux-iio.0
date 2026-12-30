Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592961;
	b=26QH+KtPtFIOSYQTa1MaRkYAg5/As8Lqlk6QD1RE+tscZrhqcsO5vRi1hdmViBUhtFbo
	 pSU8kbHv8GcfuOhunaD7FXVTGVEFKTU8GFB2vKFkJHSidXLotSK4GGO44yyb78v93/sd5
	 jHqTIW/1L5nJ+z3MCEqOymZcKO+IptYukif515Ncq4C5r5jXAyEjc+kV8eN0HFX56mkOc
	 mWJV31krTvPdwmvmSs+u74jtqrVccjnt1dVgjPqinFO6dpdvInNFmn3LzMTcto/HM5G/a
	 SHZEmFOGc4BgQhA0WL4PzQ3DxsuWZZIxx1/5Sy7PpQ5BdMkqjxlUNrhsRhFPP60crYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592961;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=xWoPTD7cdsAfsDYj+oTPE79cjJHNTelClPOhfJd+y0w=;
	b=C1ORjSBlwl5VsIJcLNvsbR1s2k4KcdD6xiDweS4iM5gug9tFXeuHQeQh7f3mhs3u8ghD
	 wFf9ZlbdksAbHGMBbz/DvAUPZetB6zhnfnoZu6Wkbm1hladKoCQKDWtBt4W5+tjwASKBz
	 dF584NZTbcsKqGizVgJpsa3cw+yI+3meTM8j5xPwkPsyRhproeTiByc5wjaxuH6IOVzwr
	 amr3hezTJ+rw/yrptqv8iNHfGwHE2IY5xou7gC5le8PFm+e/NikXOM8ZVWWmyryz6j2/E
	 uwzfJtISE9w0ICyJCFYoK4QpM31lva6BrifY/jpIVbiqbZ51yk8Is52V0yNe6NnozEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=LOQtkxhr;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40289606A335;
	Wed, 30 Dec 2026 01:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40289606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=LOQtkxhr
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A7603177F9B;
	Wed, 30 Dec 2026 02:09:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798592952; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=xWoPTD7cdsAfsDYj+oTPE79cjJHNTelClPOhfJd+y0w=;
	b=LOQtkxhrDCMShWGF/GdfvbZiVk3YYsqVZSqoECpsnyM1ls2fFK4oKi9Mf2Z/QpmeyDYetK
	8jhoe0wL8Q2Mhz9zvoYrRk7d0P2sqtG4edCssUUnaGWSCbPu8gxkZhppX2gVtCjN2m+sWw
	6amv5NVVKvRCMGP1aCoGEaDJeDYNSzN+XNEi8LkOFqUF1v6uNlnsPy3MXs0Jklga+Ye0x8
	Od/Hm6A+Dtb89Ob46PKcvf7ggf0bRwdfAhchjQLlH4/zGQOQfvXEVkqbQaKvWn5B8fuSkM
	IV6Lthmye0jsS1iH51cXj/I23N2fhrnT0sT0aPLPUUymdEHmv/T0fN164l94pg==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Chris Morgan <macromorgan@hotmail.com>,
	linux-iio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: adc: axp20x_adc: Fix the AXP717 battery current scale
Date: Wed, 30 Dec 2026 02:09:05 +0100
Message-ID: <20261230010905.2072708-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

The AXP717 reports the battery charge current in steps of 0.5 mA, but the
driver uses 1 mA. With a charge limit of 512 mA, it reads 1127 mA.

The offset of this channel is still unknown, so the reading does not drop
to 0 when the battery is not charging.

Fixes: 5ba0cb92584b ("iio: adc: axp20x_adc: add support for AXP717 ADC")
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
I measured this on a TrimUI Smart Pro with a USB meter in the charging
cable, at different charge current limits. The last column is calculated
from the additional input power (minus 10 % losses) and the battery
voltage:

  limit      raw    raw / 2    from input power
   128 mA    286     143 mA    about  153 mA
   512 mA   1127     564 mA    about  532 mA
  1024 mA   2172    1086 mA    about 1035 mA

The vendor driver for the AXP2202, which has the same registers, halves
the value as well.

The patch and its description were written with Claude Opus 5.6, an AI
coding assistant.

 drivers/iio/adc/axp20x_adc.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/axp20x_adc.c b/drivers/iio/adc/axp20x_adc.c
index d9016fe1a..0f7b3d92b 100644
--- a/drivers/iio/adc/axp20x_adc.c
+++ b/drivers/iio/adc/axp20x_adc.c
@@ -285,8 +285,8 @@ static const struct iio_chan_spec axp22x_adc_channels[] = {
 };
 
 /*
- * Scale and offset is unknown for temp, ts, batt_chrg_i, vmid_v, and
- * bkup_batt_v channels. Leaving scale and offset undefined for now.
+ * Scale and offset is unknown for temp, ts, vmid_v, and bkup_batt_v
+ * channels, and the offset for batt_chrg_i. Leaving them undefined for now.
  */
 static const struct iio_chan_spec axp717_adc_channels[] = {
 	AXP20X_ADC_CHANNEL(AXP717_BATT_V, "batt_v", IIO_VOLTAGE,
@@ -658,8 +658,10 @@ static int axp717_adc_scale(struct iio_chan_spec const *chan, int *val,
 		return IIO_VAL_INT;
 
 	case IIO_CURRENT:
+		/* Battery charge current: 0.5 mA per count */
 		*val = 1;
-		return IIO_VAL_INT;
+		*val2 = 2;
+		return IIO_VAL_FRACTIONAL;
 
 	case IIO_TEMP:
 		*val = 100;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

