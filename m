Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846884;
	b=K/w4mwFs799Q7ZnOh9TwYOyKTuGgFPy13WuSs35aJpagAQ1/DbPwsxjagbMM0untDFeD
	 +v/X+tpAulgcgoPNH+QlSO+pCCEs7JuwsgZenoGJW3kUP6R2TnkE6/AJj8rMpqgIkOhET
	 G2Ei3X7lWZnN5FpZJXfjJyO/mf3SUvppcHdDfccB3r0xS/ste1gA7wgYsmiSlYGB86RPf
	 YvHFyIZ541iDy/UrFugDv9crDVCViqOfHQveTL98tKUIw1jy0qRL7h62Ah05IiZCx1Seu
	 LyrpnNatlWjOR/S6iEzh8vz8nPCmvTa0spalXNcFNswjrqaH+Jckri7XyatFVFqUrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DuVZfldAgK+5DW3E/1Y7i5wuOycwiYfq6FyQwC+YlFk=;
	b=dG53AXdE4Fehi1vyc1arYEU+hwQvpeGvOlJrUJdH3EPuWIsNfzg8NEjH81KZV6UpSow3
	 F9CRDUzHDDIAAWjf3XHTYD8XlYKHNwNeZqLfqSfjIvKPBMLg28g4/iNSb7UeCAOuipAXy
	 hWFsKalcqmrsXYZBksmBpXc9oiddROjgk+AekONudJYUUDDYw9nXw2ZCLmK1/CQcMWM/7
	 l879ErRKmV11B5oyTNrUqxZ+Rm0ATcoyyukwqNKINPOj+zshj9zCTLO7kELud5NA3lmY4
	 oZ5CKBnqBqwquUIR4fFNWP8atsr8S/VO9hZ9Sweo/c4Ilk6+zmRj4hmQoRCJRZLgN5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnFDyPXh;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411EE606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnFDyPXh
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f066274caeso22852225ad.2
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846884; x=1798451684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuVZfldAgK+5DW3E/1Y7i5wuOycwiYfq6FyQwC+YlFk=;
        b=NnFDyPXh6wT5Ooanh2J19uNXGCFGhnAJGFN+v22yGtgRxXtXnJLUiejg63xZlOxXoD
         HrEA6oeYjyfKgKWCTgA4xF7sKjPbSeiWgGYTwf1L0ocqELg5XBdoUbzgEvpA7wFEOkUW
         q9UB6UO0NoLrKAZT132JRRHPuZcQ5DubI/Y5k97v19nsiGxM/fbtd1FqRAVBXzEb9TBi
         SROnLyFdlf36GA7OxOprKKOoiAktIturfPkicL+UYSE4z/QJpBYM7PRQ1MSdb5KxG3xB
         ylqLJXf5xzBMIsGDhaRqbVGJI6KpmH+EdKPKX8xeqLsA4L6ZB6neLXpaalG8kjgvzQ/1
         M88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846884; x=1798451684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DuVZfldAgK+5DW3E/1Y7i5wuOycwiYfq6FyQwC+YlFk=;
        b=zbCg/xC08X0Og7LygBTOCW8BQdsNm4WQgZysofGVeh0IxaRo0NR9AJgVAkuaHilGP0
         YDD7P0uwLhQ+UKQ9R5L2PBhw6bbNjg+miLQcGQoJb2AFLB+ZLfF6tD+XgVoyL1JKPYnL
         yASAeGMY8wAcRWigVU0SNKEWHknHUujx1/KNRlY8MuYaLHNjrj/sNyxMhg21QHptYSBr
         KeNNgEjIZLncHmnZPAG89+Ofx8akhjXpVv3tQDFe6CCoZDIm09DYmPCpvSjCAzFvNb5C
         1b/RcA/4B7OElkOUe9wx43wry5wMx7Tqy49gowboWtesQwazk+QimBv2RDQftopVkAtC
         h5xg==
X-Forwarded-Encrypted: i=1; AL+hErGbr/bsxCs0UlPscYXJD3Z1jVMgUlJcvi+z8OStrFFIbZNYE2NLXmN6O/zb6TBamQMBk+K3MiTI+nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDlarViAMKhEtNKhru69Ysgi9bSnB7GA5jzN14jb6H+3NU5sw9
	IvjyGZoWh/qi+Jge007jVI8dJD2sWDLz/oklnQQPZlzL6PaiTsQARowU
