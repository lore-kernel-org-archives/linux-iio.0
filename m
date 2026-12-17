Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530430;
	b=UHsYGZGST4Silx76g9WHUWmrXzE1VooZHP5pW/nfd/4cnqQfdXck/XJUiJARoxEVbr9v
	 ki9L5mlieZVe9hX4kRYTgvWvehQP2/rG+XZUHqbrOiYQbD5qxY+4vF8zlYBlPaQdsSJm5
	 hwU9cEADr4XbJ3SfEEX1jJIxHA7cCBKM7AWjuDcWhmlupK4AR5hg6bfMkauh5ro+vqY5p
	 OpcpvgoQMNaEPlsODcHp+LcVTMqs2PX4bUEJGCTI9wuOUrYOdZlPgC66PcG8gJOf5rEm+
	 RDGuBI+NAnhyW8bPFLjJK0A7bvRpTuElSttKdJI1QA/s14oGAQfQ64bkmzuvnJB34AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s+qY+2biIJdfsPKBTcDImYJNhGEzyab6gpcs1WXsi7Y=;
	b=xerKu9+g1aSq1kZMUP0Qa/1U9ymJPxO4YGBoA2fo5xJ8KvKBjdwJ6hKr9sb39/LkjekS
	 p7EWYOujyyeJr9ss1K5Gtiy70W2/ScER4GO0IspQk232NHbIl0cl3NuvvZ8qAOm/v7SJ4
	 34UAlVTiCaVsmZgPVuXn/JiDb3qZXLxjyrELvzZK5FX5ycjwcuZ4oKO4jQy4Lsc5WxICt
	 Kj+o1enqUvVh97hgbCaSJge4N0XGiGG+5SK1QOoYUlPtESIl95YHxqctMVQcoDrcADKmD
	 +PQSfOe0Vujgcx/RdeZzvWdUcxS5TroHnUrhg/XfM3mQXfoDk1STCQ1GvvtDgVtT3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke7vFacd;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D739F606A32D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 18:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D739F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke7vFacd
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so606384a91.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 10:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530429; x=1798135229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+qY+2biIJdfsPKBTcDImYJNhGEzyab6gpcs1WXsi7Y=;
        b=ke7vFacd+fW/wapn2ychAGNBWURRbZ+U3i41LpojPJcqeQr6x9/Ou7nM2wmtdFRXcL
         MGMK13TiiyC3HuAPQf3vs829gvCSE8uFqY/EDXKhXBYfILzLvWWcETwKGuMi/TYnfe2o
         FZ/gEZaYHtmIVRsguBjNXLPeAyienySUzUIEcY/j20iavUWK2rMdAeLONGwrrz/UTon7
         YgQEHtStg4kjk2U9cybtdI9fEkxznVIvDFUaSRljDAypxjyOQ59WpjHhv4J+qUwlxyoS
         yYr6MTBX2SW4YvXpEVuEPivAOF2Ih1f2y0/BU9N3XWghd2bum+oXhGqdcW/BmQ8fP65Z
         bnpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530429; x=1798135229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+qY+2biIJdfsPKBTcDImYJNhGEzyab6gpcs1WXsi7Y=;
        b=s2O1sqjF5tp2FO1XwjykLTvZqUCe29A2RVgvezrzLnZEwbOLBZ7Sj6nbpcbEktJ5Gy
         nV4LPGUYSF7fIyrAiR2BMiHJRWkveK16Vu+/31G9F9hOqDz44ESfJkVMowpvydRcxGJq
         xg6SBEg/FCWoSddimGmxtiUkgmZ6pgH1fcz8RhhgzIGd3y3sYs1CbEqDBBl9Gb45GT4H
         eChImx9E/u/EkM4X0k0IcpITngycDr3utCdz0fntJ1MmDmVHoS8AX5xTDd/cj72u4Mog
         v6XgkwPFrCSSffKgD7gJ3V6RLR1FikGvHd1YHSAIlgJ4hk5ini9u0Fp2pBTl/qu3Tt3/
         nAyw==
X-Forwarded-Encrypted: i=1; AL+hErE5ZhyByWTj0b5aCap52bcOrLnWsDTraISKd5EwBQKJE/T+g4o6NQRQHdkYbW35qkWHl4ReAPRe+H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdIkFYA0gpY7V61F4qoUDpu+09ety9GDKqocMgKsytoKquCffc
	HovSnR8/AkP1rh1x8cvQuHqX1sh+0pklqZw+l80EjpNHmRgM4jIlk+Gn
