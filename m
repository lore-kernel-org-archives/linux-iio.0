Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584299;
	b=h89qVT14IkPjuO9xPxzllYhcfqovFBQ4SzO7Gm6BNBFUme4X1eCu6gob/WWlrygZNX52
	 FL2VlTK6vFcSu/WaGwLFMiB1+70zK+y4N/brV7/QmNzdc3md++Ys194BeGyv9wHIf+O2E
	 5drwj/DlhabTAFNQmJ9VjuMdKUTDcWh+qqEyGMpYVsGEAKcFU2Bh+c8sKi8isA7vTL6Wr
	 Pv41UMhub2Ndc1/2SJxhkbgM2uOOFx97j/mgzadDkWzp5IcV312QjdUN37AZhMeVup+CS
	 SpmigI0yaXXTcxH4AL5rWqH0kVj/rDQc8smuLiUb0cLTpwo9eijHjf9q/DAOWJjH6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LQMbUzU9Xgc8Tyvief2NMVc6PaH3OYa1IG0EdhMwK3k=;
	b=IuPoW0UP70Ym0resO7lmRa6tsuZHsf4a49LALyJn+pvk2JL4xAIbxP6stweOWzKbKiRp
	 kNXkuMzSvVxPbVHyuelC6brdDHfDYz3vDF/+36BIBtzZWBoaqqliqnJftmEApFr3TwSqg
	 Y6UTy6XZSysRqx/DOdlsrhpQDN9P2U7vXsaum4uD5BAIEJoRA0uRfisV+D900qBI0EYly
	 5iWVV0hJsxIz+/e70OMhysY1vd2JMbanKsh9VV/sP0ZCob0RIpuoeR19ub9ZSPIzrtFI7
	 hX7n533N2yT9VHmqALQRnhKeGBgdHududyvPTTcl1w5Cgb49rDIXa5yOa/H5QU6tHkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTRqOtUQ;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C97606A32F
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C97606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTRqOtUQ
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so773542a12.0
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584298; x=1798189098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LQMbUzU9Xgc8Tyvief2NMVc6PaH3OYa1IG0EdhMwK3k=;
        b=vTRqOtUQMmyDzaxaqi6jeFSJdbcVYb9a5FVM5vHzFwFG5SOqH2ESOrzUQRIJDvAefE
         YhFDzr5PIiBw2+bw9GIhFytmRTq3Y87HkJ+mRMXYm75xFJCNncwtNH2P2NjLiwolFy5u
         JCeV/lCdP4Vj0oERM6l8LEthS1yNbFLDDCGGRePGrieGg6SC+aoas3KEWs6o8GvQS7b5
         8AeRA+5LTJMtL9UzZigezcQW+ADReOJzXZmTB9atq+4KNAuBbjy2RZpSuhsoh7c8ZdSB
         6ifM/12+aS2otpsznPZDV8t9b4fRr5TwVG4GjnKXrjLKofYA1P50fg75OcMvm6pZ4VvX
         qAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584298; x=1798189098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LQMbUzU9Xgc8Tyvief2NMVc6PaH3OYa1IG0EdhMwK3k=;
        b=FWFzs3vWmvnd3WMFsthgRznV+d3mc+dsKL7wkNOIjjjx8BjXjnR3tOZW2ExCD6toak
         HFnBJUUKYFjOeeICOBWzEjw4ZfTQHc9o1CEpZAQawy6p+FsUoND5q04kCfZ6lFSUKYn5
         45rKpU6lqVZxW/LpKi4Mmupcq1oVcoqTGyY8cJ0H/UAnLalRmK959Dt7tprsfUgI+z+U
         bZ3lc/VkAp09Cos15zkaCe2INyqn+8FZwd5PWLmoCw8wmabf02s4bTLzkb8lOKVxdI0m
         GC1ZWKKlAA+Obctq6z/DdJcSwXHPU2ByhD3/zPXXe2c9R/vTH0COdNpa913F0Lt3xaFN
         6mOA==
