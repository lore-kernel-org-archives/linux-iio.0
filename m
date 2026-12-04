Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407875;
	b=e7FgwElIdErmKszV//FVMpNr1muUSa7EoCADCimE/NkkfPqV0NMoq9cWO2yzaJ8goQL5
	 WRVlq2SJUC/aWS64nEv3ESmlU4jUPehbmPV69yl4KMB4qlNpdz5Vt/9RC463z49gpfYc8
	 i8j+0XxT1nCQ5Ui33C5/ZpfrxNXSNtm9sLxIfJHucGwOURsuQ9kfM4LIMwpZkrNl6xS2v
	 gnas75YuwuNlJhqH7erhfMiO/KK726tYNFByuJh5z3SK+LJ5OwcIHiGbRIg7VOGA2gIps
	 WNLHYYCuuDhqEM+jsm88tisQl6RJKGH95fZbHQpFWtGV51Dd3zEPHHjsA2mJlAv18LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
	b=WFUxl1m1yQwzU7IkCU5YZoJLDHm4KY4iXig8um5bns7S/8lZK6TkmWEaSIXc+5EuiLWx
	 aYqcRad93W72blYm/3T0XRX3nzOsEn5CeezFWRs3V22JBbceRYZKvmDgHkFfGgsWLSRFz
	 YwnyanqvRY5kJxYLHKKVNOdaWPzWQRZX/8o8aBJk1orMTCsv6Gg0p9dzOYlMFzg3oCflM
	 h+V1Ijit8tWI7WzukeWTm0xVfNHVmodiFi7fJj1oR6oazDtR4zILy74lSSgkdkdymPqCY
	 /f6MEeODs5+flixQuqgxqS6hihIojMtDP3k+zTIrrz+l1Ve3udVau17NF0GiMGi22OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKzIulfl;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39729606A339
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 18:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39729606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKzIulfl
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c335ff461aso584106e87.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 10:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407873; x=1797012673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=JKzIulflrVOwE+ZcgV9r0actijmc+Qq4YBEaJEVTcbSnF4KY/J4ELVVr3y0bp4NU+7
         kiViDAMBwJ0i35WXKpL1WP3+poB+0PvDQabIBBtrMTiTZ3R7QHMUR29b3m6VdDAz8xGL
         LsfdE3km6y/iALcXeQcD3aSgsekvjeTYY/fhfOYcsT0GlOl9iIB76zKpk8lQA34yRcp/
         03CuLky/Y/P+dTfeNuVqoCzR01qUNw0NyTlenc+2iZHSNS17CO1rgM0U3NCVsGCN/ON4
         +8T+uk6ZRIFr7Sly8oLQ5MpW/xYMFcyL3G1Y6NIyn7DtmLb86hyWVPgCLfcTjRbZaFyI
         VHXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407873; x=1797012673;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=gel1LNOvlY2w5rBh668U8/sFhohowdIrbmRN7NVooiCrNguL1Fr9Jfhy+TBlKvP9vy
         3PO12EOE0IXXNgV8SDE64tsLPNZnanwlEwuEeHbQPorRnuA7ISIR+B7rswMrIPivuj92
         Zti7bD8aym/mVgdxM3I3/0MUI4T8AfR64rNUHcN9XTnVj3A42GZNUtj6FckAWVC1JBrl
         7q45HF87tDzk9JxaeY4KoRzusUQcE5RPJhbGhiWGM1tGsUfGyiQyGhRdRWWBHdPnXpCV
         aiHHe02z/HnX1a9pduMbv64825EBixCCP5UoCO0IaWMeKBb6zvuSAEGjkGITTGt69PWv
         ONiA==
X-Forwarded-Encrypted: i=1; AL+hErGx/uy2bJvlHJlMV5EVEbvLJMOCAaqFkPl0wOqkML0PNH945tzCxzHBCOnWlsecu5mI1zqJcEwSyLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AFwx1tX48/wPqZ+y0uIuIwt+o/x7lONycEJSlJgXqkqyjYuem
	yBlnS6e9Ovgyn5DGEplUhYe6upHTeN4JZph7os4dfHFrso4oVthdD1zH
X-Gm-Gg: AZFdTZd5rH6kqnvCmnOcR/DicM0HMO+B8fHwJNsGMN80bGmhP09VoRBtw68HrKafekh
	p9HR6p41UwlNuk7pGboBfCFZd92hb3b81MFn+G8FCZHjoSP/85jpo+JzmqhrSmT42gJ6OxZSA+x
	qOpUVTaEZuEwNVS4BgYFf0BbPxSWLFCTLLTY2BLonHReXYsxsjrvfEMV5twskif7gbflcxY7xir
	ogQjtVA9UliDVW20sVBLFECELjCY0sWvYkUja4FRTH/MoGo4VrgGnVL8R5BDjB5WuMM/YxbrLs1
	e49w7+iOhDB6KuMUdEVddBhRTlAf9wHBOb3uF/8w2udZgcEzJGTeB7SkQS0E5cW0MEnP56bivnn
	INQ9+jDwdKpuuMTB7AxM5dzxY55pGx9TSoCBDpGommW6wkEb9P95exwRJH7i9tZKwiDXBS9j/5G
	GHk5diFfPREJ/h/iuZ3ExvNoqZMIgeB6vh2e+ekQarWf89dzv6RxeJmd76hrwL7oTX3+vDm2ztv
	mCwb+70CaIobKarJQAY5LIMwq03UzCf5Gpx1rJ1drUMw1/7Th7v+C6mWEvDyCi5EnN4de4ReRdK
	GM55pXCBzbbCBnLNbe5/d2hVfNPtH6+M+lGxGDsPrRvRnbyV6a3l0INw5HlZS3PR35cgjgYwhyk
	w697LpTXUPBTVKWu1lAE=
X-Received: by 2002:a05:6512:159a:b0:5c1:4cc6:718f with SMTP id 2adb3069b0e04-5c3861b2eefmr659135e87.41.1796407873442;
        Fri, 04 Dec 2026 10:11:13 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa37a3sm790311e87.67.2026.12.04.10.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:11:13 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>
Cc: linux@analog.com,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v3 4/6] iio: accel: bma220: use iio_access_debugfs_regmap_reg()
Date: Fri,  4 Dec 2026 20:11:03 +0200
Message-ID: <20261204181105.150419-5-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204181105.150419-1-zoone.rupert@gmail.com>
References: <20261204181105.150419-1-zoone.rupert@gmail.com>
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

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Tested-by: Petre Rodan <petre.rodan@subdimension.ro>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/bma220_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..4c595177688a 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -369,21 +369,11 @@ static int bma220_read_avail(struct iio_dev *indio_dev,
 	}
 }
 
-static int bma220_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			     unsigned int writeval, unsigned int *readval)
-{
-	struct bma220_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info bma220_info = {
 	.read_raw		= bma220_read_raw,
 	.write_raw		= bma220_write_raw,
 	.read_avail		= bma220_read_avail,
-	.debugfs_reg_access	= &bma220_reg_access,
+	.debugfs_reg_access	= iio_access_debugfs_regmap_reg,
 };
 
 static int bma220_reset(struct bma220_data *data, bool up)
-- 
2.43.0

