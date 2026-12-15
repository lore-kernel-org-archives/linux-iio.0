Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=uMy2pOVRyKSA7flgCKheeBWqfwSU2i+p9SkWKbzk+NQj50/sk5CxC6TDlS8tLriq6JmZ
	 sw+vjxJaISleFOMV0ZCriUBvToBd4eHamLtLvmlje26cr+kLO9mjig+RGWOAEbnq0mhDh
	 9hlq/CYjyxjLPlGjllDsxz1J1U2yipCgHP51tYr3OaolV9eIxuTwJjQ2B1j1RTUlXL+6Y
	 K5AjfuDJ641zexkGEN4RCFS9wMPSYNNFKmCC1F2GJCOlsumR0LpEAQBTJhLg13nlrqhWh
	 xGDdRP6w5QEqRmG5RtSBha59icDmQL0EOPzXkYPobb6RUtf6MVlNkdabYyiZzRbHk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
	b=3E8eDqzPdN7rDhheLu+uRHZ93xrlpVtIsiaPbXoE4pkgnGfsk1C4SRLpxfg9yyZeL/0p
	 m5Ej7eOLlyv4QMKpFV1Dcuxl7BBWHRME3JJV5dU1FeiZmnUOshgOjHcEl6CAQpZyK5rBW
	 a6FrTyZJjDolkek/eGWVXCoIaGP1Tf4ok1626k+EEKlHrnpf5qcqOKBHDXHTsY0TSUj/K
	 XnRFYQxdtQgc9lG5j0RDWZwl4CvRMCm/ivr1PVpz4AsObWTPVHhOeWdAe0MpzwTTV2eRa
	 muzOhk4dxbycHQo8dKY9ijb27fAdwHqzeKp7XtIXVX5OmJH8VDwDHRIrHsBu0m2Vk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D346606A32C
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D346606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55410acdb0so136723966b.1
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=PIVQOUT8RAfd5cenY8aR8/WM2nb4Ze0aHYmxPwHW/ERsNjRvWa0/ntWvBQ7jyXC2oo
         5jAB4RWHiJx3vcuFbd4am92XRbuE6stlF1Cgl54SSRnKOoAtXBJ4PWfcG07WQJssc+HL
         +ds0ZmEmpQ6vMu7H/rWbP55P1moV0OKjbC88UWiUH7hcPe9BBkTcCkYVS2ozwZugO06L
         QqMy3ghYnStPTkShITzvNEQopaEmjsRsEbifG8KNvlqlgPQ0xrj6OyywjMPjiJtAfSHE
         XuTQ6ZX3xDwdWBRG8pjgDCX1Lka3mnFpDfttG2EWyxPuUnetkqmegBZxJpXy2TTu2uUo
         5I7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=lOFka8UptGYqtLvuzpBG7stYFJD+UH3gWjfIOP4kAaZ5o20IUkOmejpfbEpSYFCWyM
         L0jqnZO0jaowjamQ3fyJAuWSp3BeNrZ6jBZeKSv5ptbd1+R8G+3NMagsaZOpXwSD2W0b
         fHDNDwQy9BEUYtyRUYufnVg60qVbQeUUzKloWSaiifRCrge8sQrTqMeBTDZ9ooisI1Os
         pS+UpKioSrB9lCQfZ6STSEAx4mQJ12mOf9nEJcjtpourhGcfvCFN56ck3689zeHZb5Je
         5JVLCF+qJYWlPaaZfxc112pS6WhhJWOjOzzguI5tf+BbIMPu2ap6bAbQeJVe3JSYO0Se
         l16A==
X-Forwarded-Encrypted: i=1; AL+hErEYIwpq0UlOpSDYVpRk3rE57DJ5hnyE/8NASqudtTIk8qOs1pdv3ThCHYnfqbDHzlwxRt4Xc5xf3Nk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fxcsSq5AGMR+UFCr6YrRzE81TYDhnpr5M57EUXVP1GHqhh1U9
	7pPR/VA8gxbVfXS32B915upkz3JJ2ezCq3YUikvMtujTx4Q+PEIUuxijqiQz0wk43jU=
X-Gm-Gg: AZFdTZfkLloccy9yBeESfDghDwhvZLwDe1xOp9LX7CEhGWzWKtRu/UPXq+gp4YCl4F9
	1IzITj6KawIcvWy3kCa2dBw/3NWrl9uVJyaxs9XdiPjAORMKAqjUxguKUP5ZsTuxCS8BH17nkvY
	TPli2NVef4kddAIh8PcaDQo00ge55mfbs40tiqRAaxtk11q5TPFc2cveAkDPLHpBrFTPFYwLC5B
	5SYBEJePYiTE+TeKVbaK1wUhd7Nvied4moUcJ7NBDFdNs63v8rNJsBx2tm3xT793jv2m+UJ/dln
	LNMz/0cXRc3h2207HM1+sh4AHpsYNZlO4pOZimR8UBi3RRSx031AkrK6/1I1Njv6D3cjjjqO7gB
	OT/DyGYQi5z0bktjlnN4sWdbS2b7kw9bvp30qad64eQPLNonLqo1Jr2chzN9/hyURcLTUq30TpJ
	vX+yNT9FpaGwDkqvFIDItPnaUD7eBeN66Pa9/Yo/sqshGA9ub9B7QC22XvJgVnDD15c/3yLZTH5
	kaZWHRvUNGkZvhfRqa1yCqsgzd1bh2p7+NizSdNiO33cn7CLFrBB79XG77CL0pcScCbqYJSyJ/5
	tqreTknFvekwrCkHCprf9dU8rrRdKNCs1CzuTlt0J0Mh8PEMCNfpYBGo9VRuXamfF8et9ELSHAe
	OkkzzPOtKwOEIjJNdBZEH2xpjCG4md5yaj84ZwLc=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr647341366b.45.1797349465653;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:11 +0000
Subject: [PATCH 01/11] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261215-s2mpg1x-odpm-v1-1-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.56.1.987.g2ec0ab4260-goog

