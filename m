Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188857;
	b=DgAoOXyS93TQJQB/SOA118texIR4WOL+OJhVR1iiMK9hpozvE0lC9wKWdCEEpVVw8Cdl
	 YaZHDnVcRK04fObv25WJqb9MNjn+vAZtHlNvBwq0jNbyQtxF6gzXOV2d6MJwZOtBkZ+Wj
	 SFBEdUtUlq4e0RiWB/AUIsDXa1aWMkw0kN7mzhl1Nt6CjOPwxtt55E1YVtzVXNda9TYCu
	 jwQpqhruBfA1zn1f/7UADkwipyPttmr4oMcSBgJB+sPWf27w9A9HGqfCQSrI9ep3OASbl
	 ZXQxssmFqstrhbZcWDHL62Ho1evQzM3VitnRwoKo4dam5C2wJr70Nwc4VNkI9puWyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mcYOPlhBXagsPxgwsBmTHD7mZ5QRffitsPrQzDzvQXM=;
	b=isVCktnkJTZKXOegSM16T9CU8FOiiucTDCj043xgp5NbjmMiyT7m0aprMCGUWCoTHq/e
	 W7QN54hhnZ13lHhTCZEU9Tm7xjUo+9sZsUVrGiTlG1chKAfQ5HCux4i/W6hmEaNRsx+rB
	 mrVocOy7di+IZMkHPG3c/NZDr53WJF/Mc9VEljh0r0sowbRpqoziLmv3kUmLFnRdARRhe
	 Ax8MYaBByiJfx9tmO3QEfZk0q0QZ2IDbthO+t7qxLFSrUHSOn8QMCgHa6WbMXKMQXoAGD
	 UIXZ2/DOdFAVFkA5p09DBEfEeW+iZo5PIGJoPI+Bs1Ank6boU6mzcjKtWaWLaQEpYXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYPKfVJt;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BAF606A31F
	for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 08:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYPKfVJt
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7607efdb3so30666685ad.3
        for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 00:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798188857; x=1798793657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mcYOPlhBXagsPxgwsBmTHD7mZ5QRffitsPrQzDzvQXM=;
        b=rYPKfVJtJL3Vi8h8+rC/nt9ng21Ww+a9I8pNQawG1rvydDdc0Wpsgu/kMPfsrJ6OUM
         nYqwhzTZj4k2Rrbpy2mIlbKPBuLuEzlRboTPWtuMdcdqdu4C9jc/QE/7/D+4k9ZFMc8o
         1uikiYwRxvwfcJHOZW0Rw/dEHDplGCVhv9WfIVCJUV8rsyzecZgEaLAeuKuzu48KTu9a
         6vWoN0ZqMz6WnEsVJhuwFCTXpZnwLn4bNIn6Ky4y4JMBF6WEfIpguRuXccmD4zVnVcbX
         lrmI55O/EdaHlSEWTnoHuSCr2r5dG1jku6MBvlpmHvNZQKPmAsEI1cN/L0Dkqy4KYwwK
         aLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188857; x=1798793657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mcYOPlhBXagsPxgwsBmTHD7mZ5QRffitsPrQzDzvQXM=;
        b=MhntytwnXpBbsXGGzQsabO5j/M+4K23Pk0LLimwZeYhiSQl3jzGeH71rkqSe6fiHaF
         EQdwz3papqb6iH1HjZ05dItO5VNmY4LypDuaylFCfC1L2kP8liJeZxGQh2Jk7rVtpOYx
         ds4MC1xcgpGaUEqW0W+IOq+li2D6cmYW+USAC37kHnaS3fQFwXpZoqPDn0HxogYSQNU1
         m3kyknQ+zSv62TtZB98sPhDrp8yBLcIIwb+L5xScp9gx4+UNkzJ/SLTNtQySxUc8KHLb
         2KJwmqDchMu3VOPJcWzgXrzdEud5vUoES2B9Ew+QLpFELyKglcIavqLGTJ2fuEryRLUj
         cgew==
