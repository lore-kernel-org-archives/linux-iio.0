Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316852;
	b=eTVIuln7gGqTzngLIiOZdM7a0mDEG5NmV8WZVIZg0sIYSiCswwvrBWAXDydgsCBisEg8
	 M1DMw2SoOLv30SxM621QNytVpXhqzWJP1uEa2NahtRG/5DgYwYoVHhsGJNbljqkX+i0eT
	 FFqtAzmRJ9b1jOoYDlBaB3Is6bxz0PCfd9HJUHXYIQV7RqfvPZqqVXLhBoPbi5zAxlZGx
	 3HVlMA6HHgCdIPO210mLSQBzBr1ATq1DyXCl/ti9m4r799fE6w+Zs6Kwl5gxMjsI1xZjX
	 csNKKCPgCGJkoQ2NWIzfctBEaKWkfLDQ5CsBybBzyUE0jGHBFTF9jZNe2TC3GBo/aSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+8VS2jbxwHrf+aOcq7BMrDV70If1nuAyCRFGGHXNV/c=;
	b=tFEcbF/nxSEakl2rp9Fv5tatORQnKgaXY70/JsGJiRPU129Xc3hGl8IDWyH99JTDOz4E
	 v9oUoWEcQHRvPYQ5A2u56EE+ax/0TjEZeiT/zHPULyO5Zkj8hvQx+NNLNEhscqZoKXiP0
	 T+FVjWdX05aMtzk+Au6KY2jvDO2lkps5esQU5EcafZvk5H/0NhLpkFMWQqn5SmDCcF76d
	 bNKY51QoU01W4XFyh0zNnTRGYsscUglZEMvCz2qhqS4H9mOioikunCZ1YYCYSvAtOu09/
	 a/1MddBPsQtLnp6nrV437CYQ42oehMozqj+Ya9R/AZkthtVNVw9oCr9wUXyhrlXioWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3Nqe7lr;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD72D606A330
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD72D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3Nqe7lr
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc758830601so50504a12.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316851; x=1796921651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8VS2jbxwHrf+aOcq7BMrDV70If1nuAyCRFGGHXNV/c=;
        b=Q3Nqe7lrHh3cpy6VSy6WRxINoHE2Yd2SLAlkHFsOHPttom5tyyENu6T5scwlqKpwME
         SCEZ+mY8XZ9ZitJZziwGbudSCEAJWBipx/W68PDzbPAdiiCJ3x52bG1UL0scVz1HjT2x
         PccZqsgavTz/I3FZgUrAz/UrpUMDFi1p7lFq8A6pgMVBXn+uyS66RsXSlkYM2r1yPZzq
         AzO4PwhWlhLusThRbWDC5cct/c+RXlajULUkdIydCgHygaf/iq15KYr060Q5j8PtvXnb
         Irdiz+nq+5pGbpFhTFexS3IRxIOPlhax+FGyYwcsCz3QKn2fSYXQGxUpY05KQ3Kj9c/N
         +J1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316851; x=1796921651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8VS2jbxwHrf+aOcq7BMrDV70If1nuAyCRFGGHXNV/c=;
        b=kbJRysFd05bOsawdu5FhpwG28bqUXwvhvSctRD2mdXGnfeAeDQvYtyzswlAwiVQ1dE
         DJP4t2OXCK2PCXQfBRe0sT7p/XnWSQVALTqVHJJktQJPqwD6xOtujNyrWYkShhgpZC4L
         mx3V0SDWdUgEcD2Bdpu/fkHXdy/+KsECL6lUbkxD+2sFYP5SM5fT/cdzAtEB1+C0pR9B
         j++nQmFoD2xFDlp0wypvtwPeE2Uk24cQjFvm5c8+tOYCv3u+GSXzwKQkZmDnsnkOkI8M
         it4ixoE13VzjH+9vduBVxkSBFsILtaUjLx1xDMmnKExsvSlgpLgDNDYJJi6ODqmiI3oY
         teYQ==
X-Gm-Message-State: APuU4Z/Jhe5+CCP1zTZrwehiiIf1PSvoUBSXlDIr6BXO40IisaLRCgY9
	XE8QV3apwYPcMwsoFzRakCop4woSMlWXoJZzVWzFuePskAh/GGxphwLp
X-Gm-Gg: AZFdTZfdnuOnvhgG3FTLdVUbakfBqxZ12tMmFzCUhRJiM/cm4f3XHmeEg1nHElA2VVW
	1aCkkuXUPH3nPywDGsM6auTxUSuYBjWR9iQYZeXhjTeFEVpKAc00o/7wgWj4e44X133Z2ttzl3m
	s9fttQFVtkeJ3nglAVzrftk164FpfC4j+3yVxBKLZhysPKo8Ufo+/LiZmwtcjOwzD9pe/9ugvMJ
	pK3n0ksFbDhW3k7V6IPrz5VZlh5s/VDKdTqMT9MT20uXtId9Vx0qf1+vaKGhUFcLuwPV8CD13DH
	xnc+mTq4/tySlTbprod1XvpWzd1+OD1ZKgns8m1FKpfJ6QdAgwigmBABHWTpaKKhV+zeLk/9c9X
	TIsd1ZHmpnulZDXrA4KFoKmg7wTm3FWMhzEqpO/divjp+nAJhJhOeUTYOzjAvxgOnxs/3fwUoru
	e1XIjO++JLFCVVpACZIGkFuUY6u5oTTA84ZzmsmwAs+SVDB54hWQtdve4YntWQHEV5TMAX+YyxJ
	DAlFrzmcl3kUTw2futOxNI0RL5oKuxohaZ/TqTqf2GnJ6r2JHi7arWbm357LMT9lq/UDd8jamPO
	dcZTj9XU99fe1UppdXIKC6O2LeXPH4bm2QCutE2C
X-Received: by 2002:a17:90a:ec86:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b41c9bacbbmr47077392a91.66.1796316850911;
        Thu, 03 Dec 2026 08:54:10 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm5096527a91.5.2026.12.03.08.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:54:10 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] iio: light: cm3232: reject invalid calibscale values
Date: Thu,  3 Dec 2026 16:52:54 +0000
Message-ID: <20261203165254.135545-4-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203165254.135545-1-vineet789thakran@gmail.com>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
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

cm3232_write_raw() stores any value written to in_illuminance_calibscale
and ignores the fractional part. A value of zero makes every lux reading
zero. A negative value is converted to a large u64 when cm3232_get_lux()
multiplies by it, so every non-zero reading is clamped to 0xffff. A
fractional value such as 1.5 is silently truncated.

Accept only positive integers and return -EINVAL for anything else. No
upper bound is needed: the largest product in cm3232_get_lux(), with the
shortest integration time, a full-scale ALS count and INT_MAX as
calibscale, still fits in a u64.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 6f0ec4ce6207..6f35bab916b6 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -270,6 +270,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val <= 0 || val2)
+			return -EINVAL;
 		chip->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:
-- 
2.43.0

