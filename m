Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888247;
	b=I6HAT+ZWpfFMCdC6VoRh5Lb7jnHsm5cYnw9qaqIQXdc/798ZS2n1LGgf+TB+IPVI+vDy
	 9G5EoEWSPEyeghwALOoP5Mg3Jaemf4GtHYU+GRmp4dQVtocjBVmTU3ZofWXx+eI5xae6p
	 LTuJfRh+66ZhsaMfkhCmsZaovoxqi0yB26CKpL+tSuLvWUgmjpyytbUHwjkuWvPesTTMa
	 Q9teF8STcGRk3lkYpCZAKINYdCkiCeWDVdtWRiTq2qG19Fgi3lYgzvp6JvBmuRKE24i5m
	 as0KSdwKBzMc6wzCrM9oi3zUfDA8n/65nzWnx9pkIa0hEtwQvjJY67KI2CGT5eRhbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=GjX81w4D54ReVihFhxLxTXj/GyyhpCCuH6ga4rfFDDE=;
	b=aKTIeTDanQX1jpQp6anCSzdLfUJbnMx/Q7hgt4n5CpL6sYYREGjww7GyXnxj87XqIEQK
	 ZuInnsGrnV4rHR5iZr86GpZ5zzWvWDbZkyTLMpf7ByvaZ44S1qirY6JblwuQiCsfaReA1
	 1GdrX/4nrh7gfEJbIaeo2amEIW35gHWpq15uV70zBASwm/ICpbWefgOj+JVwvcPuV2+SV
	 tnGdV4Syy6sfKG2npUd+jyD2eZxJwNPXsoim3gvg2uCehV/I373FmOsL21IBlaHpZjztH
	 jRjQBtNuo1yXyt0F36No3UMwr2hLbGeCTO+FJpPy/IjZmItrmnlovO9813MHPw+qqtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WB8er+Du;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1CE606A32D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WB8er+Du
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f01f296937so16726905ad.3
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888247; x=1797493047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjX81w4D54ReVihFhxLxTXj/GyyhpCCuH6ga4rfFDDE=;
        b=WB8er+DuL2c8ovgcEUOAp8Aum1xgV6NMsxR7hY5B1HUptHzHusvAHG+XmgtgXQqxp9
         37oh6bqp/A5QQeSlCEK1iyj+xGGg7SkmFHETe3HYQgh/S7cFTb29wsJDM1UEmNGSPiVg
         yYUNSiJwwi7nBJRhgS4SpjGt97gn0yOJn6POiFXRPVc42vRji3TlZRnOFiCmaTwUZ5dZ
         LJmsa1A1H1drLnc1crS+RZl5T+e1JtEyzQpknMa9aRM8HAFF4bm0VgQ1g0yIdfF+ZGBB
         N9vhybOO+Vlq24RRve1LiOhmp9EyAKjOLAHMsrjg15qKPEtf6Fmf9Os/JRXfDM98hjqS
         BXzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888247; x=1797493047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GjX81w4D54ReVihFhxLxTXj/GyyhpCCuH6ga4rfFDDE=;
        b=xgBgLGllNAI6lasAflR56WpqsD3Rclb9bo4MhMVkpxXB1KczDKTyGaaoIebpUZmdHS
         enaYn/Kg77hC3+qsAXThuK3zTyaD4vvEKVMee+FreLumQUge1Fu2+FMZ1a3d8nFMQ0PX
         7cwS6D/zjCf9BxjSTKKmjYrpTUCRl8FToZQBrk/9nAYBVngSn+KjBs+mhi0z3ed0dFCj
         eA44l3eDYEe2hwW56O47prExnqF5WO1icilOzFWMD+PQB/eXmbdpzlYPHTdOccPpWqmi
         bO9HDeTi7nLL4Mt8QIr65aEPFXTj5sIR5WA/axwZHgymnC8y2diiX/rJ7AiM8awwHAgs
         jBIw==
X-Gm-Message-State: AB4q+uHCGL+YQPDM7G4bPIn50VGjDMcB3HDVqvFx9aEMZdGsFP3tY9cJ
	03lcT/7ceVUhk2ep76lju0RfU1Eum8+bASO86dRWFwl9YWsno7I5klGA
