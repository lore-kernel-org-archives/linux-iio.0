Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704039;
	b=1D00V19GXNz6RuQWSLmMKbqIs9BF4z+Ob4WJcjbCdBRnHXVaPZk2jthrRPg9pPPiCyc/
	 vqfQPws380ex5H9rK0GZ/itX10yFrL/dL4oB1haU+YchkKdVDciem7MQCGueXkhx1iHOL
	 CUH79j50BI/9aU0a4l9c/t/vqiZJ9r+daAwsDNt6UuC4BMAG42khhKe0Ce5KiHeYeEdtf
	 BpzMCpQ/r1k1paWLstjJMIy7DRMUpAw28zOfEJWaqp3fDKZqH9yQIYruj4AVa1fp6Krme
	 6qESgJc6K2TtC8EHBVpsY0D3XPLdEGPNWCHDVrYw90u+0nMoQPP93qnb5TrWHucRIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K/6yJiRtNcCAwBOF3OS3B5EqSljNvCJsvAsIhvhP4V0=;
	b=t8+8ZeNRnai5OhRZJdLjkDoa//JS8dFx02tgcnLU93Vb1mDihlkf59vfru39VEPFCfKn
	 +yKockWMd5/wiNIdDhBKa6inZg8+GwDv0joLJpxnYS2qLXwzrb+zBcFtH/zXDTMvEMUEn
	 Ydf6l0ScufFxezFG837lCR+7I89QS5wCRAT9aSFEKRLEN/U/6Yp8lFpYpMYqqOQy/ZRoR
	 1Gdw3HIsbqoBA3HI5EsKAeedSop4uYUckC7nd+mlzjXW+XHMFH5R5i95WDgmvHa9yi8i6
	 Vqs0WrUpNftpQBDzC/4DTCJ9gmbrOdNQ9LmuGMp+4COEAgaBtyQg9VuylezYUzG1e2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvUGqKdn;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E991E606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 18:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E991E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvUGqKdn
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1513094c88.1
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 10:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704038; x=1798308838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/6yJiRtNcCAwBOF3OS3B5EqSljNvCJsvAsIhvhP4V0=;
        b=XvUGqKdnxp8dXTPMiVKv5MuidXRu+JuSOBKZGlhXwsoyOftteuniT2RPLU1wwlHgIl
         oe+0WKaycfRZVvZrkVbBBxRmn6GejcZ1C2qCVeBHY1GfbdBCYXEsxBnyBgOyjF8y4gfb
         M5YiZdEmFVl2KWzv0LJGWDmVY1nD+C1acwvKzp3j+Gj0i43yGyOId1u9fDdhofCY108M
         0zOFuLSSeDfD/AMRacchNYE03nBIDpPJWPsYW5mj5QyOdUAT2YGiMwVGLw6BrQfIu8Vk
         AvsqRKSU+MTgBefZvdv/xHwRfBCVpPkpj3CmevvCxGH0ojgut/GxXyRqEhNEhPMmJwzl
         ZDRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704038; x=1798308838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/6yJiRtNcCAwBOF3OS3B5EqSljNvCJsvAsIhvhP4V0=;
        b=xyX2Zdf39hg4Iy9Wpc/vgciVJh9EQ3ZvpL3ajwu6D7Xibn9JCWUZlupx3n9md/W/4o
         QBVBFMTQg7py/VSHEv7Bhi6qvBh/z3V+7LAt0GSr5T9JKl+PN9iGD8gy8AZ6VOPAaQTU
         BbmJfxO1clUgAib0GAMH4hNA6b1IWVbmJN6jWpiA+qM8LVNM1lYVF3NFVzFenNkq1dFO
         yVtgWiemI0ZsBcQQ1BJkISKGQNqX0LnooQ0ZFpOMHloFVt2p19JIYqREQjHVmsDrzKNN
         HNDPggycF7RZL40jaqlv843TYwdliqF3mT8K+Y7U+bQJqtDtOvEbZWiFdkVrhuA4un+D
         fHtw==
