Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891232;
	b=hk1+TVh1liR/1j7p0G631R1x1OgEpbNbC6VAuHH1EUDIl76oinJUB1ZiBO0AB+9Zd9cM
	 Ugk0sOOUJbGnFxPNACwGte+chza9tgWr6YcMCYtEtHa0JvjFObjPqtptMaOIFchPCxU1w
	 nIzELzjY8FPmvpVTkTLynE+UpzBIqVSmZ5dH5UbYnfo6Og71xYnmGeyLMFD5yZEA/Ow0U
	 Ops1bzr50qXz82uxJGv5Hw+FYvBLrm74/FcjlttivMDUXQQr00fh/NtpgnKVjUDNFFkE2
	 //+U7hVFhTboL6Coz+WoejYWb2MV+kE5CnanlS/0+MndHLvj4axBveF1an1XE8fC7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fIg6OAD1UURh5wLNztfKyN6HQnXt01i42NdcNp50Uyk=;
	b=xrLkyt0oIhPBFzgkfHN0dOv9giGXVxT/maJhlSvKDfk+o9wX7TWpgFmV5IUy3waboOv2
	 if4ZRd+dBgVbiTZkyzXooWwRuQfG5P/h6gOlGgtLME8b2WXIr1uL3w3PE2nL9lXxGt9Ki
	 mYeqJ6jcy9BBG7rLpKEP6XK8ZXXxXs/MgA2Gfs96x4mHFn4JtPOAdpvzhPwScJ/CsdSqh
	 c/Aj/92tv7NC5gfSkA5fC8YpNT0+EJBXMyMzCJHJ0LA2S2AOWSGSJcKiHjxsNc7LdChXt
	 1d6k0xcwoIqeTH8YQceoj8r0jAbOCtCRtTKUXOQtz5lxTkFY5eEKPFsw+XQLESyh6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKcvkeP1;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DD1606A327
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 18:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DD1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKcvkeP1
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3acd239776cso77650911fa.0
        for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 10:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891230; x=1796496030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fIg6OAD1UURh5wLNztfKyN6HQnXt01i42NdcNp50Uyk=;
        b=DKcvkeP1sRLkqZbRc+JLapB8tq+O6lbiKe1ET1Lo44K5ot25AWIPcBc9LKqueF6UuS
         dlcNaYbvxgCzsoB2LfIGngZeZP620I+OB2NT4SxDH8hzh4ARRkFGiAd157zW+hwxzYib
         J9wYFNw+2G5Shd4xdTv6BwiqsnQNOUDmrvlrnxqf6E1qaGJVlfj6VanKO3LnQrPARZ4m
         aRHlKjxCnSLTihYXp8Jp/kOZnuy38FfDbnqztoV/ApiVFk97XkPx8LL+DIDCNK+fdEGQ
         2A/fuSf1x/h34nollL6rdJLGLHiV5e0t7rgtJgJEmJfszRUtuOzkdSykhg3io+dpixyn
         N70g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891230; x=1796496030;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIg6OAD1UURh5wLNztfKyN6HQnXt01i42NdcNp50Uyk=;
        b=xzfTzMeg4NK4UVWCx8xvtV+siGdozZRtQjZ6ujjQqVc5yPJEc23r/rnJ48qKi/eAC3
         n0/DaxGeYEwGo005fm95hZxU5x4cRNONu5swU6WTcidXowi8Nc2esYN/Q4tPKjQ9R+d4
         BnSNXQOu7+I3TQaNiBhgs2IIYmihNc7ij+SIbQMyNaJihzT40Mw6xyHdfXFjFEQRBBwn
         Uusvn76e1+c5yoaOvI7ArwKkxaHacMvm6P8Ps7isNOlk//Qv2Z0US3WqKTvCaKw9o1lO
         pAuQMlrx9jPw5KhELiMZXIAQfUjX+RfedcIvYKyuKDxLkSG2vo7UiNF6eKhYYgsdk5+C
         +Hbg==
