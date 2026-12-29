Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558381;
	b=S8bF6gjwVADMZiywODnNqbbDwBEXDBofaReFt2fX3Y2cv586zwyedln6o2Hjq/R6yXDM
	 wxIksmqW8LC2InlVA1zDBPWbnCIYstPSDL/0eTS2ywpldNuUVoeOcqKB5aTDzS1PdyWjO
	 3RV5VTYkQ5CROahWqtPNkd2ihPlBorC7qtNKOvHrOtYCP5HCagyp7F0i/TO1zmmc+ruRB
	 AwcfDYOdMsbqDEGNQc6Bvf7798u4hj/eZPb2tIdsKYlpCMSWj5jjlppv9CVtXyJsb0bL9
	 Jo90cYFDzYbidWPHbszwiN7rl59gsV6UhSyqunx6EPK8yE7dK0+GgYpW7jIapGFNJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=woM2Twy2VV3Q6fGaYbYmux4nvXw89srrsN1uTYpWPVE=;
	b=TDB5T1qNFdadG5RIHY6RugcPVXW20OG/PAlOgfOH0E84/LzzpKFv+wM2mNT92dPXPLk7
	 igqmnRF8H/rSCb7DA5Bf0U72NF9pZopxqP2N1Wc9XNmqR9GN79wiFa6mm/EnJPMIhrWk9
	 B7M9s5PMzAgQ+GMnt+Gm4mEN4k7CTEO5lcirAUbgRxl37muDG9go+BmdyBPwLp4mbLRkN
	 sTqdSexRkSJ4pP3ZR4befmcTbxaVCHMNMewIZ/bs1/GPbIWjyWOjF1For830Cl3N7rsWA
	 2Ioero69+CWqtaYnFMdKjpY+i1smAM9PhRouLpdKo/Khli73xOcI2IWINILzWx3QE4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3KFKszG;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F11606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 15:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3KFKszG
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f16819c856so1644904f8f.1
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 07:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558378; x=1799163178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=woM2Twy2VV3Q6fGaYbYmux4nvXw89srrsN1uTYpWPVE=;
        b=I3KFKszGiRAAKSh06Fxv6IDQDPVA7lYTeBrVnqta5DS/npXN2o5bSPhbLbwY7pTxf4
         79SIbT0I7+Y+rB1mAKRA6uflyoLRyua0w45/SdiykGSN8SndmDA18dWMvGZYEhreEmJn
         FZlPxhdDzhmGmYUZhPOgU1yFbNA4vHFatE72Qt4RaGil6BbNyLxAOa0jOXmiYP5xIVZK
         CE6cd9UTo+LHla/SYj5PDUlkj6MyLBY3QMCnfOTHmTpZNfdCJa83xSNdmkAI1amg8qUH
         FRpVIkX8a4JZF+2eah38LugvWsCxfNLQx+A5r6PNxxPGbh8i3JsR/6dZwslNUJ7wehdJ
         NYDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558378; x=1799163178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=woM2Twy2VV3Q6fGaYbYmux4nvXw89srrsN1uTYpWPVE=;
        b=2YtetUPJ5hsmKd5yV6QXe6zmUR5mqe2H/nATntKa6XadtrgzhDdT8+X2sv6/gTaLJ0
         +HBoJA80FDcl1vjRiQp70eeETjHraesnB36MzV8OpaK4ebnAIPURbEfAMm3izh6B6fun
         V/2C0haR43hY74486JEyNgKv3TxUiDJFLydNqzXTq28fWxX0FDyVTnKKa5I0BagcW4J9
         W/bb9xojgZ4TbMXpwo+nHx4Tf37tUOHNR6XdP5JTOjmAlYFsRBH/jOLyikpiKca5bjIo
         apCfiBtC9jsdwP7iY/4kKv//QB2FPr2qLmX+bNqdQi2HrAOKCZQxi8lqWpKEnfte1FRz
         I5ow==
X-Gm-Message-State: AB4q+uGrIBbjv5V/8sQmNLGT7WEgx91tiOTg6SD8EjngXMCmo2u4g2V8
	Sh1v5ErWPVcgqRkWa4clVgpy1DbtHXiAqMMjgOgG7OoqahQjLDnE/TGaoEQ0v4PKOp/R9w==
