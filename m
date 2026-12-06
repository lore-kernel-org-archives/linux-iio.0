Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551426;
	b=g6xMqbLLmG3PBRQnHoGjCgkts9qD1zaWIv4zeCvJBk6wrc/QoV4KSdqqhC1JEs7kO4ki
	 CwpTGG7ERh9o8vjubxkemxE9Cz6nmnftqd/89tHx9ReK4WJdF/cp6KFvOPwbc+oHkgs2R
	 OhiY4lSr24xSikSQj/fcz9iCMDVeG9lEpZqM7jBiyzDrCvB6P1WkAzsOk9AqfocKN7e4j
	 +/hl0uF8GD16nuvnFwToMpMIuX55JWQbL2Gbt+tmIvIRZwsj7qUMEOGq6J10WoTaXp9dq
	 SLaA9eg76FTAqEJI7PpLdQUbmlbcWvRKSv6h81pi7KeIF5ZFkp0PnNIiIL/ymYb6AnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JJVI4i0dNSiCtJZg+xWa51aqKC0AkBko9RbQqw87yAk=;
	b=lxNdmWifQ6vGLKiJ4/4GOTKgNX+GmI/+JkjZSUiSGii9M4wU9fS8S5qVLcieFwnrg02u
	 ZhNZtDr/WeNOmdeJMv2XcD+m/CFKgq6sa31SJo1jzNlmXUC+JqBNqOQACJWk8JPkDD2Yf
	 vlj0YFyEJ+6HEty79V7BChgZqQL04Iali54fX1FxrsiosyouIf1A8gk3blXP9NFuM+QnU
	 /e2b8gMyY/RXaXaw5rTZCvdLvxSLyuqRZnm6args4eEKCMesVDV0sdVLqMHHfGdLdrlff
	 e4IuHdcd/qZZSgyU+NYt0yXP27VXmEZ9n2b87LIHzutYglp5WbUha5DrjGBqBHk93kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFuC5Pz7;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1504B606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1504B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFuC5Pz7
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso20466111fa.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551424; x=1797156224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JJVI4i0dNSiCtJZg+xWa51aqKC0AkBko9RbQqw87yAk=;
        b=jFuC5Pz7pN5xqvMi8f5CniyRxDLPqubX8MkJ690etpQ2Z9ae2KvumK75Ch26HWwrQ4
         pDYkyzIGXm5srR2FnJGn9ziLAKKBTRBsTdx9DdfOVzMW1ba/Z7JUFwVE7bbNX2WX/AOb
         LhhRz7CRN4q3kkSX0HqfYpOu0v4uLVyLRuYYG++hGHoym/RZ8i+Es56GEkmariYc/NN1
         IbJPqgOjbnbExqHbwSCUzUHSozbu8VQpjf+lnmI5lFi1PMTnbiCT60/nRQK774udKo7l
         6E6crhvQWxuv7RupavGLcaUcnDi5/21n3Gx4G9J+vIRhdGuhwCeOE/WzNyjES2G/FPoO
         RfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551424; x=1797156224;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJVI4i0dNSiCtJZg+xWa51aqKC0AkBko9RbQqw87yAk=;
        b=fjmRshvv8hVeqnv6xx4T7O7Uam5LL6H3EFbgTttmmwcrIjGtmeruq668hSEEV+y9zX
         r92ZGwiJ1C1ZKKM/qrXPOeqKgysvFQtRLmyALpRtkcJEmSMqYCV8rdZVPYzD2td/FXNV
         FIawanPfGSxFBoEyKaEmT4xuTwuRH0ytEXWZjmnd0Zem+tAYN3H74/cWZLbIrow2Fl8Q
         9wLAzo1tklSuvi0RyPvcRyuOSPEWzV4+7z6WeJN82Q8laZJzgUYxzGBOg5WQKtWKNZnz
         FgHFsoOQr41ga6JUMo9KIE8wVtqHUz/ao9CXOu9cGdJIdlykcxj14lnU0PPfP3DxOXcI
         mdRQ==
X-Forwarded-Encrypted: i=1; AL+hErF32NEEcmy+htTejj2QDzkpoOqxt/pcxQhaWRmfBMPMZXJpYknnOzIl9xiVI99iOWwnn/UAg2INwwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRk8MhFF4wsZozLUt/tBktwzuzZ0wdtRJ1c7NPyOJOwUAdQcOm
	i5uaY//7Gd3azFHkA+3PCvilGys42hm7BPzAcH6fCbFMgik6Q2sbqGM2
X-Gm-Gg: AZFdTZfRc6WruST8q4PfPvvwAcXUIbIshXEAd6ox3HW3sTB+m9OYI7HSJNQF3vZo7eD
	HB8u0oz9dJUJl6yYwJLxPmizUCUuDRyNxxI9psRQvICwzQ6UJ+I9uHFmkmwp7DefyT5V23jd6as
	XY7ulrCCwAU8sn71qfTxHyd6XIExG42bf6ziFWPfQnqb/PDUq70p2lFIYmeZo6l2kMhYJ0b/MsV
	5ntoocCVJl8mTrdDX/LdfQRGTspgiHmjDDXxUVY33RN4NU2SXFHCap9nxMWcYmuUi0FD1sC7eDC
	HGm7an1e9FVAwEyE4DKRrmsPM1MpZeKQvIzpJ5ef68hY8NpuC6gHCejSpCNm5NgFw2SCAzqA6Wa
	FttXRiUmEoptu/CZk2E/sGkMHG7tq1waqw1Ickbs27K4wZ9gJnv2Yt+C7jjbZlxXN2VI2vm4QRr
	Z88lRZmDh27wN6FgvozRbVf9o+cf6AeIfIvBWzRJZggqRbWdkOpP1qVhOAdq96OW4zVRoyHmvGR
	mDtpJVHghUpeJKIYC6eAVgX1WFAQ7PM+p+WjPXHu2GVhZCGQs9eI5WSOo8jRFycs58nHX70dcPj
	zNYZCTk6i1vE7omlmDM0Axrv0hh+NEysANroAJkp5BeYTR7kYRb1Y9jT4liHWkSRSXTvs/z0fCy
	jcu5mcx2/gDWOX+MN9g==
X-Received: by 2002:a05:6512:104c:b0:5c1:57ba:b477 with SMTP id 2adb3069b0e04-5c386231269mr1713393e87.57.1796551424214;
        Sun, 06 Dec 2026 02:03:44 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:43 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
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
Subject: [PATCH v4 7/7] iio: pressure: dps310: add debugfs register access
Date: Sun,  6 Dec 2026 12:03:26 +0200
Message-ID: <20261206100326.45569-8-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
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
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/pressure/dps310.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 74d4111b5e29..ae132c188c9c 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -1557,6 +1557,7 @@ static const struct iio_info dps310_info = {
 	.write_raw = dps310_write_raw,
 	.hwfifo_set_watermark = dps310_hwfifo_set_watermark,
 	.hwfifo_flush_to_buffer = dps310_hwfifo_flush,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static int dps310_probe(struct i2c_client *client)
-- 
2.43.0

