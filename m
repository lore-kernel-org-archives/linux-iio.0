Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869440;
	b=kUuSLP7jphgZpb35DtquB5kF7mv/LyZPARylA0BgS2+bpVazX5q6UA9Zs0CKnaGAdtEM
	 brVh3Q/WCpNeWOWizc5lVlLZj3mibJxo7PsU6S42IfU5ML1rFTGLVbo7L3pQPrEp5FH0K
	 6dQLsDGI89w0A64nK6LKLdCj02OkK1ZryuiUTTOBrmV3YVK1NfUJPBTCilThoLAVg+IRQ
	 o3fk10XCzn1f7YNr977Ybv4afbN9rj5WdNgTwvqmsh0XYLUWi6/ALr31dnOU9f1gdkviE
	 V4nMPnQY6+eLq0cavq+YT0EMIi02a25546EUQ049Ldg4II5o6EHK2W9VXNlbnkd8T4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
	b=Ow+TuCbN9mSy3FHlPgakOVlvCmOUuXwR1Y38TKbD6sagAXw13qNfPqGlH0mQwwD4nk8I
	 JXFSYXPg9httAC+/WbQ5Pnj52lXuWPXG+IKupEEMaMBD6X/B746ZdTuDS3RjxggZYQ45q
	 tHX1agUn+HzP860GUGmE8XMGbGiMQJ5owq8nMAo55B5gexu+1umk5OkCZVMl4WSvuQlZZ
	 RPqstUKWmFZOcAoQdE2arMFjGBloNynKSrLOgXPLt1Pq+FX2JWUXyaxK6DWx90VgX2iKM
	 jzWhksQUPwn6fiEk6V8VXnglyRhB9wRmFNs1S1C3Q2/auFsTUYLm5XTFRTtqfSC1/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2tKotQ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F49D606A680
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F49D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2tKotQ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1338665a91.2
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869440; x=1798474240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
        b=jF2tKotQab+at3WbktfqYQxaZ/ByFHHLKVPm5pzy/IUh6gQC5G1kLbTm/zJJwYKJgT
         OCeuozf7XcO8/bB47/qOAmDK26t4og8DRJwX5QwxA4H3KXIphSBHM3lwcAfPhpcwgO6k
         iIp6KWTTZK5XAuSXNhCvRncKtu9uU6mjiTCyl4F3l61TOTPYFtfq63CBzDkVotQylLb7
         KnF731xSYAtTkZ7intYyQkAwYz7vsLCYTZcJE7JxzPhjRUzo1zUlVyO0CuMkqpNt2dxa
         rIlvKy1VP6SSwR5QAnwEzWYbrVo8i4PYtg7Ot2bEGNNHCKJYEwUf+iJnUUwNj5WhHQSL
         a9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869440; x=1798474240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
        b=W6xlGvui/C4yUVlrQG1GAL9N1Xp/FIM5fsUhbEvMIbkJppqn0BV2GdL9oMdQ5uuWyT
         6rS0YHeYi4lugqkBk6Tk0jsvmmwSkVfujHwgWjC0F+Qlo6Gav+4S2SKYw9L7dPPLCk9N
         aDJlCisbkv21Hvflul7VdM8NUB3PFx1dznRVGII6LfJ4Rj3jraBYM2vilhV0Y51c6l6c
         5Dn0MbMs6SBn9WuPQXgiQ4rXZ3amDokyeXvssxVDIoKk9kIpG7LEx9HKsG0klj3szKdV
         9dvuVd6Y0737z7Jr84ZMEasNkml9HZmPAi4BWFO3rNyKKyjwbD/zyN9Nlk5ji2xaMp+r
         sdIw==
X-Forwarded-Encrypted: i=1; AL+hErGptFCS2GkCAQqYdzie22e4Ro3b4mqCkZqWdEYMiv1NAmtHV+J19QAYZOTKxa7GV2ODtX5PX/WM/DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmf3HJfd8nepMGfFuMRKlqjSDTl0cSyyBTJgRMnrvULhwZYgB2
	CtOxMFfI/4j4Zp63K19UV5T91yndQfVgvYv0cPHP5WzlWKF4dthZUgac
