Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695690;
	b=QH9b7dClemWyujMajRvUzsvpWsue+CnN63yGV7saFncF9ivM63EpUi9VHA0obyiat7OD
	 RUiYNXu0XRqfnTQHVn67UMl5OmqfjqDnGRiwcX0TvhStUIiHhzNzbI2KThJj1nV70q8vU
	 Az6Km1KSFYE32xfyhBejtVKQ/reIhcSPhl1qMbRFn+wcG95Dcg3N4fFYl0i4zUNbBnf9r
	 5KdXZHb+4srWSnjnVjL/WSRiLq0+XObqr0b1whAfdHi2/r78qmvwyFIA/Kki/q3cdVPTp
	 0C4OhAPLbQuJBXqDPgQ1CEWyp18RZH3wx4ESlhQxzomUPGsn70eItbHJXB1wwP4Kuew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695690;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sf8KB0tTWUzTyjnYKS+aBA7o1Np4USzg18WIl7hW1JA=;
	b=OG6IEbrH828Qy+2fXRzLJPgstlaukM2hHjGicHnsHcHUC+ZZuTF9fACFNRL1nmsPwBZ+
	 zAXxoXCOK4kdFPBhn62fMNhz7g4otqYmwkrwNjx42qZ2gOFR0UQvFlcH7DYDoNzHe097S
	 YcBIQ+fYT2upA8yYmM4o7zI2f3rCB8fp0OrzA5nX643U4FkcN0XI/ui3NC7YF6BJMyYYJ
	 fpvvRHla8cwBeY7waKQsOdcFqyQ29MZxm5EuBORwChrWJ1ULfdmYcA/kp/lPW4GbNrjqW
	 pwXnzi0Hah0z+KmunYcCqHbdGxFDr9ynavkLnJlNTHqsMdEHhBxntOc2rQ1s6Pau1fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+Fvq8qn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF5C606A690;
	Tue,  8 Dec 2026 02:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+Fvq8qn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796695689;
	b=vHmxHkcSdE9Dn7VrjNiSG80mOK4Ig5hHnRlUWda6hZr5R47DoLMQKsmCc5I9ifESLhek
	 mm0CHJZX2TxSdbQG5s5NQKNZEaxkkEpq/QgAl0sdLjisxVUOf25SYouXaLy8v9SIUb+KC
	 wGM7ykRrz9tZNsCBut8gRZ1d9dlZMuvekoCVkBADSdkvHoXdNo/shZ/6XvipIrCHLwpSr
	 4emoexx7ck+prqORO+GnEucnrkdo1SUgjT79fn7wk3j8Fzdx/UizAmHvF1oYlJpmriixo
	 KtWYqeRwbSDlVgHI21CV+2DnQ3L8FXlxAeCKPeg5uEWPugWOoSVReuYyzngGDxXKdWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796695689;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sf8KB0tTWUzTyjnYKS+aBA7o1Np4USzg18WIl7hW1JA=;
	b=V1PzwQc+Ejoh6XrKItfzBeV7onlwv0CbB8pSR+2+Aj/8uiZKUgiFofVnVrJr09HGPMo+
	 6NLL/4/8WtrT/aDhkOROgsCZMVvpDHBN6XZEDLNQR0LLlJxNLOd63xCbt9jAzrgqBqibE
	 koE4VbbOX0Ama4f70SH5W+3Tc6JrSZXN/P94nw5w52Mimowp7l8IFw/NUhk5xByUzcavh
	 VKX7ISCQGkOWJjbmS3PaN0OeXA3zH9dnYNeKhp0yYAtorv64yYw5e8Pug2SZkjiVq0VAK
	 MZOUhNodw98r3clOHP/NOo7rvKMaj7AukL4E+jyO4EkOS/TuLqLZU9yUJXPnW6hZlbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C8FEF1F00936;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695689;
	bh=Sf8KB0tTWUzTyjnYKS+aBA7o1Np4USzg18WIl7hW1JA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I+Fvq8qn95vj7uMJy61rOCg2P4CNp2gPvIIVWInbNUuiSvI5ie2IAzLak0rXeJ79j
	 BdYEWfZd2dTSeVHiI1HIcfV/odxtgeXeBRdrtj11gIDkN93CCX7+Oj+stB6mglT4Tj
	 Ez1v1DvivUc3sd0hL7pvyzR7uoasxiLZI/4rSj7lH7H6PYMWS/9C7Vt3hCxBehdPbC
	 r1OTjQ0fguxH03dTZQa42mbryIHe2sJqccYnNNjuJpcIISkXNgXjNfl5lT1DUHvE3E
	 AGeLTEXe3lBKTE3VWPhUA6rj2cTGrYNeh5WaqZ9wYYaTZWB6AAcfwWYabQK1ChP9o5
	 ByMKxI3TkCmxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D06635109D;
	Tue,  8 Dec 2026 02:08:07 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Date: Mon, 07 Dec 2026 20:07:17 -0600
