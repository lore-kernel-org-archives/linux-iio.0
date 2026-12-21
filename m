Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848171;
	b=e5pGGb1j8h9Fp0kteBp+gQDLkBTnN5IoiAg+SXqLS20VAJt7a37wv72aE9gAxPh0OTio
	 zk7Tl89W+GOoariOKVmk0+EtkKPqOaG2JdubD3gyPwQsXH/a4FPtH8jDIko+gC6zWLdTs
	 WFwWX2tOKQgHSzgXljMsAtFdO1merdid5FTUgfZtpGeMxjnc0THx6RTgsxus2fpp4vSz5
	 oHLg4tz2AX822e1SK784xTc50/BqR7zC9/Hyk2W+XK23WcsxVTVqGAlZTgl5oh1KReagh
	 ecgFy8Iwx9iPUNA4fft50jdsuthSU0+6tgweUGovnBA9iYHTKZgZNrLBCECKsHph5+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g4bcnDUiHynQr7HqwOwI98w2FCSKBQ3hdT33L23VqFA=;
	b=Qh2TyihxlzLIDAEUHDLBeOsI7/0DZP9IuEqVq86whPk5MAn5g40Lol+FG3Qe6CJ63URZ
	 JVq+lf/KVtZaiRktbavYZ3c3gSRYxTkfsLiUobTH52+S5uF2/B1vyJEBPkElU5mWA/4Zf
	 CIsO4oN8xF2fQioyGTz8l9brbDuLMd9DO+jvlhopvfnA6rLJRl/XD3+DzGEghmBUO92Vz
	 RmpeZIu3X04SQv//WHo3w/j+Ggj4GWoCCebpuHcCaTDUvbvk6zTKO1FhXHsPC7X1rCZBE
	 F1jkbhJ+I8IDN3a+3YBSG3EDLcKzEWeg5f5ojEIMBCJ35Y2jJWjk+ZfOer2mkaX6jMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDHjvprc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF925606A69F;
	Mon, 21 Dec 2026 10:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDHjvprc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848171;
	b=wWk1NSBz7pofy0I041Izw7uZe2lBgVUBY+xnlk1SBobLushZAFKtR2+HjnhX2QRnMFVW
	 CsxHc0sJoI2aL0gXDSimRyy6Ba9Fub78A/APpCQJBgCp5UO5fnWspqPeLnLLW16eJHwe4
	 eYdkCxL2PHTYu44CBqTJK8KXdtLJDnKWuYTdKib06wMyMyBgi5i4lQISz81ZFp7Z48yrm
	 IkIJQgMxgzf7yokGaKz758/rqs/nklJUqo2OR4U6GvqkoZ6V4TiPeL4m/BSgP+6etl2w4
	 bvh+WPuV2DbQEmJkltjffJXwjVL0sPrEvOqPLM1XO3doBAoAf2KRqilDOVVMv9cxI5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g4bcnDUiHynQr7HqwOwI98w2FCSKBQ3hdT33L23VqFA=;
	b=eAK9dYoV9YZJ74ppuXJrq2k0qwpln4qLgb03r+I+lU8zoWGURekhD/fOn5auRZtzwtt/
	 sXY0BlFs17cjy7p29/OH1fMl1YLt9f21ynrRxRxfmVuFtDlAOwXnE1MXQATGUDnvDNdJj
	 6464CKTNgb+KkfcZjAVq8HBpBzJmfmeaLys1taKVlr37oiQm/SdkNar7U05P8G4WrPCSE
	 HK3RhAB4ZKDCZ/r+K8SHSc0cf7UVhR0pw87hYtPLhAXquRY8R69rduXVo6snk/7VobbPs
	 I/2BnEjCeTxKgCa6ZkhWtS8Gq0njaa41BD2zJYgMBb/IBnfyqlvB4PfHYTMOQ0NGUYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E3BA1F000D9;
	Mon, 21 Dec 2026 10:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848171;
	bh=g4bcnDUiHynQr7HqwOwI98w2FCSKBQ3hdT33L23VqFA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mDHjvprcDlMbgrFz4y/t+h9do10HNRii0TKJ/5ZtwK7pDjkIvEfIe8l93grleFbl0
	 /U4VcOHA5AXGygnhxUwgDULgphCyL7jYG8VeEQVMJzqIpxEUv+ZAPpKgKQJLRWKi1Y
	 j3/nBSWHKFAOimhHhYZ+ddFvTi1qiiDnPsOHXT3ejymBd3QgglJbQGoZbrP4W+Yn0h
	 eaWT6I2vtbl3hcwlg7dykbBGz4mQNf0f/rIDC7MwyT4AAw+xtMXzBil/NTZdcatH4p
	 TRP/rrDFbJRBeJbmZu/7ftaiXFGQLEesSpLN3hyXLYe7IR5s6w7RXzv96yX14KpIGA
	 OChxBIvDJ1qow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B75F56170;
	Mon, 21 Dec 2026 10:16:09 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 21 Dec 2026 10:16:00 +0000
