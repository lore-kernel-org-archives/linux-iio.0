Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819366;
	b=YQob4DlPelht5aw1wzKiU+/OKc1IXzMGwop6FePDgLM79wkGuV8zJC3haAVhhEd9a9cn
	 keKA9tSenu5F5jKP53s5Jar+ZtGtQ7VMRGLWFiwcu+q/rbEldgRqXkzSpavXGAcA81P4V
	 m7CptEq0Pols+abooOeeYqRF4Ob+YjDhKKGnFTUoz0JF8vyCl7urqBzVOxcdmNGFG1PNL
	 qmPsOPFZtbOOwHUBRoBYc7Hk0aa/W/1uQkWsk/IwU/lfsGlJbo68joDhzk1bwG3iTyw7c
	 p+aRmNfb1BeT5LgTSJ9c9xP+r/HwVO3+SKyms3Ulgdtaj0ki03OzBc3zXlAL1iZO1gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+2+6luYP/MlAqobwi5Bto9fsVvQdt4xJPUyvmEi4kA=;
	b=Nnti8RZU9b2/kGoUFigP6gj+TGzQ+1U/2XkfYfPGUMsNMTL/NwE9wRnqHozOsrx3XDIY
	 0lXXBZdfR2qyakMTW9PFXBkFb6BdA3Olzl/wg2njmOVunFCK3PwCcSzMff28F04BQIS/G
	 hLoNOBqEQ//sIDf1J7+wPoJAGHZcWvqHK7LRZj6Yoy4KWUhgya/y0HcKxp+s9w/prun2I
	 NQWwDRJYsl0ibNclS44IBB2ygVY/N48MY7hPpq7JULF1kHipQEKkmEwux+Yv2gLIDBozD
	 mAdlJ+mAGZzvM3pJAyrsqOsqXpUSRR7xCjkQf76bMItBDTX21FzwP4vorRfTArvm+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PFmj5rs;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EBF606A33A
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EBF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PFmj5rs
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1684457eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819366; x=1797424166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+2+6luYP/MlAqobwi5Bto9fsVvQdt4xJPUyvmEi4kA=;
        b=0PFmj5rsUjqRpf6VxnZLg/H9n+bLq61WtnZ5dRcU7Xyscg4oq2+ZifWtSiXVpQ4qNR
         TNnl29JZA23uUuNtfeWZbSdDtU4kXrf1G/wbNux+9yd4XnmUNiKaSkfnuJ/Paw/3RoZP
         LoUjfF4VVroeKK8eaf1MPtSG+RR+Y0H3D2LugbhFrm71ea/a0pNqJEllGIKopi4FzWFi
         6pU5aNt00D3qjZ3Bu2nkumjpG0PZfsGo4BxtXTQyIrlabLJxYilC82D4f94DdqhlRGEV
         LwIYmW05N4aj/m1Wbnfd4Ei2xC+ultfmeo6r6VxNQpxsls40SVa2LLdBLGqL6fZyDtPv
         ZY6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819366; x=1797424166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+2+6luYP/MlAqobwi5Bto9fsVvQdt4xJPUyvmEi4kA=;
        b=sArVHS3gapcKlu9CeNV/PhgAmOpeSLGL1BRiO91563mMTOtRpxxLF3VXlIvRmQ7Etf
         Y5xbdau0FkC7mxIWod/xKH3nFdg8CJZ6AlS0U/IF2Ng3oAlsNIJPI/KyZ6d38l8S6pmF
         0kqHLseQrWw2X9RRWSAMp/YBLizkqbjr2Boo8BABCBXPiJA24C52r4YOrwBFj5Kkm5O8
         9DsKFPvQGgfTksanv41gMQQnmFGohirdX0R3J0xexpZVkcH3nkkZC1t/GelUIjwOU0aw
         jUREGndGqjPLakUU4sUNQ1iJV7QIOoFMIDaPjbjE4Di+Kf+hHCDZ3AuzmDLAmqCj3RO/
         n4VQ==
X-Forwarded-Encrypted: i=1; AL+hErGn+uCs5MSOMI4aNjvGF2wkIABNRQOak9ze5vD+go5/ruzE+0QhIezb5ocH/2fcZWk7F1KaOm7yjyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnYTMGyeyrUAlTGnVyOvxuHXZhnW/tjK1fOVPV+YN63jMFDreo
	jPwQ9SDPX8UKmvc9dok+rb13SszUbdcDCDhMeqGDYh31HVJaq/fflZBV
X-Gm-Gg: AZFdTZdf1bJJ0d5kQs+xlo5oXo6ZP/V9QJIsIhSFBQdKOHvOfjbAEPIhticppnHmCQo
	ncBX+r+IqxCyUlZ6pQLX2a5BO83OX+Od+PPcbb9BO3U/XnNfhdsu54I3zX7swbg2PdsLwpn6zzd
	MSVRdWzX9C6D9KFKIjUo8Nn5MY9CBoq/qKt6q+dDkIQRL7xncQ4gIdeJQE7G1ndXumCtZz7CvG1
	cKlzaVw67HThZqR9xCvJfg58/MoEoEUkvrlcEUYnQrI/ZN7OF4iAgzQDggvyXo91SZbIANs/X5n
	PSTAzsmY+xxk6pLQTTQzGoEu78gbLzfp1e7djBgx4x9BfdNWNoeM3H1RRLpGls4b3jao1ic9IMO
	LeFmforSVs3JTcTeB2D9YqsYjbGA6OeZIGhpKSwAYQ1tn1HjXx791lYpUURaD2ht57t35hX4qAV
	GPT2eB07k4nvqwZFY95mVdBQeMIAa+/pxK9P+hxzwakFIr4Rrt/WIglsFGjk6mKS4osZ4i2XCR+
	BC/uLkAPq1MdDOjgnZbrlES5mxtd0Do5LMBc9S8TMMfGWC2m7xmyGgdY4yWmFwpau/C30vUb6+f
	YmyQnuHXIDbS3nsCDAiS+F5jCwher+G3jOpYzcW/cPXTqUw0Dq9N+U/vtviQ9fm/M11aIlQ=
