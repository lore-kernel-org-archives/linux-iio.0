Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401352;
	b=KIDmrA/CTMxSelgOgKfFrYELz0hsQnfW91A62gUDFiH7bGzK79Akpg7zHjxNp6yfUbhX
	 sXb+38c0en1lcA9Ng6IiEZur045GiTupsyiZ2kktXAIhVutUohw/4S01ugMRJiKt9h/db
	 sOAYQcKIIPdyosx68+BonBo+Q5AYERsFeByh4HLhQLrMnn9jT7cSAJv4VXmnd2GLuZpg+
	 MoI6lk+bhiqq9WSf/Mlcho/H1iMcc0pfhIMLpD6xVjl4fTzKCekL3CVfvDd+SgoZ0VuSd
	 RQSqaNBGQkC2Et/YLL2A+qHe7BOksxbZsHBVg6Il/ic+A98BFKmeNS9WeRb6uSLcawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQ9UpaIn5Sy9eZLSXVOHaV4hArSKLBjxfK6P95zFN14=;
	b=jfhfgBiDgDzEDUO7bLMS1xkDxTz4sJtk2IDSMYhYqI2XTymT/eGU89UCpjiDQQAEBqui
	 hetlMpyl2ocifWiOIDAHFZhQs7pnPrpaDNmCSUWT8I2G47zEVv3QkBx8SWQ3qqIh3S6Rf
	 P6Wqtl4mEFa4qBiRx8KIEjUsRj5eaJ2uol53+v5mFK8qRXURrmM/HrCmpfFe9ieYxTNm0
	 It4wabpevoniu9G2/w/1YvmouVpE+t5N12leZBKS+mBmFPLJUGrPnPzaoFR1fzzC6tewX
	 HZTsvbo2dGZGLWgj12TRkhvlyH0GZLmMLEgRoxaFOK4bAoanrunYCG/xyg8KU5dZVgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwJC6sg6;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA957606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA957606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwJC6sg6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so1574276eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401351; x=1797006151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQ9UpaIn5Sy9eZLSXVOHaV4hArSKLBjxfK6P95zFN14=;
        b=jwJC6sg67EIZ52K59hQdQOTkgczHIII88MCnN25JfkYV1BDUjqKylW/AfYqy4gDBZb
         soUYIyFbCZGz4IcgTzHI41EFYK77RCOKto+WTuv1gtEpMPNXnBC756+hELVC+8TkwFBB
         vG0wE232xklZxzr4ojJvyjhgD3BY0oryrfNIKpB8zNmm4AA2pxkzIXjF4GWA/6Q3z4HM
         ADYI6usfx619E7/USASbButj1Oj6SgGpV1QoFOgygsttT7BKuVgbZnrTXkjnHddsGtKm
         9LO4V7poptYM7nlMAZ7EAdvzUA0f9jgAAFodN6qG00QPFygDR12oVq2Zzh2eK+BSd5n7
         96Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401351; x=1797006151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQ9UpaIn5Sy9eZLSXVOHaV4hArSKLBjxfK6P95zFN14=;
        b=1lNAXqCxYZdW8pas/hkIZgF8ZowHDucxhCE7V9/2AP8OvrJAHy4tp05qZAtQypd3DS
         Lme9WB4Dct6ziuOnUGWybRGIXpBJTpdX3k7yrS6U5zDQZXHtbzRz0Zav09rTBUEmPXnT
         fhhKXV3NP2K0m63tNxhk4JXfXOkZM32EGcCuxE9/48QSVOUfnW5wLu9URWQHYG95Glni
         6NbsRmKj95jPbsbOodD8uXY3q/EFFOgOPIyauvB+RaLsaK2m67+hQRt7q9ZydZz8/Kxr
         IzTQZ4lsApSK5smimoGRW3zrk0NjQ9NkbI9bZqVIw93rPrpy9ONpJGGbwANhKGr93Ecc
         DWbg==
X-Forwarded-Encrypted: i=1; AL+hErH9rmR3jD1LjAQjQMUo2H7LmltiZzBu1EWl+4e+5/0C5/6EWDpZNCqXVQHhbxpk3bUqWIoSsXQYF/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXFvPMVYSvC2ZiwNfUZBp2J0vPwpWBkkdn0tJ9Suz6rjO6Qy+O
	TpLw29lTQgVOMBBr2Le9IG4XXUgetQ+iyLoxwqEbKAfIsxEQ3VQcQMig
