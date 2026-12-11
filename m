Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002475;
	b=pR3QH4EGc4XrMfuq6VLb/ogU4+FSGPP6W7k6g0tlWAlUsc0rKCKCLEQlfH/6JbvuuyrF
	 +2x/7TJ62wA4XvtA+1oVUCNI0jeZ7rXjY/oNthfMUVNoRZlw1RAhRKZmoxaarNzEMz1ou
	 TOq1oOtlJhN37IVjaba5s3klFMUGEbTJBc0zdc/F1zslQVjs4KLL6iY659moWoCHTBkTF
	 F/fTnopd/3NsvmDa+aFJ+xLXzxIt+Np06P0LPLc8oZJZYDbniAkWXJ+z3SmRQMPffbYyG
	 bo1mAUkEchNPoFRGL9FRo4sx4/lyEer/sG0Nn5v6OUaDwR8aPonzZYKOdgq/bKeUrSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cw+FSrEdbVXDKDRwl6zMfq7vlwtWezUrwkn4nzAJt6M=;
	b=rkiUxkYapdnSx0y54ysSZFyIdjlmCq1Ac+IihA2J58lhKPjPkt4OJY2suVIPT+wg10ir
	 /r9nX0+ZU9LWWbvh8O7IQN3LqS8YsuvDAQCQCgpNodwHqHvsM9WJ0GZ3T532A/3St/fyX
	 By55XFwk09/AoxuCQdtbj136BRwn27kBCz51S/hQ93InixfU/vMnfXYlQ9LxutFp7Muis
	 j2Y6KHgLnx7A6nANlSzbUQUF33CxmDVK2coGvINjZl3PPhPelmrha72Zyb9xlJOMKdAOc
	 d5/nLx1dSe0WanMRbV/g7uuHcMwm6HM23nreHHfnXQdoubRvZd2H4iK04PGLWzp00xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDkP1vtl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534EB606A331;
	Fri, 11 Dec 2026 15:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDkP1vtl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797002475;
	b=WpxZJxcNWn9mHzrfVaJ74gDKMF1fq8HvFizofrnF7Bb10YRoW1nLvLc35lkH5Z3PJwRt
	 QaAkT3ITWulKIeXNWitbu/QPanQxq7VrNgEUOHiZI97DSQhTFdeRJ0D95eMfSTkbrPE+Y
	 2tnHFismk+KcHCQJ5LsItdX4YJ/DMKm7uYvpa5PP2myzmngWSF2byH8s2cJmxGOFzMTH8
	 2cb3/OnAZFAHlbKbCAU95ssAjjeTs77falEkx/7gQDntWWJwNTv3gyDcGFdoLhERHt/zO
	 j1SkAm8adyC4qUu5XsAe2DIabp1g7jcRvyVVRGwlzLIrEtEgBVMeQULwvryaQ+StNSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797002475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cw+FSrEdbVXDKDRwl6zMfq7vlwtWezUrwkn4nzAJt6M=;
	b=FBtYLFmmDtz9CQfbHoq77Z3IPcXEXIkzPCq8Fll2R2IVHaDWPjROQfiat5ybup8XJf6K
	 46To1v8XVXziSy+QOgHKEwMtIzcUvepNQuMDDK1Qy4Pk+mNJRy7Oq0dCn3m6Gh+gTqiAH
	 4cNk1MpKcbDpI9iAbg/SMFjSAwKjCToWGdnNBSRUudB8Y0pl9onwKIOtJcGPJDtWbAL2M
	 Nvk673diDswP4yKB03RUhZl3gNHu/csx8xOYGTgpF6mXpi5bazqZfpy0j1z7UEWrYy7Dp
	 ItsJYcQozbIHXxbpLFv26TLHqoURc27LOgqTAHmKdaGGuSJM6025bcS473uhflFaEIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C6BF1F01566;
	Fri, 11 Dec 2026 15:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002475;
	bh=Cw+FSrEdbVXDKDRwl6zMfq7vlwtWezUrwkn4nzAJt6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UDkP1vtlse+qGc41rcBd1uz1vMHM8QIbF55iuQdZY0xoq7WRd+5XZoDeWDTw7lJwE
	 qz2b6quRfYfAwSlR6cWmB+TPHm5rpc8n+eO3Z8BJHOehxCtITDZQB8/Lrr+yhmRPZF
	 FB/viEMWr99nc3ydU9My03udbXVmJr/78nBtie/KdWfrishG0RZidUNVYJr7Y6m4qP
	 ZJ5MGqrZUtnrzgSU1dNq+5+V7CSF1N1OTiqatiH82t20/WVlha/rRxMDYAs967Bm85
	 jXpnXweb7D+1cDPfjsD1JugY3FymA/KyYwbemuKBjQzlNCBz5Z/qLEVD+Zma/73L2z
	 4aDl8k+PDDHEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC1A74D869;
	Fri, 11 Dec 2026 15:21:13 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 23:21:58 +0800
Subject: [PATCH v2 3/3] hwmon: (pcf8591) deprecate the driver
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
Message-Id: <20261211-iio-pcf8591-v1-v2-3-803462724b7a@qq.com>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
In-Reply-To: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002519; l=2181;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=FtOvVyWe9K7I2CaQ6LZqy04B/XvisqiAfjIWw5uBnnQ=;
 b=Q6QlWbWKax50S3BvZ12up4FONrYgGPOtuDfizDiq5tt12cZlVBqw9vo/mFKUAniWktqr0TgC0
 8NQxbHuhU5oCI7Sqekujg2CHUxKuiD46fuvgqKtG1NLWZDqkv5ETFH5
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