X-Forwarded-Encrypted: i=1; AL+hErHbnYDdhfxOix8nMMMMNROK9Wzny+nqmjAT0Dhfg4I6J6qI7OwxYej+x2/ZUxAB5liJswRjVjWT1vk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTro/wdTUilQczEyIOvihxRZvVS5dR2WqROgmlXNDMSkWajQCd
	BD/6yzca/P8ovkYKtj9uvKjHxi7kh2vFZtDuRNYnrN7G7QJ2aRaCCQrA
X-Gm-Gg: AZFdTZcjCS6SI+X0gT3K8yLjoXs9ShUJQ3p9LBav02TruDwUN9DR2MwfdDG5dyEV6FK
	pSvqaobW90IYStz9AzWVSWNgZI0Bq6ZS4RCxQwN/lODColFspAJwdDFVS5R04Y0e0GziqnFdXqo
	dXegIlXMWf35UBYGqjusBEtLl3Ui0Of/lF50Ejyt1p5++l1Pliw9uBYYUWo5iWGhiTuFiLTn4ic
	kU1qA7/ZzEqUSTSuxuFcwZWjxK/gVbO/J8Zc1Tn/ev6tDNAMxwj1SiWiqjZTgmc2RYqQtCR+U0z
	5CBR4xn5mvtVKa2J5CqyPViIU2GSApbt/i++xRSl+4jEpVXlOnF+ByqsG/cE28ZubPIEhbTt130
	/uSomhCVhHfxuJzNWzJzVLU+d/up2DGazIcYUK4kukTgcfAGx75lPdQ+8j0vlcbBpl1vXbi9rB2
	aZguNizUH54AlwmNszeUX0YFJnL3gpoKjwLu/qfOwWt+vGdiczxaZRU19N1GdkiiB+d9c5yu7Yl
	FToWSNjEzJUjNg60Mp6Jo1S/Z5r2OREyNcM1ajZRDY024yLPNxPCuVFfbBwb2OuWOY0CCqptQ2d
	00I0qVqeqIk/iSD5JCqQsZloHFd2OH3ZmMS2z64suBtSh/dshX97c0gMvV+UJPBB
X-Received: by 2002:a17:903:32c8:b0:2f7:66ef:ed6c with SMTP id d9443c01a7336-2f7722fccafmr106006985ad.12.1798188856823;
        Fri, 25 Dec 2026 00:54:16 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm58104285ad.32.2026.12.25.00.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:54:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	crofts@kernel.org,
	ktsai@capellamicro.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] iio: light: cm32181: reject invalid calibscale values
Date: Fri, 25 Dec 2026 08:53:42 +0000
Message-ID: <20261225085342.39576-1-vineet789thakran@gmail.com>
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

cm32181_write_raw() stores any value written to
in_illuminance_calibscale and ignores the fractional part. A value of
zero makes every lux reading zero. A negative value is converted to a
large u64 when cm32181_get_lux() multiplies by it, so every non-zero
reading is clamped to 0xffff. A fractional value such as 1.5 is
silently truncated.

Return -EINVAL for a value with a fractional part, which the driver
does not support, and -ERANGE for a value that is zero or negative. No
upper bound is needed: with the default lux_per_bit, the largest product
in cm32181_get_lux(), with the shortest integration time, a full-scale
ALS count and INT_MAX as calibscale, still fits in a u64.

Fixes: 971672c0b3cc ("iio: add Capella CM32181 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2:
     - Use "val <= 0" instead of "val < 0 || val == 0" (Joshua).
    
    v1: https://lore.kernel.org/r/20261213105224.237106-1-vineet789thakran@gmail.com
    
    This is the same check as the one applied for cm3232:
    https://lore.kernel.org/linux-iio/20261212100252.119056-4-vineet789thakran@gmail.com/
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    CM32181 hardware.

 drivers/iio/light/cm32181.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/cm32181.c b/drivers/iio/light/cm32181.c
index a151f7d209ad7..962913b29d2a1 100644
--- a/drivers/iio/light/cm32181.c
+++ b/drivers/iio/light/cm32181.c
@@ -374,6 +374,10 @@ static int cm32181_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val2 != 0)
+			return -EINVAL;
+		if (val <= 0)
+			return -ERANGE;
 		cm32181->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

