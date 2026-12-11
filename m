Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969263;
	b=h2LCH3rvMupyrZjCxcYUfy8E40ygGnQhM8ADXJtf2mdQNfJ7lHKhIjo5bsHz4RVRSXz+
	 v/C4rvEuCyWatbvNoi8VU+a+U7xGDxx+xrvQvV9Lc3Et5O+HKut9dKqOANMGftl/GzhjP
	 JRmHXZKdGBUQKL9JOTB9f65TZn5oe7J/V+/TrXMaFJqCaLgBSTLlcgd6VYj4hlQY9jOrI
	 1+wRPXhfxcIA78S/WsEq7BVNugXKQnb9Vg1sB7oqP0TDHGPm2o6ni5JfNT5lWSxHMv8Oa
	 RbcgI4Ic1OBSeU5oYbfdtvBmUBfSDTgBARm3g0HzIk7BzakvbRF/s1KNAuQCaGfl+ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ShbzkIQa6iD3Yh19E6sZ/yyHbNgJ2H3YfWH0hJZQ8kw=;
	b=o08ocTUoPd8Vn9MKD2rcKQJ1Ck2dFiZAaZfvfbpJsix9YVKyw/Z4hZy/lfFKAuman6Z4
	 G5E3zD4OdF5oAegW8RdqIiDfEGs0qndNj7//CNaE9+i3TEBiAW0Hc9IBk0t9nPplYpBxn
	 nQ7ZB+VRBizD+pfF6UhUdBx/37hkTT2ko/5My17RO3agGXxEm1xQzLVEhOvD8G/yHzMmG
	 2oG78+Gnp9PfoXAtW3i+VxyF9lrUONhTzurhdgVaYAa7J/bip5AViadQvH+yF0565IntH
	 P7YbuYNGXrgHPTso36Fpwrl/c5VJzKns4LKPH9XJglW5WlQldrQB+Y7vJosgfEx0mPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0snasBqN;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297AE606A68F
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297AE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0snasBqN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03eeda984so2847365ad.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969262; x=1797574062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ShbzkIQa6iD3Yh19E6sZ/yyHbNgJ2H3YfWH0hJZQ8kw=;
        b=0snasBqN2nA6Y/Q/6b001tFsqA7sEJHP5DfQ2iI1WLU0fvro1uOes+jzWjCZKjq5Xd
         Htxewnd/FPFuhyByPZpxJ8vDw7QpKRCtdNJmnkRlpsDV4mD5Z6s/EegW8hp0i7Bx0whG
         a1CFNfkC92Zpu2odVdXoNJJjju3uY9vYQ1jf7kqdjOBdxYTLg5KhxNefdHdDoHEytgtM
         0SPHY3EHHIlLlu6HeMoeMmw1lJmE27Z1QtRfK5ZrZM4OqqflmS9o471U+1fu9yTUNScY
         SamvPba0uXQE6U2i8wFK/6vd49gZFx8wLY3TYtP2R/U2BVZtvts1s8AtejKqflJo/2nn
         feCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969262; x=1797574062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ShbzkIQa6iD3Yh19E6sZ/yyHbNgJ2H3YfWH0hJZQ8kw=;
        b=UsKb6XwnP1vZoek1XAZ/A/W53b1I2hxTt8LQllzbGjpIznT4XBd3eqxXPB2wXZyMpi
         bLyhXqeVmevpf+ux2JRwkiNKEPUxYSmZIBGbLBKZkcz6KKj7RFwc63U9MGxC8SGNAitf
         4DbPtNQp+IfsG5s0PppCgo367QOspTbBrgot88nFMIDyD5n1yk5q4K8vt3kYxloKEn7n
         M5/RAUFEqQxcTxlThpYYBHmoN0KwqB0rubWZEfhwxz0nwMyH3BHkdbkiNK6uobcEYZXW
         yVwXR8CuhBRaTEGZU4qRHdEJDCK4+fkYfLVe+vGpmI99w3UpkU+hg+rFevUN7O6nDH/c
         EHyg==
X-Forwarded-Encrypted: i=1; AL+hErGAckY+MG+Fw578PGSxmcVXsqHsYoInU15J2RZvJU4kloKWm1W6ZSxRa4Uphwz7a444qYCdM8g7lck=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Rku6Fa8Q/rfJ8Odft3ZR5d5eDlmX5Vjzr+1RpF1+ycgeDUWa
	UkOh48Chwb0ox/7xcZ/y9H3gFRIBKdmrFUyo8/To3BTibHeiUCAKu98Z
X-Gm-Gg: AZFdTZePXcrDX8A0ZGIwjaiUC9c8FVCY4GtoPHZPfcUlOu+xuLx3wCECak3SpSt6hFM
	3qvvBy/a3QPlw9Ndym+54ca/xBvU4Yd9vFz5DPropy7u9uubFny4M+a1BK5Q05nwF5CKqundGn2
	Eo79NTxDknt0XsnB2oSwTOaTrru7XQNwZiBpplrQSF/CvTdn1Cdsc+lVGsud/IY/p/wFjSbPzT8
	3UowS4Uzj5FapFcsRqQTQCbo03pnxVozFyI/L/T/tIEqPS6VgY8cnp3BOkdRbZeKZP1SFyg4gHR
	0Zp0lz2reonttLT+qr6bCaQS1H36tuvAhcwojZlsLSP6VKvVDumadJl++TJ8riHtp5KfvvaMzs7
	oRq292VH4FxpyA63BtmpKOIb7Tf7VRSgC74ngo5uv8Ngo7mYwstEsTAwfEq2tpwktNJxw5xlZCT
	Mvl1g7hfkcZz4G2CagFcZpr7dDWg8Qw1EleUG0ADhEHFWQ9H1JhLtLhr1xIpUCcugZeeHh25r1s
	9HkUmNMmPAS5PtMOVjR5O1Z9YHAhtFNjC/VZcz43lyycgN2wxzI91DgURoOTSN1FitHOeUdv5h7
	QpUgvZD6O+BQMU6Yblw7nZkumVzMSNPQ7sSEaSU4VUTWO4kAGuvl8xIVv8qqHvWy88lt1fvrEOE
	wPQ==
X-Received: by 2002:a17:903:2c9:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f47bc41e63mr17227325ad.38.1796969262490;
        Thu, 10 Dec 2026 22:07:42 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:42 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 02/11] iio: adc: ti-ads1015: Sort headers alphabetically
Date: Fri, 11 Dec 2026 11:37:06 +0530
Message-Id: <20261211060715.22557-3-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Reorder include headers alphabetically to comply with the preferred
coding style and improve maintainability.

Drop the redundant linux/iio/types.h include, as its definitions
are already provided through linux/iio/iio.h.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 7211cefc731d1..3c2f27f41093c 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -11,24 +11,23 @@
  *	* 0x4B - ADDR connected to SCL
  */
 
-#include <linux/module.h>
 #include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/irq.h>
-#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
-#include <linux/pm_runtime.h>
-#include <linux/mutex.h>
-#include <linux/delay.h>
 
+#include <linux/iio/buffer.h>
+#include <linux/iio/events.h>
 #include <linux/iio/iio.h>
-#include <linux/iio/types.h>
 #include <linux/iio/sysfs.h>
-#include <linux/iio/events.h>
-#include <linux/iio/buffer.h>
-#include <linux/iio/triggered_buffer.h>
 #include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 
 #define ADS1015_DRV_NAME "ads1015"
 
-- 
2.39.5

