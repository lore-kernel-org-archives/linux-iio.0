Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455675;
	b=Qr20Aw2i3JrRkFZDgjh1WEUrVpUc1gC+PlxpgWfVtE/psMwwsjylirl3fn0j7YzmMrHw
	 0l6JVWVCCp/qXIuJvFIq0taq86QZ/IGHhFDB00vjEyhBD3DiS+CIwT8q3b8GTyznQUePA
	 5sIgbIkU/pondpPxN9BnqhrR7Vf59W0WpU3S+cNjTFHNncP3f62gj3v+pkFioozzeYgw4
	 WJaatnmbvqgOZ/LKZW37JBlPek5HD0fFMmRP0wCpPn7p3K+1cE0oF107TsFY4m8Pgt5GB
	 /A6xh8IwhWZOJmlw3UAwzWcEDD+c+7dzuO+V/3tdFZdlWU2U/V0jw8jGxEf9w5K3K/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HWiqenbCog1FI68ZFYsC+5XUg7tEJPJIJnKjlbJmXp0=;
	b=borgoBXa4TgsEiRzKIzmOc62xcW1ZbaFvnDomAgRkY2BCvNkMZYHiBOX+PbV9yg3Dqyv
	 DMbPI68AKpZGYHqU7/fYYFtbw7mRJwDdyVfD9g5ZkRa6kxWiqtlrE1jUiGu2LxNN8YDkd
	 nKDbEIJ2PFOam91SsVJDU1KAYqQyNMDM4SaIwyPg5i8AKWbbfAAX/WjeoFDK16+upSkk9
	 pdkWCzd7K0XinMPTGGHcHQ2kVhcEDCiz1+eAXVXtMkTj6ZnuY0CafCDsWeZhJ7S7Uc0W0
	 WenL+1wkhRbtoVMejyYFKs5L6wmviiYIvQZS1nbGzA8H/cRZd5HZg9yfWh4pKGkzseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbO9Z9pf;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3C1606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbO9Z9pf
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so4011144eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455674; x=1797060474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWiqenbCog1FI68ZFYsC+5XUg7tEJPJIJnKjlbJmXp0=;
        b=PbO9Z9pfGXhxcYmGf/l7rUWQdAWrW+uHqrA6zSxLB1I4tBRaUjJJ60Jml2HC9uPp9p
         ykmKyhjWbXEFXz5TsZEKE/hpRAbTnJK3NA8om/rcRnYOzWgkfpFx2jKxY4XE3Hd+gv0n
         DVKzZTnVr+4ep1VeNBzaAgFBtm+VzlPpBx8ljWneGxGOJ7dNK8NSshkHIEM98fqPxZCv
         FE4Op6kgT9uQ1BqTwcsubCSsxlEgmII4VsigaBP3LpeSF9QWz9YNiJz8x4cn/p3GE+jQ
         hy5NXUEA3nflk7afHH3ttfoaPLpEvFK45URSZxHlRfsyBB/IOmpt36uFyNchbecdx8Df
         IPYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455674; x=1797060474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWiqenbCog1FI68ZFYsC+5XUg7tEJPJIJnKjlbJmXp0=;
        b=BDCC+WjhPnOqfksstFyFld+sJ0/uVm3WtBO+26ULs+z7K0O7S/jWwRyPGYt1OmbiMK
         cRZcznlp4SBKRDlFaB0+4DQ/lmFoEz0dxqg2G2pCpS4sG7KXVT8eUX2Ohn52e872WVdi
         drE5OUNpk7eVjZxDOQodMR6nJcr4P6PqI35vsxfjD788r4yIljjKt78Pr6KMXKpNPrzI
         HAXMyNkFRaQcJFSuzv3rcwSiFOfiHrCQd2aByoLb4anMcmJ1uvAPADPYTvWjbWiLkzcS
         Zy7LAbGRQ6oJ7keUvcP6ULp7h6kJxKV/4Cd98lMJlBlASctqwzxR0Oz8/B8hKP/jaFjW
         OlkQ==
X-Forwarded-Encrypted: i=1; AL+hErHsgoVMVq8llTmN+6FqMgqWMnG1ndpcNFmsY3J+AUI7EDmQuqax+Yo5exYvqE006G8zmTccMhSdqXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+fDjosDTtc2png6pJCKpjDIXda8aHFfVAO3AZbC7PxqXFBzAH
	u02xZezReFgGHrA4OtkfK0a+uslY9t0IJuow9QsuR+2HiSM9Z2ug5mcX
