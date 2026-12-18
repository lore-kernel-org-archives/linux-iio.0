Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589089;
	b=zmoxEwGeG8cSnXutET96yXOL+If8AE9u22MuoDYOCNm2DiXTeNjlsn5Ls9y4F2F3tAll
	 icJGpYgLui51/plxhZCu5SlmyMJ0UD85x+PUXw2Ruf92MwfPnICmCYPYicf05rYNm/lUY
	 V9fogXsSmzLX80b5u7Wfhvz2uao2RY3v+Ml2Xiy4KfYwoB00sSy55w7NnoMdwiaK1LJR4
	 lINDQY8umNfx3h71LLiF1h4qlCPMnovV+2/WRCPZKthMs5amo00bhK1PWmaa7VMh6qaJC
	 4PhWzOVz0rVGedHJXe7GqEmtCTDZoGY1BcIaA0bcTysbO0CaqlXaZAEy+2rE/HorTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zIRBQ4YthF/Ib5/ZusS4iNtspaD8P6Q7GuurGPQlylE=;
	b=bDuYWYFon+C9atNHsTqdQce8TxAB7Ni+/isW1zVe+W+fW3TOyYm/NWcuStwsdsWfXAWH
	 O+g2nJKffKc8AFhuImAK6ZwcurtPJHoAxnHGIpx96j7ZrcHx7EAKaM1NkGSKWQOVuOcMm
	 060b0B0Rk3NLfLeMlde7BjmdSvExMIc0YCTLyzyXTZt0+AHnsFrHFYHI6YpxbzfVdfWWD
	 UPNkRTPJlwVLWN8cjcseBOGysSbeYmYkk5pO3jeh/Nzo88Wv3WsZbM5bbgdDvjizbWuWH
	 SqfHZF2TB7N4Sqo98P+m+MkvFRj3gS5w5axYPqpn25Di7daXyO0WXUcGGlu+qthb9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKjkFCAd;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C000A606A32F
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 10:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C000A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKjkFCAd
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1417313f8f.1
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 02:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589087; x=1798193887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zIRBQ4YthF/Ib5/ZusS4iNtspaD8P6Q7GuurGPQlylE=;
        b=LKjkFCAdgPwjeqVWQ27giqjvFsVPRtobwcdzY6gY3QPDiMCLdP0V1x5WwjR+rgr6mt
         MBkGmcWWB60TKwH0EzPhU+rYsXhyOWKhxEW/TSXAQdx4VDNZ3cEtQmMZLKSNNtKNPvo7
         nYi2PltJKTW2+tm9nGWaxpj38E+Lxl0aBTMcc5OM7PMDUGSKhs1tPIiswfezjnkUCyWQ
         qyLlHilPHsVb6api6qzpeWMePlHle0jlh1R70bdXMAAlXuEv+DjT5Ta99jlZ6JgI851W
         tcLsX7H0sC05vqz0+tUF2mUiSMxma16ZmW5NVrWLFpYtTqDFQKEHFx//4ggisrCTkglZ
         lwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589087; x=1798193887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIRBQ4YthF/Ib5/ZusS4iNtspaD8P6Q7GuurGPQlylE=;
        b=AfbHME67fcgxvjP3+CZiSb1+w2lxQ3d8UXrIVJ8qz5NLdvcVGvy0nV0uSu5ekDYtf0
         aAAiudvFkPG7Ax1Cd1ApDewO9ks2yUuxUIKMKNQw13CyEfL+G78/V9EaPxOZwAmRP4k4
         jR7M5gbLT13KIMFedkmdePgbuRVSHF5htiqphPOrn3x4+qgO/cw9ZxExrnke5VhSMPsv
         yh7Wy1k3nEP5xemKUJeSsM1k5kepQD5ZZemtrNjylMUgJWfXGd/a+RoB6u+OJDcUw4uj
         ZG3J4D/Uexget+8hL41J32Cvupo0MvxSXEGVjrRQnS9ncF6nQ8fFcEQ5SCPZ9FBU/ma6
         CfvQ==
