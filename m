Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797692761;
	b=lKEeJDpdUukOv04f0aMXZ6r/EwqvuqK+a583RowmaRGYenaqRDTDGhHcqKAQPBYv02ol
	 mpPmQ08uRYJywgbAPB3yNwJQhQSbt4sdR5TlxwfZedQXG6sGwk7UZ3OMiHpu7Ubepa0k+
	 Qe5spKX3KxzPDYaoBdShhlRKDLCUXZsOay98oDQMsxK1cVYrxfs9rLhxGL0Z0K8jv7ymx
	 FP3BVR8CfO3lVbfidCosBkvH+KHWIbqtkPp2Ejb13KGGLzIl43ZjhliGggjTlenM7FyQJ
	 yI4Soz6V3gat+4ewSGirXNr/8HzxZrP4I2y1shT17w8CmpteRZGJcmaDok4wdOguSoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qo8Ss2P87TBNoyz2fglfu/XFBX1EUAQa6JLNFCnIqrc=;
	b=E9G8zqq6Ui+vcilqYBQ7u5XbcWIXw8/pp2kNbXhA+Y0UjlTB8pWpakh2FrfBjSYdqgEZ
	 /zwPYrtIj7BxBPFQmpYe+aQdKkp7vSSIK5McpIWkiLnVnoMlCAvBVFYCWorj5kURUm6Z1
	 HO2P3vDfz4tjo91HNpQHpzIKgGzCFjS1XtvNublhmmiM0G/RNRh6H0W5bL0NL86KreU7R
	 e+fe+lDck1tdPPn2GIAZrEb1RHlsRnd2SYa9VXCLdr0p8YOPYKO1+XIghgg48n5I/ib4x
	 ziLuu+46cpimxNiLqx0pzWo/ZGBOol/plc6ohP7z7wEW0XAPZIua+u79SLM8mYhsDaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d60bRqoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA755606A339;
	Sat, 19 Dec 2026 15:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d60bRqoo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692761;
	b=wEbujW/DLSNlGqAU7/LVnfH3QuL9MkT0YwqEBDIGI0r10SnG18uCSeziJ/ZpuOTDIaE5
	 G9s+Y2AJtQijlrU11sfAT5XYbA1uYIyjfCZqt/kveb3xjtBd3SObNS4MM8XUtv4zjRucW
	 fhSLwrbrla2oklIgYpJaARrHsgfB9nvVMWCqpx9EXVTUZ1fWVst4ZJEbhmE3dP8df1Yz7
	 wgfzquLrudpHska7jHwaiWVQqTMykNroYQTeTC6neI270EzYKCMSXYqtBl/3sBlWwIoa1
	 FxY6+66qbT1+nIbZNIe1dPxrk9+yerLMdh+YTS7rgQChnVctx6acJU3caerKKzjz1Pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qo8Ss2P87TBNoyz2fglfu/XFBX1EUAQa6JLNFCnIqrc=;
	b=vPFdyyk7BQiusbf2KelWnoxEC7kvFiTcBFHc3QY80w/Kqir1IWZy2ELNLW7EQOJxUghx
	 dwUX7GoLi3hKyRN88AantFO+uhP5eDJeShwdOPK1uGvf7MBWpYoGHaNxpXIh4DxcwkP+p
	 wruiI/LBpOI3J4uehQpPwiDR7mvOkUv+WmQS+TeM6c96B0rvJ5hiRc5bFYaO8tnG9cPUS
	 ZUhUtw+L7Ni5ULqZuwlpDKJdlJHnRdAEY9l7GlqXaw53tV/0vt4hw5s4S9No5t1H4kWnK
	 DR0MbHaYUOenoqbl9VI8DiznXTuYIkU8vR1m0YENONR49LQsOHitR+W072eUjECDRew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 910E61F000DD;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692761;
	bh=Qo8Ss2P87TBNoyz2fglfu/XFBX1EUAQa6JLNFCnIqrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d60bRqooKkM5JnZUoY3iseYZuO0oown+2rJX8lX2MaYhcXev+ZpfEQd54AuvM2Rsf
	 R/yiHE/nSAbbG9Ky59ATbku11gYQlmJMBxZzyukl4TZbnBDJFGL08vls3kqufhmi6p
	 KC1NVDftLuzLs29+h/Slyo615tkHkEqq9YGBUtMuImTbZG4qtE8HNyLgk/Qx6WMwbd
	 O3Gf9Bz4Jm++TN4pQPK8irX8mjKUnYtbYVO/hjg4vW0DVrDzV2k/YpSaYvW/BWnTN9
	 GDN30ZiLhj5/L6uuvhQ9LpYL2rwzwMw/GwSZjN6WkXAUnRQnOJLJiiqAdsyAxNeN80
	 y5INhE+Oj9g1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A93455907;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:04:59 +0200
Subject: [PATCH 3/4] iio: adc: mt6577_auxadc: convert driver to modern APIs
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
Message-Id: <20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
In-Reply-To: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=4970;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=rnHXFEzKqXincWJplqamo3tjms+NVkTvhfi9XV5BSI8=;
 b=7l9WJtomcY7FzCKKdhsHbz7LeoGEKtUBF7zEMwugcYPWbkzg1QgMGIDU0ccegb4MF6sgbiw6J
 SPpJ+OZ66MMBAntFscd60Gv29kMKBF/SshgU+m+MmnHOxxwsbIlcmOy
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