X-Forwarded-Encrypted: i=1; AL+hErGYVUC0d4x9UISNEDEw5QBdHwFIAN36Czqsk7ToAD7SI2c2+G6zActto5meVZgvwkPPDfJi/9d4DiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTakMy+ff+SG0/LPcBKVgGIxy8mE4E1KxhULjJeJ/NkwCOwetn
	b0zWO3lQKjuqRpjz2S0CVKb4qeoxIwtxY7vxJGkXEpp9IXFR/g1KKpP/
X-Gm-Gg: AZFdTZewN/GrhaymtDvRr93vkZ7aCSRiOuux9yClpVS0I7BvC8/SsocrvIYV0Y1XNap
	tCe8z/p5CLMKDQZ/IFYBjGluGw2TuKENbTabz4OlnSWJbHfeDxrONVUAQyLP/zQ5A08QyN9IbMK
	Qulod/k9fyDAcBa9HcGFAUAeydAhdyhdt4qI0uY3KgQHBPgz1RDTqZhGEr52WnKF59K2G73v8Fl
	YvADbI9ZtVT/Cl+t8mvXBVVjtEooSLiOJtzb1ftbp0xsdQTA2dEnzg8f2ufv701RUoztQH+LdQ8
	oWFNiRAvIpleqctL6qXeOd7pMLoR/ES/j1j1il3pjZKDqlkTtN6qF99CRnQr3rpCUduqPCIdJFU
	ynvdZkKLB/Aqjsrj/j/UdT+2lLiPpzneczLix8ibJWFT/Wg8qYbU4PwAbuonZado43SMjscl9KT
	bjt4IsLVzwEJxRLY6fqv/iVMSl1cBvg7QT2y00EL6PsdVsv1068UV/LlDwqs2a/fbUQ/br5mLve
	qJr0llP1NfNsePwv21SCvWubPkYdX8o8qEjASynXB5BlTCjH423dEqA5TAJ3oz+wtcIKkNJ2QZf
	v9FS4Ytq0e7Pvtn7O/7wHOgpbYjjCCz9gOtZsbHazdDyrpmYYdr1b6TgKmCdQw==
X-Received: by 2002:a05:7022:2527:b0:1b2:459d:331f with SMTP id a92af1059eb24-1c074711873mr6179838c88.16.1797704037853;
        Sat, 19 Dec 2026 10:13:57 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm7849161c88.9.2026.12.19.10.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:13:57 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux-iio@vger.kernel.org,
	linux@analog.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] iio: adc: ad7768-1,ad4030: do not divide by a zero-rounded PGA gain
Date: Sat, 19 Dec 2026 18:13:35 +0000
Message-ID: <20261219181335.348114-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ad7768_calc_pga_gain() and ad4030_set_pga() both round the requested
gain to a fixed-point divisor with DIV_ROUND_CLOSEST_ULL() and then use
that divisor on the right of a division:

	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);

A small enough gain_nano (including 0, which the IIO scale ABI lets
userspace write directly, and small non-zero values that ad4030's own
in_range() check still lets through) rounds tmp down to 0, and the
following division is by zero. arm64 does not trap integer division by
zero; it silently returns 0, so the division corrupts gain_nano and,
through ad7768_set_pga_gain()'s unchecked gain_mode parameter, the PGA
GPIO bitmap, instead of crashing.

Reject a zero divisor before dividing by it, and propagate the error
out of ad7768_write_raw() instead of feeding it to
ad7768_set_pga_gain() unchecked.

