Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938139;
	b=ge0pQKmbqnMQRGqqQ5ZC5LjZlHCTn32PGuvW5zsHXe9PZI5jZUeqGb2G86W21TPrt9sp
	 fdhl6ZLFVrcDwVJqAF0n1xIV7dzT9AXhJ+Zeg9+4fipDc2qiA7hTr9QWpAT0cgGO1sm3o
	 vaPnikYDTstgmaMyRHMHJiIzOXxC94CMPXBiBWvPGspnaIXNr8G5WiuZKyf7X3htUbPLZ
	 +UPtgIboDWvbB7hegDFV2SXo233UBcAqJ/4q0zp2+dzQM+Jibl0qN2mJ7baiU2ntEbxSd
	 Hy7WMeOU3tw09ZKyog14qsvyFqQdHbFPM2sIRvlSVbOIFxAiXqutxevaVW8Kx6d2DMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2io4AAuegA69ky09ATtaZz0G2wxJgxKoIOLxYP/grAA=;
	b=KqI0GSrNPKm9trZ+kTZCg/Q0+u+7ItsYI85GzMRdG79kyoukHBCpKEIVGbaDZns7GhUn
	 SJdxJNmKhfEb3qp7rofEQnIBto9+utfy8xoPI8ydx9V0yxaosvLJceZAEVwFcu+1Kq6oX
	 Vw8hP7bsRyN/ScSbp1ZZTJF6lAdr4eqxozns0ltVokaqhBknjMnD4FHJAfWpLtFlW3YrU
	 b46S+z5LE/1KUlkmLDvWq3X+XWvrWmtxqLLdPTZkmmV7rhhUIGffT5bDBr+tJUlR21dTH
	 pU5O2xIqihOGt46acsZRWNOw0vcBf/u904/uWvTg0d/xJ3ZaHNEYqKUcykit6SnydZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kS1rA330;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A10606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kS1rA330
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47b6d9f93so1296515ad.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938139; x=1797542939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2io4AAuegA69ky09ATtaZz0G2wxJgxKoIOLxYP/grAA=;
        b=kS1rA330i+kdh940+cofirlwqMy4dknxAfEycEYA8W+MlMW57j/C5e90T8FY++Rpke
         cta/3FLef+M02zu8GcOII2HlOrfjZ6OsmDItD3eM0kA7u4tZ+YKQN4apHLAqZr3LdPth
         /pdt9EMeV5RwNVW/t/Hv4RYyHZZwyU8VZXu+sxEhmzPgn+1zFAnRb+KBUhZ2KcoVlFQc
         yBByLaZQYnZKhdl96PMM8cUVO7TOWakExA87CBbClR0AcV4PPbGqpiAO1TVwTbwzsWhD
         e/eId6O4+PJUkkwMQGsPiMOuSij3QXUWILR/vbjBVTqjNZ/T9MN589ZadWy1LOmYhoHz
         rRXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938139; x=1797542939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2io4AAuegA69ky09ATtaZz0G2wxJgxKoIOLxYP/grAA=;
        b=FB6N3e/kBTyRjENE7+sG3JTjBjj+4oiZCn5Rf/oW/blfhXEi/y5MU2hrrKHRTEnwP9
         Gy7MmRY31zgQs2NLPtNIePb6hgEtgyZ7GAtHRoDzlfv6HGA6GLVc3s73Auog+gxiR5RZ
         Jtz0ajartkoANT9i0rUtBNaOF8H+AYjxahkDcvV2+gHyecipwT/F+HCrKG4yZsDsn/x/
         khyYUARTiv6qe/Fcex+aaofhlFXHSyTvGq026pf2oN4hzDKlZyKt4xgJuiqErwEHquhx
         9JXftLxwFknr6XBfQ7zonBmmlA1ZdksHlEt0ZGWkxQ9n+/hyaYqdxJu9Bpi9miC+8mVX
         q7Lg==
X-Forwarded-Encrypted: i=1; AL+hErFtClV7NEnWVSbxTz7JTJrOvEULjiig98BXjXAXHIAndJjVpQ9vPKlT5I3Y2uq6WsHRMrlsjMWqh2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjQ0TwUtVtjR5gKfQTD4UIX6e4FnlUxIxCxOkel2d/aaBwrzGC
	fS+B3BIv6npXgIzi9CpKstaMrBH+uUu52+6Mkf0JL7pYziUqp/3PlqEcy3++y589qQc=
X-Gm-Gg: AZFdTZfJFdPaRfq7MNEsf0auKJbftV5OC/331Hgi/WxhJ7+eb/ukij07+uMHy6244Bn
	uULr35xx4VEqNICQaxKBptp7nIoAg6j39PTCcMHhE3TNKgqEKDIsFvcZdlGSHazx2oA1QP16Eyl
	Q/uumiV5pYObvKmOvTUPlXe8P2PSkSBmcnPEG2nv5sZheRJ/D69lCx5uCeFpX0+zlwUgQ73P+nr
	9lQPoHRFyh9gpGGLuphamVjg5iA7qunxuKnOskDX1CsCC9ng9kaXofIDG5tShPgcTkiEvcm85Hu
	tjYIv6FB9RAkCxPXd9pPrng3u9qN0erbmg+UwNKOwUwhSOWdh2ISbH3qCm2RjVl0cnKLuCG2VAa
	CIlKfA4EfVX0SWlb8UvyDnxVJS34UiqbS3CZcCw+TAsbmDl5EMKAp1fZ2ORc9X9eiyhFMJDOMw7
	M47A0/vAtpqlK6Q5cb34aNbBw7yS7fFyNXtcqyCFYea0ecy0evosZ1Q/EKUVR25IC5A/jcUNkS0
	gpyq9LzgJ53ibLqVg1Qu/Lw3pVQfi8CbqPK3a40F230Su2tuBgLmV4xRBJ95ZhQiHt+5unlCFuV
	PGiKvaq3a162iMQisJvceETrGuMexKTjtzNe+s29XNQWXRK7Swkw59gf7wpjg3KtNfqGHj5KXyK
	EM0naOPQBQAGlzuiWmtxEQN2ykZiQEH0=
X-Received: by 2002:a17:902:dacf:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f47b9fa6f9mr6387045ad.41.1796938138899;
        Thu, 10 Dec 2026 13:28:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm1451615ad.54.2026.12.10.13.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:28:58 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 21:28:20 +0000
Subject: [PATCH v3 3/6] iio: potentiometer: max5481: Follow IWYU principle
 for header includes
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-b4-max5481-cleanups-v1-3-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.16.0

Add explicit headers for directly used symbols (ARRAY_SIZE, BIT, device
APIs, error codes, device ID tables, and fixed-width integer types) and
drop the unused <linux/iio/sysfs.h> include.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index ad105e1de..aa75b4615 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -7,14 +7,19 @@
  * https://datasheets.maximintegrated.com/en/ds/MAX5481-MAX5484.pdf
  */
 
+#include <linux/array_size.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/mod_devicetable.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
+#include <linux/types.h>
 
 #include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
 
 /* write wiper reg */
 #define MAX5481_WRITE_WIPER (0 << 4)

-- 
2.53.0