X-Forwarded-Encrypted: i=1; AL+hErG9jkxniD1vjheomtfd2ogMDEn62FCv0OefuosDoX6G7/ntV64FoVR3L3ugT8o/WeBRHnS6jWSjbtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBuHvuvrCD8yEK8xZwmuvhmOGdql3RhnTz/4RfYV4RcTJDUhE4
	drZUudE9rSaNkr4KWsx/WHqtpNPMj2EaVKEqycVgWtxjQY8j7eJj7zXC8YNNUisp
X-Gm-Gg: AZFdTZf0jFfufCFqKMW6NNsHQFTNoyTF+HldjbQTGjFRHj/JzJZoTZk+ziDrPop1Xm4
	fCr/W54AL6e1w8qRxJZR6sC87RQZX+TRCTx89ZcNDg2MZd7ScS1ZRf8SeZijgwRJeSgBmW1F1pC
	GJ+0sPqOPLGkUd/bJJE6TO3qWokMPj+jAcOhmhSW1rEs2UPuVK2/X6jdmHDNnKGpOt5laMHk3Ue
	Lwj2GxoCctKkvu2Fp2Gsw7xQIDzBjUAoYhkdNgQojVBOTwdG/ceKSlPcOmtc9mNAo3ylamcTLzt
	Abct+boy0bCEtledltL6aam3u5FkEmJO+WHHEEBA4/qGg17ty8uSb0+yol2tBPJ7CctlGt6ZjTh
	kcLvDSU/6rMhicGKHK3cWfTrk7I99vJ+kKopV9QlN2celbr4AwbVYQE7hTT8IftzXMnBNSmGxrN
	YUrReBrI0s8gRZBuE0x6pbsxO+zK1t7C2iA7f1hfzpFCfIqGKjA3d60lsri4bJBo15t7GA0HYQc
	Pbs21Epo77T//7JntP+pAjUA922WaQii5AFdIzIjtV8yTtuJKnGG5pqHw5wxzU4xoJcg2kEbqwG
	NPDaSlXj/ar5iU2ZxWT87a5efnFHTXMOfqh7WzeeX4OJHsJxXspIbmxa53C+pTqnqV6/MK1Ejkn
	5oXXyCm0Dyl2mPHI2/3zX
X-Received: by 2002:a05:6000:26c9:b0:4e5:3ff8:83fd with SMTP id ffacd0b85a97d-4ec1fa54b8fmr7781456f8f.28.1797589086980;
        Fri, 18 Dec 2026 02:18:06 -0800 (PST)
Received: from legion.localdomain ([176.88.88.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm13227629f8f.16.2026.12.18.02.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:18:06 -0800 (PST)
From: Batu Ada Tutkun <batuadatutkun@gmail.com>
To: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Batu Ada Tutkun <batuadatutkun@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: imu: inv_icm42600: select IIO_KFIFO_BUF
Date: Fri, 18 Dec 2026 13:17:59 +0300
Message-ID: <20261218101759.13255-1-batuadatutkun@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The inv_icm42600 driver uses devm_iio_kfifo_buffer_setup_ext()
but does not select IIO_KFIFO_BUF in Kconfig. This results in
an undefined reference when IIO_KFIFO_BUF is disabled, or built
as a module while the driver is built-in.

Select IIO_KFIFO_BUF from the shared INV_ICM42600 symbol to
satisfy the dependency for both I2C and SPI.

Fixes: 7f85e42a6c54 ("iio: imu: inv_icm42600: add buffer support in iio devices")
Cc: stable@vger.kernel.org
Signed-off-by: Batu Ada Tutkun <batuadatutkun@gmail.com>
---
An LLM was used to find the missing select and run the build tests.

Build-tested on x86_64, with I2C and SPI, each built-in and as a
module. All four builds failed before the fix and pass with it.

No runtime or hardware testing was done.

 drivers/iio/imu/inv_icm42600/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/imu/inv_icm42600/Kconfig b/drivers/iio/imu/inv_icm42600/Kconfig
index f56b0816cc4..c7e4fce939e 100644
--- a/drivers/iio/imu/inv_icm42600/Kconfig
+++ b/drivers/iio/imu/inv_icm42600/Kconfig
@@ -3,6 +3,7 @@
 config INV_ICM42600
 	tristate
 	select IIO_BUFFER
+	select IIO_KFIFO_BUF
 	select IIO_INV_SENSORS_TIMESTAMP
 
 config INV_ICM42600_I2C

base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
-- 
2.43.0

