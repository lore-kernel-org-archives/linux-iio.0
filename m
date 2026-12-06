Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573915;
	b=K0dhwnrgX41vK8b85Jaui8VczPZ0DrUo2YM2QBuNYcbL2F4sRiiww5rwxrrYCei/6uhU
	 zGvssk6+SPBUBn7IlXHCDocZ9J/gPMs0smfhfePPOIq7Tu+xv5pN6rnTXE6P+Cv2m7lEZ
	 nVKE8yBYvDM4W8Hz4rEqS33svkDpbYMW1NYIqLfx20p2QeMRlM6qC3DV5kG0DAKnkTyMO
	 dzumuZZa3HIAbNgvcBrTvCyLNuxBEJ2qvNvif0a+4JgMCjpz5kaQFkFaiue3bv31JxaT2
	 /94ecPsQ6zBaHtWFT7GSbbqYtJb47YSlZJ/H0BlywKZI07lfsI8hvHB2K54EsNKkpMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
	b=EwqFmui3Hom+IPbY0O7T51LqdyKglyYMeZw3hR+VnVmRATMcizki8ICKVTREB3wkLA9N
	 dNQD9EVpyOageC+HCKz6FHrdqyWUyHhdhoLhc+F/ZfFWs5FByZZwLqG+ZSFpZuOEsTGwm
	 4mw3jdugPs3pqIPKQDmV4sr2YjIRYhYAR0KXO0u6+GHnWwkKmC4F/fwcWhWbE73l2tqNQ
	 D6CV+tQffI1TBkWkBlnuT9917qls2zTMfkNmvC5ir/ZSmbIEtmr2JBv/AMWySZ1iZgXTD
	 4oCVzJz2h+3pUb4FneZB+b0qFQZ0oL/HmvdH/wCo9HjQYCq1PFKAxJ0Q/1OLR4UTVrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIWDAj7R;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D6E606A326
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D6E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIWDAj7R
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so3806257eec.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573915; x=1797178715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=QIWDAj7R4tXCyVjtxcp9tSUHX5L9CRBOx59EOCfgNQidC/Y0NGW9U+XH1FJIE5ZsAi
         C2aGZp6o5PrT7MVHGb8WaX8DYtlyaV8fezQGyArX2bx/pbixDmhITYSbfAw8NM/Ws4Zy
         trON89vA9wJmxkbvt+SsaN3hO1nxlAICGBRwdPGF42mOVayXfld1XJe68+7CEUe82gox
         WoRaUkWa5ybC5Wgei7z7Hs6HJq423lzVr68VYNQZVHiJGI4cJVOlGiAhKW9B4xNmJy0e
         /yL6SlB4MbsRsbe3HspkjC7uSRLPgFhfYYrveZyUwte6o4SQPPsMsuvqWxPv4RBxUqTE
         czFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573915; x=1797178715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SErsDr7R1+nwJaJZBGTL9FA9NF/cL2Lva3G7Uz9ygCY=;
        b=BaN/Iq5886eDh9mJ04dYpSITzCOZj91yOIM3Mp7LfRnQJAapSGtLtfsQR7MDiWzkKu
         qIkhQkKGx+Rt+XKfMhGjimohDuVzWOcgWmrpp1YF7SEkxPPuZiCozphmyLKFlcHgZJXT
         6ZArD4IdKc90pHkXEjGvfZ/XF+XyG2FBSkQfUQwlR/LHrqlnWr3HSlgT6pWumjlD41JS
         nTGXI0wS6ibcoSNXXbrm5mRkIkiYSXBhKLjkTtZ1/+q3pKvk4Sj3cLiKqgZ10noUSEqP
         kcK7HOir6JljVIzArUzkG6A4bEQg4n6p7i730/i+yqlXEDQGLtd9lDKHtAlsyVr6gwIs
         aDxQ==
X-Forwarded-Encrypted: i=1; AL+hErGzsnz7V1/wERxkWTUR3azl+K3/SE9HGifCEUayU51fl+pZ+B7N/i7kW2ZCalatDaCKfeBCkSsgzvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH+0wOdoRiW/XB1XWGmDH0vx1hi8UXmcQg0PjXCENCfTqr/3Ar
	r9bVDN7QjRS69xQ09IvcGdp0DoyDjDNhK1cifWb0T32Ru3/XK5GRaYzu
X-Gm-Gg: AZFdTZfcIQ6QuC1j3Wnh1Vu0S1rKGyG9s8mb1jFhJ0RdELmKSGnpuG4BwKRjt8/tyji
	wMs2ZFkBJ4s/p48xwzdP4tSkglgMLqZCuwyHlK3AO+AtMpOSJgPd78lLevkPTSFke8RlHAjgMXr
	Tf+IPx5NvejXfHNhVU/O4n49d+LMj/H/N+I7R9rX05HOSTL4AZz4vcGTvN0uEW55Xqg6txDNmBR
	ci3eHNQHOzIeUB/q3eHIClgZeiYBMK30YHci4LmICS8B3VfxWB4UvHRsMYCDSUpIGICDCN4uaCE
	I3d9+/GouMBvEIhPruo9iF21x++6ClvfzonqPb7l9YIn0DKPq36UeAcgD3/ATaQNia/1JHF1us6
	ZGgeZXgFujgQKQj6WSuarRiWTy3ifONeW095sDVA++bFca7UjrDL/kbOwxKuJB9X1QDuyLcZaaS
	nPColm09BQZyom3QSg3jTM2COU09zVNWf6J4lNiAdy3RPJauc1sODUQz7WpS3gk/hHlgg1FXUiL
	cNlehL/GR5k2zhUjiXHtk4B993jmRkxIKWt0L3FSALPrUNF5R4eVH1v4LDd4lp39x+HWBXX+7vo
	825gqroSxaeL1pGcmJf5DqOWQMxX/7wviXmg1cxwYsW2Jr52cxdU9UMm0GcBWa8zT3kNIxKXLoU
	ci1BIOD5Mpm5gLSoqWVrv0pp4x4LPYf7LD4+iCf5mw2gu8PNslG+0qXg/O0w64c6ATGVCzdXU3t
	mtkpmz3phY9WX0t9grTWCGSGBl+VpAQaHJCa4Mk+CJgw==
X-Received: by 2002:a05:7301:b05:b0:386:3e56:d039 with SMTP id 5a478bee46e88-387520f0939mr8219214eec.9.1796573914630;
        Sun, 06 Dec 2026 08:18:34 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:34 -0800 (PST)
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
Subject: [PATCH v2 2/3] iio: proximity: sx9324: reject fractional event values
Date: Sun,  6 Dec 2026 21:47:49 +0530
Message-ID: <20261206161819.300987-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206161819.300987-1-kapoorarnav43@gmail.com>
References: <20261206161819.300987-1-kapoorarnav43@gmail.com>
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

sx9324_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..d1de7902597a 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -712,6 +712,10 @@ static int sx9324_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9324_write_thresh(data, chan, val);
-- 
2.53.0

