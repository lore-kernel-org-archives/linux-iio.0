Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938142;
	b=RaN5ObD/Lt9GT17cCF0JgJeS1D4TuO+Z3wKYxaleNt6v0FTcGRY7c1Nxv1MaLbM48teC
	 KDadIUKX+QMbgE9Dm3PO24h0UuPIbP+KfPI1lYpyL0KJNL/ecHboaVDSwAbyhm6I7JygD
	 S08JlqZclfJbkODbcr0pUvuI6H5dqLEAxueAMkvbiO0NQu7V9d3qCwjK5rdoNZc6kPg8C
	 jaGnISCJz+v342/9wB51IxXJluuzLeGqP0MioV4AcSHGntLm2oJ6sn8e0gGoaqMHCaScM
	 kcjcr43kE6L+qwaw8K4bLU0LRfdJe86NIFs0pbrbSa4Bz+H+xvo7dDr9EbS15dl0jMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EutxpD3Du8k7CNE8kgdsrtCt16Ig3Hre4YmNmVy+BWk=;
	b=Ary4C/QdokPyR1MsY+RfCu846wuIj1O+Le2AT1h9NdXR3eqi7VvBfgOJOLxTcGn0XyBN
	 Q4LjHiRHiO2/8ve7GSoZYAZjWPNvSru2yIqPLeWaZIFDX3UxkUYhOzHzaz/N/2k7BkiYd
	 focIyQJ/j2n6vRJMzw/uaxLQoZBjFl8OiXCujEddErdwj1jLi0TiETyWeCh7iYoSvr93l
	 o7g3/GPAxdTwj6hn4Sb0BB3/96QbyZqdSdA6c8u+0US83mZLC6BiAhUqwwRQ1PesWvuab
	 H2GE4MGV/xJER0Y/iFbmYf8o+wvEasfDS4LCM4VtZEVrtrzO8ikcznCB/22OA4VwZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUJtxoJ+;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCEC606A334
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCEC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUJtxoJ+
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so50610b3a.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938141; x=1797542941; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EutxpD3Du8k7CNE8kgdsrtCt16Ig3Hre4YmNmVy+BWk=;
        b=FUJtxoJ+jQXyOqhx/E5aM18tu/mEQRVHnxV19B0vUCp156017CbBz40e7wIRkxScS9
         peN7QgsztMVL3QpN701SPv3+Kf6Cd4Cb2BPN8hkBf/5Z4FrSb/m+R8m3gjoPD55PGao5
         KsZf9hi9OzRT5UeFxtTAMM9cC+THb6pbILIjssFczoxIAyjNma4NXD8JuShhEzMQv2CI
         hA/c4iXfIVJqAdLvktcUeDTF/Vqfm65zD7Iy2avSj4h15QklCReOEm617s+y8rWOTxzb
         4cPBcozjI9o5tfg+IpruGffUW9UncunOU0nL6NKduekLiY7Af7BfVvWz6CljQNE67pDv
         ru+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938141; x=1797542941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EutxpD3Du8k7CNE8kgdsrtCt16Ig3Hre4YmNmVy+BWk=;
        b=2T1lALPa9XLZkJZNTCBiBhPDJTYRqzDdwdyOZmo8qM0rW20uOy60aekOPBWBRQlwMe
         WVsGuC0bPSWh3FFxZjFTAH1DJyd6If5sQCtFWbdL75O/4N/DGloS/jxrvOjpujVp4/p7
         23bJ2phWfskiY8qp7jlDrSC65iKNfVxFkivstwDGKwU5NWEqkyutL5L1+xpgODf/zlgO
         kcKzk6s1uyrBasoWsHjUViITc5C51qIPZHdSCPJ7dO1yNlFd00PPFo07nYjlR7kxb1pW
         EqLgYAXWZSpUeEZSNP8Ad9pcWX8/HHvraRHLo7HufiisEm9fPqvFikUJyoCk01oOykjX
         9L9A==