X-Gm-Gg: AZFdTZcA7ZoAB0HZkfmQ5lUsKtChFzq8/kQAm9E1oHD7ZCAJVH3UhRsMQF/7iHRtNr/
	twX9tZNF0MQXlZ/ffgBAD17DL3PYkfEjuq1WL9YsRk9oGq1qAFibfzI6UirDTYhONGj4gYdrdZK
	07kknQzDFZ2yUmRy5eiVnxFGEsHw9MIM/gB+sh+0xan2z9zQWhi08X3gQ11xd+dFzQQdlDco0iI
	yL42nX9y7qdy53p+a5C32sklCYIliGd4zy2afnHbpHtrOCw6Oz2O3bGBkyV5AmzgQjUkPARu1rU
	nio2aR56qUqe2a9GFWIKsJFzFYG7ceZHPJgIk6+eqt6/iw/lj97LdZTe6/XTMd5wvlwasojnWvA
	B0yUUjv+B6w447AKvzmgDnxC5owSlXx8IyOkt+HHj5BNfCM3eO1jZJIBfYNBCHfSC5O7NRhJEhL
	KerjAPCZKphCKwEwYHpLGffYfD6WS6hXc1ZsuOXuU5lHwI6PCDhjdfZ45SW9gYkbRXG9t5gmPrm
	v+5NoVepSaQuNmXVu7kM3uw09hdD9jrcEP/z57t88Jvvu11VemNZwJHNKwUNoUvowC2Hz6OLxgH
	mX9fNN8TREo+YCrswLCAnuQOxC2FDbyBVzAq+QtsUojRlcxFe6beC+BDsbwIv4/fhwJFqiu/ftN
	g2lpDEcDirTigYzBTE99L+CGbsMm3dH/aHN0oyrelYVLFXRT3NlUJDSW7jNMb9x27rHAyzK1uM6
	dUZSNTbQcUXIg1GfZIBmJ8a5FCuyFRtQWlkYrP6MSRk9ITJN32svg0SHNvpeegoQ==
X-Received: by 2002:a05:6000:2287:b0:4f0:fb6f:b43e with SMTP id ffacd0b85a97d-4f0fb6fb91emr42438836f8f.3.1798558378308;
        Tue, 29 Dec 2026 07:32:58 -0800 (PST)
Received: from istiaq-Laptop-13-AMD-Ryzen-7040Series.. (p200300f017202700ce5f2b6a7469a79e.dip0.t-ipconnect.de. [2003:f0:1720:2700:ce5f:2b6a:7469:a79e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm8789201f8f.12.2026.12.29.07.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:32:57 -0800 (PST)
From: "Md. Istiaq" <istiaqmahbub84@gmail.com>
To: jic23@kernel.org,
	nuno.sa@analog.com,
	Michael.Hennerich@analog.com
Cc: linux-iio@vger.kernel.org,
	linux@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	l.rubusch@gmail.com
Subject: [PATCH] iio: accel: adxl345: Set the default inactivity time directly
Date: Tue, 29 Dec 2026 16:32:41 +0100
Message-ID: <20261229153241.25545-1-istiaqmahbub84@gmail.com>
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

After changing the output data rate, adxl345_set_odr() passes two
zeroes to adxl345_set_inact_time() to select the default inactivity
time for the new rate.

Call adxl345_set_default_time() directly to make that intent explicit
and avoid relying on the special meaning of a zero period.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Link: https://lore.kernel.org/linux-iio/azPCJu_f78-SO4wd@ashevche-desk.local/
Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
---
Built with W=1 and tested in arm64 QEMU using a mock I2C adapter for
ADXL345 and ADXL375. Probe and all 16 output data rates produced the
same inactivity register values and sysfs readbacks before and after
the change. No physical hardware was tested.
 drivers/iio/accel/adxl345_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88..454ef2224 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -979,7 +979,7 @@ static int adxl345_set_odr(struct adxl345_state *st, enum adxl345_odr odr)
 		return ret;
 
 	/* update inactivity time by ODR */
-	return adxl345_set_inact_time(st, 0, 0);
+	return adxl345_set_default_time(st);
 }
 
 static int adxl345_find_range(struct adxl345_state *st, int val, int val2,

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

