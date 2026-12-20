Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724875;
	b=XsEM3oJ3Dh34BpTNDDmuYbINPTNvH2VMg6zpjeIoQHJnbLx5YDSm3rOIiNLCvS28GRpF
	 nEcyN/CP+tO25uE42B4/D9ss7LPz+llfNnQTxy/dGZoeUGkI08XnnayWARxRCHsM/sXWY
	 uTlBFKzc5G9mn/bT0FbLpHKgTQuXorcUrSJu9O3rL2+mfq1EhZolxQCHIUyUckHWvfp/+
	 Q6ejcHkBYON2vZUQd3xNXbYCJBXmMO4NRkrZBmnvol6aUlFILC3Seg23gzwMtZtpyFyif
	 9PlnEtRDHIHfRYpGzapK3T//R0UUtY4RXwxSHyGrsGQo8CZoxQwYJF1P+RXk1XP/gWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
	b=13UVUhkOqQzU0TQLGfbtbIqt1mLwAzl1kdC2UvyYfukrPK3Tkyd1R50L2OiJZjCFOOnt
	 me8a4Kie85Suk1SmrER4gOAan54ARHieBUEP06TPHGSob8AmQ/vNyCk9aKbK6JMT1kUsR
	 tIV7anIKvF9kYOjuZSff6qr73678b9kXvRIj8S2WqcmKDNRsoZ/6KvlJ1c2ChsvoaqeLB
	 OAojLI0bYsnGxAht4To72c1yR9Yb8l0ezkSxG6M7VrEsJj54T5uz0VFpORqA8SdPSu2Z9
	 Jg+sC9rgdTY6JxF5fqv31+IO3KRKtqaYwA0sRb1LkkMuY1Hdo3qaCB8ANIEDAceONeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfgIiuPU;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1297606A332
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1297606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfgIiuPU
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c57aa60091so787992e87.2
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724873; x=1798329673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=OfgIiuPUGedaHNSQHJ/D73Gd34SS6aoBzuxcgKQ3QfDX74MF1xc7+stWtsSUZv4gWI
         +D+DLRhH76lKh251GandpqfzNf1SXCgbsywyPn0V0ulMmIk3Wz3L+qaWRYZJpOPMYb2J
         i6sheqNKVbI4detWAXTucCFesNTS5FMfujLrVjjcYfp90zxHPm7JawPEe7jHteZEh0HB
         1ecKWY3z1YkLeOO+BisNHH2GdNF2IjizJrjokv7RcYcEHcuFQ90izd7pVk4kSugOLCRR
         K17lqjW0Nf1xSFX3f7HEzLrwBDYSee9/UQXEiq0IHqJRlN+ttpKGYvsIMXPBhKKS2beP
         RdmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724873; x=1798329673;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=P7dvBYtEaNqzbQLnZlL6qX8/6h+fQ7GCa7d24JbbucgVLTpKZEyjmZWNzly+5B65zW
         nVqln+hFdsQEb1ULi1Sdlx/Aryek0sCTqXMExN9HMbp9ioLtK+fQXmDQAZMO5YQ6ypj/
         pC0SjaLLY2tX+dqWeVABogMkOKzQdM2VKp+krThXBpPF2Hb9WFug3qfnHPSsHmqxdjT1
         wq775W8OiZcdiAhxG7Fff85embIXaLgzs+5RNQ5LXHdfa2eUTbli7TrIgYG5JSahlnZ2
         dmqLrrNFtmpuH0tliZ4q1krQGQoMhkOd8/fgYlQjJfj5ZFbsTaQSr6A0vXSRQlMD1reN
         2dcg==
X-Forwarded-Encrypted: i=1; AL+hErFLPfZahun/C/qmND6nEQkNPNcvIPksL92rjLZomYCD0d9ukveyXXFCTc+zicdL8pz3z4uLa2AI3PU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Ofz3VP+Agu7baNC70UODzWv5wzXsYzB5DwyA+vpvtkP5oEKy
	DF7jwHWIl//dJ3XYKCuJ8kIVr91eLxpJ20c1egMWECcbYZks9Gl16Msm
X-Gm-Gg: AZFdTZeVur9UhgAPe5hJhb578ObD0Y809Uy7BAg0uHqR8TSrHyFNelajG58pAA5K0mX
	EH8n5vUYg3vwSIgLjOmn8goc6t4uaarvcBTZMcJCTjLTvRRge36elE0NteUhtrMqvqOsvCHoQWE
	E1MS9ExP4mFj5sFr8FPbEXt6xZsusjzo+uKuXrNhR8jXtcTMJiAn5GvC5SdeensTedNWBpHun7K
	XzQcHyUBFEWDjZRGYsEbl82wincG4hnBo4aUJhZ8u1aL1/QchB2FharP/73ZoA3lEDzXbFce/+r
	rhO8bozkXz+/KEHS0T2ABn2Y45FMRzsisrcvHEYfwsWNkYEPrFRn+A8+SzMdGx6Aop4HpUNfxyh
	cCcvU2iC5i2S5GTQj6b8ZXCxwWVzok8XVcltqdFc+HS2S+KOWkWUnCo0m3EIwFDWKSJ2+juemWo
	CDNFPnb5lyGu3Uo8ApUPsMqsV9uWVqeJIwcSVVSfDqyRwkdRhr9tfLO4YkaFDhTaxV/AtjWZjlY
	F8jDPZ6ufNN34Mbcz6vqR2VmQgQ/f2uwaUCC1WtFC2lA1EtWwprtw6R4qIslbYjxZ2MAXaKSPoE
	eyQaJdMYh1v/XVmv4Ttl0gNUUJ2qVhZZk4y7hkr50FrNARXSGFZaJZudQbtEP9NlW/rzwI+XMRE
	D4mCSlfigXLMYm6qnKdQPZUGnIKya4Qx8B2WJzLyF
X-Received: by 2002:a05:6512:3d91:b0:5c1:acda:6dc3 with SMTP id 2adb3069b0e04-5c5808b07a7mr546850e87.3.1797724872697;
        Sat, 19 Dec 2026 16:01:12 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:12 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v6 6/8] iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:53 +0200
Message-ID: <20261220000055.301209-7-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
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
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/adc/ina2xx-adc.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index cfb19e755ca0..d4b2dc25df54 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -904,17 +904,6 @@ static const struct iio_buffer_setup_ops ina2xx_setup_ops = {
 	.predisable = &ina2xx_buffer_disable,
 };
 
-static int ina2xx_debug_reg(struct iio_dev *indio_dev,
-			    unsigned reg, unsigned writeval, unsigned *readval)
-{
-	struct ina2xx_chip_info *chip = iio_priv(indio_dev);
-
-	if (!readval)
-		return regmap_write(chip->regmap, reg, writeval);
-
-	return regmap_read(chip->regmap, reg, readval);
-}
-
 /* Possible integration times for vshunt and vbus */
 static IIO_CONST_ATTR_NAMED(ina219_integration_time_available,
 			    integration_time_available,
@@ -959,14 +948,14 @@ static const struct iio_info ina219_info = {
 	.read_raw = ina2xx_read_raw,
 	.read_avail = ina2xx_read_avail,
 	.write_raw = ina2xx_write_raw,
-	.debugfs_reg_access = ina2xx_debug_reg,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static const struct iio_info ina226_info = {
 	.attrs = &ina226_attribute_group,
 	.read_raw = ina2xx_read_raw,
 	.write_raw = ina2xx_write_raw,
-	.debugfs_reg_access = ina2xx_debug_reg,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 /* Initialize the configuration and calibration registers. */
-- 
2.43.0