This PGA support exists only in linux-next and has not been part of
any released kernel, so there is no Fixes: commit to cite.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    No hardware available for ad7768-1/ad4030 (ADAQ7768-1/ADAQ7769-1/ADAQ4216/
    ADAQ4224), and no in-tree SPI slave-emulation rig exists (unlike USB's
    raw-gadget), so per the code-read + compile-test-only standard for this case
    (no kernel-level reproduction performed, clearly labeled as such):
    
    1. The bug (code reading):
       ad7768_calc_pga_gain(): gain_nano = clamp(gain_int*NANO+gain_fract, 0,
       ADAQ776X_GAIN_MAX_NANO) can be 0 (userspace can "echo 0 0 >
       in_voltage0_scale"), or small enough that
       tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO) rounds to 0.
       ad4030_set_pga(): gain_nano passes in_range(gain_nano, 1,
       ADAQ4616_PGA_GAIN_MAX_NANO), which only requires gain_nano >= 1 nano;
       tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO) still rounds to 0
       for small values that pass this check (e.g. gain_nano=1,
       mag_bits=19 gives tmp = round(524288/1e9) = 0).
       In both functions, gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp) then
       divides by this zero tmp.
    
    2. Root cause: arm64 (and arm) do not trap integer division by zero in
       hardware (SDIV/UDIV silently return 0); this was re-confirmed in this
       session with a standalone userspace program reimplementing the exact
       same arithmetic with the kernel's real constants (NANO,
       ADAQ776X_GAIN_MAX_NANO, ADAQ4616_PGA_GAIN_MAX_NANO) and macros
       (DIV_ROUND_CLOSEST_ULL/DIV_ROUND_CLOSEST): plain compilation ran the
       divide-by-zero case silently (returned 0, no trap), while compiling with
       -fsanitize=undefined -fno-sanitize-recover=undefined correctly reported
       "runtime error: division by zero" for the same inputs, and reported
       nothing (clean exit) once the proposed `if (!tmp) return -EINVAL;` guard
       was added. Normal, non-zero-rounding gain values (e.g. ad7768-1 default
       gain -> tmp=16777216; ad4030 1x gain -> tmp=262144) were unaffected by
       the guard in the same test.
       Separately, ad7768_write_raw()'s IIO_CHAN_INFO_SCALE case previously
       passed ad7768_calc_pga_gain()'s return value straight into
       ad7768_set_pga_gain(st, gain_mode) with no error check; a negative errno
       from the new guard would otherwise flow into
       abs(gain_mode - st->chip->pgia_mode2pin_offset) and corrupt the PGA GPIO
       bitmap write. ad4030_set_pga() needed no equivalent caller-side fix: it
       is the gain-set entry point itself and already returns errors directly.
    
    3. The fix (code reading): both call sites now check `if (!tmp) return
       -EINVAL;` before the division, and ad7768_write_raw() now checks
       `if (gain_mode < 0) return gain_mode;` before calling
       ad7768_set_pga_gain(). Compile-tested clean (no new warnings) with
       REGMAP/REGMAP_SPI/SPI/SPI_MASTER (ad7768-1) and
       PWM/SPI_OFFLOAD/SPI_OFFLOAD_TRIGGER_PWM/GPIOLIB/AD4030 (ad4030) enabled;
       checkpatch.pl --strict -g HEAD reports only the expected "Missing
       Signed-off-by:" line.
    
    Not covered: no kernel-level or hardware reproduction was performed (no
    SPI rig available for these chips); real-hardware GPIO/pin behavior is
    unverified; only the arithmetic path was reproduced standalone in
    userspace.

 drivers/iio/adc/ad4030.c   | 3 +++
 drivers/iio/adc/ad7768-1.c | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
index d619501290831..7847d6e278b09 100644
--- a/drivers/iio/adc/ad4030.c
+++ b/drivers/iio/adc/ad4030.c
@@ -504,6 +504,9 @@ static int ad4030_set_pga(struct iio_dev *indio_dev, int gain_int, int gain_frac
 		return -EINVAL;
 
 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
+	if (!tmp)
+		return -EINVAL;
+
 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
 	st->pga_index = find_closest(gain_nano, adaq4216_hw_gains_vpv,
 				     ARRAY_SIZE(adaq4216_hw_gains_vpv));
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

