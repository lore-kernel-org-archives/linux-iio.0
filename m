Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573907;
	b=cSXthjHvVEgn1eXchQ0gq2FK5KE19KlVwFUlejwCEyfvvi34FWO1UXmS5UKOkzN17cbi
	 uVR9NU7kvAbXDoOZ9XfQGlb18/0BuLWSf+pCHWYliB4Oags3dGGvosWOooxBLHYBYMOBU
	 6mY6PnuZh5q5vjXg2qQ2SCWtLSEDI3b0GT+/rU6MwTe0lscESNrHctePodOzbg1GVNOYp
	 yUmP5RdPeXKsg29U0BvLIJMQ7B+aZATD5iwOEGBVyjKPd1Dg3VEkUqiOBp5GYVGX8lcAC
	 BMuJur3XHTMHjAd2DZ5OPoYEvfEaVH75B/IzttNa3/umpfXKsWHMn76QuD/Bl6kxMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
	b=D+/a8Jr8nY4C0YPsua070w1nN158aVGU8xMmGdLTpjykaE+v8CfLx4z5Q0ab+kA+aI/G
	 kQbYomvwcE18veO/BNNOpzSRYv9XRBStAN5YbLihgBxADv0INPar9O0dI8XwGA4MFfK+j
	 klH4nrKvOYLVKnFMbu28n03k+5F4DiZmfDPzybv0fasQXLWGa8kbog3a6lA4ndCzQeL69
	 dbz0Emd+xZpg6Y8bgLwySZk6iGu+e1g/J44RQGQSkVUNuNieWX+BE/UcHWpFPR0b1Lf8y
	 QUrg2bZXK9G2scsvN2ZNHL71xsTR5zjyCbIhG1C/gcHoiuB5pqgzkAaOzY6AfvQSJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="psbk108/";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A252606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A252606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psbk108/
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5658384eec.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573906; x=1797178706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=psbk108/RnyUbTBDHbhPD3KPY49KEdl7BlJjCFtzvpuik6OEEhQ1fe29YQ+qfdynt5
         kKVIYSHKF5Q8G8FtAeYD3j7JAmGCGLklyw1xSalC44NS+saF/itJqGsjABqKX962zgPm
         Ramukh8p6AqHDkgaSzbRMPVPX86qOuwT8qKulIcmzvfE08k1y+yYzGxS8ilqGAaAM5C8
         yFTPO7PBC+ZYEzlboHSvtYIEPsoIpgJMPN5ncWfCMX4Biq8YSbB1ydoZT9GzeWd7cgE5
         VccE/NVYw/taS6wO4hd7+UEokWtQwzQavCV0QFnWYiSLPa78OYvBDMr+h2BgGQPo7XfM
         3oLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573906; x=1797178706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=vBYqkgGOJ3Rcgl8AHedySwJY12dts9jcViyOwXE5ZH00fhdnlm/VJUgv1K7vvfTSTu
         Bm7svGqxpbcyPN4C/nOwAk51NeoQlyAyYTg933HFje0pHAqmgGf1r7WiwDR6HgU9Qz9h
         WlnwV+hOpshDM+M1At1PXAVTUjXxEYfTNdLrS7lz2QiVGuEZGCzHTErhKKeispnBFB+R
         Q8kHlmlYUC/3tPocdZfiJstVELEcVlmkauYZpUoWLmWwt/QGbOdkzPY4uBGtGhyNyolZ
         pM4nkwtC0Qezz8ZvWUMd3KEdwiQ2EzJkA2N/Dr0Z57vkzMWICgtdwX0Sov/D6TceaZxn
         Qb5Q==
X-Forwarded-Encrypted: i=1; AL+hErHjyJIkgY4Ul+gk/zeSyQ5limbu9vz5icUIKXrsl5YjGlSvas1te92LjlUgaNbVmc7yE+TjQ1ezAl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uENlHJL2jiPEaXrOE4oJK6b5Y5wXOewAU0Kx9MR7TzxGBoWJGcP
	faznzsgSmFVcG1CWuYHz+AmKWiWKx6WzvQM5cDK6oKdr3GhwngRZqV4i
X-Gm-Gg: AZFdTZeH5OseuF5h6DfjY0b7Jn9YGUBsKdiz0tV95GLS8VMMtzYrvstiQmlCOM2LV5b
	O/nlnX/TkVJDsrEPh7PFcau7OPztUWPxrynvTUuH9bznJINHIE1ccly5cKgwdE+2Z6lInDxBuMd
	CAmz5f3oQ9kY0lBl5ivKv8k3yQrWmkpgk/3lpl7x50zWwOwkUqKBgvXgI87bm1x5uhK/HK+U0j9
	mLfJxHmOs7M4vEv4bjF0bk1Y3dABWBtKcADUazX66e4hGH7EgROeqEA3ieVTNVO81V8REzjrLK+
	KwZlfiWoIPK+b5Wce9DvM1pT6cg9BoxKiccyvduymlqjtlOHkdOI4winmnTTYDOszXwhdhHFBPz
	cSvBAjc0sxKCqEgdgZ5EhYb/BTu7xg5E541L/bXsWYeyAoFK5cuy+23gdyEFSJP2wY2ks/TILGm
	Za8EAxQr/OibiKNaE+QmMIXrrotl67UzR/lCtdTCmPOQmJc1gL7vV4rcSznhPqS1aTXx8qO0lzo
	gWJ9TU3eBDi0bs59P1deYC0GUM3TbFMhZPZzzRFtPnsP723NPTpS2rh3LX8kSSIK1UimC3rXNZe
	arO9IZGRIqx1iDaJnqOq2XEYrTzqqplj1+6kI+hmdQSmd6h5vnpEk3h1scEIHxkpbIX+axGw0Qy
	y3uc6pNyIXtkF58mhMIq694m+2JMGiM+kIqFqnYuHgmOSSE4W9MtXFUaIgB1OGMthuKgDazjzhs
	/JL8FMNK6YZyI8bu2RV1cL9CtZVt06m6k2mjeHNruJZg==
X-Received: by 2002:a05:7301:6185:10b0:389:9cff:a14 with SMTP id 5a478bee46e88-3899cff1a82mr470901eec.0.1796573906412;
        Sun, 06 Dec 2026 08:18:26 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:25 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] iio: proximity: sx93xx: reject fractional event values
Date: Sun,  6 Dec 2026 21:47:47 +0530
Message-ID: <20261206161819.300987-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
event values (threshold, period, hysteresis) are integers and read back
as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
is stored as 1 and -0.999999 is accepted as 0. Each patch returns
-ERANGE for a non-zero val2, once at the top of the callback, so it
covers every event value and not only the hysteresis.

This is the follow-up Jonathan suggested on v3 of the gain/threshold
series:
https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/

Changes in v2:
- Return -ERANGE instead of -EINVAL, and test val2 != 0 (Andy)
- Rebase on the current iio testing branch
- Link to v1: https://lore.kernel.org/all/20261204163201.924347-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
don't have SX93xx hardware.

Arnav Kapoor (3):
  iio: proximity: sx9310: reject fractional event values
  iio: proximity: sx9324: reject fractional event values
  iio: proximity: sx9360: reject fractional event values

 drivers/iio/proximity/sx9310.c | 4 ++++
 drivers/iio/proximity/sx9324.c | 4 ++++
 drivers/iio/proximity/sx9360.c | 4 ++++
 3 files changed, 12 insertions(+)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