X-Gm-Gg: AZFdTZfM0LPSVywL1oGOETgRnVclP/BURATgIgGwPecRjrK3kyvNt/Ct4EvbaX4pexg
	IwXZkTR29LITuzyKkodUMJGOlaVHg/gMlj1stAkiMlSTSIrpzIK5pxHFNmim+k0MbhnvuKlaXF6
	WWeYsKV2zXiG2n2vkoxuE+vTmfJgyjinUdUNaon7PkyFGV8jkpiCGIlTlYgAHolBQ9zBpQJbE+0
	xQfbdL1KxtEFTnKnymSvtAM0J3Gh0ze16GxyqSnKu5tCzmLc0kVVBcUTP3BO9aUZYQvElfk8C75
	/2Y3tMkKIEBpeF68O3ibjQG9eKLNo1J0MBKur+0ysyfcoEAl1Bbt4rEu0N9OVzqtf7UZ53EIrd+
	O5Qi5LlBW2Sp6NFPR785xGA63CGY3XcmjgyXV7b1Bxt7KuhkXoV25tUuLw5gpz5FPQmkGBkhXFs
	x2IiX0RUJTRkMNXQc8fKnhR7wI9DZtPa6A6RFP3GxUI+zSWFrIcgCem/X6s9bY6XGNEqV6NY4uf
	p2xPVz86o4UjgaQ8Jxtk0BCpRvzfvaynE7Ae1BNaywwUfPpiupF/FbfeLDlwjEr1xjNencF8gK/
	xLSrKB6fxQt0L2PslCdJqW1/0vHV6NXkT4xet7gTYJKv5vSg3teHYKV/arZ5Paa86y+Vbcu8ZKX
	7sfOYpf2JdQHvMRwxIv2LHlTELPhQ/q82AxT44eNp7Py7rJDXEuKM
X-Received: by 2002:a17:903:4b07:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f42c42f4ffmr47445635ad.9.1796888246654;
        Wed, 09 Dec 2026 23:37:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm33747405ad.6.2026.12.09.23.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:37:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 07:37:13 +0000
Subject: [PATCH v2 1/4] iio: potentiometer: max5481: Protect DMA buffer
 with a mutex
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
Message-Id: <20261210-b4-max5481-cleanups-v2-1-a36d00cadf7a@gmail.com>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

max5481_write_cmd() modifies the DMA-aligned buffer data->msg and
submits an SPI transfer without any serialization. Concurrent sysfs
writes to out_resistance0_raw can corrupt the transmitted SPI frame.

Add a mutex in struct max5481_data initialized via devm_mutex_init()
and serialize max5481_write_cmd() using guard(mutex).

Fixes: df1fd2de118e ("iio: max5481: Add support for Maxim digital potentiometers")
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index ec1b7bdc7..74698828e 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -9,7 +9,9 @@
 
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
+#include <linux/cleanup.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
 
@@ -42,6 +44,8 @@ static const struct max5481_cfg max5481_cfg[] = {
 
 struct max5481_data {
 	struct spi_device *spi;
+	/* Protects SPI transfer buffer msg */
+	struct mutex lock;
 	const struct max5481_cfg *cfg;
 	u8 msg[3] __aligned(IIO_DMA_MINALIGN);
 };
@@ -63,6 +67,8 @@ static int max5481_write_cmd(struct max5481_data *data, u8 cmd, u16 val)
 {
 	struct spi_device *spi = data->spi;
 
+	guard(mutex)(&data->lock);
+
 	data->msg[0] = cmd;
 
 	switch (cmd) {
@@ -144,6 +150,10 @@ static int max5481_probe(struct spi_device *spi)
 
 	data->spi = spi;
 
+	ret = devm_mutex_init(&spi->dev, &data->lock);
+	if (ret)
+		return ret;
+
 	data->cfg = device_get_match_data(&spi->dev);
 	if (!data->cfg)
 		data->cfg = &max5481_cfg[id->driver_data];

-- 
2.53.0

