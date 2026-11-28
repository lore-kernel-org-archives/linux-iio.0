Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891235;
	b=W5LrlRMVZCVA1h+xe1+Tm9s+JoMKMNnrv45vM4tHHMDursDLTp3a3FcMky9stD9KJvjo
	 EBDU/GNWK8szwy/QnC6K8GY/F9XUcA+qrPl+tsgpzrRcP0Tjf/FpDERGp0dtiaKOE0RQT
	 eWqiBMFI+TPmRMEInZqS1ZjLuMFJA8KwQilIsIByAnbkLC4LY9xuj34ztFj7PIwcm6lO+
	 hgl43tuQpAM7ToM3E9RGIDPZikSKbWQRX1r3d43JVqWflP2In0Fi9nQwdKVmO/qR5QZRV
	 nBi0Eodaspd9QDlO03MKMk+53Kk694ARyRpsW0IqXN3ATiiASDkokWhYtIvtH8mq+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qd9mc1/fMTwluXCIaAoQWi/F6UqRMRUU4ygZDKruOEI=;
	b=DtKWd+tQaD8ClVNisrjLxKbNqQIfQi4/t6siu79cVrmPztaGRSIj6heiXRyvgDWyA5Qz
	 gc78CqqsHadEWyQxqmm1Ch8fblNF10F5uku04ciU4OuuPnKlsgXRUh0ueNUTZ7zFoZJbT
	 hbC42O1UbmU6jDpiGKRYkwMVFK7B/n1aaV6Nsdg1lfIg6uGBHKWjGQepkdprHyVlmYQiO
	 dtfTNtdNdKsCqqScbL7WzkUx5JMUL3gl1rQPsNHZEMFxSuf3mSof22t5ntJTmm8aj31rW
	 O7lm4U+7Ar0FAQRX3ZCAzAdOp70SCtaFkSUQS0Vx4bE96p79O7LK0flofcIBe4uIJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cQ/+gPbp";
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B00606A325
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 18:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B00606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQ/+gPbp
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae6a0ffb55so85573191fa.2
        for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 10:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891233; x=1796496033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qd9mc1/fMTwluXCIaAoQWi/F6UqRMRUU4ygZDKruOEI=;
        b=cQ/+gPbpxLjVtQJ3WCa3ngG9oqnsnpGSMsSpgg9nJkeFnA4kIJ3YBCOdYa3qIkrCTl
         ig9pr2U6IfUsu63Dj36sDe7hcly+2C1Sj+3nRs1so5fGamDcaAcYbCgGfK+QY2SIzXnN
         KUPORCq/PqMVswmwncncY6ekGd56pe6IsUhCQYOJbZD5yCAwwU31xSbk7Hv2/0v7PYqc
         95g3ApdQFSwVW1VfxOD53hqXote931jEeEZAd1SYv8+WrsnDUHAPq5u/Uz53iZyTA1ID
         G6XAceROjIN5B1KAKC4SKQs9mlJ5O3QZ3uljaXqC3MUdR0Re4NLCQQ+X1w3VS9HGxg62
         W7/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891233; x=1796496033;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qd9mc1/fMTwluXCIaAoQWi/F6UqRMRUU4ygZDKruOEI=;
        b=qfgjhLQbMBxUrA5KWRI4VCNWaSws2Wza4Z5x3nlRH+kBEr2AKfTOSu0qRxB8XqYbBY
         8nh/DpedaYvV9p4RkEhb8cEvW53JFkIeBuG+hERspuIkJUZ1yxuQbr0kGkLWu6JVULxB
         iD1hIPgNRz/64o6KOqE44Fz1MPAajTYjjo3OACZCrsKLxz1xDS5G5x7huMlEY0hBlANl
         1Jy43e5DvuPsVfOudfj9+2nS8jZf6KX2CuUMACHJLRYIz3iYwkLTIxmN12J8PrXm49AY
         XuP1n63fdgAQbBcYV62QBXLRSmLyBO1BBGpj4JaqZ9pPUD9f/TaPrSFt78rdgjM5EVk1
         /lVw==
