Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217035;
	b=0SOex3jeKLBIdCcFtT0TaTN0CEvPLjceNG55FLswy0kfS3BU84jLYUNqhSYBGaXN+J3I
	 lTPbNPcHCrr5Py7zEsYZYf46ve5JAgMWvDhlcQzEdvUwp574n5CReuvE6afTqTuQe2svl
	 o93+5JrfGa0nc00T5rJs65r08M4k89/JYWv0V657cDDkL2zAtvu5mVW3JB09ypfxih867
	 E6ObVVrO0ixTyADUGthgzkYox0UYvJtK4ZQCZRSCcu0WBt/iOmM6OWJvkDXGJgsWr+obI
	 Q7qSvSaz58GDV3QM/De4u6JlN4lErg7374cTNF9vVt2qARc4MEDLoc9ldJ72RUXWY7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uumSyVYRBZmwUGlAEK1d/lRG1u6ZgYrOLuhJ8j7VhzU=;
	b=KJ45wwYjc14t5P7nIlN1J1iCtkWfv5xhpJTyhUVHLi6FE2N0UtthgBCkDLMHeZ47Ls6S
	 tIeHkMqlkn8jcBamq0z5UNLZaOKAMtlCbuy/wB568Vz0nxF0r+bmkO2Vl44Pm9dD/VtTP
	 e1NmPQv7Z3BStoiRdTORQorefkkrkEI1RMt4oaT8t24MRV3FZA7U61JKnwFTqBKlnqGy/
	 bi9vj2OPf91xFtdaD0rSK0i053nLsLgyaz4rVUWVO2shV+AvvYRfuohh7Zi8zeGJ22ZRR
	 DQ4MhTctlZCyrK/4IY3xpT39Bc5LsmKIyPa0cJ/hLu4fkB1epCOr/HdQ2w1vxHgDHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnx4nHO1;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0F5606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 02:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0F5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnx4nHO1
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0621eec70so26791755ad.2
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 18:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217034; x=1797821834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uumSyVYRBZmwUGlAEK1d/lRG1u6ZgYrOLuhJ8j7VhzU=;
        b=hnx4nHO1qHyk4ZXp1fi0TKGxPaOVEe3xPUKLCSnxQj718iLNWVIxj8V2yOg+I0dLI2
         aM/JPsLSuxn/bVkCACs4sK0Cke8flQcWYoGf+qPOhu0mthIWVqJKGH64BILPGwlmAaJ+
         avSjs+Z1BWhlxDWEQ3PYEcK2bcn59uNDxe4eZZorTylb4xf12+sj9YU/T6YmslYs364d
         crCnK9n225R2CM8F9Za6w2XWQKfmfO/3Yw/N3nxSzjBuYUm6WjuhoTm3B2pmb7f/QKDW
         hkE/1XzHVtgzhZs8Zr8Qj4g7eLrhK54BWrWBZOy3l6Y+TX15/TCRlRrrfT9f19V+b+iZ
         hw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217034; x=1797821834;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uumSyVYRBZmwUGlAEK1d/lRG1u6ZgYrOLuhJ8j7VhzU=;
        b=iYDclgbs7mGvVlxfa3okZC+ggte2KpBuiu46lRJ5sX9gdwE0MVuSI34mLxQTNfzuep
         lMsw4gjHt9NjBqR5dQN4HOTFD/sUZjjmGFObEEyqEUV2+jQUdxGpgpG8cxL/3/jlgibi
         kfuw/aBTBjf9jrFSKBLjTT+BoE6pMPPsIiN1F4GRzGh3Y2GZpzFmOolCfRT5Ugp2UNJs
         tSjH0FpLgeCispHBHNA6t6ByQ3r6w6mGcaJmFO9qXEflsxMkl0eUNEF8s9+1JVSVG53T
         ds1faleb+JEzjh2eQ4EkOCBdcTMIT4WdzR5qD06ejs79clGFKwfsX+Z66Sd0zXk6lc75
         mqqQ==