X-Gm-Gg: AZFdTZfJrqXFoH9iWOGOARh2qHt2kKS6shdNxuGiNmfld+uLCzb3mjT0NnkKPcqdVgA
	OkorC9HDGDq4p9D81U1JEoJ6xdf+mLxUfMLeYqs2PjxJL1Z6bO7tFp3xG7PBRyKVvLp7u3XjjDf
	TEUkv/5NBBjiPuMlQYitcUJII1Y88YJp+So4JlKIIWEKb5EmK6FwnCzZ4OkqOtqTiSVx1BaytVO
	VvgxIm9MC9G0x/lAhxCPiW5a9WFbH3ILIVIueBaR2q9sU7l/rBOkRXktgUnpngMJKEq4EXG0H/V
	Ht915FbRq0ft8iGUjoGlPagV433O1jV1Sj3kO5hDiZUbg7zgkSLxNbzxZ+DgM7tevPgmmQc0BS/
	1CfT7R7EbzZVck2wd+cBZGFJLsbuLzj3hn410ijcRhbPYB/Qk0sz4A4QzTqQfQT6mJENoL9CDM3
	5OKIFUUEzeWekniu/qkNrhFFOPpGpaO7ughWpTqdS7jtftnlt+QM/9kWetWwCwwUWOJgni6cVsp
	nyMBWJeZ+j8a6Gukui9LM9XvV9H/AxPFXhCstiA3xbuscx/MBXa2gFxlHAz1I8056vhAhB2R31k
	pIGVwgSDPDQo9Ywv5v+ja+eXslDsLdAEXLdKygAdVH95gbYN4U5Pq//bPqrSWxaYw8JhDC+HpQK
	W7WH1HZxQxPEPYi3+2AZ7xdQTyTL+iBJrBQuLatSTPGNaxBPMleHJR7d7qVZZmJtWMtEsIcCZp8
	twSNs+Xgq73hTkGKUUoPJkbrocgRAFLdP/2cEcUId8mw==
X-Received: by 2002:a05:693c:8116:b0:386:319b:fb0f with SMTP id 5a478bee46e88-3875220ddf9mr2757310eec.38.1796401350731;
        Fri, 04 Dec 2026 08:22:30 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:30 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 0/6] iio: proximity: sx93xx: fix raw reads, thresholds, hysteresis and gain
Date: Fri,  4 Dec 2026 21:52:13 +0530
Message-ID: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

The remaining sx93xx fixes, grouped by driver.

1: sx_common: a raw read can return on a stale completion (left by an
   interrupted read, or by conversions while another device uses the
   sensor's trigger), and it then turns off the CONVDONE interrupt the
   trigger depends on.
2, 5: sx9324/sx9360 write_thresh() lowers the threshold by one register
   value when the value just read from an odd register value is
   written back, and lets some negative values through.
3, 6: sx9324/sx9360 write_hysteresis() turns negative values into the
   largest hysteresis.
4: sx9360 gain encoding, as in Semtech's own SX9360 driver and as
   sx9324 got in 108e4d4de2b5.

Changes in v4:
- 4: refer to the Link: tag as [1] in the commit message (Andy)
- Rebase on the current iio testing (no conflicts)

Jonathan's point on v3 3/6, that the event value callers ignore val2
(so -0.999999 is accepted as 0), is not in this series; I'll send it
as a separate fix.

v3: https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/
v2: https://lore.kernel.org/all/20261122074649.239441-1-kapoorarnav43@gmail.com/
v1: https://lore.kernel.org/all/20261116205320.26070-1-kapoorarnav43@gmail.com/

The threshold change was checked against a userspace copy of both
conversions for every val from 0 to 65535: all 256 register values
round-trip, and every write picks the largest register value whose
reported threshold doesn't exceed the request.
Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
don't have SX93xx hardware.

Arnav Kapoor (6):
  iio: proximity: sx_common: fix raw reads while the trigger is in use
  iio: proximity: sx9324: fix proximity threshold writes
  iio: proximity: sx9324: reject negative hysteresis values
  iio: proximity: sx9360: fix hardware gain encoding
  iio: proximity: sx9360: fix proximity threshold writes
  iio: proximity: sx9360: reject negative hysteresis values

 drivers/iio/proximity/sx9324.c    | 21 +++++++++++++----
 drivers/iio/proximity/sx9360.c    | 39 +++++++++++++++++++++++--------
 drivers/iio/proximity/sx_common.c | 25 +++++++++++++++-----
 3 files changed, 64 insertions(+), 21 deletions(-)


base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
-- 
2.53.0

