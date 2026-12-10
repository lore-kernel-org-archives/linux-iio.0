Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864142;
	b=GvOHJlhJZsFqOIeuRpdi+/yehYB9vawbQkVuh9azM8OU0YZzVfA/e2FeA59lihhmHyN1
	 reKuLqN/gFXHf+NoSkjB5xZ6PuRMQTO2mYKcITv0gYrf1TZLz7NdqcV/7mw12R1rjOMCE
	 1Ns9tnj1FUrYrubCfM5LAcWE9UixHW5ZYw0fWycpoCyZLnTYUYaZgShdPsf+VtyLbEcsB
	 90q3kWbHjwsb2PHvZHuP5FTganTLjIWtYELHB/yk2tgx9utNxsyKH7uRlO9XKSOx9OVBX
	 Q1FIVvXA7EzwKS1vzP5jOiajzpr5nukwZEfkYmvMTqHq5o9NZa/pjZ1NYgXR5TdA9Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2OYL9z5ZiRVYhTIPmXJNj3G8xdURk1mfFi9wRiriuaw=;
	b=yPkjXBAvUExCWn7DuyAzUNQFwRkWW+66Bqfk2kAuPmgasniDZODHErAHriv3ukoCQSNR
	 jsD+eXcCk4L0mrjN2Mi63/9NMsaxgNgTYm/X8TVsrtYrJf6aCWx+M1jujLLjGhczrMpLX
	 jOX36rK71XGTxzAXdfrA1gyT40dae0gYKkRGSr+eU5BR0p6NZ3JgkI1vXKq7LN6AmI8PT
	 1KL8dIOGi07FirwTtWgI4G1Wt6CZ7jUl3OAzaTkqukoSCAlN3cT+WKTLOdVGcyyqnYw9o
	 KCiJeeZoiSgVHnfxIRiVc8ocUYGcu7s8At7ITScxj+AGeyreXzJzMWXXFhJu5M6uuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHOhVSAK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8730D606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 00:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8730D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHOhVSAK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso11369475e9.2
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 16:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864141; x=1797468941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OYL9z5ZiRVYhTIPmXJNj3G8xdURk1mfFi9wRiriuaw=;
        b=jHOhVSAK8VFNoz/rkv0tNTBzpOcdjqUEcTfCCtXMhF0bjkOXX7H6jj3VBnPcKBLM/w
         NZach/kseiOK7K91wphxtkU4iQiKjPDpbuO0TK1m7laxgo5xtezcNcN5V9wbO74eGLYt
         YhW6y3nSFAhkdA08RCSCBZgGydWPKI/9XZjLBmdCkF4HNSi0nqqIfdAhOKjP7BxO8woI
         BcStmx2we7hjmn1O/LwKmFFtEJDhrkhIziPO6TD58DDWztqe2GrAJcWBTOunBYnyH16L
         fLd/dHjxMMwPF1GxSrh66LNt+22QmwnYIdEZghxTn3ZGHSTvg0/kUABfqtLw7HSkYLVI
         6ffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864141; x=1797468941;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2OYL9z5ZiRVYhTIPmXJNj3G8xdURk1mfFi9wRiriuaw=;
        b=pGSFZQixg2QIBrAZ5O03wC1vBzFUV0ou0OdFcPTl6meMvZRzidTZ1BSAdYER7VC7QE
         XeRZP1dwT8FOMbY8l+C0lu9VHM+dFfq+CjO2UaTqv++Dh5J3QrfLQRcvDooUjslvxO/X
         gbZ2VkojlJhv9yipcHZUs1agf8Ex6irpSLxbQbI/QhWK7/+hkhg8RWMaUsRV+JH4rwIF
         0M6hkHRGPH+fs461mJBtD1OSHwJLP1oLeUYu+JUdCQXrXBTvQWqCG4M2hZ7HdE779eQD
         mNepZpP/E2GdXlxkUEryKWmq2U/I7Q8wCZcTL0xkdevxiwi+gjUDzdLAb/9YaUw8FAq/
         4pgQ==
