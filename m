Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798598299;
	b=fviw7rXihiQbUjjTa2kwJTBgrcxK3qXUgFhselTXU5PpyvCQcAGAKUjL7jLDXk7Uz0Mq
	 rCDhFpw8a/30p8P6r+9u8HGk2y8GrNEqkg/QqUZlRM01NR0jJLZhWHDFaZrCxhdTWjwRj
	 j3Md0wtv3fytUuVFW/BcKoDIoS9xDPBNVNotp9TRHkS/bU9SGolJp6rGjTIl7BcAN5cpC
	 zN7K+BHUkSxcOu45wd0SPTDXlyNDHpjvL5Zq9YjaxUR47JHofbexK/i1DYIxZ8T1VFBd/
	 EfQEbffIatsziJktVf0H7GZ8D/cU/8JqIGtc+QMnVA5gFaZrmU7JbgOPjQs91w8q2MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598299;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0mQw5ysJc2/06e2Kgw5iopnxGjiEwFj+aRJImWV+MAo=;
	b=vaSZz5a8NHliO6RcAarr7luqT0Br+ZT+ekFLLrx9txMTR1guqY5/9JFx+2z/pvCSGhUY
	 5Qy6PWqmi/Er26XY+1hKTf5l3mqjlPPVWT8HtWLVqlsLhmiAjnNu65JcGsW4Hdhc/FfWe
	 pLVShJz8rsUpLWDMbDRHniXrkEwZg/Fdu/W9bHn9oxUlNIYadk5irSiIR7s3qmxLhmcgg
	 4jCmZoK4firV/jAOkLQEf72l0Zz7fuutDlpgDDTy0A6GBHfav3x+w/66vTybYVZMMlGe1
	 aYiIGXAI/3KMGAIN0xZwnh9vw9toWoGcSyRk6gWMWiIJPTGlHMelUyiUeAKDMySK3uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpdWhTol;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9448E606A688;
	Wed, 30 Dec 2026 02:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpdWhTol
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798598299;
	b=rHlfA8V/zf2htzgi/cmORK2mzENLXoTWPqlm4lK7b30ItjSOtJaEvWcTxF55D1qy5DLW
	 wRIEfwidSUdm+7twCkJZLlGXFXAVsbGLs/jHw+aqcX05qwKVO6S3/FG3EVyfUakGAmr6g
	 ZYmaGH6NeuRytVAWByYd42SEgepZbM6H2Cjmn5K2Dewoynmcl2Jxs8MyCVadj8b6e2Ku5
	 B/QXuYN3PBi2G+x2rjMvjX7IZBv2q7WX1+QCZkz+H14Fngug1AmHZhDUUOpKSf3AGzwCS
	 AnfkTC4F2TK3m5R2JdhI1gofixc2S85j8g/xzCSiwTzeC2rsp/IgEri3HBMu/dYYKzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598299;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0mQw5ysJc2/06e2Kgw5iopnxGjiEwFj+aRJImWV+MAo=;
	b=IHdJggAwyZs8/yQPktoauhoh/EcecERCMtts1zu+fMaI/Fhp4y0jNLJZO6KoatpZZd06
	 +WBEgckqETD7ho9ZgEGFlKA6Nq4PpOqWLTzrV4GFoinNex27JQAHtpZJ3AwbT4QOxkFAn
	 bnIMHkNPt1VvCtjeyEtill4GmB8a8MhCgyvGOkueofCvZJoIW6rwL3vTii7zgSoYR2mD/
	 azTNT7RZ+AqH5UHi2ROqkupk+ig3PhGvqoApj0ZEUNdGa8PYbgrAxlnbPGo2F8eJRmQ2O
	 7T0nxvfiqmpJ/SeBD895sCp5eBlGceNqcIl1hxVEQ06oomRQEdkTvPIplPlvslu1szg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7FA6B1F000E7;
	Wed, 30 Dec 2026 02:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598299;
	bh=0mQw5ysJc2/06e2Kgw5iopnxGjiEwFj+aRJImWV+MAo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SpdWhTolkOdwGaKu8WRZOUt9vgWqcZlpXNPVucDT24TNTurCPhKKtGmXrkCCnbODs
	 LxZNjd8BQvxneBquFh5LvMcrFrotOWn5C9HH6F6wyoIqk54bq7wbHVia3T4VNfxEop
	 VGRmGnO4bDPeWJFDrjM5AAcajMiTuWD0OrYww/WFMBP18+sH07jXaOWFaLksopzvrO
	 BVXRafpjqNEdpPK64TmXDKkUVaFT2XdFtPPMGXN6kynd4hTaQ+8aLaNlyBmmZmG0Tt
	 q/ZHb/3oCvhC1cWdlGh6cwpJ53+rc7JhrUOrqzCt4UXL/7pSg4ZNVUWhNA1unlNzaf
	 /mnT5/M7JYHCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BF0F58982;
	Wed, 30 Dec 2026 02:38:18 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Wed, 30 Dec 2026 10:38:36 +0800
