Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248922;
	b=pMu0DhFT+SxoTXiAQsVzjMVNhdWq+vNP/EePzdYxbNYLNPaeatyTuJ6l1CEvHsSl3T/R
	 swawff+DttVJXkSmqTPzm33mtKfYiRReENRxvWOG2nMNHlrRpaOkOTNXRbKREmz3qHPY4
	 1sDQzOAcKM97FB3CoIY6vAMcck7K9V5vDB3mpPU5YBZEdTLFZzt0kAQKRW3s38M8EjkTn
	 V1J7AtDR7vpMpSgooXXBol92u7grv1C1FMJqD9/nUrwxu7fAJstz3Rrsb/dEzKgjBz6F0
	 Tv0//DdvE1KEEKOp3Fy57brVEjTdpF1UbCsYNGXRD1/gMa3j8WofYYLaXctq5N9LimA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Imk7IW50kAr2AkTCN/xzsIftxYEa3RnUtPBStrrlaZ4=;
	b=TTElDuOkxRviVeAh6/4HPucuLSxM5sMkLuJpo9ANzWywXcIz54Pylz7karI5QYtOWjAe
	 ZW4+iLkJIAGcviCinViuEzkOQW87CMVeASOJMipHevHVWdGQbfhxswEmAWGncFnD7DpbA
	 ChjIRldgxe85MS6DwSgP806X4V6Xj2uGD6Ud7OoVrB8PABGExsboqWbztEkQnyGO8Cp2m
	 iLNKe7qkS5U6QuHZ3eFPg2tHEmmgDGD/Hr5Qn/wquEpqkygzc6U1ssTF4lbdl7C5rmC6Q
	 XVOARE3XYOgkAPsChU/ZTGk+X1fvbx2vGE4XPPVFT/lIIiDTNZkazu1FuwyHLsyrzlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eBGj4j;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB47606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 11:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eBGj4j
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f046b0adc0so19071435ad.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 03:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248921; x=1797853721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Imk7IW50kAr2AkTCN/xzsIftxYEa3RnUtPBStrrlaZ4=;
        b=R9eBGj4jBs1dqrjYCAmIgFUJJnlmR/qhRt2Aw/Mz9x+Sn8lL8I5SnV/NGfBaJXxpX3
         R2vTAXV8DywBUZShQX5wULfjqa/U1i+xiUPVZa9fHr8FXaGd+c7rg8yCkoNda93b4jTL
         Lhip2FC1BI9+8pQ5UkN0o9jkvtuTkcnt/gnuc4h3rG3oE7CCLgQy9Q7PSyBWKtHbu5c+
         8uryxe12Ju3fi/B3xB/mnV2sJh/DWk/TmPSWJAxceSsN9RG4COeW0jLKS0RG+OIrhueA
         W/iqKY7dQMooweH6I+gJRLR0+nAKlw+BXC56cyKE0P+lfzO5T6xY/74zymgbeINSAkFX
         8Lcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248921; x=1797853721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Imk7IW50kAr2AkTCN/xzsIftxYEa3RnUtPBStrrlaZ4=;
        b=eKV2sPwbNq6OYbuqHvNyUH0QtopU1/+NCB3WbujWx8l8dy7jOHcOj0iLnZz8mSstcG
         hRIPwLM3D+HyEit1hnSWCFfzFMplV/yjzHXbc8pINzr8uY1vQnv4/t/3qiRUpkoXJ0PP
         W9CuHXN6JfofgQakrMFazANFuc8H/CAhcLCtcesMNkyb0kKIcjSOzSsJ62iTEQ2grgWM
         aINDUwK4nPwJuo5D+H1eLZwYDZKEUEyb9XpGW1CceNNGysKOl04dVkGU+QOrVcPZwTz4
         q3Mo2VyZsfrm/m+FXy9/0Hs3xFpWWeGrQaMt45Ptdw5PRLo1LWfSwqQHwSREKHuPABx2
         gGMQ==
