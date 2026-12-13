Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159130;
	b=llKuNQM7Rg6LYImN2np7LmXF2RgHYqWUZ4uraeN7WazGd+db5qK/mhH0q7/HyjokHH/7
	 X0ro3h4qyyamNyzEDahFe1KEpOcnm6mSy/fdpp/J6qzpz4TzP83YF073hfHPklYHysiRo
	 RgNphGnfE3QKswy5IGLyBaZXTIjv12jahZRmUhl6WCe9iaFJ2ch2tjE9dvuwyhTjq5FTS
	 LSgvjMKjrWnZr8EvDCqO8MKDI3/2o6QkWRRvUS7T3JZqUi0pN492LjWNzq7Z3tOcD5dGO
	 r4+6jGO/fAjnTKA9FDZoSldfHPZiF04AwBt+XV7bGRlzI9b9Op9cNSzZ3+0A7aOl2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vHTuBEEe9/Op/Ov7fs/PizUR5u8LuK1fDTWBEdxQMH0=;
	b=RzQ4CHltHv7E044f/q94UWc4wyJ2Ygdxph4OZ36N7phzz/oz1Y2NkppUnYLFNKHNE/mX
	 Ecq36XkXOxlHhDBxjNTO0HX8uvEZum9eyCfyB1V9xaFyvyYxnidJ/1abjWj29zQ1uaA3h
	 2BDhL4ShkrqPp7cBPuZKgjGcUUtNF67uBqmx+rwOF94JcoNA95UHZN2mPoiapUEbqpOUP
	 93c/saPYfndk3XrE/clmMHZEIyGBiowuTDDpYBTNCMErux63q1t0LuhKwCwSCEKjglJsf
	 sEoUdRQ0qfe8BU3ld6yWn1P5OWDVc2PbJiyA/+dTvimJvlq7xaA6EOjEfw6b3dH0UNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUjqQ1jv;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D441606A327
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D441606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUjqQ1jv
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso3501777eec.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 02:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159129; x=1797763929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vHTuBEEe9/Op/Ov7fs/PizUR5u8LuK1fDTWBEdxQMH0=;
        b=SUjqQ1jvKKeYG/v0j3KOi+wr1s9qf7RIyvJqAnx+6UudPZA+jvKuiaYiRoADAP2+bR
         wi4C9CB+p7z69G6tEtWwXwIebQLqgycvXAqEL7RoWOqnbHtP0cvB9lp8g6Yly5q5Fk5a
         3mxQe000c4Hm10tb4kifY+gU3Cjp/XMR9wrdvMox5vyj0XEL2wVfZ1hiMCNCP7DA/BQq
         3Unvxb1P2WTFJOqJSZOBIim1DT+MSYvBNJzPtgG0xSQ24ObNjsoRHn/0MPuRnYoJT6Rl
         15xB7y9XsP3SB+5PpNo/UiEcCrfeWYnnUuwVeh8Q5pSIrt5CYJbi8tHd4fjpL9gLMJBV
         jkig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159129; x=1797763929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHTuBEEe9/Op/Ov7fs/PizUR5u8LuK1fDTWBEdxQMH0=;
        b=iPkQ0gYo9DGNdggOkCfz/cVv9VIC3QKcpHyZcxYCaIuoUQN/6wSc0x7NIzld11Z4ht
         hpl4FMfG3ffW7tbLdxhS/hQKVppdjYBumM7MG9vYGgNoz/JvsOQZJRT0Ggt3+PJLG4BB
         GPBhYcdFdGWqCz4i3GxA4m+SVPj+35gRFmOZSP/3cTZ/NsQZL7oFNfL4PqUYMkA5ecbx
         +SxWIcPm6O5XkPU0z7skcCfRQNp0omVtE4r5a0K4dVBzq1ZlRaVUNhxWCJ0hg9Vhu491
         /pnPRpgjWpJ8fgbFAUpj/pGTr8pFYE2NXVHOOos50t6ycCNdUFlXPxIcCnTxJYKWkBz2
         tTZg==
X-Forwarded-Encrypted: i=1; AL+hErEJbR76fYt+uTQf7O5ykt27mIKVEikcj+GJE/3le5UZSp4NsL37qE3ADhde5Cw75JJi68juPN02qGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCg0+7sBx1BfLwY4A/sCTbqeInE14iDTFX3fD9ynlDTl+QM8bY
	pnPo8qx+o+6BxnrdOJKjAR0a7PbRlYxKgbkXLaLWKM0KkSVdDbhFhpwfrOm13F3B
X-Gm-Gg: AZFdTZdg1sMdIjqkvvDjLVhqXcGYs5Oy65b5pbmIsY5hwzIVKmV9tn5Ko8mRY0xfzqQ
	bZJtxH2Hzw8a9i1mRw5TUm+yT5Pq1HgrTXn60dhtK0Ao1vWGEYGCKAKELW3LgYvUtI6CpbXGNnD
	m/fzQ3PZvo4NddKiWEYD4/RhT2WdWFIbdKVYsmATPf815tVFJRUNnDtc3NZCABF+hiUjtsSmGki
	OU1PFrmZx8D/4tOkqHY6DPNVUtizfvz6HaFOcEOh//oRU2MU041AljFOcWFreAbj6g500I7dLGW
	ZcbOcf5VFM2kCfyZ268DKuHaVqrCxzY/sz+8MqC2dxYd1ySLw1EjaWTZwvV5Jps4UL38UgGOu6N
	stuAI2dflklCbrHWGRWC5yzUCg1PNj2dG4HPN9gT/R93GevL27UzOnuL8o/frhQA38j3k9BnQ0g
	2Nr21sLlqw77g91Q/MmEz7hjlsQV7AP1O1a/jiRiW0JSJ/9mXhnNT2UDmYxz2qEIjZ3mScegURh
	qoWnZJDpVNoNBic5Bd1r1CVq2MarMhUd0DzHdGuGCQdc5ndICkSh8f9QoAn2Lj9WyNkRu28Ti5M
	61L0e4y8q9bt7ngLjRU78peNBTYsQPhP8+NKkXZ5
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-389fc97a7c4mr3822932eec.33.1797159129143;
        Sun, 13 Dec 2026 02:52:09 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm16620173eec.20.2026.12.13.02.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:52:08 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH 0/2] iio: light: gp2ap020a00f: fix scan buffer lifetime and remove ordering
Date: Sun, 13 Dec 2026 10:51:46 +0000
Message-ID: <20261213105148.236017-1-vineet789thakran@gmail.com>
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

This series fixes two bugs in the gp2ap020a00f driver:

1. The scan buffer is allocated after the poll function is attached and
   freed before it is detached, and it is leaked if disabling the
   buffer fails part way.
2. remove() shuts the sensor down before unregistering the IIO device,
   so the sensor can be turned back on through sysfs in between.

The series is compile-tested only (W=1, sparse, checkpatch --strict);
I don't have GP2AP020A00F hardware to test on.

Vineet Thakran (2):
  iio: light: gp2ap020a00f: fix the lifetime of the scan buffer
  iio: light: gp2ap020a00f: shut the sensor down after unregistering

 drivers/iio/light/gp2ap020a00f.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