Subject: [PATCH v5 3/3] hwmon: (pcf8591) deprecate the driver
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
Message-Id: <20261230-iio-pcf8591-v1-v5-3-e28a37bc427b@qq.com>
References: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
In-Reply-To: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798598317; l=2233;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=emp20XxgH4RZ2ziyJOzWxpaSG9nghxiqMNrdZqFY248=;
 b=pcAh+L2Nb4NrN9yUJClMQn/5gnraJWi1j3JwIhedb6o6Lx1FezxG/xD2B3dRaLecsV7TlOxVR
 nVXZp8VuswKA/wO8gC5igaQ26TDVGJabsU3ajLxkG6asgk/oioGw21L
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com
Content-Transfer-Encoding: 7bit

From: Miao Tianzhong <3514767322@qq.com>

The PCF8591 is an A/D converter with a single D/A output, so its support
belongs in IIO. An IIO driver for the chip is being added, and the chip
is also usable as a hardware monitoring device, but the hwmon driver
should not stay around forever.

Mark the driver as deprecated, make it depend on PCF8591_ADC = n so that
both drivers cannot be built for the same device, and document the
deprecation in the hwmon documentation. The driver can be removed once
users have moved to the IIO driver.

Acked-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 Documentation/hwmon/pcf8591.rst | 6 ++++++
 drivers/hwmon/Kconfig           | 8 ++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/pcf8591.rst b/Documentation/hwmon/pcf8591.rst
index 5c4e85f53177..3d7a5993852f 100644
--- a/Documentation/hwmon/pcf8591.rst
+++ b/Documentation/hwmon/pcf8591.rst
@@ -1,6 +1,12 @@
 Kernel driver pcf8591
 =====================
 
+.. note::
+
+   This driver is deprecated. The PCF8591 is an A/D converter and its
+   support has moved to the IIO subsystem (CONFIG_PCF8591_ADC). This
+   driver will be removed in the future.
+
 Supported chips:
 
   * Philips/NXP PCF8591
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 37d8611932f1..3621e83bc7d4 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1962,8 +1962,8 @@ config SENSORS_NZXT_SMART2
 source "drivers/hwmon/occ/Kconfig"
 
 config SENSORS_PCF8591
-	tristate "Philips PCF8591 ADC/DAC"
-	depends on I2C
+	tristate "Philips PCF8591 ADC/DAC (deprecated)"
+	depends on I2C && PCF8591_ADC = n
 	help
 	  If you say yes here you get support for Philips PCF8591 4-channel
 	  ADC, 1-channel DAC chips.
@@ -1974,6 +1974,10 @@ config SENSORS_PCF8591
 	  These devices are hard to detect and rarely found on mainstream
 	  hardware. If unsure, say N.
 
+	  This driver is deprecated. The PCF8591 is an A/D converter and is
+	  supported by the IIO driver (CONFIG_PCF8591_ADC) instead; this
+	  driver will be removed in the future.
+
 source "drivers/hwmon/peci/Kconfig"
 
 source "drivers/hwmon/pmbus/Kconfig"

-- 
2.98.0


