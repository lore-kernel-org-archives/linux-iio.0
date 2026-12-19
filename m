Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698493;
	b=m7yPMdPYWVI/XDUzv+O/YzJR7bDYX8BvVeqIuDRokZdwgGPh2I5MwLIzvbgIvuKE6ftt
	 eNjGo6GgVRI5p2W6rvXTMgwJLjyZ8zA8XiO+TsDnm9sIX7MqkGWXxF5ITHMB68v5Jlo1W
	 b3Px9gLVdVpjAslMrG70VJyWSYuDtELcUu7JN78NRBGwWSdGTnJafGgpBX6RPAv1LqJba
	 vtmH/ksa5ss5JRF/47tekyVie5SyWxLDtdSsD5mh1eSffvdAtbPF9/cub0fnoHdstKIJg
	 YwaO/JLf1LGJlFlZZIkDNCAVQZTta89IWAIFR+Fgyii/E6V0yWTi+R5/aTJVnnrD9QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uOIOcYqVRHgijnHojgH+cGfHz/m4c+uTign4tITv0Bo=;
	b=Up9lRoz4TeUngQVtkhUwEtDMf5XAsCBMJlkXgGEdFxQDmG7jvyYZG9KnAFFagb5pOhFB
	 u89AsYxJNAqrCTYdKF9CUDhnTAQfuG0wE+JBscaCbXi+blLC/do8CGC7dgFQtNt1nUDsD
	 1hLyNqUxQnuPuLtUDRMgo3lwTl0oILhOf1P4l3K9+6yxUmXAk3WW5gAgH57PORpXVJoh/
	 ArIeI7hnxXELU0qAhG87dLhDSW/I2JIKWttu1k90b0ZMLTE0XKE1mZey33gXrKM/7Q1ev
	 EOlM+ocEl1/hm38I1bAS6ifjdhCNdiNjtXrAs47YIn0KtUXWcYbf0KJZToZiXxhIHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0krmHfyi;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EBA606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0krmHfyi
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so4523766c88.0
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698492; x=1798303292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOIOcYqVRHgijnHojgH+cGfHz/m4c+uTign4tITv0Bo=;
        b=0krmHfyirUZjeXGT9BDv/cinyXtAl45XKhcPOBRVXGObTPOExqjY2gsqq7+FkcyBxF
         JQcIoZ7JVS3L6yUlYC6zaysDkj4xcQKG12IkHdMawlUbUIax4sY/ebepZGEqXNJ4g2lY
         mmQ/9bDIZqgHmXfDEc/bEVuyUaC/Oq63jVSQMdKhLbjClvtr1CQHxPX/15X362lKvZCJ
         wfst6092nJ1WXYI68lTHlZ2OgluqG6C2UztMjplVmrsCs9hbEKp+o0EdUDfUcnqAihlr
         OSPTgUHPaSmUDzorGJe/ItDq2z7p0lzim8dzTt2XimoIb6GPIX+x+ZcI0ESN9iKSJrrX
         qK8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698492; x=1798303292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uOIOcYqVRHgijnHojgH+cGfHz/m4c+uTign4tITv0Bo=;
        b=RP2Z1UeAfY0cIfSug12AiME17OX/krDtAKF01wOZvwTGdYzpAC3Ky4UAvxdCfyHdJL
         2llBC7N2TOArq+2LsJKD1GBEQXlw4UM+TEtg7meUEwkxwsgMsGNIQCrt41Jwj+aYneOY
         MY6TsGH/zSZu/yq9Vm4yVIjdfEmpTtSWj9mLzXNmfNN9gwd5NLadncA3fh1rILgcpFGn
         sJQAKF8eKuG0UxvRaPR4F7ZvThSbv3FV2sBwpUZpwv2/J/WZxFKzr2cxIyikZJWnkeBT
         6NTNVgp6KySnuK7uS30D85FSDV9P3NUTuoggE42/+i62ugcUIZ25+ARTSSmTW4y/xdOp
         jadw==
X-Forwarded-Encrypted: i=1; AL+hErE62UrOX2m5oDjbqGo12oQBcRgSY/Nq4QKus3YNURT1amYImksWCFBYrQFMX1BuLfOoj723dNc8OOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uETcRmegD+Mxy5AZvUm/KuKfmJgBRiuY39nSwNOqVFG5zHCL/EW
	JKvV5alFfsnNX9AePHC4reblVeAvkpzryImHNKwHUIsFD6r/VloUU1A2
X-Gm-Gg: AZFdTZc8A79LHOU3q79eYwkEIXYWDRaPpvIJMHwtO9yPsV0zASjgUdh7KTClxAgEleE
	IWIh7UFgcYqMBMbuJllj/Er+oVJzG266PIv7jpnrU2vuV43z3wPw33zDStiyN1BhLOlJbDQB0Pf
	TZh3OSm6/OPN2apzu++1o6yw0p2782RKVQRtj3R+ZSBfCnKGOaRDXzwJVRPf4O3WTxsou8puzwV
	X7gjAZ8Wf4SYEw5+Ea60ru8fUlQB2xwDJ66QELYQvxbg/fHHF7Aog2KShLRftoTBNTVZZwyq6OU
	OsDL3dpNQ8h5IOKv1h57lfSgrQ022XtQSbLD1LF7EEAGoZgOxLx6iU4fi54gw5fwTQl09SkDhTy
	d/UmxuR/6Ipdl7m38Oe6Pn2HkOz5k5P6ES1Xk50gVwnQOnFSTzJhlSkPehQ2mKnmu05oejhfbla
	rG/0e7CzxPRi3NVispzYLp6mvWyVMBigVrkPGUxe4DpA4UrsXiCOyLgjiUsUcgDTMYdI1luW6Yc
	6Kynhcd33MQRg8EDnhNv+QrP9q8Fieh7s3KEQPEb5UqzNmDtLYID1H7+0kUVmow/1u22fuLZcuD
	K2rplu/XYsBOc3OVYHANSP5n1O/wO4pUDNuq1O01ll0Vbgx+EJLqakhwkX4J5A==
X-Received: by 2002:a05:693c:2d89:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38a99ff0246mr3002840eec.4.1797698491645;
        Sat, 19 Dec 2026 08:41:31 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm7425015eec.20.2026.12.19.08.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:41:31 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] iio: adc: ad7124: do not divide by a zero or wrapped sampling frequency divisor
Date: Sat, 19 Dec 2026 16:40:54 +0000
Message-ID: <20261219164054.155340-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219164054.155340-1-vineet789thakran@gmail.com>
References: <20261219164054.155340-1-vineet789thakran@gmail.com>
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

Fixes: b2dbba2b9388 ("iio: adc: ad7124: support fractional sampling_frequency")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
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

