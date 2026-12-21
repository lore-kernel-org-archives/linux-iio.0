Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846868;
	b=GokmZABGYXUHWExP303yVnSuXT97gaNUAF9p2CDqqMYIOEvSVPe4T1EAjvLoLNuvaTfS
	 GY439Gx7f61Cy3xxnTSzWHLpbihpv7VQNgBQ3Qv2c9GWW7+yyN7k9NBkjWThJ2zGT90U9
	 TSozm346zNhTblXZg2DFk4+vuARkoZ1+a690q0rfDiHLbxIQB3qfyjgXssKRghyuugBFz
	 d5UXDqwfi9noIJX4pVrA1I9X02DpCZuCUqqIapJCMP77FjU4akcqH8vAe05AY4NWko1h6
	 kbhk7K8G40+zyF52jDs/NUm3M7fAixdkea0mXUbUScNkY1/PpQI+37LlPT+YvyFIr9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g6hXF9KFL6YT/2FR/+yYN6W5ZYJ8qfdNl9X2b6k/M0E=;
	b=2I/rksA4rDI8zFHFOst9rfZ2FR6Rr7/Nljn+h/LbKH3iaTbkUOqfif3mGEDibiUe5OUv
	 0YwCreqXt4A8kvVmWzAvV9zNjREu7fOAdp0OmTv301w+Ssy1nArHHDCFniLAmPTx8Lg+k
	 eP8hGgwPLrpSRMei+fD8tjV1ZsGRlch+IlK/QWdtmqS95NU3w/04ra5xwf+mTxEIuzkLn
	 nbQocItKIwuRGXzxweRdfuuC7n+YblfSbYjLBsSpOceL/CGxLmm/p6nuq1eo5K9bEVIzN
	 DLk4nXGpvFrwt8dWHvT48UMeyENtpl+vOIgqsnSvfadfKPuT2uUp5rQdvpFOOGURF+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H+y6/Vw6";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C436B606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C436B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+y6/Vw6
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso2811105ad.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846867; x=1798451667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g6hXF9KFL6YT/2FR/+yYN6W5ZYJ8qfdNl9X2b6k/M0E=;
        b=H+y6/Vw6piFgPwDRJH/PqBluk659dRFBKcBOAo9VKwMuZpDrd0NO7H5aqp0QeK+veO
         MkZ5d8TBFtJm78doqhrD8wyNR9TBWBe1QQRUZCCLgWSma+doDOvvFZ+zbeAnwfalTo5d
         colCoGpTSRgVfU73AfuDK89xi239f4v2SkzVvT/Z5pxxUDEcn+htzfIVOIBYnLs9XoHe
         SNciaTUZm4G0nHSPzLUZkaGP38EIbIeU9rx1bsTjcAmGKs8lBCOtJt7MO/PGj+BJPGgw
         Upr4sXWDKnbTWjPoM9Ov6WHgMEl8IXK0V/4Lf5SKcLtHqSlFJyYs4EC/dHgqIP411d3f
         Q63w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846867; x=1798451667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g6hXF9KFL6YT/2FR/+yYN6W5ZYJ8qfdNl9X2b6k/M0E=;
        b=M3zbrv5uAbK4/rOy40rouY756gAvy8maYK/43+b5f1ODZ74m05PmLrV5FdPRyX9Ks6
         cmQAd2teCgjD85Blk62sfeSEJ21cr0VSRy2lGmJb227/dW6ZH/b21dmDYlSY0JITlXsQ
         r5pLwR6n1KoABonZM9Nnh/gjZ0+tAo5pFi73Yld2rV3lRKRB/XpB7BE4OMnn5yuRTxVO
         /TdNCFZd1AeJujp6w9ojdKcZlC5SAP1OpKAXCDXLwTzcZ0BMQffskL45wK7u8LI7oo2t
         LsQX4mCsYRzpHQJ3cFifXWQ3q+6IsawxrKz1g0eZ4X1O5mJ8469B2NLaKt0SwBHaCfjo
         unqA==
X-Forwarded-Encrypted: i=1; AL+hErFxHUX+Ks7SaPudYohvhXCbngH0FLsXkH+lgQpaTVn1wsxQ2zpBrR1qSoz9s9pEFs7uDodOuCOj33M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfP95dWIYIaB3xZ66RDZX7A9/oBSjp2bW9lKs+L2iPKp5zdZeZ
	oi89tg6AuQcHNYg2ufp2f4qP2yqlFfFSuJwoS6Yo420pYoHp9KUDf+wR
X-Gm-Gg: AZFdTZfTbBkwol1o0q+tnK52rKxVI03fxr4BnG+HDbKh883WzmkyEnsjtUxrVkJprRB
	rRhxgee94/G7xVpFuZoETTipE8pbIW/+861pyqUrENLNtsyENCjyGJIqBWAaAfFgCd8tQenHWBG
	sjtQ//Azg3he9aGPCbmKLX3xDn/PzIX4n4ecoKpq0ZsKfUMJFKO8K4VEx0D/+f3/3nvCiDWipzH
	A98EXeAXSwx1TUIqqwO30j8aBxLF0cAwjMcs+TgKbJ6tYA6aKEKcJjXWrOd0ZfSWCDE99YNJqvD
	zfDaNTHr08qf8n9poZbYwN2ifaq3bAdgKuILvlw7uNbWi+Z5oTIT7TWklUJWFi4I7OSt1aPIOnn
	pQsp5k/lyDQyN7zI2DTVJnopJ2V+iXbJF+VR3aNeqaI20fdAk3jSvFTv8dFkXlDgk9JGGD7SBz3
	z/rr2CUyfgGKW8uHPIn47B5BVn24wGZuR4zfgee7jLQmD0lU+/VHQNsAKdx4Z+V94KFbTaj79iG
	L5tlNFnNS58lApkpuAIzquwXBEsAq9scuZiG+5tfD+ayyULo8rRrVtQYBw/45Je8HE8hvIpVG8g
	J6gFvtu35pfNrBhRVacBibmu3DfXGKW8ccONQ2c1IILKGHvN0C0aCpynyjCHxyw7