Subject: [PATCH v2 05/11] iio: frequency: admv1355: add suspend and resume
 support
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
Message-Id: <20261221-admv1355-driver-v2-5-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
In-Reply-To: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
To: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
 linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848167; l=3029;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=nG0uenOlephYa/nn36IFRMEK7PsMAN7rhMP7YFAuSC0=;
 b=uvS5aegIf2V2QbMK/oZoUVOG0ukK/HF5tErPATAQ4anhYTnfcnI2isucZ8QKSfz/guJ2VpkpD
 AeL8WkZi+uSCF3IjiLgH6gLWaAcjhr4MlvY4+54fpB605TdWV+sx9Kz
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com
Content-Transfer-Encoding: 7bit

From: Rodrigo Alencar <rodrigo.alencar@analog.com>

Disable the chip on system suspend, by setting CEN low and the CHIP_PD
power-down bit, and enable it again on resume. The supplies stay on, so
the register contents are retained and nothing needs to be restored.

The SPI power-down bit is used in addition to CEN, so the chip is also
disabled on boards where CEN is not driven by a GPIO.

Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
 drivers/iio/frequency/admv1355.c | 46 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index 35b01db4c473..52c6a13e1a0d 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -26,6 +26,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/notifier.h>
+#include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
@@ -61,6 +62,7 @@
 #define   ADMV1355_TEMP_SENSOR_PD_MSK		BIT(7)
 #define   ADMV1355_ADC_REF_PD_MSK		BIT(3)
 #define   ADMV1355_RF_HS_PD_MSK			BIT(1)
+#define   ADMV1355_CHIP_PD_MSK			BIT(0)
 
 #define ADMV1355_REG_FILTER_LUT_EN		0x202
 #define ADMV1355_REG_FILTER_LOAD_EN		0x208
@@ -1444,6 +1446,7 @@ static int admv1355_probe(struct spi_device *spi)
 
 	st = iio_priv(indio_dev);
 	st->spi = spi;
+	spi_set_drvdata(spi, indio_dev);
 	st->half_duplex = spi->mode & SPI_3WIRE ||
 			  spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX;
 
@@ -1554,6 +1557,48 @@ static int admv1355_probe(struct spi_device *spi)
 	return devm_iio_device_register(dev, indio_dev);
 }
 
+/*
+ * Disable the chip while keeping the supplies on, so the register contents
+ * are retained across suspend.
+ */
+static int admv1355_suspend(struct device *dev)
+{
+	struct admv1355_state *st = iio_priv(dev_get_drvdata(dev));
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	gpiod_set_value_cansleep(st->enable_gpio, 0);
+
+	ret = regmap_set_bits(st->regmap, ADMV1355_REG_POWER_DOWN,
+			      ADMV1355_CHIP_PD_MSK);
+	/* A failed suspend leaves the device running */
+	if (ret)
+		gpiod_set_value_cansleep(st->enable_gpio, 1);
+
+	return ret;
+}
+
+static int admv1355_resume(struct device *dev)
+{
+	struct admv1355_state *st = iio_priv(dev_get_drvdata(dev));
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	ret = regmap_clear_bits(st->regmap, ADMV1355_REG_POWER_DOWN,
+				ADMV1355_CHIP_PD_MSK);
+	if (ret)
+		return ret;
+
+	gpiod_set_value_cansleep(st->enable_gpio, 1);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(admv1355_pm_ops, admv1355_suspend,
+				admv1355_resume);
+
 static const struct spi_device_id admv1355_id[] = {
 	{ .name = "admv1355" },
 	{ }
@@ -1570,6 +1615,7 @@ static struct spi_driver admv1355_driver = {
 	.driver = {
 		.name = "admv1355",
 		.of_match_table = admv1355_of_match,
+		.pm = pm_sleep_ptr(&admv1355_pm_ops),
 	},
 	.probe = admv1355_probe,
 	.id_table = admv1355_id,

-- 
2.43.0