X-Gm-Gg: AZFdTZdfjQsJfIPrqHl2a03KigmD0XD7hGXX4KGfANKbGpdolCM1lyEkUAoegJIGnpJ
	umYKgP4NLz5swsMdetGiahH/u/MUB+5Wr0F0IuMhY1MNcgdbwfWpoaq2FmI4ad3komIDSlFBHmE
	T2VZ1NSb4ManGWRozYqpp8i3ghTBsJ5zxYJvhn3BQJu1f3JN60IaL3xTLFF/ACndigK+KxtvEZ4
	E3eq70ouKViX8/FnDR/dT8byzjZ1PrrFmnTNAFPeBxFtAH8oXmUNXcReIN2Irx8z8G/TVqijHvr
	D8ZPxPEyGw3U5bjXYKIif3UjrbywmyrzoPl2kIdYnd7KgV1/NbnMb48ms8LzKxXow5O6i1Mq8Cd
	m8FLBO3vvIuaxH4/sHqmr0AeRYAuKcfMnKBxngmuoVkCwsrATLU+JLjZFtZ8N5D+0+i7n94+E9H
	6ixSr7yedPlGeztuFBaYL5dk8W5wJBKLybnOekDeM+6PTNtfj70F7NSf0US+2p1WayjXxAf7q6P
	HYXj/LgOZLpNpoyq1C0oalZ6TtiFqw7cbxFV9oW84PudnYbC1P4yvgXnOrD90phJpKjHx2/Ldjg
	CktKNK7Ghliq+0+LJZvxCoHbkjagAteKmPHYequbEogUQXTlygTTgD4PNJM2Xqtor5uhHAudB9h
	8d38BpnoMMFJpP7s=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b9b3e6d633mr5922878a91.56.1797869439722;
        Mon, 21 Dec 2026 08:10:39 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n220246052065.netvigator.com. [220.246.52.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08d8900sm12415046a91.11.2026.12.21.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:10:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: ingenic: request IRQ with IRQF_NO_AUTOEN after setup
Date: Tue, 22 Dec 2026 00:10:34 +0800
Message-ID: <20261221161034.557248-1-0xbeac@gmail.com>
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

ingenic_adc_probe() calls devm_request_irq() before mapping MMIO
registers, putting the hardware in a passive state, or enabling the
IIO buffer. If an interrupt arrives during probe before
devm_platform_ioremap_resource(), ingenic_adc_irq() accesses an
unmapped adc->base; if it fires before buffer enable, it dereferences
a NULL iio_dev->active_scan_mask:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  ingenic_adc_irq
  __handle_irq_event_percpu

Save the IRQ number in struct ingenic_adc, request it with
IRQF_NO_AUTOEN after hardware initialization and IIO device setup, and
enable/disable it in ingenic_adc_buffer_enable() and
ingenic_adc_buffer_disable().

Fixes: b96952f498db ("IIO: Ingenic JZ47xx: Add touchscreen mode.")
Cc: stable@vger.kernel.org # v5.13+
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/iio/adc/ingenic-adc.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/ingenic-adc.c b/drivers/iio/adc/ingenic-adc.c
--- a/drivers/iio/adc/ingenic-adc.c
+++ b/drivers/iio/adc/ingenic-adc.c
@@ -109,6 +109,7 @@ struct ingenic_adc {
 	struct mutex lock;
 	struct mutex aux_lock;
 	const struct ingenic_adc_soc_data *soc_data;
+	int irq;
 	bool low_vref_mode;
 };
 
@@ -770,6 +771,7 @@ static int ingenic_adc_buffer_enable(str
 	ingenic_adc_set_adcmd(iio_dev, iio_dev->active_scan_mask[0]);
 
 	ingenic_adc_enable(adc, 2, true);
+	enable_irq(adc->irq);
 
 	return 0;
 }
@@ -778,6 +780,7 @@ static int ingenic_adc_buffer_disable(st
 {
 	struct ingenic_adc *adc = iio_priv(iio_dev);
 
+	disable_irq(adc->irq);
 	ingenic_adc_enable(adc, 2, false);
 
 	ingenic_adc_set_config(adc, JZ_ADC_REG_CFG_CMD_SEL, 0);
@@ -842,13 +845,7 @@ static int ingenic_adc_probe(struct plat
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
-
-	ret = devm_request_irq(dev, irq, ingenic_adc_irq, 0,
-			       dev_name(dev), iio_dev);
-	if (ret < 0) {
-		dev_err(dev, "Failed to request irq: %d\n", ret);
-		return ret;
-	}
+	adc->irq = irq;
 
 	adc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(adc->base))
@@ -896,6 +893,13 @@ static int ingenic_adc_probe(struct plat
 	iio_dev->num_channels = soc_data->num_channels;
 	iio_dev->info = &ingenic_adc_info;
 
+	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
+			       dev_name(dev), iio_dev);
+	if (ret < 0) {
+		dev_err(dev, "Failed to request irq: %d\n", ret);
+		return ret;
+	}
+
 	ret = devm_iio_device_register(dev, iio_dev);
 	if (ret)
 		dev_err(dev, "Unable to register IIO device\n");
-- 
2.47.3