X-Received: by 2002:a05:7300:e60b:b0:381:9593:9984 with SMTP id 5a478bee46e88-389bc5dbdd6mr3452823eec.37.1796819365565;
        Wed, 09 Dec 2026 04:29:25 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:25 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v3 2/6] staging: iio: impedance-analyzer: ad5933: reject frequency code overflow
Date: Wed,  9 Dec 2026 17:58:57 +0530
Message-ID: <20261209122901.168754-3-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

The frequency code is masked to the lowest 24 bits when it is written
to the start and increment registers, but we don't check that
freq * 2^27 / (MCLK / 4) fits. With a slow external MCLK the chip then
runs at a different frequency from the one written.

Move the conversion into ad5933_freq_to_code() and use it in
ad5933_store_frequency(), which now returns -EINVAL when the code doesn't
fit. The 10 kHz start and 200 Hz increment defaults in ad5933_setup() can
overflow the same way, so fall back to the highest frequency that fits for
those.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: if the 10 kHz start or 200 Hz increment default doesn't fit in 24
    bits at probe, program the highest frequency that does (Jonathan).
    Shorter commit message (Jonathan).
    
    Tested in a virtme-ng VM with i2c-stub and a fake external "mclk"
    clock. I have no AD5933 hardware, so this does not check the real
    output frequency.
    
    500 kHz MCLK. Before: a write of 30000 to frequency_start returns 0 and
    reads back 14374. A write of 15625 returns 0 and reads back 0. After:
    both writes fail with -EINVAL, and the register keeps its old value.
    15624 still works and reads back 15623. frequency_increment behaves the
    same. With the internal clock, 100000 works and 100001 fails, before
    and after.
    
    Probe defaults. The start default overflows with an MCLK of 320 kHz or
    less, the increment default with 6.4 kHz or less.
    - 320 kHz. Before: start reads back 0 (code 0x000000). After: start is
      9999 Hz (code 0xFFF972) and reads back 9998, as the readback rounds
      down. The increment code is unchanged (0x051EB8).
    - 6.4 kHz. Before: start and increment both read back 0. After: both
      are 199 Hz (code 0xFEB851) and read back 198.
    - Internal clock and 500 kHz: the same codes as before (0x04E217 and
      0x001900 with the internal clock).
    
    I also checked the fallback in userspace for every MCLK up to
    16.776 MHz. It is always the highest frequency whose code is below
    2^24, and it is only used at 320 kHz or less (start) and 6.4 kHz or
    less (increment).

 .../staging/iio/impedance-analyzer/ad5933.c   | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index bd85cb37ca4b..0d195ede2fd3 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -187,6 +187,24 @@ static int ad5933_wait_busy(struct ad5933_state *st, unsigned char event)
 	return -EAGAIN;
 }
 
+static u64 ad5933_freq_to_code(struct ad5933_state *st, unsigned long freq)
+{
+	return div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+}
+
+/*
+ * The probe defaults can be too high for a slow external MCLK. Use the
+ * highest frequency that fits in 24 bits instead.
+ */
+static unsigned long ad5933_fit_freq(struct ad5933_state *st,
+				     unsigned long freq)
+{
+	if (ad5933_freq_to_code(st, freq) < BIT_ULL(24))
+		return freq;
+
+	return ((BIT_ULL(24) - 1) * (st->mclk_hz / 4)) >> 27;
+}
+
 static int ad5933_set_freq(struct ad5933_state *st,
 			   unsigned int reg, unsigned long freq)
 {
@@ -196,7 +214,7 @@ static int ad5933_set_freq(struct ad5933_state *st,
 		u8 d8[4];
 	} dat;
 
-	freqreg = div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+	freqreg = ad5933_freq_to_code(st, freq);
 
 	switch (reg) {
 	case AD5933_REG_FREQ_START:
@@ -222,11 +240,13 @@ static int ad5933_setup(struct ad5933_state *st)
 	if (ret < 0)
 		return ret;
 
-	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START, 10000);
+	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START,
+			      ad5933_fit_freq(st, 10000));
 	if (ret < 0)
 		return ret;
 
-	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC, 200);
+	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC,
+			      ad5933_fit_freq(st, 200));
 	if (ret < 0)
 		return ret;
 
@@ -307,6 +327,9 @@ static ssize_t ad5933_store_frequency(struct device *dev,
 	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
 		return -EINVAL;
 
+	if (ad5933_freq_to_code(st, val) >= BIT_ULL(24))
+		return -EINVAL;
+
 	if (!iio_device_claim_direct(indio_dev))
 		return -EBUSY;
 
-- 
2.56.1