X-Forwarded-Encrypted: i=1; AL+hErGIPoN26uOq4fkQgxn0VHn9DsONRHx+5q/MT4WAYXOB5SN9dMBUwNY43oPcf26lsnwowHONmhAuz4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FjoWSoaBjCRBnBSD5R16qQxfrseORTRYT/Ql9yOPk+QXObJ9B
	xsHq74o472Lwe4Yibp1uwSEd7DDZORDiTLe1d5ZyfLtqHDZlLvFtxHrA
X-Gm-Gg: AZFdTZcIARD9NlUwxdYJcStTO/t36tc8XHZlcqoF+k45yGymUwZK5CrLtiVaEvgoRKz
	FzHqo+Zra3Oh+Ed+g+JsOA3sPLRC5KEf82Z/Tfn3tXoZbclo0RrgP7QkX+yO3mQil7s4RYBrsTD
	h5I0H/LE07Pz3DRT5m+fPkWVxRwUHUV9S1Kyvra8nGImewfCDaC23/2l4qNSjyB+/8FTBNgJkpz
	jpXGYnq4LDlN3iocIaeA8GgsGhPxg21KfBmLdhg1a9s4cww45BLu5sgSnZoY0FOClyGgM3F33SN
	goYdDkVQwj/tuD8dYEr09YL95ttMXWG2eJPFOUKN5KsAHnaUL8E7C7LIo6HTzlZHACN7QOgl2uK
	gHjimzp8xkzhqqaTjfrkqWMuUBtRkMJORb63C4s6mm4uVdKOhoyOWLUrxrM6oKce/nPBh9OwoMv
	syr4gsi4hhPUxxac3co9zNVzVUlwYN5e6WsrjuWc2btg6qKJDcZF8+DosMVATa92pRldYfQvSv0
	TdLCvse63F3nIJfgkjIHMjwnWrlQWneoE0PRByYhRXY0zJ6Jf6PMWWLIyQDUGfLb+k/O4dvirKi
	ZBli1+CXM3kuHHYRgi1JABY2Mv6/3CycR/3J/2IXj7mJjETATDHlx1Y=
X-Received: by 2002:a05:600c:8b63:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc0ecc7b34mr87044155e9.2.1796864140778;
        Wed, 09 Dec 2026 16:55:40 -0800 (PST)
Received: from legion.. ([5.43.81.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019f69sm23133565e9.6.2026.12.09.16.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:55:40 -0800 (PST)
From: =?UTF-8?q?Adi=20Kadu=C5=A1i=C4=87?= <kadusicadi1@gmail.com>
To: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: =?UTF-8?q?Adi=20Kadu=C5=A1i=C4=87?= <kadusicadi1@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: adc: ad_sigma_delta: use size_add() in ad_sigma_delta_clear_pending_event()
Date: Thu, 10 Dec 2026 01:55:33 +0100
Message-ID: <20261210005533.154990-1-kadusicadi1@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use size_add() for the kzalloc() size so an overflow saturates to
SIZE_MAX and the allocation fails instead of being too small.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://lore.kernel.org/all/avIEiKfQIOkjgaal@ashevche-desk.local/
Signed-off-by: Adi Kadušić <kadusicadi1@gmail.com>
---

In https://lore.kernel.org/all/avIEiKfQIOkjgaal@ashevche-desk.local/
Andy mentioned that it would be a good idea to use something from
overflow.h to guard the kzalloc memory allocation of data in ad_sigma_delta_clear_pending_event.

This patch implements that idea with size_add.

 drivers/iio/adc/ad_sigma_delta.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad_sigma_delta.c b/drivers/iio/adc/ad_sigma_delta.c
index 8e96e88c9de6..10f7b949f3ec 100644
--- a/drivers/iio/adc/ad_sigma_delta.c
+++ b/drivers/iio/adc/ad_sigma_delta.c
@@ -18,6 +18,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
+#include <linux/overflow.h>
 #include <linux/property.h>
 #include <linux/slab.h>
 #include <linux/spi/offload/consumer.h>
@@ -312,7 +313,7 @@ static int ad_sigma_delta_clear_pending_event(struct ad_sigma_delta *sigma_delta
 	 * shorter than the reset procedure.
 	 */
 
-	u8 *data __free(kfree) = kzalloc(data_read_len + 1, GFP_KERNEL);
+	u8 *data __free(kfree) = kzalloc(size_add(data_read_len, 1), GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
 
-- 
2.43.0

