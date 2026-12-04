Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382663;
	b=fZWHDOyJOROibIPIU2XjVrwL1GMDUqcxq5WGVFHxm7dQuS1QqN1uuVNTKiCs8Z+S5BU0
	 AG7HBfQqvUlV5/V3Guuk3lMlQ+++US8cQOg5WPssew+Tgnj7qRePkyeez2JugsRQYTfUX
	 L9mYfoMvARQl/2MSwcSsWyyiFwO/pLPGgHAbmpBrX3puXccUwLnz6bLSLECRNefdNM7r1
	 knwC48RallgVlrJaa7Is/6BgkYD4DFWcdgDbDPxWRlgomDkwu7e7JSPFnnSz4qDKa+b09
	 P9uL7BhKszNrwq7OmXIh86K+QhQs9Yk2JkQacKsqpSwu1WO1snx9Y0wOsNlUNhVYfhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
	b=KhJPljrUE+jaiCqA3hvRN7XNstpexS+zfXvLeppySDS/757TxyoruHHLJ939qQCi2jTM
	 fzId1bc8Bfx2hu4Y8IH6ySOqoOcQK1bcOQMGRASz8Klay7bPy2C0A/+E8K3YJAQw/0Fh2
	 geT4PExxrpyGHdtIafr2KdCQSLgivmi11tzPEpnoGJCEKWz3enMn6wPljBphS0vmJayXV
	 cGVioOJ+30Q2LVb+6z1Kdh+XyShRbIc5cyeQ/p6AydN3F55PYKtcE/E8FS79gRlMwDWyA
	 xvgQaHzumiQO2+hDnf1HqN8qy1WzPAICyI305nPkXEud2ZzOksiRSZEhJMDQSwCN34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBI+a7Lb;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2AE606A332
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2AE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBI+a7Lb
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so1056986eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 03:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382662; x=1796987462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=GBI+a7Lb4p6GwvgGO/La1CUnIfZ7Fjj16sSC/z6pBMlIsdzK2aKbgzzc7QhdVa2IC6
         8W+N7qRs+7FKbDJcjitJsm3iEnNnIwiPtUy/G/XxVKA5KzQacdBQM4QOGWwguXuRBH6/
         130ViE4kd+Y3ZgjN/hHJD/Zvu2pLxnC4Eoh8fq2sjVlgbPWtSA6haDvwyb1f1nHqAEik
         pViqpg9hDuzTWXLDx2L9rVvjWPktt9npR3SdGjuK9K0DQmOVxN0YHqD1ZwnTUpoVzq0c
         fyNYW6TX0yVpZKu6Rc+xJoVz2TuCpKTYMQ7CLsMEkk6pGAKg/5SXAOaUqa2MSNBPQu/O
         e2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382662; x=1796987462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=456ChJeCMVz9kkw/cTy8SurIDU8luN+oBSy9OrVhj6U=;
        b=jVfE6vwg3CJAatIqZnhPnuM0+cHzq4cvLKenc9oilPqfYJ6vMmeaP906Um40fI+gLQ
         hDN2a4ubSXGRY52+lNzKirMEWMz1vTFS0VSM4ZVwDWC5kH1qdHINaw4rhqYbxZ0msAsQ
         sHmBlPe+oGanFCR1kzs+CpqAMwV3SNppYI1mlC46magbxXDxPeY8JxhRbs5bcx3au7c9
         D/huS9b5PKtXMxyiN4aNiiWHuwoYukqqxnz9cFbr6qpjLsa3oHWjnfo5vmVlsqr4UWqh
         t7kYbsFwOblMAUSk8yVl3PSk0yAk8FqldW8vpl3Fsx/OF/Jq7WgSoyEFRkS9Fy1R9ybP
         sxTA==
X-Forwarded-Encrypted: i=1; AL+hErG1OOe0VonHtC9lN2Ipx856v2kg3QlP6j8IlcvOAcSD0Gi1UGuZSyR2YhCZ0bLnerh5zQodKAF/8ig=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jKS7SBivtWuQjgs6A2HzAS5jjpMJLjfdiKLRfCzHNkvh8EeND
	TAxOPXCNiuna6iYKmkzH+dQXrw9OQ/ggEcWBW7BRIx4SifipywiVTAOA
X-Gm-Gg: AZFdTZckl4/WAO3YoBalh/qI25p9kNnOAl9BFL2vw+bnrZN2GoByzpkO7I47KXo3bkt
	s6ylH5eGsmONjCfrc3BLidBQbVokAKXZDje2tq/WfNGigrkhW1cofPvlKBp3rqyOp8v93q98A0V
	JRTMoaBs9AUBvQ7k8L8EkPUEWH5XDIjWFAj9I4vRGTbPzrEA5vTOdrB70OVzHYMxVxyWTw4smoy
	3Sp7mZOGAFbzonYUEA53Ezm1pK7ne3XsRmrqb7P7tJfLINZV5ub6BHzF9SYiwiiXZX3rI6p9IpX
	0rY1wXw+mxD+dENa2R5ByvUh+AxMaf+3+qG9mxQZchlm91UzuO+2gb8hXdldg99CA7VEoDoPkvm
	AyFTjf7gen6VcwasiuEuL1U5dBSkdg79HUj8BOqN61tonwaR+VMt0O1fhdGZuddUdUu2drt9XmN
	sjZb67JjD6FeNPXXIq2F/LYc2+4ZoII1LK0qgealhbX76GJYotqtunHjej3lSzcpyJTTwDMpEJg
	MGZP+kOFnoB5zIgR4tIXflar/ZASKr6eDiICkpNxxeibG7LENO+X14k8RX4dZU0vi+zQXDaHh02
	0f9d8Yq5mRf3vXH87sbF6VEI4HUtxSRLewhQfDQnPpLtIN/DRbpuvkJY
X-Received: by 2002:a05:7301:4e45:b0:386:b494:8642 with SMTP id 5a478bee46e88-387520ebe2emr1527915eec.13.1796382661426;
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.56.181.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm7187808eec.23.2026.12.04.03.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:11:01 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-iio@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH] iio: adc: rockchip_saradc: disable vref on resume failure
Date: Fri,  4 Dec 2026 11:12:37 +0000
Message-ID: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In rockchip_saradc_resume(), info->vref is enabled before preparing and
enabling info->pclk and info->clk. If enabling either clock fails, the
error paths return without disabling info->vref, leaving its enable
count unbalanced.

Add an error unwind path to disable info->pclk (when enabling info->clk
fails) and info->vref, matching rockchip_saradc_suspend().

Fixes: 44d6f2ef94f9 ("iio: adc: add driver for Rockchip saradc")
Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---

Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
CONFIG_PM_SLEEP=y and CONFIG_PM=n; not tested on hardware.

 drivers/iio/adc/rockchip_saradc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/rockchip_saradc.c b/drivers/iio/adc/rockchip_saradc.c
index 5c45fae11890..f2f901017359 100644
--- a/drivers/iio/adc/rockchip_saradc.c
+++ b/drivers/iio/adc/rockchip_saradc.c
@@ -613,12 +613,18 @@ static int rockchip_saradc_resume(struct device *dev)
 
 	ret = clk_prepare_enable(info->pclk);
 	if (ret)
-		return ret;
+		goto err_disable_vref;
 
 	ret = clk_prepare_enable(info->clk);
 	if (ret)
-		clk_disable_unprepare(info->pclk);
+		goto err_disable_pclk;
+
+	return 0;
 
+err_disable_pclk:
+	clk_disable_unprepare(info->pclk);
+err_disable_vref:
+	regulator_disable(info->vref);
 	return ret;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.windows.2