X-Gm-Gg: AZFdTZfS+RaQa/S1I3qUX6xhEv9/Vpevgb5w3wR1b2DBbq51ZNBLXg5ZdZmcz8Zln/r
	XbXxcUOFVQSctXdnF2gXlcuD2Y01ljWLLvP7A6TPpcw8jmOqGiXC2DRggMkPOXjCzTs4EkMDX77
	Tw2ZNa6AxYizUeuw0ZO9lhzdNrFJTyyDxGMMP+89Vh7Upvc/uL8xCYP1hOVsRovtGpva83wF3Yk
	nTP6tqML1VSVk+55/1pMdKm+ocnCmAhLXSdWPYMMDky5qJZacHxIpheGVq2j7/3kzcta+7zbl0B
	bi6YIXp1UsQOd90XyPywy1qUnDQzClSdencF+nWmg6r/kSqL1SPitdd0d3hzeUDDTTL3YGn+lRI
	jYe8ysx2rRg9Pvh3NSqh0zRXtRQp7wCNC0hXBg+zjbSD38JediKsFkXtuEKd1S6v00rNl/fQbyt
	xH2M0oZCgaycee8ro5waecqdtG2/weGbBhjpOX/oeCTOQPlLr0rhJxzrybpITiw8bqAZW3SkxEp
	ZNWUMCW8REuo9bk3WRUr7qGTzPWp6oSHEYGkcJshLlQaSHg56wWK6KQwdEBEK8pWJ2LPepHHaHM
	gZMd8befb8OG/Tp/YZHxFCkch6lltVjnQYdDyqjON1HQ/m8Oc52GzFO0xsKpEF8YChD91BGh02T
	+H7zEpoc=
X-Received: by 2002:a17:90b:5251:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3b96fe7d1d1mr1849251a91.35.1797530428991;
        Thu, 17 Dec 2026 10:00:28 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm17164448a91.17.2026.12.17.10.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:28 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Alisa-Dariana Roman <alisa.roman@analog.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] iio: adc: ad7192: reject sampling frequencies the divider cannot represent
Date: Thu, 17 Dec 2026 18:00:20 +0000
Message-ID: <20261217180020.486449-1-vineet789thakran@gmail.com>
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

__ad7192_write_raw() computes the divider for sampling_frequency as

	div = st->fclk / (val * ad7192_get_f_order(st) * 1024);

with val a user supplied int. The product is an int, so a large val makes
it wrap. For f_order 1, writing 4194304 wraps it to exactly 0 and the
division by zero oopses; f_order 4 does the same for 1048576. A wrapped
product that lands in a valid range makes the driver accept a bogus
frequency instead, for example 4199104 or -4189504 both select a divider
of 1. Negative values were never rejected either, only 0 was.

A divider of at least 1 needs val * f_order * 1024 <= fclk, so any val
above fclk / 1024 is invalid anyway. Reject val <= 0 and val > fclk / 1024
before multiplying. f_order is at most 19, so the product then stays far
below INT_MAX and every value that was accepted before without overflow
gives the same divider as before.

Fixes: a13e831fcaa7 ("staging: iio: ad7192: implement IIO_CHAN_INFO_SAMP_FREQ")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (arm64, W=1, no warnings). There is no AD7192 model for
    QEMU, so the driver itself was not run. The divider arithmetic was checked in a
    userspace program that uses the driver's types (int val, u32 fclk, int f_order,
    wrapping signed arithmetic) and runs the old and the new expression for every
    int val and every f_order the driver can return (1, 3, 4, 5, 10, 11, 18, 19), for
    fclk = 4915200 (internal clock) and 2457600 / 5120000 (external clock limits):
    
      old: 13304 inputs divide by zero per fclk, e.g. val=4194304 at f_order 1 and
           val=1048576 at f_order 4; 19.6M to 40.9M overflowed or negative inputs
           accepted as a valid divider, e.g. val=4199104 and val=-4189504
      new: no input differs from the old result when val * f_order * 1024 does not
           overflow (4995 / 9988 / 10404 accepted values identical), and no
           overflowing or negative input is accepted
    
    The user-visible write path (sysfs -> iio_write_channel_info -> write_raw) was
    not exercised.

 drivers/iio/adc/ad7192.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7192.c b/drivers/iio/adc/ad7192.c
index 5aa540c10b5f2..db97fcdc8b3d0 100644
--- a/drivers/iio/adc/ad7192.c
+++ b/drivers/iio/adc/ad7192.c
@@ -983,7 +983,12 @@ static int __ad7192_write_raw(struct iio_dev *indio_dev,
 		}
 		return -EINVAL;
 	case IIO_CHAN_INFO_SAMP_FREQ:
-		if (!val)
+		/*
+		 * A divider of at least 1 needs val * f_order * 1024 <= fclk,
+		 * so a larger val is invalid. Reject it before multiplying,
+		 * because the product can wrap to 0 or to a valid-looking value.
+		 */
+		if (val <= 0 || val > st->fclk / 1024)
 			return -EINVAL;
 
 		div = st->fclk / (val * ad7192_get_f_order(st) * 1024);
-- 
2.43.0

