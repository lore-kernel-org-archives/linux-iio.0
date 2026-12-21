Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846879;
	b=ddtzzyptrwiIc4PFuZOt4TaO3UAiW0S6A0a1lI4k+7nn3SLUfzImjSoDeO8XtdCE8grh
	 9lqEoo9dY35A0m2ydVOeucP1IUvipe+GxhC5g2lXbY+ZTowOvqJHS9LwOONVXjDaacfSL
	 h11uFZAHjlkFxExPgOn+yiSjzKYQxQ+zWQDITa1HLNn9LzZ2QENad86TR6wjoi1qySl0w
	 7LHJtIiG+IQfJpgu07SNUSfgL7eDHJk24IcQyQEKZbpmXXl8rhggKjvwY6De+JKgJRSzJ
	 B3PpuPKurhspFi5S5LwkbJcJhB97jCdUbygh0RZs8KBDFpxRy5K9rJMHm2Jsx8QhHrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MS0i50xFGtz590qCVYjQ+a9Jt8cLQmBxjfMge7BuipM=;
	b=dBLYq7X/F/yR50QQ3IOXIMMGXRiTpsMxSdLgLHpThZuTfcHJUzRMmhWIkxJJw84q9b+i
	 zSYB90yd6iDRevKvgVmCvFUFWmXUskzcP7s37mUwaHC2AzjAuc5eYMODjrOazOJ4Puavs
	 OaEYNQPPlDadrwetaP5/pmEbOXikZQ7BoDzW4w6PUJBwOQkln0vA90hosafgLTzeB3gUM
	 FU5PvJgsV174LbZz06C5SPl8D5Eb/0d/nXZIBi9yjhJQNlyGpqsWVSBQd91KA8pNZQw5+
	 kyhOU957b3A/E7DsHsY4ECe13Es8v2vDrHAhAbq5ghFVmqSV2uwb8sghBCJL/zHNYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iN8nSUgi;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A740B606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A740B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iN8nSUgi
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f5675d6bc8so26440615ad.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846878; x=1798451678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MS0i50xFGtz590qCVYjQ+a9Jt8cLQmBxjfMge7BuipM=;
        b=iN8nSUgi9WpiiWEoMnqA/CYuIDsGmLSszQr0Uw9zXm/rH6njRgU4kYb019cDR8JeDw
         fcpOAlWtX5H3V/O/uOKhfsH7eQ8u7uFDj/+z+98F2M054GKIuwnCxu7kfA/xmd5kB7Rv
         4idZAfH43jZQrOGXtjmoQM1WwBBWbGXIbh/QSjeAZ/VkzfDQrPMozDiSH8hGsArQnp/o
         geM6JvH89/WZsaMXoJLw6nqbuAYEpgrrHG4XRHHvUQB/DKQcaAJBb+iGIZ0kWzkWIo3q
         MNuffSYJHAv/yYoL8PtVDdiEeXYjW1iESvX+71LLPKEnY9EhznIHzf93fk6Hm0jztbqU
         Ym0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846878; x=1798451678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS0i50xFGtz590qCVYjQ+a9Jt8cLQmBxjfMge7BuipM=;
        b=hEC0/YgBFJmwYTi0IVJKhwlayPqsgoejOEexRAw07gPxWFttxF+BP+VxKUcLU/x0cu
         P0ASMRhxzGX+Z9a1ICk7CTVjyfyJOUafD7nvVibM8Noj6SFftrs2DbgG9MCCLSwodzx+
         qJvYspay2wmLisrIaBvgiMZezJUOrJyDXsD1KkRx37sndSVFNftP/cLi6PIW1ugrrDMc
         FbQPQVfQwGGnYy30E2Yq5e00/y8v1qSAe5CIH6eLVLeKF77NYqsLU6abbGQNmWVYll1M
         rArplbYzzpWtp50i3g4UvuSZ5rVpvow8y3/i94/Nw5WxaN1ilcvXv2PhvSCset6I+ArX
         f+SQ==
X-Forwarded-Encrypted: i=1; AL+hErEucjlasrA45e3XG9SI/Qvi25PfdVhwc/dMc8hoQ7Ovbm2Ekuo7pdaL2s8P4Pjq1CGJYu9sPPnxaSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElR99S8o/2cMu3N2Hx2aRIPe2z7BAyzi+UolCuk7RnDp3JzWsY
	vdF8vdhLcUNwhSdTIoNIpPfYyfF7x8vRIj6Lrx35a5lg8CQgbuNP2ICV
X-Gm-Gg: AZFdTZe+irN+JMEJvhI5FT8Y/TojYqjj80UC/+QpWEAiF82xvtKchh7ba9Cj8aQLdDn
	+MjJWLCo4vGxiW9fXQGzfzaabINAMo2tbZ5iUOOjLYt7ezl2IQRo9eDX1HRObTzbzd6yedRAlmr
	e/FPHU6E2AdVx2Zgf42ndfHaEj4TiYUwG6bHCbkaDzUjdaMUm+DEbeKXR9GkQuYUwi9GVKQ1+ra
	kMhN9mNjMZMO9mcBsGHPjAYRNzBiSI+mqQ+2fmIgrJHit+bXXvOvWINXMX8nif9ZMo5tNNvghv9
	489Sky4xumIJ4A8ufPW9I8PuMPW/MrCgTbH0I6FoomeIBecBb7LcnLbYWF7cjZYAcvp2ocD3JWy
	BDgPjhpN0YpG6AzUhUtDgXe+NRsvmt6Z/ygKRdoNuVA6T8CN2ysbeG3ZV6Piv5ab7S2ZMZtqqEI
	dfRMqAM/UrFEk6FZpYwXyrjOlUURUyw8+97JmMGaGybg33m1hV/3xtgxP5US0A6/LFOf41i4PMt
	R+XZI09+2s5RrTV4HOzvI/iuz9SdQ+XGEOw77kABpSJdfdfxujOU9WdNz3LVgvp629L4P/dQ0HD
	ce7L4iq0XotjUPhYIc4OcNR70Vslo3b7sAvMU1RXBxzHqMDdo3X1VaTaqCrx7Ytk8UpWw9yUEAj
	9wAXhw6LfBw==
X-Received: by 2002:a17:902:e801:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f590dc2723mr55015645ad.43.1797846877965;
        Mon, 21 Dec 2026 01:54:37 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm40968905ad.71.2026.12.21.01.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:37 -0800 (PST)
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
Subject: [PATCH v2 0/2] iio: adc: ad7768-1,ad4030: do not divide by a zero-rounded PGA gain
Date: Mon, 21 Dec 2026 09:46:23 +0000
Message-ID: <20261221094625.69396-1-vineet789thakran@gmail.com>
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

ad7768_calc_pga_gain() and ad4030_set_pga() both round the requested gain to a
fixed-point divisor and then divide the reference voltage by it. A zero or very
small gain rounds the divisor to 0, and the division is by zero. Each patch adds
a check in one driver; the ad7768-1 one also stops feeding the error to
ad7768_set_pga_gain().

Changes in v2 (Andy, Jonathan):
- Split the single patch into one patch per driver.
- Add Fixes: and Cc: stable. v1 said there was nothing to fix because the code
  was new, but it is in v7.3.

v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com

Vineet Thakran (2):
  iio: adc: ad7768-1: do not divide by a zero-rounded PGA gain
  iio: adc: ad4030: do not divide by a zero-rounded PGA gain

 drivers/iio/adc/ad4030.c   | 3 +++
 drivers/iio/adc/ad7768-1.c | 5 +++++
 2 files changed, 8 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