X-Forwarded-Encrypted: i=1; AL+hErGUk/mjn7uuGzQzfxWS08W2neG/ETUT7vaftt+4fK8JVwGjIMFqsoeIndxByc6P4YVjQgD9o4pScxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF40k+zjQzG3Jhi+LjjimDQY6iqbwOGUf3dHp091+aCMRv55jMy
	i068/eGAao/zUb5z7JShueo9OfxGxtXDqAGdE7r7ox5UipsGfyt3L+vV
X-Gm-Gg: AZFdTZd72PLLBaIK6DqtjRztl/QwYq45GJfA3tNcGJlT91ouXax6LLusAsVrCf87taR
	Tk8Vk9eoumUwLBtlSYVrfzVz2E+G1Fz8f7i3NLHJ7donrX/QNrwH+DUk3+1SDiME2Mey/A6oijI
	tHDMGp9YcpQpC/v2TTreJdLxOie+SMyQREz+9kplAdQ979/KxjCRBUi0eOkC0/dq/wzuyV2epBl
	+4g004ZV8MhE/WaUDk9UgvPGtZWhop35OJtV+PyO2GiwIOIzQXQvwn0KBR+Tigae4zsY5wDeyvo
	okb8kDdPTa+SB4qsjPfNaAQwck4qU8hji3ANMtJIjFsfVlXQo/ir5badoEHP/G2wlWKPuddyjeM
	z9YeOjDR6ahD9phtY6jOOwT2fBDJzqfyNaH3NG+ioWf73SVV0deY0D0DHtK7fkyzOpBvPUfT3cw
	zWNZbST2a5McMDOWRcwXieWcMJrJ1OBjj6+fRUqryKLMiosiI2LqLL7xgT5Bm3ZwGMluHqNrgLY
	5Q6l6Wu9rjlQ9WlMG6ojWU9NWZLUL5IVMmAOAgG5sT/0GxAIfCwZbgP9UUIbVG00/QGlHrzz5XB
	tkLAEFKTAEyJNraCncXaRhYGK1UvDVhItpHx+stxD5a3Wu/YiPMvSSflF4rNEx949LHEqom5oDC
	VzQ6YPPEWORAjNVs9O0SelJU82zFyqh78Onim39J3aiC7hf3o+ptZBLMGNXhOv/cihwtCGtAs5Q
	==
X-Received: by 2002:a17:90a:1648:b0:3b9:7576:354b with SMTP id 98e67ed59e1d1-3b975763cb2mr2769063a91.39.1797584297823;
        Fri, 18 Dec 2026 00:58:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20363684a91.17.2026.12.18.00.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:58:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 08:57:55 +0000
Subject: [PATCH v4 5/6] iio: potentiometer: max5481: Store chip name in
 configuration struct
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
Message-Id: <20261218-b4-max5481-cleanups-v4-5-ec082fa009c0@gmail.com>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
In-Reply-To: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0

Add a name field to struct max5481_cfg and use it to populate
indio_dev->name instead of relying on spi_device_id.

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 044fe4621..c9f0688be 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -31,22 +31,27 @@
 #define MAX5481_MAX_POS    1023
 
 struct max5481_cfg {
+	const char *name;
 	int kohms;
 };
 
 static const struct max5481_cfg max5481_cfg = {
+	.name = "max5481",
 	.kohms = 10,
 };
 
 static const struct max5481_cfg max5482_cfg = {
+	.name = "max5482",
 	.kohms = 50,
 };
 
 static const struct max5481_cfg max5483_cfg = {
+	.name = "max5483",
 	.kohms = 10,
 };
 
 static const struct max5481_cfg max5484_cfg = {
+	.name = "max5484",
 	.kohms = 50,
 };
 
@@ -165,7 +170,7 @@ static int max5481_probe(struct spi_device *spi)
 	if (!data->cfg)
 		data->cfg = (const struct max5481_cfg *)id->driver_data;
 
-	indio_dev->name = id->name;
+	indio_dev->name = data->cfg->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
 	/* variant specific configuration */

-- 
2.53.0