X-Forwarded-Encrypted: i=1; AL+hErFIgewnYR5kUgVCKDlI7a8tA8in1R04XO8YyJzReZKXQemgCl3QFGlYPq3sFH3s6NuO1IBUjjU+ACI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEduEpUExrgfPhiA37xO6cZYpuyN23LU5J99fhBd7xsYox0cs1X
	uegFuFct32RlHxTJABf1dt5RYinVtopf5TkBv85hfMsm2AcHuOWT4fsy
X-Gm-Gg: AZFdTZehO+LkTRdqLGRA6GUVt58ku/eSGoh5lvzYdQrqpEY5/0VeL/mtmFbybXh1ItE
	Za6I1A9zxsyaS77kLNojyhXMsc8z3MaUDDOJWUBezfaeGE08+rdBqFWBfUbpWc3tv29kRl6TbO7
	xBo1SEKSal3yb8rtnZP3XjfX7NvyP8x1b3L9vSR9/nlReZrkwydA8RlyZ391qCUUBX/deD53z/G
	3zrfref11+/5fYoEl98/AbNO8D80zAw5dNw96gM/0+8XDag8rCnMz4AktotIJ+u0E3sDgWJKo4H
	Sr4btWduzb6NtOzkfDAH0rx09v6Tk7o4JArxd3mfAZ/bPGaQJsodz9RFnj/lNZZCOC9fOgQlSr9
	B32qfZnOD6UN922ZvLdyVnn0TVG9knQmEqwSefnhiqTiBdzjcKwTpXwHK1KelJAxoDgUVANM/Ov
	jSIxMd4XuHWQIL7x9187E0e0rHIQu7FlGbdYChLPDJ8YzoqlW6tcgRq8VDmDIZijqj/vJQ/uEkC
	IqglsdC4vhBNNRI93fGx1KkIS34x2H+Ms0M+Y6empQ1mjErTvLDorvdbWhGk0w+/lUqmiM9XgvS
	/uTUOhIvjnoC2yYjM7rPuGefT310RFHTltl2vdVFZF95QrqwXvC1JJdXfXh/nYb/PIWexxxZX8v
	kqELr07jc9vITcyystmNfbDLedCAQSH8=
X-Received: by 2002:a17:90b:57e7:b0:3ad:1da4:2ddf with SMTP id 98e67ed59e1d1-3b8ba864942mr263157a91.51.1796938141321;
        Thu, 10 Dec 2026 13:29:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm1451615ad.54.2026.12.10.13.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:29:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 21:28:23 +0000
Subject: [PATCH v3 6/6] iio: potentiometer: max5481: Use
 spi_get_device_match_data()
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
Message-Id: <20261210-b4-max5481-cleanups-v1-6-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.16.0

Replace device_get_match_data() and the spi_device_id fallback lookup
with spi_get_device_match_data(), returning -ENODATA if no match data is
found. This prevents a NULL pointer dereference when the device is
instantiated purely via firmware nodes without a matching spi_device_id.

Drop th unused <linux/property.h> include.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index b9f62f71a..c8cdd8783 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -15,7 +15,6 @@
 #include <linux/mod_devicetable.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
-#include <linux/property.h>
 #include <linux/spi/spi.h>
 #include <linux/types.h>
 
@@ -151,7 +150,6 @@ static int max5481_probe(struct spi_device *spi)
 {
 	struct iio_dev *indio_dev;
 	struct max5481_data *data;
-	const struct spi_device_id *id = spi_get_device_id(spi);
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(&spi->dev, sizeof(*data));
@@ -166,9 +164,9 @@ static int max5481_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	data->cfg = device_get_match_data(&spi->dev);
+	data->cfg = spi_get_device_match_data(spi);
 	if (!data->cfg)
-		data->cfg = (const struct max5481_cfg *)id->driver_data;
+		return -ENODATA;
 
 	indio_dev->name = data->cfg->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;

-- 
2.53.0

