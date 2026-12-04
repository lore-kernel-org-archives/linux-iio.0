Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407877;
	b=05E66Qh08kXxyRoJbOyqtO8mvJowpcg1T+jPVh++K6gFqGxHyj5IcKsEgPvUzlYst9Mg
	 /kE6b1FoIki23bUyI32783uwae0OkKe4D/P8fHlsNRAE5MxxQgT5L6QZyw8TRaROj0hcX
	 ZzPC/cCtJlAz+R8IyZ20DG61uRLRIzqHtI/3+xKbpEzDkqPdFZSJy6Luptr7ldp9qTFmL
	 I1Ae56f+dwce0U9gQtIaCpU1//LkyjRJtrmdOqAwZDd6qhr3h87V6ZZNYQcSK1IAiN2to
	 enGUz17stB9Xt/kIP+3QSOgdVuTsJZqMFeroGtZ7tjcR6sOFE1PcBsUgkOH5PmttQtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JJVI4i0dNSiCtJZg+xWa51aqKC0AkBko9RbQqw87yAk=;
	b=Rn0xfGThXQU3EI3gKMG8D36KAmkuxNovjL5zzk1M3aV7phojmTFJIw8F+dHTOqsnmDbC
	 t5mC2Q76408LhLwuHG+7U8/1yXZ/yoj9pxc1x4HuDaT1TjX3AY6x5nTLohVrG2nTa4fBX
	 w1dqyC8HMAqXiqnAJM/28WBkwmThKP1fH4qzfY/FZkzomOQgRKegv7e1A5zXOHHqfCI/L
	 BCPTkQ1O0ikiAGBuULaAbi1OBIibhkMeqJ5036KmPHjreFITe7SC5f6LOxvzzGtMv/daF
	 aU4xw8155ZTO7SnqpLW0aYyNNhgQhhcco+V4AJX1N0eSb4R5/j8SPM3gPcFOLSwKIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ST0RR45P;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40FD606A68B
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 18:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40FD606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ST0RR45P
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so1108398e87.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 10:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407875; x=1797012675; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JJVI4i0dNSiCtJZg+xWa51aqKC0AkBko9RbQqw87yAk=;
        b=ST0RR45PbqEThVJN1zt3vFx3KJSy/CvfmTbVB25qvRkOXA/oP4V5krxvzoXpJiYooL
         J4zNuJPUbYQIVD931ZCPmy4OADy6+lpSaUQfCTEDW1w6GhjZuGN2jphB7M/v9h5LHmec
         enMPJN0k2C/vG4yFI7CTOaeT32nSxzx+F1uSJhQMDSUfi/AS+bKuotqZJmcpTWde+Y9L
         dTH2CtMWgOXKRyz/mknLpqq0quKGllQdjxxvsk4fBLI0CACazRzhlbiumXzP4mmHPx3V
         uPHtj9Yz2b1xscx0i49GwAuzyKwOMKVZRRw+3kiQghsLaUhVGAqkBIwx9PXz/26rLi2X
         THWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407875; x=1797012675;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJVI4i0dNSiCtJZg+xWa51aqKC0AkBko9RbQqw87yAk=;
        b=sdQmmzBZEqWXqK1XEaa5Apa+zIotvg/MPJjOglkIg4Yrf5jmVRHSGcIe2gmPaMsOx5
         vwAqZsyAcavJSxzvLaFRirh+5iAo6w057YniMZtpXTvZKJny3Ydu8ASfPKv4teOaG+Uc
         WgotqGWSQLj5TOpYUKGcom5M1ajgopr4oyq1r+xXdttudG0kKqdfKP/duyjCdPDkTj38
         gqYZyH9e0NNPRCxpwi0TwzdgS0Kib4dyMgiFTB1SsegkIje4qqIFVVA7vpVK4AIruV8F
         r7kD82SBUrnyTIqKDBF0f+3fmvIZbfXKTgPwnq0iz0zJ+rGN4c1FdTm6ZWdRF0cgueSV
         k2lA==
X-Forwarded-Encrypted: i=1; AL+hErGcZxQX04wmZathmo232KGoyinNT0WAoGkKBEh5XSw4YgQEe+5MmQYwCOH9OhZzDdWVjIwbBcMRx1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WHukgxJOSrCag8GwvoB7cR0LDglkxSX2TsNoZu8JkoKILASQv
	fpdfz7muGo4amoo+aSSESxrnh7hfm6PtQA11zRmiXNetxdmWj/Kk6hfc
X-Gm-Gg: AZFdTZdvLRqwLx16r4GzvqviAqRCHnMryKtNEtmnnTKLO5NbF8cDOXp8eRwBMkm1Clm
	gv4OeqQfrdBqkTqt74AcclF9ONEEG5rn/1mGCKTPzIKsBwYkbYOiSL2MgUunWljHEdIvT40Iapv
	tK6dDWqvYcOF6ouSXEPDK3i+esagcGujCLVEjHEKbIDbFsBfdi5cD55FQxKAZ+7/7j0qvYlStsx
	33azRMQxe8k68xd83fBUo2qUXH69S8KZG2SWSdK9o7sw5KPYFN0x2ILMTod2DzZIhSWDydL2M57
	zsNAPs6lS0mxItcbUUIH5f7ExlHUxtSMLC5Gb5+q+oWkuU91/3rr4LScrqXniJSSPP3dGym97jL
	v4fKgaQ3RZiA9QCdEFtRj9gDGnnMSFedSrlJiBDYiXZcb4Acw9Tjrn8YL0TmrAurxTLq8U7v/t8
	TT95WNIulSNoCqKbgXiMOBSRlWw9nB3xUTDq4F7Q7ndUnGyC/Ms34Ml14GRLcyhwv6nZR34xlkX
	SB4YtrImiiH5LDgoMF3BA4PB9dl1K9lWd+a+9hpXgQRdGJ7RvzoztqL19j3E04pOrVpoBs9Nsfx
	3DoYI03hu3UQr6z794Qi5ScMqNBkbe1BDJ+qA/DS+FuCjl4O5gvqNOjIS9ZQbCGcASR9FUybhr/
	kOj7LnJ6HDk1naKc05y1SFxnhAo7ZnKObOtjJIWrA
X-Received: by 2002:a05:6512:2308:b0:5bf:dc0f:4d72 with SMTP id 2adb3069b0e04-5c38616e503mr775008e87.16.1796407875038;
        Fri, 04 Dec 2026 10:11:15 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa37a3sm790311e87.67.2026.12.04.10.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:11:14 -0800 (PST)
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
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v3 6/6] iio: pressure: dps310: add debugfs register access
Date: Fri,  4 Dec 2026 20:11:05 +0200
Message-ID: <20261204181105.150419-7-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204181105.150419-1-zoone.rupert@gmail.com>
References: <20261204181105.150419-1-zoone.rupert@gmail.com>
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