X-Received: by 2002:a17:903:41c8:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f58ccada71mr56335355ad.28.1797846866684;
        Mon, 21 Dec 2026 01:54:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm4101655ad.41.2026.12.21.01.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] iio: adc: ad7124: do not divide by a zero or wrapped sampling frequency divisor
Date: Mon, 21 Dec 2026 09:45:47 +0000
Message-ID: <20261221094547.68304-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221094547.68304-1-vineet789thakran@gmail.com>
References: <20261221094547.68304-1-vineet789thakran@gmail.com>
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

ad7124_set_channel_odr() turns the requested rate into
requested_odr * factor + requested_odr_micro * factor / MICRO and divides
the clock rate by that. write_raw() only rejects the exact 0 / 0 case,
which leaves two ways to make the divisor 0:

 - a rate below 1 Hz that is not 0, for example 0.000001. With the
   default sinc4 filter the factor is 128, so the micro term is
   128 / 1000000 = 0 and the whole divisor is 0.
 - a large rate. The product is computed in unsigned int, so
   33554432 * 128 wraps to exactly 0. Other large values wrap to a small
   divisor and select a bogus rate instead of the fastest one.

Both end in DIV_ROUND_CLOSEST(fclk, 0), a division by zero that a write
to sysfs can trigger. Architectures that trap on an integer division by
zero, x86 for one, oops there.

Do the arithmetic in 64 bits so that it cannot wrap, and treat a divisor
of 0 as 1. That selects the slowest setting for a too-low rate and the
fastest one for a too-high rate, which is what the clamp to 1..2047
already does for every other out of range rate.

Fixes: b3af341bbd96 ("iio: adc: Add ad7124 support")
Fixes: b2dbba2b9388 ("iio: adc: ad7124: support fractional sampling_frequency")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2:
     - Add Fixes: b3af341bbd96 (sashiko, checked against the original driver
       commit): it already computed DIV_ROUND_CLOSEST(fclk, odr * 32) in unsigned
       int, so the wrap to zero is older than the fractional frequency support.
    
    v1: https://lore.kernel.org/r/20261219164054.155340-1-vineet789thakran@gmail.com
    
    Testing: same setup as patch 1/2 (real driver, fake SPI chip, QEMU arm64,
    KASAN + UBSAN_DIV_ZERO), writing in_voltage0-voltage1_sampling_frequency:
    
      write         before                                after
      0.000001      UBSAN: division by zero, ad7124.c:367  accepted, reads back
                    reads back 4800 Hz (fastest)           2.34 Hz (slowest)
      33554432      UBSAN: division by zero, ad7124.c:367  accepted, 4800 Hz
      4194304       accepted, 4800 Hz                      same
      2147483647    UBSAN: division by zero, ad7124.c:367  accepted, 4800 Hz
      1, 10, 100, 0.5, 2400, 100000, 0.1: read-back identical before and after.
    
    arm64 does not trap on an integer division by zero, so UBSAN is the evidence
    here, not a crash. Not tested on real hardware.

 drivers/iio/adc/ad7124.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ad7124.c b/drivers/iio/adc/ad7124.c
index f4c2119a5f6cb..420455766edb9 100644
--- a/drivers/iio/adc/ad7124.c
+++ b/drivers/iio/adc/ad7124.c
@@ -17,6 +17,7 @@
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/kfifo.h>
+#include <linux/math64.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -349,7 +350,8 @@ static u32 ad7124_get_fadc_divisor(struct ad7124_state *st, unsigned int channel
 static void ad7124_set_channel_odr(struct ad7124_state *st, unsigned int channel)
 {
 	struct ad7124_channel_config *cfg = &st->channels[channel].cfg;
-	unsigned int fclk, factor, divisor, odr_sel_bits;
+	unsigned int fclk, factor, odr_sel_bits;
+	u64 divisor;
 
 	fclk = ad7124_get_fclk_hz(st);
 	factor = ad7124_get_fs_factor(st, channel);
@@ -362,9 +364,10 @@ static void ad7124_set_channel_odr(struct ad7124_state *st, unsigned int channel
 	 * FS[10:0] are the bits in the filter register
 	 * FS[10:0] can have a value from 1 to 2047
 	 */
-	divisor = cfg->requested_odr * factor +
+	divisor = (u64)cfg->requested_odr * factor +
 		  cfg->requested_odr_micro * factor / MICRO;
-	odr_sel_bits = clamp(DIV_ROUND_CLOSEST(fclk, divisor), 1, 2047);
+	divisor = max(divisor, 1);
+	odr_sel_bits = clamp(DIV64_U64_ROUND_CLOSEST(fclk, divisor), 1, 2047);
 
 	st->channels[channel].cfg.odr_sel_bits = odr_sel_bits;
 }
-- 
2.43.0