X-Gm-Message-State: AB4q+uGUNDf0vuhrUazVG6A6bWJw0S8ZZjl3fJe+G50TXvl1kKOkWc4m
	aogLsh4UZWcgJdfeZcj5Pp9SqgXK86rh7B8y2fLcDYeC3OyIHb7rU3gQXpnWM4E=
X-Gm-Gg: AZFdTZfSyzB749FmfDdMwGEnYI4NdF7I8MVivGdAA2bzJGjI7LSwEj5gW15G9+DZv5Q
	H/gBjfXD0hhj726+woz5zH4+W2RfdWhbfEtiIaF2M3ARYsM/EL/IV95fpgq+rXEdGcWp5Vof9Fh
	bwd4AgrDZsi1Tc1WlExFBnt7iELmUYypl85GcWi5foiNhXQMC+nIneUbEyAuJCAPWeNAmArYNyl
	pykB/mLqj4BUpi1lWwKeeL2Y165++yv8yFSbGFDCarXxUIEIwkz2vSqOgLVZP66gYqR1TfWbJna
	eGTmXQ1SIrI/A2uBR6PEMZFUTz51UVo5GlHmHAg+Lz2f9hrOPZW/wLYogxtYui5vpQX8Ca2peUs
	4bIXYN2VC/HzHm0DTcSBUmoRRQX+5dZk/bxzMoo42h7hG8k45T2tdyJPcK/eDWr2coEr4GaaCrW
	XgrBk5lAQ8RVIFeLfWQ7ucJy4FkvNqANM1F16MVxWxekGWL+HGwPfhzGnKqoITW0k7hotlGTOnj
	6oh+cxVIGyaiCZbyGjfaCkI6M0ISh1iZW2d1Hvtc2m02XqSbLxBbRid5DavLFQDzdENdUP33I/1
	i6S/+DbjiPEM0Aqx5zrtYdtCj4JiKqb/IWN5A13FUA4twFQEirf/6W81Qq7NTuq7t5Xs
X-Received: by 2002:a17:90b:4b8f:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b8e071cc76mr4573642a91.50.1797248921399;
        Mon, 14 Dec 2026 03:48:41 -0800 (PST)
Received: from localhost.localdomain ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm3099230b3a.29.2026.12.14.03.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:48:40 -0800 (PST)
From: Nikhil Gautam <nikhilgtr@gmail.com>
To: linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	Nikhil Gautam <nikhilgtr@gmail.com>
Subject: [PATCH] iio: chemical: ccs811: Restrict data-ready trigger to own device
Date: Mon, 14 Dec 2026 17:18:29 +0530
Message-Id: <20261214114829.20358-1-nikhilgtr@gmail.com>
X-Mailer: git-send-email 2.39.5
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

The CCS811 data-ready trigger is driven by the sensor's nINT line, and
its set_trigger_state() callback reprograms the MEAS_MODE register of
the sensor. Nothing prevents another IIO device from attaching to this
trigger, in which case set_trigger_state() is called without the
CCS811 device being in buffered mode, so the MEAS_MODE read-modify-write
is not serialised against direct mode accesses of the CCS811 itself.

The data-ready interrupt is also only useful to the CCS811, as nINT is
only released when ALG_RESULT_DATA is read, which is done by the CCS811
trigger handler.

Set .validate_device to iio_trigger_validate_own_device so that only the
CCS811 IIO device can use its data-ready trigger.

Fixes: f1f065d7ac30 ("iio: chemical: ccs811: Add support for data ready trigger")
Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
---
 drivers/iio/chemical/ccs811.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/chemical/ccs811.c b/drivers/iio/chemical/ccs811.c
index c6e367ac3517..9c3799304a8b 100644
--- a/drivers/iio/chemical/ccs811.c
+++ b/drivers/iio/chemical/ccs811.c
@@ -461,6 +461,7 @@ static int ccs811_set_trigger_state(struct iio_trigger *trig,
 
 static const struct iio_trigger_ops ccs811_trigger_ops = {
 	.set_trigger_state = ccs811_set_trigger_state,
+	.validate_device = iio_trigger_validate_own_device,
 };
 
 static irqreturn_t ccs811_trigger_handler(int irq, void *p)
-- 
2.39.5