X-Gm-Gg: AZFdTZdCOLRb0tJucSKbmz3Fbw4giUhY6k0eGe4+czdX2Ho7cqgmraiWBnD4I9o88cZ
	NskvIH0GZZxIUyz90huxCkGrXRlGTcSUGp87T61mVTGzkkyDGosbRNVdeK3cDkgKg43Qsf5wTMS
	Wktgh3riFbGui+d2F1EaSIjCkojCE8krvluOwl/bUn1HfV0ZzhsoQHGLyNcRd7U+FQxaHBdM1jg
	sLUOzHfRWAXzKLdaLgzLHslLOwCBL+ISPr/jT/OhCyJaVw00ifIBwL6X9tj8Kf93AeAr4CWT4vd
	MlORNFK9UBGdYo6Zx6y2BVfw5UXKQaxENT3JIl4urIPKk3qwSWL6DpqJx6tsu/eqPEKziRddXsc
	5nM1ieqPhAGdSDqjJdIQXITyMJNTpw4F5f7xAowUAwP+OrJagmpQfZd0lH1ddBLkBDs+wQeR+xo
	kTJHzmAb6F0UJexRgEG7KfcK/ildcGgznLGxLv2YWuQUnwK8NqEuiY6IbpaFoVEy673Zw36uswC
	ZUAZkZzeUHOqNWDU0J6GXZHCqy64F9Bnd8qDHPsML0WlliEAKLxXGw3AE+l6aiL/uFvZuXUKPGU
	il8XaE95EfG31s+sMI8VOIHnYMm09vXm0ejPK+Q4ljiuW83KUZGikAStp626sE0WNWANNJw=
X-Received: by 2002:a05:7301:9e48:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-387521d242dmr6417293eec.26.1796455674493;
        Fri, 04 Dec 2026 23:27:54 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:54 -0800 (PST)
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
Subject: [PATCH v2 2/7] staging: iio: impedance-analyzer: ad5933: reject frequency code overflow
Date: Sat,  5 Dec 2026 12:57:22 +0530
Message-ID: <20261205072727.72026-3-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

With a 500 kHz external MCLK, writing 30000 to
out_altvoltage0_frequency_start succeeds, but the chip starts at about
14375 Hz and the attribute reads back 14374.
out_altvoltage0_frequency_increment has the same problem.

The start and increment registers are 24 bits. ad5933_set_freq() turns
the frequency into a code, freq * 2^27 / (MCLK / 4), and writes only
the low 24 bits, so a bigger code just loses its top bits.
ad5933_store_frequency() only checks the fixed 100 kHz limit, and with
an MCLK of 3.2 MHz or less 100 kHz already overflows. The datasheet
suggests a 500 kHz MCLK for measurements between 100 Hz and 1 kHz.

Move the conversion into ad5933_freq_to_code() and use it in both
ad5933_set_freq() and ad5933_store_frequency(), so the check and the
value sent to the chip use the same math. Return -EINVAL from
ad5933_store_frequency() when the code doesn't fit in 24 bits.

Leave the 10 kHz probe default as it is. It also overflows when MCLK
is 320 kHz or less, but failing probe there would break boards that
work today.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: use >= BIT_ULL(24). Fix the example frequency in the message (about
    14375 Hz, not 14374), and say that the 10 kHz probe default also
    overflows at 320 kHz or less.
    
    Tested in a virtme-ng VM with i2c-stub and a fake 500 kHz "mclk" clock.
    I have no AD5933 hardware, so this does not check the real output
    frequency.
    
    Before: a write of 30000 to frequency_start returns 0 and reads back
    14374. A write of 15625 returns 0 and reads back 0.
    
    After: both writes fail with -EINVAL, and the register keeps its old
    value. 15624 still works and reads back 15623. frequency_increment
    behaves the same. With the internal clock, 100000 works and 100001
    fails, before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index bd85cb37ca4b..f675b52eecc4 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -187,6 +187,11 @@ static int ad5933_wait_busy(struct ad5933_state *st, unsigned char event)
 	return -EAGAIN;
 }
 
+static u64 ad5933_freq_to_code(struct ad5933_state *st, unsigned long freq)
+{
+	return div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+}
+
 static int ad5933_set_freq(struct ad5933_state *st,
 			   unsigned int reg, unsigned long freq)
 {
@@ -196,7 +201,7 @@ static int ad5933_set_freq(struct ad5933_state *st,
 		u8 d8[4];
 	} dat;
 
-	freqreg = div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+	freqreg = ad5933_freq_to_code(st, freq);
 
 	switch (reg) {
 	case AD5933_REG_FREQ_START:
@@ -307,6 +312,9 @@ static ssize_t ad5933_store_frequency(struct device *dev,
 	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
 		return -EINVAL;
 
+	if (ad5933_freq_to_code(st, val) >= BIT_ULL(24))
+		return -EINVAL;
+
 	if (!iio_device_claim_direct(indio_dev))
 		return -EBUSY;
 
-- 
2.56.1

