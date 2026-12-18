Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584296;
	b=Anw1ruoSMM8/CtfMniQQrtioYC14263rqY8uuzP+CThoics3j0JaTxHsUnb9dcKehVo8
	 8i7Zdpq5W0e7oAgFbKX8S7RsjP7TL8m20QBp/e2ZGBOiuuEhVwC/4bwvjfNMgvqqW0JEW
	 V+ICgGHHFJqHkAZnLYi/ArXz+Zj4qvsXlkFeAjmJ/WKlIw93Sivli9sa9ht5hAbTSHDLb
	 /NQGBpR2/BFMwkwRTvfFldousskktmbIYIvCgM01eP2EyPNek5B7oFUsPvdDzdjw5deWg
	 3gzzaW8HYzXrQQKXStkrMGEZWApyIcD6vb4G2SGtGIC9xEdQDxVO+Q3yzYO1eR5LqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7tn30DdhhqpPa83WOHE2NJmztsKtQeOM5RxpN0iR0ww=;
	b=d9s8AtzvhT3oTJ4ZTP2QYl0oTnbLclOTo4TGG8F6T5a70zh2TqaZyaX+wvmbuQisYEZa
	 P1/3RG1C6XlVjuAoKFqiHzA4WHtAP2vi0JmekCCox5DzaUzQ4Km8BeBxV1w7OlTB5VBfR
	 TrWohLZ6MP1jrx2rDnRbuPN7E+KXS0h6JcNTszJuWioTvxSuCtc29UfFZGY00uCBdBBYU
	 8UO5iD4GWKDoQv1WsUUlqRybuzyNISW0jS9SYZjxE8tx6VBNOuW801TFmrr0Fk+1KvdeA
	 laStoPAmfQFfnDCHLs2kwMeuHMYTuJPTp2AMNHxi9L5rYbR/7iGq4EaWrxhZZ8rJGnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yqn6HfWI;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B09606A333
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B09606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yqn6HfWI
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so356281a91.1
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584295; x=1798189095; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7tn30DdhhqpPa83WOHE2NJmztsKtQeOM5RxpN0iR0ww=;
        b=Yqn6HfWIvKmU39aNYKdE7vCV3TI/iOPKGZJju+QvEnTGua2TiU0AjVs2QIoqmvM9lV
         55XOA7E8mBHofwpIbk9CmQG/roEvVrqpcUi2km9Zw7VP6nsB8qisS577HeLXMU/dJtW9
         PwshqiWcrmoAacEmrgjgMf8UyckIeRhM/vMddhsFil2kqCSQAbmKnzHScphSlNvAKIxM
         7EnFm+m51yDmCT8K/jPGKgGDP+fEf2StQJP0cOrmKSEcxO2Tchy7xM3UZ6i8BwD/mZYB
         oth5zMB0tm43ZSlt4/aiRdzOJmZd9hlA8E2htDNsobsQZPPHqoxEtFXWZFhte9LTnMfz
         JCjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584295; x=1798189095;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7tn30DdhhqpPa83WOHE2NJmztsKtQeOM5RxpN0iR0ww=;
        b=itJ1yOOF5s71TaoKO+kN3Y77yY4z8woaG3lg1r0W6hgiu4S4f7Y2wXS8dVcPcDdKGc
         2UwHTofGAHu4I4TBMu5bSVEWVqCB5LQfD5vHKTpIPnI/dF7zek47d+QkQI4mtVr1aiIt
         x7k9exSKf7CRqHgTpk4Wj1aR3mfkFRknSv6jD+bHcz81Qkdow/kIQp8XtfyTJRxbH6/K
         Wy1Oi/cU+3D7B3QyCTUIWRQCzle03jrwMQAVeiPJlLNTlnJDf50cE2jAVSHbPLaz3o0a
         4ihFBwXo7PmKhcsRxBDQK78l8/HQk0Y+judUW1m3Wb76dOce7UtgIW6DxzhKdMlySg4k
         6aew==
X-Forwarded-Encrypted: i=1; AL+hErFFwXKiZcOtRK2z3XsIgHhYI+Pb0x2+d4/K7zf5cXye/n8OeoXcM223H3SxDo415+lPcidRc7reNR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7DJYvdBudikKFjF9J7t1jumyIzVnvMaisGVIxBf/M6y+BNvUN
	8hmiZtrbn6wTrDy1ZV1TlblpM8M9a1PBubEDHa21zOX+3DGgCmN/XkH3
X-Gm-Gg: AZFdTZeMzDVDJDMMZdrz/RR0GEAc7XEs4GG8vt5XLiqpQ26QqULDXthZ+N2y1xZBMSx
	RrGINAiOZLrrWGwIy7lXplcf8mxuWjQkj3ALmcTFgXkYgnu2AWB4N22Sr/4yn01QEqhMIzlS994
	4VH2hRgE4zeE7240inXD4J8j6G1PpXFWDJ44NBdn/p/oAz2Oi9U1MRCPx6xBH7jbvGMS9d3YkK3
	UGwNb05ewATKiQ1iPoRtWcF101CnPemCg76KVXNBvUyil3c4vtgGf2OL4KmITptcZWUWZSmdS41
	xmiEa3VnQFS3bO7xg2KdQQVGcuxaFDQbi8KrEwHJ4dzGrSQ+5fxjxYSDtFfILq6j+r4Ct/QmYnc
	2fNIDKWgTE33lDEKAS+rLlc5vAdNSpAiSxMCbytLDygZZXAWIMJvs60LHWOi0+s1fKO0NE+6Oc+
	WZsY9kKtRs1Qi948SkmyndFQ+9vznA4cPUlqZSvEXJMfpXGrGdmP3FHHX37UX0fAOr3CaeaIWZf
	EiLW19B/Ccm20dLw4AUCKkoHE9r8cRj7OxWQs2rSTFKejO9yZDtIZpfJFosXuVztwEZEtuwDspe
	wi9yzvQWdRI7/c+BAuqUGso24KETgenslf1lgBs/9jv/flgx2yNmrABxQjoyAabnpY8tDo1EINt
	2/5xc1bcqfu04KIaJXOo7rcwNbUDTt/UiPtPELuEZ0uO+Yegc82HnKv/KtYCCsEdqZo8HB0HAXw
	==
X-Received: by 2002:a17:90b:2ecb:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b97013dd5bmr2633916a91.21.1797584294948;
        Fri, 18 Dec 2026 00:58:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20363684a91.17.2026.12.18.00.58.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:58:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 08:57:52 +0000
Subject: [PATCH v4 2/6] iio: potentiometer: max5481: Group IIO headers
 separately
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
Message-Id: <20261218-b4-max5481-cleanups-v4-2-ec082fa009c0@gmail.com>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
In-Reply-To: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0

Move the IIO subsystem headers to a separate group after the generic
Linux headers to improve readability.

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 6216347ba..ad105e1de 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -7,14 +7,15 @@
  * https://datasheets.maximintegrated.com/en/ds/MAX5481-MAX5484.pdf
  */
 
-#include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
 #include <linux/cleanup.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
 
+#include <linux/iio/iio.h>
+#include <linux/iio/sysfs.h>
+
 /* write wiper reg */
 #define MAX5481_WRITE_WIPER (0 << 4)
 /* copy wiper reg to NV reg */

-- 
2.53.0

