Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089039;
	b=rgF6HAlHbFo0uPg+CSRXbi6LjoEx87fyTJuw4lxQC7aSW7mgZuOfV9szwJ2mGBIcJWHC
	 zE6fATgQxAMY4f+Ea0AQHbDtySEt8o4/VytyKDP1+bJG0QxYKew4qtIGkMG223X1/3Khd
	 i1NMHTETY90F4RZe3JgzLVr8MPmoECB1euhxo0O55i5XkwTUmVpatYFTHyTYFgykH/uhW
	 krYV6p3gF5qhtrAmwM2QAjZ/8Ton2NCK1zuRHmVlpF4H+cJoSn8gShv5qD1eJjhE9HKKY
	 KTCJyluBf6xeNQU5I9Yujgz/qATejMZOxGCcTDE7Sc231uEInuUHoYWlD67CymRTDOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089039;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ldSoaD5f8PzlH8LraBzwkz4a5KWk6JfMpng2IDOB0hk=;
	b=vd0ZwmvR9Mraca3VnQWEPQfz4+hnwiTLpZNiACNv+b9q0roiWPm6aS7ATOPp77cgsFUV
	 gWvjCEh/CfIOHcRodd3/Zk/uKqWy6hxMpsqapoo28L04vNECLNJWXgcbOhgzUFiwaU+J4
	 Kc/9VWaph04KMcJR/DCOSW080ONyURkdoj06bCTj6XJ6bg7m92tTKCT+BM6M4LAxK5tQ9
	 a1PT7Gruf386FJnIX8y+K5J+h/pfd0uqXVpCsP6Gw41fjNs42tfVRDrKVkCKVwwhxuNYA
	 1v6cbBLLc36WkUnKTbkjZx5Xy5p55ZD3dswzo7SWnuNzFDmly/2pWpLr84RuwWvKfUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoP9bIdG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D14606A330;
	Sat, 12 Dec 2026 15:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoP9bIdG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797089038;
	b=ufZD8yGjFpyu68HB2mn0SRo9dqvP7DiDF96+QS7RjfeIudFgPH/p33FmIi5nVIjhBYTv
	 VDe6DcuwuhOlYIo0JKDGrCSLnj512yT6l24byw6q9fxpbWjPQL4iamY0wnwCkjjIEbCXw
	 okFBossXTUYlqVM3D0NgDr9c0pAP5WGQswD9TNa9+X0+EzurkC/ABl5LLo7YiBGBHhShG
	 x+M5xs43o2WWM88AuEeF9Tm2QAocOsbBifh52hWTfqnCE8A0cXBzPTJZO/PkoBNcFnN25
	 6BA6ia6SQ6YrQFXpiPxihQGtWBEH+qkApup8xSS6P1/6rJlAAtYbodto78oRBYkn9bQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089038;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ldSoaD5f8PzlH8LraBzwkz4a5KWk6JfMpng2IDOB0hk=;
	b=sdbPmaLZ9mSzqQD/eZvI9PZ/AK4j89HzqsjhVHLQDH7HETP+8fl0AltUgJjYf4dFbJuA
	 5OM4OB+JamfjfpIV5u95HPtF1vBgeElpvIY4z06iwEjVCpX9RwaBN/3DPGLFDnj+43ekM
	 ymoCRap8X34hJi5DwU4dnE3TICZXKQsHSkKmWMd9Sh7Aw+lLhlVNoI1VhAMIyQePPkEnv
	 9uj0Mr6ivnk45ym+rS5l8vNQw/gqOG1YN9ciU0GvrAfwzD98DLiAOqYt5B9PML2GntjIu
	 Rf4kV3c2KmJ/kp6dqA0yhIS9LPXsz9K5aIk/z/LxSrcYP4s//PFgKvr2IpUi+51gaqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29AD81F01567;
	Sat, 12 Dec 2026 15:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089038;
	bh=ldSoaD5f8PzlH8LraBzwkz4a5KWk6JfMpng2IDOB0hk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hoP9bIdGKVIonC513QJbn6Y7JvgS7JDQjsNsvSM9o98RMqoQxvG6TbXMH10g772iT
	 kFIeMT9tJNDalU/snDurO/7MAyEIkzcq1LmGEoa93Z4FYEs+Tm6tKRNkYGhndQpXvI
	 MwQZpQxH0uXbv6gjwhRJ3+7lewy7kSpnR3yJN1IQWNsUjgjUrG1opbp+1RyFW0Mj9K
	 7Owbx0WXAT5aqRZpFVIBHFvqlx4bJdw+zvknbxSIjC9vdZfgQgV6k4vkazWKNvrewS
	 ewQlU4ULwpw5SJy9H0posjzTQDNUVFjAThe1e55A2znmXB+quvd+w7Qbiq+IilV+OK
	 4r2VRJORCLWag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB0E452F61;
	Sat, 12 Dec 2026 15:23:57 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sat, 12 Dec 2026 23:24:45 +0800
Subject: [PATCH v3 3/3] hwmon: (pcf8591) deprecate the driver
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
Message-Id: <20261212-iio-pcf8591-v1-v3-3-ea1c1e66044b@qq.com>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
In-Reply-To: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797089085; l=2227;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=J/g3uqPmuqksGMLLZMDATn0vvJbRz5E2vGQbR7qsMAA=;
 b=m98ifXNAdMDHs+3jvfjvMKcTYYDT2nOGQftY5CbNQqrjksn4yCVZaMu3z/r4ZV9Y2J7x6H3cQ
 DuAPUWFdkZhBtgcP7XgDbTUSdFu4ByZVgBiRHZJjBmYEsF43Kx4pMa4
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

Mark the driver as deprecated, make it depend on !PCF8591_ADC so that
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
index 37d8611932f1..db22622ccdaa 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1962,8 +1962,8 @@ config SENSORS_NZXT_SMART2
 source "drivers/hwmon/occ/Kconfig"
 
 config SENSORS_PCF8591
-	tristate "Philips PCF8591 ADC/DAC"
-	depends on I2C
+	tristate "Philips PCF8591 ADC/DAC (deprecated)"
+	depends on I2C && !PCF8591_ADC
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
2.56.1


