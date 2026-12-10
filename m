Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938139;
	b=4fLwonQJVHI8L6qz1iELgAdGVD00Gd/lsvzB+usvuz9bFY/RB46pqFh5b8OjrztmMfBi
	 iP9XIglwgC89aPBMX3+P69CvkIlxG8HKQn7/1Zk4Pi8U2vepLOMzdpsBGCcOfp8aFjEuU
	 5zpSbg9gHHVrWIsbsTjfoyJcjWrBnWpVwr/JO+LgDhSnkj5b3gPh94hCPV5tCI/fpNrbO
	 d9ng4ROE0HIikJbyBZ/ENW1VAsvTCJvn1c9FZZkeYK7xsK7niwNTRnAix2WANr7gI8voz
	 MmnTdPCLD2FdI8Kjm1yzSh51oHlwcYsldPumNZg0MHNqRTNSNZtfZxTvui0dgZnDGpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TBPALwO2zZSSS21IS+Gsx+9t9bEQ3yJRK4h0ZY2vdTY=;
	b=WyNZ/12NVHQOATjPN0pwF+ozSvwUymX7YuyBHRUSxekSuR+px/aN6C09MvPpy0cmtZ57
	 b/J0kRrmfhnHjxgWhAr0PIYNP+OBJSVB5sAQRNa7GaJOACA8ewyMGZ1+BGD7bzcQ8Q/JD
	 cSGCru0lGTuhXn3Ni8ek5d64rLLZU0K/SAwznQeTVbHMkVTPYfUC8B5IQmuTrKsO0Tc8m
	 RrMX/7wH46wqhTio4SQVPFBLtnszuhBj1oDTMFTABY6g5r+FuZU43O+tVsHhWxMpFng75
	 NPP3YKnnS/5IfK0PIfYZjZEfxjCsFhabxCYAyFCewCc3zoiSixdv2wXhUayDcqaIB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3BvWHXU;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE2A606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3BvWHXU
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f046b0adc0so1076205ad.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938138; x=1797542938; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBPALwO2zZSSS21IS+Gsx+9t9bEQ3yJRK4h0ZY2vdTY=;
        b=b3BvWHXUVNoxYjnQZ8V8naLUYIe3zmw+SywrnYfSZ2I1wiDYyw3h2qHVYBxIzWweWD
         TkAcYngwa35HhOxn+unVdvCeR4TQ9oWQDZvGmnXIlR6M1UKvDLkXi2Ae6R31iapgD4Yz
         vhYzaTwr/YzW3bT+oKEArEmxozPbB+2kjuHWliF+pUFkzOWJ4V92YcV5Midupv6qO0u2
         h+q0rLL+ptE3MBz19Nb+0wnDNAKJQg3ytCNwOyEmg1OMECAF5xa5JcCjfKhNS0gx8dS5
         DYKt9eqDPnefBEHkSaH5IPqDXzz343X0JSjUdOWiiva8pJtHh0MI1Z8LjmaOu/JfkbOj
         whEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938138; x=1797542938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBPALwO2zZSSS21IS+Gsx+9t9bEQ3yJRK4h0ZY2vdTY=;
        b=Do8cggnfoYhDE/jcCN+Z4wJNKhlX6UKao/fKuULy2RIkcvvSmc0x/zsul13/QZuAB7
         81Y91o2sdD6Ra7HDsinl6/po6mySZH1SLbcpRsWNM8fiotdsaS/sF7s1A8BIJjLlXBF6
         MWw+zYMxoL8otXdv1eC94106F/JakujL+Mmgje3usK6+WbfUXj+bTBQAqYUWgUU4iOy9
         Js50l5ZaicSdIwsCiaG4uq9PZJ0sTCJEordxkpchZAorTefYIiHmuGMVk+sE5nhNt2Ai
         U8W9ik91Pd3Pn4M1wpF1nNnETikDTg35peXLeJiYega/Mhm8FbAmVBTfnSbndBqRgdFG
         8gHw==
X-Forwarded-Encrypted: i=1; AL+hErFgdUeLWuH6uQJ8h05VlXJP9Q22qxh0chdinUaQq+MaTBSn5BIDrR9Et6xBYUealDWmmt3Kg8Q/obM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8WrjnF5HNdsnQv55HUoVxX3hRChdGpFjTZPjtSGKrxZxMh8wz
	bIHrww4EY5CrHvbMI1FdBj9/7lKtVO8/fh5FH44jvHfEvGSXt3A78n+m
X-Gm-Gg: AZFdTZfgxb25MYGgSXibR1rSJ20Za+4Os6SOSvyXXaOMxJKpQZLYTV+l9KCp7MbSvro
	HoCoylxaaX86H/bPACL/0bw6MUqTRNIYej3G2sE9y8hdmdb+Tfhx4FEiFnys53SuHH66vh1313D
	3CeaXWAUQmF5U1qQ1ZNnxNXtZ1QKZV395u2peqtC5zxwsn5olRB/p4XGdRaCjpZHOf5ThDPKHE8
	YnOQL4bUl5iGuxtrHpXkBvnJ28OwpAhZA4miAFKQ15hxN7kYNH9CCk/zynRx+f+Tj1L8ZkOPWgH
	GY4vm+uJEGSBw4Qur71k2QoO3sgBxPWNxd8vhnmBFKcUa4Vv6P1y7rtAJKGO3TMWBiUzEbF3X9g
	Rr4iCeeEs1s3lMhM9M7vlkgpYDrF+5ISviC7nZd62CITCkFgzkwqEpZEKopZxixYMNqLasGqtEA
	ZdxF7Mmb5DB0PrnWmePLQJhUiYSWgr6wyvH2hk6xVV508o8hVHVaG1ULY0eLZJd2FkdNE8Nwe1K
	TuRX+ojneejZg4/e4p+Kz56tY68UwxThfWm+qAQlNAjHDAN/1xtzTfPXHzjVeS/UdhWrfeb6Y4n
	3kQU/PoWY2M6FRstNLp+laId3WJpqmVACxC8Y4OqIvCuw5cYYZUP9k3jflYuxCEO71u+mHlHkJc
	PEdPFaGuBUb6/NmAzwvhNBxtO9dGmFY0=
X-Received: by 2002:a17:903:37c4:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f47bc4beeemr5947735ad.41.1796938138010;
        Thu, 10 Dec 2026 13:28:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm1451615ad.54.2026.12.10.13.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:28:56 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 21:28:19 +0000
Subject: [PATCH v3 2/6] iio: potentiometer: max5481: Group IIO headers
 separately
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
Message-Id: <20261210-b4-max5481-cleanups-v1-2-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.16.0

Move the IIO subsystem headers to a separate group after the generic
Linux headers to improve readability.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 6216347ba..ad105e1de 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -7,14 +7,15 @@
  * https://datasheets.maximintegrated.com/en/ds/MAX5481-MAX5484.pdf
  */
 
-#include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
 #include <linux/cleanup.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
 
+#include <linux/iio/iio.h>
+#include <linux/iio/sysfs.h>
+
 /* write wiper reg */
 #define MAX5481_WRITE_WIPER (0 << 4)
 /* copy wiper reg to NV reg */

-- 
2.53.0

