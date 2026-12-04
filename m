Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374355;
	b=gqvBIsbr8nKQ0tM5XPjPAV6bkiQ6xIZOlnKLFMwCATjfVDf0/FY2tg8faw56J+tM3Obn
	 y1NU+l4oqRY5SIF/0IoK4GxVb6SXXQ61CEq7FIXXP0z302pyqGaxFU261gy1h9ngABO/x
	 7soS8PC8tSzcIo7DraD8w6ifpNDpAGHKB4DAk6ZDNe5U6J/ACB5h68LfwhN5wnMuPBawA
	 OcWUoBGGcEg5+pb3kR+DIHdHIZdzvvikIvF4ZNZ+wd69mK1ixs3xtAweNTeOOeDTVBbtq
	 qNPWQCQMg6gGVOat1r1CWkzUZsoKz5r809xsjs6Vr9Ux+ygKj9e8BDX/4li56omNLXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374355;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=UcnsnrHfS4R809lZ/Ed0rj5B5Kr+5KTeRrJl6uKXp6M=;
	b=lqYBiEw0DcdUEne13FZdm/Pz5SedaopS62Na3xJ9bkS2DL5SGT4rbMbZSHHsGe344CVc
	 SVvp1FEjVkUbWyqDGOuW6WjbIuhBQILxgxOSy6BobfArpD2xg0ZaykK4mAQY+ZLvN+6Yv
	 kpQUU0pOk1cJtLeiM01RSD658FXlBS86QS09zac6wgNBzsZbWN/7dQC1/nuNPBCYk2gZb
	 bUfW8vBZKRADA55giONGVWQn09mV+rLupHvUsu0k0ZR3w1aV9iAQjodP6zKxj2j1n/nGs
	 tXmx72KRM0/jWT4iDU3J9pbInF74W4dlBytC4zdrVWhHFPG7dYqQSLgafFmE44ehLHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=henneberg-systemdesign.com;
	spf=pass smtp.mailfrom=henneberg-systemdesign.com;
	dkim=pass header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=iVoqGH8Y;
	arc=none smtp.remote-ip=212.227.17.24
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B1C606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 08:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B1C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=iVoqGH8Y
DKIM2-Signature:  i=1; m=1; t=1796374346;
 mf=PGpoQGhlbm5lYmVyZy1zeXN0ZW1kZXNpZ24uY29tPg==;
 rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
 d=henneberg-systemdesign.com;
 s=s1-ionos:rsa-sha256:FrOEk10h7ywvShr0zoFDBTmYaKs+
   x99hnytSRwEvL7m/oNapKAkmPIV4ZU4iRH7igHk3pXUEizy58sPpg9TGwSfqWluwQEXlAlFPEGW
   4RrwIN158QyLniuY3rNNBQXVHZ5dL34JKTpxxHuHZyTACAmXLMcnKOj596TnSBlRGqcdEr1/uoE
   0rLquIs4r4mhn0NuWyuWpSqi7mnoQM2Bh9eQCHLqsFZAGSufUIB8vc8Z1gd7G/Vu/JBgLm3z6mc
   oYP8k/+c07F6mMNabJ+aKGb+nUNk6zihCVyf/VpOew3SL12gIYm8VFbVZ1qbydrO/hjMzsEwE18
   kh41wdRg3m7Q7A==;
Message-Instance:  m=1;
 h=sha256:
   0Ohils1Q+iGyaIIP9/i6NdXvXTYMbkq2ztzAPlUnhlo=:
   kZL4fVolePu4uxz6NNcaNmQnD/U5Aq1ZZcyjFoEM7HY=,
  sha512:
   bOZIB6yXYash8v1s/O7kYML3ky1rFuryiwXP0rbbFHMRJx0T8l9vd78JqHKAPKKszGA3Tyvz3u8rrLI/Q1xznQ==:
   sj8/SLuSvR3fRtOCMHDdBBrMcY6SSva2zh5tJoLh9/htnEmBnm2GtJC6YbbBMX2Q/dEraA2PXROjDoi2/C1pTQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=henneberg-systemdesign.com; s=s1-ionos; t=1796374327;
	x=1796979127; i=jh@henneberg-systemdesign.com;
	bh=UcnsnrHfS4R809lZ/Ed0rj5B5Kr+5KTeRrJl6uKXp6M=;
	h=X-UI-Sender-Class:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=iVoqGH8YMphGhc1rsH4GisfZkW4h/fc7XQYJginqeseGxDlOj2/axFNWOSpB5BDM
	 EeiuzK31hIGRdz7GUQ4XTqCUn2LmbXSoD6er7LzfowN+aVjuMijnFWBm7YKKAiGoY
	 IeG18RorWBOAVO78I9pJReyTIQMjbbHT/A5+h/RfBMs8GwC7Jqt2Eymz3rVN/reRJ
	 9W4V9gNKHSuQLq5FHTDSDnrQVIXM0bgLIFXu/BFxl8VYAlLwhEBR4jtJiDs3pIHxt
	 oJBIN/CvQvmHTYCDufFsh+i8srLYiBqZ3AoyXK05P9d78LRqkS6gsCA6u/tv9I3GO
	 wyXEAinmnvfZ78+7jQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue106
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1MgNxZ-1y7KWm226p-00kCXk; Fri, 04
 Dec 2026 09:52:07 +0100
