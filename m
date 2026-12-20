Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769375;
	b=JybM7CcOA6UE+BUx6jD2yGwiulJEi/WgN52MvDJ2PXx+tCLXA6UeeKVSHRI0rOjDLnO6
	 OTk9N5H64eI0kf1/Kanbrn8u0vt//tdjYm76pTiYwWsLH8zozixvKtmERDm3ena4oiBCs
	 5KfTK9/azwIU9sjrzf0nfvej/+494wugInb82YRV1AUp7K97pjEZTk2au2ApJcR85VWYK
	 mtsvtGXzWozScFypwYPsXlPEKPuFq64klS140oAUiCcJmJs+qhGu+VmAfL+fipB89JkkQ
	 4FtfsNSSTfrFuzrEA7dLgH0gA7wO5J9hKlVFFjnKeiiojvXz3i5eouI2aGzpUCXYPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=mjtGrQ64cw4srRx8DxS4ESwx+pkb+V1si7eLSKlqKHo=;
	b=Mo4y+3nFNPBQyiwzp5lWZAsWGeOV00eiYf55/VElRHcU5sdLLgFq+ZKwMM/PL5ljvIUO
	 z45uR0MTY68WO4edk4+5MF9ikpbo2yhrfkf5S0O3tTHyOYuSSbttM+/JWuJpZQV/C+ZIK
	 MNJiGwM3s2TGRf2127PlOK4l5YQP/dirR4QxEdW/VY/Jltc8XmY3edx8ZXK/z8PV2RAfQ
	 eBJEB+ROE3X6F948laNfGXLrxetPO5Bd/C3F6Z7ekIf9p4f14VfLQPN1gHcvwe0ugoRyj
	 bNSyPgc8gTfiwKm92O1LjnKbkWvfp+7X548YWNsoaVNQoyw7cYs+BVpmHYqcial7qUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQ+Wyw+B;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3349F606A33E
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3349F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQ+Wyw+B
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2495637f8f.0
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769373; x=1798374173; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjtGrQ64cw4srRx8DxS4ESwx+pkb+V1si7eLSKlqKHo=;
        b=NQ+Wyw+Bi/cXv1QifGLC5aCTZSdXy0go9p/uiIHw9BGhrfTzwSbkQY9odvkhGphEHd
         K2pX1+rkmUMsB3+xkhdKfquPyGjCMGvJvJbV0ZFhaR0L5Y7Z3q563aTzsr/cw9XEi0jQ
         ky6p4K1RHieAa0a2sNErLM2BeuC4u2lVVX4tn6TUgnFEGzFNtdiD7RP/R/UTof2c/8Y3
         b7+bHJzgE81zHxY3CzirscN4qE/eFbGwu7UQ+e4TFS8C5fPSIcExyK+nB03XPMJZMjaq
         iJMzmkkzn1ws5yYR0gM3wizZgfF43b9VX45rLRrGLohKvPwo3MbQuNA4/uFtYHCiVy7Z
         VQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769373; x=1798374173;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjtGrQ64cw4srRx8DxS4ESwx+pkb+V1si7eLSKlqKHo=;
        b=t0nTfbPyJtNAI9EmJXK2zqQYKgEG9nv3eIZYhQ0TBMw+LT0Ik//u0Uu0CpgbT00ylZ
         RIAy/jhC7SAV5lFR57PPNeVz4Hdaie/+aov/1ayIlgEhrUmBImwOKL7wXlLbAJauM5Fk
         cMenGA+Nl4KD1RuMICdidOLEp4TU/Q5+hhrxiYqSMH38MLZUuJUEbF+iBC02lwusUpxJ
         glGCUTMOHRB0FjGYbuefzeFNMESLhkkKlOXPzhh/lro52vVnUeJgSFiMyOPw5q8lJe+Z
         VtD14lWGm9Rn4RGJ5gwinzPEU/51H0Q+JcVh19MluzqF3CFHKntVedksK0GG4YF2ZuEU
         UfZA==
X-Gm-Message-State: AB4q+uFnsz41AR8riwRjesUd28aOmmcHW+/auE0NtjiIdi9Aj3i52K1l
	gbd4SP2VY2fa6XY5VrOhrmXjBdoEtk/fRmVuR6LBMuo8727BZUsvUc/pEXWOREKE
X-Gm-Gg: AZFdTZfYe9sjXY7wLHGJ/mLbBSZdGTcX7PjSDaUy1K6toLWulBRB9Z6fxAQBoEmuo6s
	3ypNyu/sIYsQGymXoE3kmA3dwr6xwsR4xxhLqWyM8hSThLYt5YANv8pzz8C/D/XeIjyHFqEWXl8
	37E3FLq/x26aN8+hLJYIixa4QOegbAer27zP7588T0IsxsCoHkSvOAqbfHekjGh9qW8YPALI3RC
	HPLBxIslubVbMVZewIJHbD1q5MojnwHiv87rViY6vUlGrufNzRy8DXMaXJlhjxH8jOprOZT3e6S
	QYQqOk4lt7dzC8+omNN4pie1LdITaWZfjRRnRUwwFr2TkDYuUZ25LxCa++DlAo3aV9Q/GpX9Ure
	uB1O08Jt9MH9gKbqbD43c13vVJXQll39fVGVlr+HJJX2jzkfQm5Zv/xa1UY1P4l+WfZ5tBwxbol
	KAB9oF83kKZE8agytbic5zw6/G7lFLAolvaX4/6BXYNRaZuhZyW+Hg25D597EHFfR8Fo6RtfMjs
	cti6qNf++7h3FpySU+TPYnkkc19+wn4OffjGqkiLuB41Hrrr4mMOH/fD/0p/wfhZFr+fFvwzy0F
	vlKgDtSx/WRWhaHb1YCOBBJX5ipIhK5sKwH2oail4bbIkMxyQcsGBiGwKOZNhFBvS+Ko0ean
X-Received: by 2002:a05:6000:2484:b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4eef68eece3mr6419942f8f.33.1797769373646;
        Sun, 20 Dec 2026 04:22:53 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:53 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:18 +0200
Subject: [PATCH v7 04/10] iio: adc: at91_adc: switch to
 device_get_match_data()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-4-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1281;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=QAYRrK/+wwlXmPnmtjYnAX7c81YfxumicL7iWAOk62M=;
 b=mJJq+kVWYojIWPODGpW++dEU3roWWxfbUvaGWLOPyGir2zxGFkv2bKxRb0v5EA6PGKu4NxIhT
 DV9jmBpBh/+Bz7mM7fBOR/9JzYUL5hDsx+2U4O0EYmb15+KCtL0Md9m
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Use the firmware-agnostic device_get_match_data() instead of the
OF-specific of_device_get_match_data() as a step towards migrating the
driver from the of_* helpers to the unified device property APIs.

device_get_match_data() returns NULL when no match data is found, so
reject that early with -ENODATA instead of dereferencing st->caps later
in probe().

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 6da6e79b9181..b6a665a1a29d 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
@@ -1003,7 +1004,9 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	st = iio_priv(idev);
 
-	st->caps = of_device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(&pdev->dev);
+	if (!st->caps)
+		return -ENODATA;
 
 	st->use_external = of_property_read_bool(node, "atmel,adc-use-external-triggers");
 

-- 
2.56.1