X-Forwarded-Encrypted: i=1; AL+hErFp9C2Q+pHmT7FHwVJvgv6CFEok293cTwJDMbB9QHkCzneBfsTeqsjIbEXg1YAa4BrisQWAInzab+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z96mUYv1K8fBm75/veGXxAy8vBUMGeso6XHHA6++N+a+nLTAr+V
	0biniJTQA4Fnz7QILYVu5HTeIDqJReKmnT8oxeImQarN38TRXFmYg7MG
X-Gm-Gg: AZFdTZe0DaKWHZV/jMAbBInUDGtMUTS8sqykQgLxEE0DA9Gk9wk8Lc3LPdOh8fwfy4Z
	Yr4NbuCC10lguo65NWV7i5vRuCPoRUvz7JKVDDCBmeCSKkahb4oFRa9kPpfXP5MtOLbRmsEcmQZ
	JXk3i5hqqfOk8NYbNgJ1DOA1px/ioS9+ikJQvk99pWNjgv65atbF4RGMIE8VApMF15qBfDJt7gG
	q4vYDz9fi+HXOJvDrNcjDS79DlbqecgR239+8dURTEC/A6BcSs0hofwlDJWzNE/0EErzh0EbgRE
	HO667J6o66rQn51uzG5fXDVgJ/AQsIrshAZ2wkrUCXrbapN3JX2ZCDg/OHvHFZnXOYlu1u/q5uE
	qs/aNkyYBYZhXK3ygH6FZTjCw2ZVkkpY5jCA6d5zn5SaJrgWFdyj1fyIYH9ZJs1XxbhAcG5DInJ
	GirYTndNgJhbqakhriENmLManwc4T0SoSWMRQw61RZF0YCcS3wcryuWc3Cq7OC+pvyAAnJbo9TA
	iumTplZJPuW1+0XcoAd7xSvPXZLej+rQqSD4WFFUWpdHC5ObNh5tKB4WLMcMzrDbuRbcOXL9H9O
	WyME1DuneQYVyerap6W12slGA7kFZeLyeFn/MYljfEUnftFifawtUwS9Gy5NwAn6z3auLe+Lfml
	0mWrCTbXA5uZEcOMgj9t2CQ5xJNiUK8hcAaaHaA==
X-Received: by 2002:a05:6512:401e:b0:5c3:3aba:ef1f with SMTP id 2adb3069b0e04-5c33abaf0c3mr2128742e87.48.1795891232864;
        Sat, 28 Nov 2026 10:40:32 -0800 (PST)
Received: from yantra.. (nekmmqv0jakeqhog8zq-1.v6.elisa-laajakaista.fi. [2001:99a:d7d:c300:c335:912f:e4f2:ad86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm7007006e87.20.2026.11.28.10.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:40:32 -0800 (PST)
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
	Rupesh Majhi <zoone.rupert@gmail.com>
Subject: [PATCH v2 6/6] iio: pressure: dps310: add debugfs register access
Date: Sat, 28 Nov 2026 20:40:25 +0200
Message-ID: <20261128184025.87548-7-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128184025.87548-1-zoone.rupert@gmail.com>
References: <20261128184025.87548-1-zoone.rupert@gmail.com>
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

Expose the registers through direct_reg_access with the core regmap
helper, so the configuration and status registers can be looked at
through the driver's regmap instead of around it on the bus.

The access is not serialised with the driver beyond the regmap lock.
Reading INT_STS or a result register clears what the driver waits for,
as it would on the bus.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/pressure/dps310.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 74d4111b5e29..e23cb8b5194f 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -1557,6 +1557,7 @@ static const struct iio_info dps310_info = {
 	.write_raw = dps310_write_raw,
 	.hwfifo_set_watermark = dps310_hwfifo_set_watermark,
 	.hwfifo_flush_to_buffer = dps310_hwfifo_flush,
+	.debugfs_reg_access = iio_debugfs_reg_access_regmap,
 };
 
 static int dps310_probe(struct i2c_client *client)
-- 
2.43.0