X-Forwarded-Encrypted: i=1; AL+hErHqvT5mhiAIIVLoCMMWvONRdYp7Q874jtIsewCE8ZGe87Sd5bm/RixQX32V4Jz2HgFRNUCdXCdPioo=@vger.kernel.org
X-Gm-Message-State: AB4q+uETAud0Dxuvvj/b+P4O1pr0Nyy2HAwGTcvzEuGNknMhJQOVjmTh
	zqErpcaSz3fNOq5wPD2Sy5umX0SjUX1nsdvNq9BFfsg0rMh9kc607XPZnsfoxQ==
X-Gm-Gg: AZFdTZf/XKYBpT5+sjLr7VXl8XA74SV0/J0uw6IzGhEU2D/YC88e+fm9WUXr0IZcKke
	8sJ0WXpgXJzrTdvRKSaTq+BtO/4luomWOu1zbhqqp5Guhw7RorYMFIBFljyh0XQRXIvjst7JFSg
	dQ70k0g/ELrP+EoNcZhes8igW73bDUA0ZLeWaDMs9ajJf7uwDWqYMsBaEmG49oUWOBrNTXETOgr
	zFMqmoLqjLvlwzSeXlXfN/hqb50rjqIB1Rd8hTyWHYMbVvtsVDXQdRsJrgQzjTXp/QcTyKyrY3u
	LkRY3iWFYwfxJBusGozfG/YUXHlD0NlCUcXAW9ypDnhzaS4nFFC+G3f7xvIRi6oKHxZ4bWtqQx+
	4dGMZxHJJIbWOr9MqKDwQ7KBtIcrn4a/YhGgCEHh7jyqdZ1uZuP2SQA5NgIJu8SOGvS/WoJ9Q9r
	JEtzmF/74TdcJc1VroqgToGV2Gpi38903Bvm3rUjZz/Y6fuDqHdyBOT2wJYr6UMcIlLBojsRxqF
	pfyIWxK8bHNhnMqb16MGj3FCezGdNrQVJ4hHr/Hw3GHRV7eVCGXjEc5hyTJPuYAua0SQIzc3F17
	ZgYyN8yhm13kTwAR88iYyXuuf45HC9x1GvzEfTm62GTOrLRnQ++CDlegrs6nhYYKM2jO0YWELKu
	Qb/2dsZWYVbP2QLI=
X-Received: by 2002:a17:903:2d0:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f49f559147mr42469555ad.37.1797217033760;
        Sun, 13 Dec 2026 18:57:13 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm27625905ad.64.2026.12.13.18.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:57:13 -0800 (PST)
From: Chi-Wen Weng <cwweng.linux@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	benato.denis96@gmail.com,
	siratul.islam@linux.dev,
	linux-iio@vger.kernel.org,
	cwweng@nuvoton.com,
	cwweng.linux@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: trigger: Zero-initialize the pollfunc
Date: Mon, 14 Dec 2026 10:57:07 +0800
Message-Id: <20261214025707.2593757-1-cwweng.linux@gmail.com>
X-Mailer: git-send-email 2.25.1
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

From: Chi-Wen Weng <cwweng@nuvoton.com>

The suspend and resume triggering helpers check whether pf->irq
is positive before operating on the associated IRQ.

However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
the pollfunc is first attached to a trigger. Calling these helpers
before the first attachment may therefore operate on an invalid
or unrelated IRQ.

Use kzalloc_obj() to zero-initialize the pollfunc. This also avoids
potential exposure of uninitialized data if a driver uses
pf->timestamp without setting it first.

Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
---
Changes in v3:
- Use kzalloc_obj() instead of explicitly initializing pf->irq (Jonathan).
- Update the subject and commit message accordingly.

Changes in v2:
- Remove the blank line before Signed-off-by (Andy).

v2: https://lore.kernel.org/all/20261211000816.2455201-1-cwweng.linux@gmail.com/
v1: https://lore.kernel.org/all/20261210114936.2437932-1-cwweng.linux@gmail.com/

 drivers/iio/industrialio-trigger.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index 1078ffa8e06a..797fd8fb9a5f 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -372,7 +372,7 @@ struct iio_poll_func
 	va_list vargs;
 	struct iio_poll_func *pf;
 
-	pf = kmalloc_obj(*pf);
+	pf = kzalloc_obj(*pf);
 	if (!pf)
 		return NULL;
 	va_start(vargs, fmt);
-- 
2.25.1