From: Jochen Henneberg <jh@henneberg-systemdesign.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Jochen Henneberg <jh@henneberg-systemdesign.com>,
	Andrea Merello <andrea.merello@iit.it>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2] iio: imu: bno055: Fix reset pin operation
Date: Fri,  4 Dec 2026 09:48:43 +0100
Message-ID: <20261204084844.141321-1-jh@henneberg-systemdesign.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:jqozyBEapRtEQma7MppAqdf2TFnNUzAAQj3SBsgFexLE3j40Gvn
 Bj8eeLH4IsFZo9jbCnxCuMzoOnd68PX8RZmdFbKX7XDJ4BySBc7fuBBtGhaMhsnaIUAymKj
 Oex7BXbzzRoQ274G/OF0Aa4LD9Ewpc6L79V9gCgmq8yfoWK1cgHZuebhJFXDi4CtNmaZL4b
 8T2iowbOIbvMfw1x6R6uw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:v/5Zl/MnZE4=;UP1LeVru3lfhifcJizc5ZQAYNjH
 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

The reset input is low-active and this is how the dt bindings example
configures it. However, the driver code treats it as high-active
because the gpio functions set the logical state not the physical
state.

Instead of using the gpio the driver now probes for a reset
controller.

Be aware that old devicetree workarounds using active-high
configuration for the reset gpio will not work anymore.

Fixes: 4aefe1c2bd0c ("iio: imu: add Bosch Sensortec BNO055 core driver")
Signed-off-by: Jochen Henneberg <jh@henneberg-systemdesign.com>
=2D--
Changelog:
- Switch from plain reset gpio to reset controller
- Fixed typos in commit message
- Added 'Fixes' tag

 drivers/iio/imu/bno055/bno055.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/imu/bno055/bno055.c b/drivers/iio/imu/bno055/bno0=
55.c
index c64c155db4f5..19624116a7d5 100644
=2D-- a/drivers/iio/imu/bno055/bno055.c
+++ b/drivers/iio/imu/bno055/bno055.c
@@ -20,7 +20,7 @@
 #include <linux/debugfs.h>
 #include <linux/device.h>
 #include <linux/firmware.h>
-#include <linux/gpio/consumer.h>
+#include <linux/reset.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/regmap.h>
@@ -208,7 +208,7 @@ struct bno055_priv {
 	int xfer_burst_break_thr;
 	struct mutex lock;
 	u8 uid[BNO055_UID_LEN];
-	struct gpio_desc *reset_gpio;
+	struct reset_control *reset;
 	bool sw_reset;
 	union {
 		IIO_DECLARE_BUFFER_WITH_TS(__le16, chans, BNO055_SCAN_CH_COUNT);
@@ -354,10 +354,10 @@ static int bno055_system_reset(struct bno055_priv *p=
riv)
 {
 	int ret;
=20
-	if (priv->reset_gpio) {
-		gpiod_set_value_cansleep(priv->reset_gpio, 0);
+	if (priv->reset) {
+		reset_control_assert(priv->reset);
 		usleep_range(5000, 10000);
-		gpiod_set_value_cansleep(priv->reset_gpio, 1);
+		reset_control_deassert(priv->reset);
 	} else if (priv->sw_reset) {
 		ret =3D regmap_write(priv->regmap, BNO055_SYS_TRIGGER_REG,
 				   BNO055_SYS_TRIGGER_RST_SYS);
@@ -1603,17 +1603,22 @@ int bno055_probe(struct device *dev, struct regmap=
 *regmap,
 	priv->xfer_burst_break_thr =3D xfer_burst_break_thr;
 	priv->sw_reset =3D sw_reset;
=20
-	priv->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW=
);
-	if (IS_ERR(priv->reset_gpio))
-		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio), "Failed to get res=
et GPIO\n");
+	priv->reset =3D devm_reset_control_get_optional_exclusive(dev, NULL);
+	if (IS_ERR(priv->reset))
+		return dev_err_probe(dev, PTR_ERR(priv->reset),
+				     "Failed to get reset controller\n");
+	else if (!priv->reset)
+		dev_info(dev, "No reset controller, fallback to reset register\n");
+	else
+		dev_info(dev, "Using reset controller\n");
=20
 	priv->clk =3D devm_clk_get_optional_enabled(dev, "clk");
 	if (IS_ERR(priv->clk))
 		return dev_err_probe(dev, PTR_ERR(priv->clk), "Failed to get CLK\n");
=20
-	if (priv->reset_gpio) {
+	if (priv->reset) {
 		usleep_range(5000, 10000);
-		gpiod_set_value_cansleep(priv->reset_gpio, 1);
+		reset_control_deassert(priv->reset);
 		usleep_range(650000, 750000);
 	} else if (!sw_reset) {
 		dev_warn(dev, "No usable reset method; IMU may be unreliable\n");
@@ -1633,7 +1638,7 @@ int bno055_probe(struct device *dev, struct regmap *=
regmap,
 	 * we don't write to unknown chips), so we perform SW reset only after
 	 * chip magic ID check
 	 */
-	if (!priv->reset_gpio) {
+	if (!priv->reset) {
 		ret =3D bno055_system_reset(priv);
 		if (ret)
 			return ret;
=2D-=20
2.56.1

