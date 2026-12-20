Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755441;
	b=p0iliMEVBx6Vxg9IrcyiBdKbzB1V4YpNVC3/1WtvI01oTJSfJCejvsdnP/RVpeQPKppv
	 Ky+dpMmmJQLWwmIhZawpaKEhCEJY4/1LqitCWGy/uoOrtqle2/Yr+jxqug/Y+SJU/t9aM
	 tIT+NW+XKsxoMstzy9e183O8y+uo+bouZPs2hROU7A47Ek2C7OHYhuUR98YC4f1se9iqb
	 MjcN0+IamZSb3ECMFEn/cxKNpPK3NedzXJuhs9D6wBHYw6WE1UvENzBBIF58WNvkOjAPK
	 2NjAZIZ43fRkDTfKC8ajs54bZ7w6OLxbmeVyRMex8dSWLCZrJv6mZHmzQlrylSDsvPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755441;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P+GJBFr6c8qGofv2Llue6Zn/SEnl83zFR5IadXH6DEY=;
	b=j38rHyN/mmRCaE/ZgMM+WzJJchr9pPbzsqOp06a76xwKmH12kA97ioGsLLKU/O/APsrV
	 t6DTE5XxHA8qbevR3rmfFkXlnjGZ58EBk5b3tG8ywWkMkSxxUMHwCic24pxEnodNs/0NR
	 kYX+eY1OiNMqzlPgI4/o0XrB4iOvdA3+bXlJj00Ufr81h2YaWu09qvElRnsjk8BXneTRH
	 Cwo2pUc2hATgDUGF3b+5NsX7PEhusb/ShcwCf9pjaPj5I59QBTVq3Y34BbhZ1p73N84kA
	 NSRVewEoNiXnoIbE6vcFcNNT+RTJzX8bEMQBf9nAOkzNyezCTYqPc24lLcWW8ztABYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ4Ofp7Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D67606A33D;
	Sun, 20 Dec 2026 08:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ4Ofp7Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755441;
	b=Adej8x8YSHl6j9ofdteXwe8dLOpjDm0HzfoimTnimJ5bbyx2PRKCAsm86xgbkJLnXmup
	 8OZ7hOj5+0OYPqs00K7RcKAk6QnPWaHqG47waAoT3X6zbMzU/ElTriRii0T/U5bA/Ipq2
	 GUvoq4CK3u4nDr3640LHqDdiFFoEM6ChjzyWJSuN/5UdIWEu+Fl4yd1nZ8vEpn/kZvpvA
	 gPUSGPKZQWqh2XcqsuKCHPCDb5jnN6pncLVVtI0HnrvPoQsSiJqRIMsbqgpSia3TpBTaQ
	 GKdjSSxuvgdlvQaFz/79/wgyB8dn6vAZHmvIMyBqYpy6qAKJnadiHFjN0QPEp0MT+aQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755441;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P+GJBFr6c8qGofv2Llue6Zn/SEnl83zFR5IadXH6DEY=;
	b=DoTBlHglSCAVbalti+tF3xTEMAXrtuAoJfPllCOQJjPv390QSQqBQ3y2iAxo2afzZUlM
	 VENjE3DP5D+oFxCM5CEfcKp+wEmTk9OsBBczcBOw01LKeNIgS5eexDsOJrbXyfTBIjxv4
	 P7/xArbYpvKP5pASlI4mfvMhmOPimOaTOOrDVyy7xux1M1MtYkeFsmmT7FnCYE2DkTAfc
	 RBTOAN2PHJTOMvAljs9vd5v/EuvKh1tJC3Lgsh1//p0CRBPxKqudd4zsWUDxC4Q5QBriJ
	 cl5KIK/LA/jEp8sjNU4SKZSGyka1KKyh1kXDuLQEImeE0G2q7HJfHBrjFQZy7ot6Uew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E874B1F000DC;
	Sun, 20 Dec 2026 08:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755441;
	bh=P+GJBFr6c8qGofv2Llue6Zn/SEnl83zFR5IadXH6DEY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TJ4Ofp7ZDxGueses3Z8cc83RoKzZ2vhMlUFg+PX++L+9fRUtk/dEylyf6a55OmGBX
	 870NMPyNc8K8FiBdcZI4vQhaaN1loqw/JzFuWJppwIw9ynyHn+EaSezekkPKyoLovU
	 eVEm37HvDhPd/adlCH9xc1AmdL1qKl8XWZ0gL725s2ns8taOKGlhdrpO/ousOzXGsp
	 G7fWKEtg7+z43ZKIQItxOpbtA9s/UiqgZjBcKR3l2VsVbfBQe/JzFpyIBXjRDgdQM9
	 l2FCh46WeO93w/qaG7s9mF7dqS7lOmXx71GtVo1WB2a/Brb8/t2bU+PKq2Jn0eOE1K
	 07cHJilZmyIlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 757CD55BBC;
	Sun, 20 Dec 2026 08:30:40 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 16:30:47 +0800
Subject: [PATCH v4 3/3] hwmon: (pcf8591) deprecate the driver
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
Message-Id: <20261220-iio-pcf8591-v1-v4-3-5be1c0a301c9@qq.com>
References: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
In-Reply-To: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755447; l=2233;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=epq31VegQbtC39MauXkL+nBAWcb9ygT+sJafU6zi61c=;
 b=3/XECKnlbftcUr1jsCBZB9WMI+EcuRyjQBigwzu+dQpAVMlMtxmt8j882DKSDzOR/BfbzcdPy
 VOYbZPT2JzhCM4ahbqCxrx2GIxRTJkMEure8gTwG4YrGGSRBBYtFHiR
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
2.56.1


