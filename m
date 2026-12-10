Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888248;
	b=Wa0K3DGye49AbDydtnqQvv6O+1akcq/nhPpc5WeSN/G8MaDC2etqwuGHoTerViJqXqiO
	 oVxvzrxOJm7ETwTbxK3rcN6KYK+mXC17KzR/aUPIhBhw049KF0HNmoA4MIfjcYORaBnA6
	 SdzfqoU4HBP1t/Yp7+oK6HYegwhF85EMQIgQBTBIHOuUiRY/dqDa+YF0nSqjVI+R+9jjS
	 DOIwK+3VIJVmYIs4tsF/o6SdrTxFVMZ/rQiIlGEMGa7rdDykqs3BG0Lp/GmE89ZDrN33r
	 bNjftQFL0dy+AJAXHot+Fmavrut60oMrIJa7ZPCi+ZJPUNO3dZV04Hcbph6y8btY4RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9SJGXio8wDRXygmCEZZZTdfRh77L2IXr/R0N0UdAvmo=;
	b=g9Q8NyMxOblCq29no1ITgC9lFt3HFDMCpoE9o1inSdMFnnk4vvJxvAC6pZL56bFL3Ff0
	 dgJF0nm8mGW/i7KuTO/zermPdD3clntq5/kS+fvBvOCMKTLQ1LCYznOXhsKnEQeSFTI82
	 Cp8PDsFDpasB9lkUfdiwJgA3yucsglm6e/frhPgaZg/9z5LbTmjrd1AGvM1/GxXBslbfH
	 NZWZeYnkfq7nA3PHAFhb79ha2KutbHHZLxk3cJmET6Ium3adQmRvbv969CDHISq5npEHT
	 vVA9el99ZfgNmhTA/gZAfD2aGeEtSzzN5wgxC877jgvezNeGeoiebyffQEovyvfSCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKDDGNrC;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D22606A323
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D22606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKDDGNrC
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso847797a12.3
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888247; x=1797493047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SJGXio8wDRXygmCEZZZTdfRh77L2IXr/R0N0UdAvmo=;
        b=cKDDGNrCyU4J3Hsg59ijJVpHBOhCFbCK45utjETmcVDvemVRq3TUqrtqoKzIbXZ5xH
         LKWN3aNTqIf4/sLEzrcESLkS3eYPILR6zvTIER/KyK9TTjaFWjYvE53NMZAxLegzspja
         +o6ZKjkqZKcJ/NqazLR3zTWdf7mYIuB58VeVl0HzJWHOrZhR3V5SZa5eVHbK9vMX4rcG
         Icd3LlnGM/8Q/FDcM7ItZbVGfLo3bJKj7QZnlU8F35biw4Ng2hQiC0esdYBmlN1tIAs4
         ImUSKicITH2pBuVkdkVeYjMvJcqlkmA+ytDqf7pA2reaXteVSlW3dJkCM7PJB1dLUtWw
         1xGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888247; x=1797493047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9SJGXio8wDRXygmCEZZZTdfRh77L2IXr/R0N0UdAvmo=;
        b=H+7tBijmfTmqyooRO+it3mPVLXIOpLxrKaI05HF6oLZrSDiys2lrb7elJ9gyxiqjWi
         nl85Lh3rZO7TmY31WZ3CNM5G+lyVE67wGK5vth/QdOTGue/d2clcyWh+EgMoOoAZ+ixV
         BjjUkkBolXlM6cRqUJEVgNeS0e+hZy7FbN+G/RSkm4H7TqNXfpwzP9T7qefoiK60zv13
         TVtBRaRcZv9ZxgoSp/KDMspONPoXiPozbn2sLvtB5YGZ4ZWqJ56ga4cDUaH0PO0nuD9L
         OS8n+L9jNxVh2tJHIf7Am+AB/EjKoKcMiAGXZiWpzQgfHFBj/y775zG70iqK8s+GBawn
         6QUw==
X-Gm-Message-State: AB4q+uED/lygnd5+gKd6MmbFMikkZwVQf0u73OvAr2U7y4NhPM8u56h4
	UnJfHnqGGLF/K6nicZX1eC5e5SpuZd7BNuC47s8ZnSEmpOd8eRku3UI7
X-Gm-Gg: AZFdTZesKeXvhepwQDuiIezsGig+YMgBWa0kLteThmMjFHXl8VW0jNOaXtjO09bo6HZ
	0oo93KHzotQWD6J001ELo6H7DtYTXy6CRrKigNEDiGk8BW3cX9edsXr/m7zsCi8MRkiYLoeJmEV
	J7UHoL3/Oe+NZ05UV8efjTFaFrEFYobAf1SgdLyn86mqYd5U3ijIaaf0drL6CDsMzNziW0+lwk4
	6p37Bc++0y8i1QSkQ19cv8dOAsiIDsbea5HCbqDCtMBZMYHJFrNILqmnXmgPFwDVniyAd52YtG9
	jgMuRyaWdoW8hr2PSafisimoB8ElO9ETwWREFbdS7I5AEfNvXbvI3c/Xu6C9D9w1LZYqrkuYUE9
	/v4wDblN4RCX0q8oEZxli20YHwwFjoY/A0O+97Z0ZXwB1B+4bONSt9QVdI1BjShhmAhRbzyzFDn
	OoKmSo3Jr0Wxc7O9rW0URhPcC5ZtVYLBf2G4LiSUgpMmJZ8Q6KlDBPsmZFuOkujChWolB3gdUrh
	HqWCCPtNyW5ktxncIARM7sfEJKYMYiesCQ/3H049nCqtgj+Va7L2QVgEKLPPI9SNaFTiCe6tSHW
	5kF25jOsiYhO6lW/1BM6twtfrDAKwGf3MN0cB14CcUrqCz9SsGYGY4XAux2mgzLyz6L/rqluMKl
	8W2TpRVAdSq/VoLvO7oUEa7tN0s0L+xk=
X-Received: by 2002:a17:90b:3d8e:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b86f3d1193mr4717115a91.37.1796888247483;
        Wed, 09 Dec 2026 23:37:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm33747405ad.6.2026.12.09.23.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:37:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 07:37:14 +0000
Subject: [PATCH v2 2/4] iio: potentiometer: max5481: Sort and group header
 includes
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
Message-Id: <20261210-b4-max5481-cleanups-v2-2-a36d00cadf7a@gmail.com>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

Sort the general Linux headers alphabetically and move the IIO
subsystem headers into a separate group below them to improve
readability and follow kernel coding style conventions.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 74698828e..431aae785 100644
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

