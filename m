Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401384;
	b=S5ZzqxUzK2It+ODDLrNEFRh3vf+6P0aEPGCrnsUftusW0Vac3FHySV5hO6PYNgUYh+9H
	 wthDh1PxzcHkM9h6IdU2lHRETypEphVHu+qEw59BY8Iq+YpPw+KvIMnHv8T/kPR9O0ZrD
	 PUZAGCyvhxUk5oj9fXRWtoaXsm2b2oGiALFWKSLF+I2DmSB1/G7diY8xe/b2S1jgye3a0
	 917gBomu5RM/HBOIbLC5rgHIYRhS/R6anfqI/Xj7JDeIfuTVANYfGzthDIifWrQVd44W2
	 2uphlRhY0iaMhinLaYFPM0Ng68VLOMoA1FUWiYv3W74jyg0W+8PbVsS/Yu4e5/YGMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PB4osKMjsTLkJ9hRpvjyGI4Abzwg0lewvL8aKBJi/wM=;
	b=W0ogqk6EzvD9eQbKYxDB3d9WIr25D7OGV9rkXGGDo5fgJ7n9p47/Ww0zlGo/FbwkWwR5
	 9XXR+LWrS4qcOBg54sHMX9LyB0j8hqBXyZZmChRee8uSN12+QRMAYWpBa95AJVmwBzM2m
	 bOcEMS16nF1x/g7zwsoAnWSRmpzgJhVUqpQpjGSRi3BR3WIytTHkQTE+vN11tB8SuKpKu
	 +H77kSJhHXl8Fu1kuWPIszJEw5FpNjEgrrzJ9c0xs6o6UP1NuLZACIviqHuFnx3UOw36l
	 w0gdYTVZpIPSwMVGaGg7hmRtIUr0KxrbT0wbTxrpe5lnGq0/t8hbTqhQ4Bthrd+FGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hcxGY+I;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D031606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D031606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hcxGY+I
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1949790c88.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401383; x=1797006183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PB4osKMjsTLkJ9hRpvjyGI4Abzwg0lewvL8aKBJi/wM=;
        b=0hcxGY+I8V5vOclunRAL2j67TBiideCrV1ky8fNyRJPAZXlWx+ia7yUsjcIGlYiimq
         JvCwXi/p92KbqEsrjd+6Nb0lA9jRuQsJQbhy8HNcsE1+GQwGYgGuu4Faaiye7NLCNEPr
         gG7dnoey6YNCdzMa9fT4XA7IiXLc1slbpAXXpbFlXpnQfAYJEOv5+wHHwDKOUXUtivfw
         +JG++mlVDyZKsd1uj6WurkcliINtHeD93mAoN37vVlUiA3roOlTiNf0qYtn4S2928FSz
         uPVD/aSPcYYwrujFTi8RL0O8OMMesvrGRnbbA3hn9ER7MUYUeACvkhSAulv8HLIxzsIJ
         7Ecw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401383; x=1797006183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PB4osKMjsTLkJ9hRpvjyGI4Abzwg0lewvL8aKBJi/wM=;
        b=sn0+g6IcGQ0FyIzB0exusaHlTPjfxO+UqF5eE9PryhqKnZv7sapuzwgf4J4UEhsfDK
         miCOIbU10HWqPpgsIhUBpGx2re+kASniXKqAwUZHrqpeQIsEHg+UkzshOlNXkOC5rYRY
         qH4sIeUH3kka3d6D23lT3kY6rM59stIoNpsnAz14lRQo9CitIi+wEBo4aAAzwGkMCcqr
         UvQdkjr0AG7Wee77tcHyfL4t87BlSIdl6NnW8ku39YgDlFqEN4DTau9lz6fw14o7OJXw
         S5n1gnwHcDiJ9Z8+xfnW5ZFDs+/OjLsDZ6gMy2dGkhB+V8Mvf15z+gZJVE30bHsxU3sS
         crTg==