X-Forwarded-Encrypted: i=1; AL+hErEEvZY3Qv8gzi1A+Jz1DkQb0uZkTOq4EZLKyQMgJgfuMZaj2mb9QwGnKPRRmXYdHCnSCoehdvTZ0JM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zuUlbpaJ2pP88s0L7FmdKnUofnwyk2M6J/9vGbA/eQQwDAfqY
	gm44woLKS1p3uiW2+c2lfazhij60tghnK0+h5FGG55IFp59MAksZeFQI
X-Gm-Gg: AZFdTZf49VLGKMD8uqhpcY4wMHdLHJ4lsHIaEtigY7Pmxi3/Toe72fjCPbLV5W1OczP
	sbr/GzW+1XZTAG7d5+2F9JJBwrP8n9GHJ2PyBEgWIjUptl8/jw1f8uRr7sRNWTvs9b4JZ6ZngL4
	1znePb/zUTHE8xmBeX+aeT+CcWBJNfXBmnfgwBtD1/uUBZub0uyuXyrc9uO6vbgJwgHDeT/M+09
	o0zDRu93dVU5CgPUQr7WqHyyKPPm/IYfczGTwT1plaZmWgFXwXtX6yOMx422VS7mo904kWhmFKj
	XtE8jRib2wzw34bs9E/qBjsZ91oqrTbVeFaRo1aEVxZ61aCNC5qnchSfsihrN67D4pr1T6c+8o+
	2Wo+vytYvGu5aYlUh2QZegWZzMp7xU1GGUm/zCYEo+lQ7f6IzDMcAbdMS6PwmW67UAVUcry/E+p
	N/DUL2z/JuNi3+i48ec58wj5zABDB9+8sEYJ7RB7hQXtqSUKUXGHu9Ri1ZxxcnUUSDo3xMjWZDr
	28PhXBnoCoJK1omHF7gUC4YKAS7vOCzBeaEjFlN7zjRm1CrPzq08TUPZKF512GOxKX/DbcJfcje
	vlRKsxXEl0pfvzfPhK1wGX+S1K26ht2OToIuClFT7qU2y2+ko4rTlkgXOZ9NFkFZr6taDDM+Ex6
	0IrM3fiPA8HHcRVWnW39r1FmOOKwrWcR2M1rQMDVmLAJSpj1XYw5qJV3KV4I=
X-Received: by 2002:a05:6512:114d:b0:5bf:b90a:62de with SMTP id 2adb3069b0e04-5c1bc6803d4mr8072005e87.5.1795891230144;
        Sat, 28 Nov 2026 10:40:30 -0800 (PST)
Received: from yantra.. (nekmmqv0jakeqhog8zq-1.v6.elisa-laajakaista.fi. [2001:99a:d7d:c300:c335:912f:e4f2:ad86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm7007006e87.20.2026.11.28.10.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:40:29 -0800 (PST)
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
Subject: [PATCH v2 2/6] iio: accel: adxl313: use iio_debugfs_reg_access_regmap()
Date: Sat, 28 Nov 2026 20:40:21 +0200
Message-ID: <20261128184025.87548-3-zoone.rupert@gmail.com>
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

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/adxl313_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/adxl313_core.c b/drivers/iio/accel/adxl313_core.c
index 6dc918c4ae17..c37bf11d77d5 100644
--- a/drivers/iio/accel/adxl313_core.c
+++ b/drivers/iio/accel/adxl313_core.c
@@ -1131,16 +1131,6 @@ static irqreturn_t adxl313_irq_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-static int adxl313_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			      unsigned int writeval, unsigned int *readval)
-{
-	struct adxl313_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info adxl313_info = {
 	.read_raw	= adxl313_read_raw,
 	.write_raw	= adxl313_write_raw,
@@ -1150,7 +1140,7 @@ static const struct iio_info adxl313_info = {
 	.write_event_value = adxl313_write_event_value,
 	.read_avail	= adxl313_read_freq_avail,
 	.hwfifo_set_watermark = adxl313_set_watermark,
-	.debugfs_reg_access = &adxl313_reg_access,
+	.debugfs_reg_access = iio_debugfs_reg_access_regmap,
 };
 
 static int adxl313_setup(struct device *dev, struct adxl313_data *data,
-- 
2.43.0

