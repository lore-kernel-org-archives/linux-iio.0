Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619071;
	b=td9DS2hG/B15U2x1hQhsUmbiSqA22tL9RiHkNmBxPRmK5H/TrI1IevhwCC/kRJIhfIlR
	 10kuwICSlyd8FrSYddNZnFWMF88Yd86dXk/LkA12IN0eskKAitSeYLAYtiV4c57lf+RRr
	 2XPzamZgKMFuiyMABupJncykh4hXYwrCPHvCNq+Je71FugJiUmUU/Krw2Abvyctqw2jif
	 jXzmpuOn+uWZDZeeKS5cryptIRMcCLt/wQQbg/HHzMAiEA8trtq8MbnFufrDIcHPendrn
	 PYAWeGcZJc9vZl0oCJI2VOXT8qBEYo5d/2mHCT+e0iiwCKIhL0d+eNw8ZbzO9lISN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
	b=UsvlFJaYSaniXdLAU8r4Uxeb8lx6Z9HzAtiIDHNnRzbTGAxoFUOH5lfAwwkyx4XzZ9Vt
	 aVgcbh/32lInnYWqylZ/seSiH1WRKtQVufzXWlH31L9Esfvty+rrH0/Qi0qy2iAqcAzLq
	 I62koahtgJrK6L8JP4jicR8Si2rDZa+EiLe7pfG72KVH6bd3ETxvTVSM10YwqtvHb8+zh
	 +tBrzRIkYoe5Tm4EiIfd3ERfTcm4fKbZGeY6bky5IjW7e/h9ttLC/2omDRyTdiPvkOyWd
	 Wkb2E99kVhupC6Wi++Wv13RCkEOvOL32St1632ZzGGZCmQdMXYdTFW7KRo1Y4YoIfsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY3eHbf+;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724F3606A682
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724F3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY3eHbf+
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f715e64388so42035075ad.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619071; x=1799223871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
        b=eY3eHbf+LAts62C4/vcd6/Ug8etgHG30y3aBpc9Wl1Ga7i1rNJBJyY7nkBqLAYZ15s
         Bb3t5wHdDP6jEbK8jIku14UhUPBS2HD2+wpT+csVQTQonDW+A6qi/ErTf/dI91+HDJhb
         Mvf/nx1fqdNhp4+z8Z0EW69sMaug30D14tFZR27YuRwUWtdoJtPzzw0QEMRlqmIXyC/4
         DZY9Cgq5lP6fZcLKpFT4oufX2D0E252qaHeRyY7rRQxVwJjDngQZFyuc1nfMQubajmnx
         tFYbO0i4NEQawzvssr6xLGXSMIOYlAJX0+hTIGAqYoGTUcDDc58R4X2lkqYuY98Mp7E2
         nKfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619071; x=1799223871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
        b=u/eQVQiEaX4NTyod28xQ7hCxxx03lemrsyvQ+r6zorqWwj7lb+hL9a+4vbR2gLFmu8
         h/Ko64VCKbz1taHBj24D2kF/JDoBBH3borqFv+eOiL4X1oKdwYa1WytS09t/PG023mrb
         hQiHFZSEfKydozkyZlvQmoE3C7NlyIBf7PmqCo38QCdY+/m+H5hNqQJNUHnX1y7BU55j
         ARk7o5smz3pmpVnRny8KfjwHWq11qWZik9WFXssOZFYxRC0FusxwzQDWk3RZHs73FVmQ
         szmUm095VE55x5yUDntLKLHuI4G0WcSASxmCMZQvhaBF5sjvBPZIKWZp5qlwomTjPafJ
         4VXA==
X-Gm-Message-State: AB4q+uG7b9h1Lhp1ZWT7sJgntt6nSekmTfuHaAGKI86nsEUTvx2GPA1P
	61Jz0aBn7equAro0DOnfh0nAJPIl6likpUzC5wTh46l4/tX81eYvwjac
X-Gm-Gg: AZFdTZfWXX7ipij8qfxyfPMrlzloxm5N54SjMOOQEobJrzw6SEROUMQNyXaYf+VE/92
	BS9GRZcpf+Dc5Jbdt46/MWfcDF2TYy4NrQtQdfPJfx+ZRx4aa3D1I8pH9R6J2xqwAfB7+bLXzKK
	WjoR6JjK0wMOcDyX3jS1UWuRjANFhmpYAokN+YN9+Lmzd2TBdFcDlJxRpmw7uoKy0YvwxkIYy5j
	unioABu/yVDwoLCnNfzCbxgkw7ai4/fT3PzsqVSVQxMqlClYa6fUtOxpG+fRF9oyP0vDyZVbMq1
	ZGBikTB+VPZOL7AkmAO0BCAACdqgKbHybU4NTYdVxRCPte2mfsd0yuKnXAm4te3IzLm00UldnnI
	1ng5fk/olgJGQMznsGXUwYeFifkxBexEcFGosj8czd0kQ/OH6AzPwA1zgoQJt4HQb2jMdIzVL6t
	u0EMyShNackDJXN06/UevlQecfzcypJCRSdrQ0wUbtS9gWK/HWNFPESict46EK0T70iG3aTO5Hg
	9tHTKBI+Y/po++keK3ycut3DCPTaTe0NG3D0IGjybpkk3XFSQW/HztpcXAe7YAAe1W7Nls3LLqS
	cItqHWPXSTaBOLPc/Im6nqG035y24bRO96fSBAKd1T0FNUAQ30wLAlGXfNHiv1jByREGwU3gYnD
	AUHSCKNzE4hqH+hIy3UORzA==
X-Received: by 2002:a17:902:db0a:b0:2f7:2ec8:a78f with SMTP id d9443c01a7336-2f7722fee7fmr183142595ad.48.1798619070718;
        Wed, 30 Dec 2026 00:24:30 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:30 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 03/12] iio: accel: bmi088: clean up runtime PM on probe failure
Date: Wed, 30 Dec 2026 16:23:24 +0800
Message-ID: <20261230082334.1664618-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The driver enables runtime PM and autosuspend before registering the IIO
device, but if iio_device_register() fails it returns without disabling
them.  This leaves the device in an inconsistent runtime PM state after a
failed probe.

Add an error path that disables autosuspend and runtime PM before
returning the registration error.

Fixes: c19ae6be7555a ("iio: accel: Add support for the Bosch-Sensortec BMI088")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index c7da90af0d2d..995eaba4784a 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -580,9 +580,16 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
 	pm_runtime_put(dev);
 
 	ret = iio_device_register(indio_dev);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "Unable to register iio device\n");
+		goto err_pm_cleanup;
+	}
 
+	return 0;
+
+err_pm_cleanup:
+	pm_runtime_dont_use_autosuspend(dev);
+	pm_runtime_disable(dev);
 	return ret;
 }
 EXPORT_SYMBOL_NS_GPL(bmi088_accel_core_probe, "IIO_BMI088");
-- 
2.56.1