X-Forwarded-Encrypted: i=1; AL+hErFJOnkiBDY4m593rogTYpaBrVqqjZah0+J3+aQRqeT0VMZXcB/CCYZGNSKBHpgXWsZEQjfZo9UiU48=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBEtJf7nshLfFvSENieFFgnrVSUgTNNXLWbJYp8PeJb0fhHbmS
	XMHuMftocizBARrCUPqKKfnHcCMSCdeS/eMJov/maMmb2HC09XDlw/wu
X-Gm-Gg: AZFdTZeNmpckjT/OyLfvozg1ifUkYo+MZ2feJjdfK2/Key3MRJRTEJMIbkrYb4qgT1W
	Qt9IZggID5KTXryo0tFQlT+jXLV16yo9gpXbClMYzJhJ31ms0KsKyFrKA1/vmRvEd64q3lvQ2nB
	dizne2jbkkZi5/aCkrhf4CXu0Er6eloUU7TZBXGnwRgZtkm4Eqftf971K5lx/G5hWIdnZFOkMAw
	4VdsUUsl8pnewvboEMN4yp5J9G2S8DCanSHg9f/dudiV5pFZqHmCeal5HXWnhUOVXxbI6RELw2C
	2zcA1GUVzcN+IkO3UvyS6Flmm7+mOWUKtyTp3XjBLIEd8iiGyAuY8bmnUa4/AuyigE7svThxJ6S
	b65Ee1rAVmsC7/Kq2N9jN2QrnesAJ6MdGsXPQ6QEWxxsQeM29Lxs5GEf3m17m8rYUkiRZ3j5fxG
	L3b9Vxe2xBeNF7iCWis3IR75fIxtMlyOcI9VbVos0tpQ1CVbHdhncdsbbRfFhIY1IlQZC3/bsS/
	U6G0q5FyVlDrz98HnHGnHKoLxWZGxnIIgfgCBpAVmNfrbLbyH1fBc+dylw9r3NNR0nZVmBfXwz5
	rX9u4OLRHWfmksqjtOAbvC9KeUuftdRXizvEwCgyzRsGXo1sEBpuLVqCQ4ci8+PCUCdnuWdF/Hu
	Fl8Xvo2ia55ymFZzbsNcR0NAkPcIQsZsHDrHcMoQqvsk9Py/VTLE8ZibFl2pClpMWKjuP6FXSE8
	2pZB9B44lrqS3sOtCwPqyXuq4lW0WUA0+R5AS4VRUdSA==
X-Received: by 2002:a05:7300:83:b0:387:50d8:f9aa with SMTP id 5a478bee46e88-387521d80e3mr2353654eec.37.1796401382525;
        Fri, 04 Dec 2026 08:23:02 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:23:02 -0800 (PST)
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
Subject: [PATCH v4 6/6] iio: proximity: sx9360: reject negative hysteresis values
Date: Fri,  4 Dec 2026 21:52:19 +0530
Message-ID: <20261204162221.923093-7-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx9360_write_hysteresis() copies the value into an unsigned int before
comparing it with the threshold, so a negative value becomes a large
one, passes the "val >= pthresh >> 2" check and sets the largest
hysteresis instead of being rejected. The comparison is done in
unsigned int, so this happens on both 32-bit and 64-bit architectures.

Return -EINVAL for negative values, before converting them.

Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index 9c2dfe5fec0f..63a8dc7f8f51 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -542,9 +542,14 @@ static int sx9360_write_thresh(struct sx_common_data *data, int _val)
 
 static int sx9360_write_hysteresis(struct sx_common_data *data, int _val)
 {
-	unsigned int hyst, val = _val;
+	unsigned int hyst, val;
 	int ret, pthresh;
 
+	if (_val < 0)
+		return -EINVAL;
+
+	val = _val;
+
 	ret = sx9360_read_thresh(data, &pthresh);
 	if (ret < 0)
 		return ret;
-- 
2.53.0