X-Gm-Gg: AZFdTZf/RE64eVCFRo/Y2fHomxzijyZqNgxq71wDt5Wz+pGRD/fYNgxadjlXWYxgc+h
	nsGVp+tbVuI3xnbuiZYiRXW3at57lrgq6mLyldmfH3FHM0g2FryvvMChxksmBx8aqfSXKFSm1CB
	Bj5Z8Nk3wHLUrwPdDAFYaOltmmaaQXo6561Hx6VxAE+pJtoR3ySi8KIyHs5UHd+MpeRe21VpOaF
	NeoNXfVQxeCUJg94aLgVpew/CZbMFEmRDQ5ZelOn++OU3uAoE5jpb+wPj1X4FgLccLyktmL62IH
	BE3P9YplbayMmKoB48q5rpzTmEUA9Z+Q3OOlT2w76DSGGzHxyia/m/Yk3DI3/PuVrC3BWs1im6s
	jAT+xXufMLpbfz8bVi5POT9rv10f6Z9GX9MvM1Xbz3cb9/271rLNs+yS8LGuqMfCBmlyr21PhpP
	tcHYZRqaRZiGcC7tbvRbuX4gpimQSIx//P0ECm/eS0r42vo9A8lPkOqnd9q8Xh8En2lmUAAvTET
	A6IdBeeo58GHieMxrbPoVhh7nEG/kyxKd4byEH1Qbwx5KFOqGxnImJa1q173z3DKc+n6zZdxBWW
	gOKIGJ3zdFUOXnqeEgfmAHFx1B6xNv+6oiCTGByom4h7sVSN8ICSJ5Qj2rbsCG0h
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1547243a91.13.1797846883545;
        Mon, 21 Dec 2026 01:54:43 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm40968905ad.71.2026.12.21.01.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:43 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno Sa <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] iio: adc: ad7768-1: do not divide by a zero-rounded PGA gain
Date: Mon, 21 Dec 2026 09:46:24 +0000
Message-ID: <20261221094625.69396-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221094625.69396-1-vineet789thakran@gmail.com>
References: <20261221094625.69396-1-vineet789thakran@gmail.com>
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

ad7768_calc_pga_gain() turns the requested gain into a fixed-point
divisor and divides the reference voltage by it:

	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);

gain_nano is only clamped to the range 0..ADAQ776X_GAIN_MAX_NANO, so a
scale of 0, which userspace can write directly, rounds tmp down to 0,
and so does a very small non-zero scale. The division is then by zero.
Architectures that trap an integer division by zero, x86 for one, oops
on a sysfs write. arm64 silently returns 0, which corrupts gain_nano.

ad7768_write_raw() also passes the return value of
ad7768_calc_pga_gain() to ad7768_set_pga_gain() without checking it, so
a negative errno would end up in the PGA GPIO bitmap computation.

Return -EINVAL if the divisor rounds to 0, and return the error from
ad7768_write_raw() instead of using it as a gain mode.

Fixes: ff085189cb17 ("iio: adc: ad7768-1: add support for ADAQ776x-1 ADC Family")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (Andy, Jonathan):
     - Split the ad7768-1 and ad4030 changes into one patch per driver.
     - Add Fixes: and Cc: stable. v1 said there was nothing to fix because the
       code was new, but it is in v7.3.
    
    v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com
    
    No hardware is available for the ad7768-1 / ad4030 ADAQ parts and there is no
    SPI slave emulation rig for them, so this is a code reading fix with no
    kernel-level reproduction. The arithmetic was reproduced in a standalone
    userspace program that uses the kernel's real constants and the
    DIV_ROUND_CLOSEST macros: built with -fsanitize=undefined it reports
    "division by zero" for these inputs, and it is clean with the guard added.
    Gains that did not round to 0 are unaffected.
    Compile-tested (no new warnings) with the driver and its dependencies
    enabled; checkpatch --strict is clean.
    
    In ad7768-1, a gain_nano of 0 comes straight from userspace ("echo 0 0 >
    in_voltage0_scale") and clamp() keeps it at 0.

 drivers/iio/adc/ad7768-1.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iio/adc/ad7768-1.c b/drivers/iio/adc/ad7768-1.c
index 7656dcc60090f..ef6551a8d4c0e 100644
--- a/drivers/iio/adc/ad7768-1.c
+++ b/drivers/iio/adc/ad7768-1.c
@@ -719,6 +719,9 @@ static int ad7768_calc_pga_gain(struct ad7768_state *st, int gain_int,
 	gain_nano = gain_int * NANO + gain_fract;
 	gain_nano = clamp(gain_nano, 0, ADAQ776X_GAIN_MAX_NANO);
 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
+	if (!tmp)
+		return -EINVAL;
+
 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
 	if (st->chip->has_variable_aaf)
 		gain_nano = DIV_ROUND_CLOSEST_ULL(gain_nano * PERMYRIAD,
@@ -1131,6 +1134,8 @@ static int ad7768_write_raw(struct iio_dev *indio_dev,
 		else
 			gain_mode = ad7768_calc_pga_gain(st, val, val2,
 							 scan_type->realbits);
+		if (gain_mode < 0)
+			return gain_mode;
 
 		return ad7768_set_pga_gain(st, gain_mode);
 	}
-- 
2.43.0

