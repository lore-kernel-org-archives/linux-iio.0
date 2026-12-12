Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069259;
	b=uarwcFtkTJ5T8THsxyEyhXlHzjjaiNPO39brLq6MVs5I8SDCJxjl73HkRbXC6wuIEGv+
	 6yJXqUUyhAiRzx6dCBwXnD0ucEKQW5XPIoJTL4gDlFcd1f6OQwdJUlJdCyxvHclI/VDLv
	 onltzThNVAlDm6ePY72IZ4FXE6AlVIFU0E5DTi0IoI7MJios85t8gNNN6LWdda/5drPrQ
	 JpFCyLFgYPATBB+OiVLVpBw2BQFInHHP9f0AhmwFpEniciLKOacXOrHnWDIQVrhQ3/6CP
	 kKD2PRs76rL2Gni5IKr5FRaI23O0f67BG1oi23mKl5w2dxE65yhskR3FRjyUeR2zweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
	b=d7bgT7cQMOHfL9cuUBPW35dVvVRFDBzYA4QvuXgITJWkptIJdbU5c1lI5YUhpo9Os4EH
	 +TFWYRyYwGskuV7H/X0d0uMDoUXif1EJIBmaFvFZCb66XRQ/GEkE7q6lcSM6G/fMEfmxe
	 qHInz8GpfHDXDoG9W5PolpEHWIP+moTM4ZFQyidoL6Og0vrBAx8sS4AVlA2oY4Pf3ZeAg
	 +cDXIB9nrjRzXb9dBg7zUy5P5jrKRYYUof2UdYhAtXgCu8RniaFUfZ5/1x3nWAkS66f9p
	 lUjMtQiFq8qJw8iKMqmTS8NN4uoZ6x1K3r5JSVSBi8QEIlzLj6LLUW8d+8+MJZv1ujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZLEDOC3;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F85606A32E
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F85606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZLEDOC3
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1133786e87.2
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069257; x=1797674057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=YZLEDOC3ca2HZa6s9iiRPeE5QN3sN3IrkWQ8nOo1SzQfVoen0DT+GHYuz3dNv83Xp3
         t0sk+3KESEXpluVXazOoaqpHau3MHQ37HFSNDBoLIff5vHC7sV2sCMW+lFo9zCnI3/bg
         n3zUPhV6q6kLJvbiqnkhe0wBKBVDoc0eya6Hr5CIrmMp0RHbamlLUdsimdOtsV4m//3L
         lU+EAQMf4wwVn9U6GFwNNFpEh0UO2YSY8ScF46heyVCP4l1Fn6ftSwkSITuKv1IFBkm5
         jTuGSl2ed9idq7f4hTrFspsVlkhMq10cr0wN8zMtZOWjABiFqJRbKFNe8qGFMHuvlZ2T
         81AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069257; x=1797674057;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=T2bwDzNqozpV6LLaMxgLbrHaRnqAXf0iigE0aT4rCIApeCIecSFoDCPNk9cA+sGdYI
         jWinWbiZzbeZkH2rA2YXM6MbGevBHt2kodbm0dol8mq/pzlk490bWISzlYXDoXc+XfY4
         N/hVX5/hmnmpQbfYjLMLIxsXQz5Np2cTYXZzxQ6WDr8OGkY1/VedPxvz19qzBFeAGDjG
         i76e0y5OYWSk6DlbpikLBLuX1EGR39VqGW42x+vWwn1M+8CoR150ccu/ZVqoXPNR2nuC
         WQOK0qCkK/bRVZD0c9N/bY3TY3HbSvNqgCqoMrmZM9Brqk5pQlsEWAFm96xNpzqYFdzT
         VVrw==
X-Forwarded-Encrypted: i=1; AL+hErFtOtx2VzAA0JoHk4o0yM/SDQ63fF/HCW7iR15/cjx3u3wA2ICRtHcdh4V/rxm8HuxUpT5UP8Kdqy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx6pBjfSchWuBZGacSIdeTYWTvGVDf2eCcdP5IrtUHSX9kBhMK
	/pWAVEvV5aCabe+v07vdhFyUEddSdi0maqUq8RIUZer3FQfSaR+9EWYb
X-Gm-Gg: AZFdTZfP6x3h/BgzWsEB1tIeSE7L96A4vMRjWZyzZnzIHG+4NDa/+pl3TcuhpjlOsSK
	ar2faZQS+pUK6zRXVBs9SPCaPvTTmLyTZkThONJlRK7LXaPYo/8BIVPpibvPAaIwuB5OiTH1gzW
	whwrIGVK0z1qmTkEoXPZYkytCj/16KSahW4RqBtoTAS0ca+5TrRGcLwmdSfFMVaYkB1Tp4IF9ia
	GfiYKcKsg9lfnIbzckrKCCNQfE/iV/El2J2kc2bjMMvQugcjuICvokS2waucOCeAkvviWT9aLAX
	6kRX7nQODQboJMOKYwhDctXkHJAfeQxLL9u9DpyqR8+Tsgu1U0WQpPd+XCdLUYarpFO01LnfVoZ
	gz3fgQ2JZYMA4gwP0HdAXs4Miqxz/ZOOS7b56o7nD3OVrt2z1e+bu5e/PEnnJ+rJWzlVnzWl4U6
	4Zptt656Urvsvy6/Dh3EQIzu3oGoBnoOmmCTtBzCMWvEfilp4Pbf4vSO455FQ/WLL9dlKs3joK+
	Gi/tvPJR8UES4Fr2DQoaCXOVMGXmIGZDkX2C+6yMRV5j7jva9S87pGitAM2VZoK3vEN0oEEKUVx
	uQEBdNB0g0lvLPdO6KjWB2c/dNcCoL/XYaxt3TXnzaARcOyYXhAVS1rLjfzJm5nDjyFEYRitAM2
	HiFb1oZw15VnS/MMJ0q8CXB+1AgYUj1dxdjrZWaM=
X-Received: by 2002:a05:6512:15a5:b0:5c3:bbf6:48a9 with SMTP id 2adb3069b0e04-5c5189b1914mr142743e87.61.1797069256907;
        Sat, 12 Dec 2026 01:54:16 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:16 -0800 (PST)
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
Subject: [PATCH v5 6/8] iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:06 +0200
Message-ID: <20261212095408.134360-7-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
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