This driver already partially uses devm_* APIs, except the mutex, which
is initialized with mutex_init() and never destroyed. Replace it with
devm_mutex_init for additional debugging features. Also replace manual
locking with guard() macro to get rid of goto and return error in-place.
Finally, replace &pdev->dev boilerplate with local 'dev' variable.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/iio/adc/mt6577_auxadc.c | 44 +++++++++++++++++++----------------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/drivers/iio/adc/mt6577_auxadc.c b/drivers/iio/adc/mt6577_auxadc.c
index ecbae90ac2ed..bd856c6b8bbb 100644
--- a/drivers/iio/adc/mt6577_auxadc.c
+++ b/drivers/iio/adc/mt6577_auxadc.c
@@ -4,11 +4,13 @@
  * Author: Zhiyong Tao <zhiyong.tao@mediatek.com>
  */
 
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/iopoll.h>
@@ -117,7 +119,7 @@ static int mt6577_auxadc_read(struct iio_dev *indio_dev,
 	reg_channel = adc_dev->reg_base + MT6577_AUXADC_DAT0 +
 		      chan->channel * 0x04;
 
-	mutex_lock(&adc_dev->lock);
+	guard(mutex)(&adc_dev->lock);
 
 	mt6577_auxadc_mod_reg(adc_dev->reg_base + MT6577_AUXADC_CON1,
 			      0, 1 << chan->channel);
@@ -131,7 +133,7 @@ static int mt6577_auxadc_read(struct iio_dev *indio_dev,
 		dev_err(indio_dev->dev.parent,
 			"wait for channel[%d] ready bit clear time out\n",
 			chan->channel);
-		goto err_timeout;
+		return -ETIMEDOUT;
 	}
 
 	/* set bit to trigger sample */
@@ -150,7 +152,7 @@ static int mt6577_auxadc_read(struct iio_dev *indio_dev,
 		if (ret < 0) {
 			dev_err(indio_dev->dev.parent,
 				"wait for auxadc idle time out\n");
-			goto err_timeout;
+			return -ETIMEDOUT;
 		}
 	}
 
@@ -163,21 +165,12 @@ static int mt6577_auxadc_read(struct iio_dev *indio_dev,
 		dev_err(indio_dev->dev.parent,
 			"wait for channel[%d] data ready time out\n",
 			chan->channel);
-		goto err_timeout;
+		return -ETIMEDOUT;
 	}
 
 	/* read data */
 	val = readl(reg_channel) & MT6577_AUXADC_DAT_MASK;
-
-	mutex_unlock(&adc_dev->lock);
-
 	return val;
-
-err_timeout:
-
-	mutex_unlock(&adc_dev->lock);
-
-	return -ETIMEDOUT;
 }
 
 static int mt6577_auxadc_read_raw(struct iio_dev *indio_dev,
@@ -256,16 +249,17 @@ static void mt6577_power_off(void *data)
 static int mt6577_auxadc_probe(struct platform_device *pdev)
 {
 	struct mt6577_auxadc_device *adc_dev;
+	struct device *dev = &pdev->dev;
 	unsigned long adc_clk_rate;
 	struct iio_dev *indio_dev;
 	int ret;
 
-	indio_dev = devm_iio_device_alloc(&pdev->dev, sizeof(*adc_dev));
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc_dev));
 	if (!indio_dev)
 		return -ENOMEM;
 
 	adc_dev = iio_priv(indio_dev);
-	indio_dev->name = dev_name(&pdev->dev);
+	indio_dev->name = dev_name(dev);
 	indio_dev->info = &mt6577_auxadc_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = mt6577_auxadc_iio_channels;
@@ -273,34 +267,36 @@ static int mt6577_auxadc_probe(struct platform_device *pdev)
 
 	adc_dev->reg_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(adc_dev->reg_base))
-		return dev_err_probe(&pdev->dev, PTR_ERR(adc_dev->reg_base),
+		return dev_err_probe(dev, PTR_ERR(adc_dev->reg_base),
 				     "failed to get auxadc base address\n");
 
-	adc_dev->adc_clk = devm_clk_get_enabled(&pdev->dev, "main");
+	adc_dev->adc_clk = devm_clk_get_enabled(dev, "main");
 	if (IS_ERR(adc_dev->adc_clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(adc_dev->adc_clk),
+		return dev_err_probe(dev, PTR_ERR(adc_dev->adc_clk),
 				     "failed to enable auxadc clock\n");
 
 	adc_clk_rate = clk_get_rate(adc_dev->adc_clk);
 	if (!adc_clk_rate)
-		return dev_err_probe(&pdev->dev, -EINVAL, "null clock rate\n");
+		return dev_err_probe(dev, -EINVAL, "null clock rate\n");
 
-	adc_dev->dev_comp = device_get_match_data(&pdev->dev);
+	adc_dev->dev_comp = device_get_match_data(dev);
 
-	mutex_init(&adc_dev->lock);
+	ret = devm_mutex_init(dev, &adc_dev->lock);
+	if (ret)
+		return ret;
 
 	mt6577_auxadc_mod_reg(adc_dev->reg_base + MT6577_AUXADC_MISC,
 			      MT6577_AUXADC_PDN_EN, 0);
 	mdelay(MT6577_AUXADC_POWER_READY_MS);
 	platform_set_drvdata(pdev, indio_dev);
 
-	ret = devm_add_action_or_reset(&pdev->dev, mt6577_power_off, adc_dev);
+	ret = devm_add_action_or_reset(dev, mt6577_power_off, adc_dev);
 	if (ret)
 		return ret;
 
-	ret = devm_iio_device_register(&pdev->dev, indio_dev);
+	ret = devm_iio_device_register(dev, indio_dev);
 	if (ret < 0)
-		return dev_err_probe(&pdev->dev, ret, "failed to register iio device\n");
+		return dev_err_probe(dev, ret, "failed to register iio device\n");
 
 	return 0;
 }

-- 
2.56.1