Subject: [PATCH 05/11] iio: frequency: admv1355: add suspend and resume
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
Message-Id: <20261207-admv1355-driver-v1-5-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
In-Reply-To: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695686; l=2865;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=NNwuDclQeT0dReUK09QGjpl4fgc9xQJfZzm5xdYnmxg=;
 b=Ge2mr/A/ModDt0auO11RapE+BK+bHKvUt8N1SirYqd2Kemz+2y7grX/KpzgYopwe5o5FOWWJ/
 SzxGsuz1t7rAIeHe/YGgtn3mhv5I4czC4WOHNAglh0zywRGd5R3IoSs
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
 drivers/iio/frequency/admv1355.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
index 4e579077a428..5393bee27768 100644
--- a/drivers/iio/frequency/admv1355.c
+++ b/drivers/iio/frequency/admv1355.c
@@ -25,6 +25,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/notifier.h>
+#include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
@@ -87,6 +88,7 @@
 #define ADMV1355_TEMP_SENSOR_PD_MSK	BIT(7)
 #define ADMV1355_ADC_REF_PD_MSK		BIT(3)
 #define ADMV1355_RF_HS_PD_MSK		BIT(1)
+#define ADMV1355_CHIP_PD_MSK		BIT(0)
 
 /* ADMV1355_REG_GAIN_LUT_BYPASS */
 #define ADMV1355_GAIN_LUT_BYPASS_EN_MSK	BIT(0)
@@ -1415,6 +1417,7 @@ static int admv1355_probe(struct spi_device *spi)
 
 	st = iio_priv(indio_dev);
 	st->spi = spi;
+	spi_set_drvdata(spi, indio_dev);
 	st->half_duplex = spi->mode & SPI_3WIRE ||
 			  spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX;
 
@@ -1512,6 +1515,42 @@ static int admv1355_probe(struct spi_device *spi)
 	return devm_iio_device_register(dev, indio_dev);
 }
 
+/*
+ * Disable the chip while keeping the supplies on, so the register contents
+ * are retained across suspend.
+ */
+static int admv1355_suspend(struct device *dev)
+{
+	struct admv1355_state *st = iio_priv(dev_get_drvdata(dev));
+
+	guard(mutex)(&st->lock);
+
+	gpiod_set_value_cansleep(st->enable_gpio, 0);
+
+	return regmap_set_bits(st->regmap, ADMV1355_REG_POWER_DOWN,
+			       ADMV1355_CHIP_PD_MSK);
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
 	{ "admv1355" },
 	{ }
@@ -1528,6 +1567,7 @@ static struct spi_driver admv1355_driver = {
 	.driver = {
 		.name = "admv1355",
 		.of_match_table = admv1355_of_match,
+		.pm = pm_sleep_ptr(&admv1355_pm_ops),
 	},
 	.probe = admv1355_probe,
 	.id_table = admv1355_id,

-- 
2.43.0


