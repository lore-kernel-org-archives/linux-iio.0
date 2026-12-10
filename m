Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944381;
	b=LSgSklR/VGX/vX6rxikEnUKAbxE4jCtQAS44/Pp8vWQlGYgScWfCPcpZYPzVpkXmoue1
	 v2CR5/VWUGTzdFlhobwG9n2qHhdIRSZ5xaShimwJbjVMLT17iE8Za55kUm29WayMnd/m0
	 SOkdMMqd2tuCBG/o01VG38ygol10jWE29VLI2ds/X92nDGooUqP/fMEKtiPY3Wp39lMKf
	 7Ygn+feh0B8x9ChHe0vK26eBvnC2qcHTIi106mFPCQH4ju8DVMFowomXXmZeOZAju3Mca
	 57d3dHLnyjN83IyuiUgdP/knqHk+zIxoytxehTXsyFcT7O47O0MBUWhKqTTx4GUa2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=79yIOd8mfDYnC5yQyaayPxH5Xu+XpLCTUPSLiMYSWlc=;
	b=5n+T6RYeNnDo093ZDVHGwXu6o89bGrzR2UEk5r53yPH+kzZfbBy87/QepJu3dxBo0x2n
	 z7UjOPjGU9TvoRnRh7hS5DvFfTvT3jrnCInCVYwCiLlHud3VvsItfqP21LBvDbP6u03xJ
	 KEcfHYx3BJP9+D0I9Prjy5wMA3387xs12QSfPioJ9Ymk0isPGiuLq+tD3bAwggWfia4xg
	 okoOBjLeCsloNr1J14TzDu7VPQq7P9W4p+BiM+xzDCIkk2YPnaqScriO0BP4772LSkakp
	 ROs/CB9Z9QeO/iMnyWbnmlktcBsdiEAZR/a8ERhK+iYJ40gpKLI7oVItb43uGe0xyXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EGpyXqnu;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06C5606A32E
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 23:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06C5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EGpyXqnu
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-49429181ce9so83973fac.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796944379; x=1797549179; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79yIOd8mfDYnC5yQyaayPxH5Xu+XpLCTUPSLiMYSWlc=;
        b=EGpyXqnuQ/OOnbaQD1T4Jzb2aQ9iQgl6RiJXB71r+7M5vEBy6vDeptvXhTJaGShfXy
         8Xh99Uo6MpTQe9/GY9XAN4IMMe/n/ixDy9me2UvzzyprMFEDXFEIAJUlWU7uVWf9kzBL
         67KlaZPQjPVAcToxFXJDwY+6Tct9v2jXtEJMUsjShtIR9PKrHYw5QiLHREGbVdXgfiHH
         Ud4YkFHLfqXHiD9h2qHHOfGHPgbrLveB5MuZO8mNtkLEzjlmz5l1mEWxISM+zkVL5MQA
         xsM8SXeMAOd124ib/O0jpzeEtJwrxbn7kMe7GHnasa7IFPh8KQKuuvL5xZhRxofZ3fIC
         gUaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944379; x=1797549179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79yIOd8mfDYnC5yQyaayPxH5Xu+XpLCTUPSLiMYSWlc=;
        b=qNJRM34D0Obv8OUGBjji4aNxGbQas/mC0ttIEPq5VoSei4vbVlb/oQBxAYlkuG3n2z
         9+YvMedpuAH/vXUcwuR6wtXwNY8mRcsmlk2Nf84FAnLqTbEXG/HHBMMwm66EEi7WMMrh
         IwPjOlsd/OIs67WG0xddzu0b6TU/aPP9ClwDHUyVLQujjj8ZBa78xNG4qlWEyn1nVC74
         uWAJ5djXssPkJxLSvLYIsjU8/qPfd7V5MFjlW5DICxFesdz+eVwIuUM6zqHdEDPunjMk
         3rK4NqQ7voM8y5n42+r3xvJJt1I99OYeAK3J0COk5512958FCTemu2TYb/6K0pORIsvx
         M4dA==
X-Gm-Message-State: APuU4Z8pC0tme923iUwpvHyUwgXY2U8D9jfZ/EVf/DiFwUUCEh3wQ1EG
	eZf0ceI8l5WqM+A51qmuNGXEmIDRBukspVZBCznivXrSjyMcCtFCCiCUxhkrmh5X51g=
X-Gm-Gg: AZFdTZcmur4RoqFbl5CA+vGDwyKGsIUMSO6klA2cpph3AQCZVoQ4SMMpuDqeQGtTnhY
	CVXLX6+zNekDI3DnlfRVvj8HdB+tVz+c4UA7zCO28SzJiXNFJDEdPWmqt9sC2sqOnGsMb8g0iQt
	bs4voS/K8herVVTodNO4uYZ41bnlv3THQ9pIFSM0y2LB1Xh72NP5gYaXr8K9d5e2lb27nY72oLE
	3BQh8l0sRqq6+BzfN7MANTi2lcTlRldi2mXKElxkjfNr6zDyg/3MaWTXXU9YhwwG23rNcDqZ2wb
	BarQF7ThrBl84jZzn3WaKEGusEg9LU9NsJjYaIGttqX7dgnaSdS3ifr/9CNXxuGtzZ2ptNkpn9a
	R7BiIDzZLS2DM5QqQp1/Q8YJenhtLjl1swSD/pJy3/RiNHfmartlAmaYseWwHlbP6A9iAbA7tQU
	U94I6AT7BQ8ZlWxlzbiiCiELe+LfubNvSoZBGBOrAwN4JUaNCRUSsVgUC0SdNUVAaL6yz1e4zgr
	uMoS1D5LwnCvukz8W5HuBrWzwGdE6Huzl/ojB+cj6T9O0u1vULil6evr4UneuCd8OHA8VQZL3j3
	KPi3FHi6Dyrm3HpzLW/2srA2NUVo4+ClIw==
X-Received: by 2002:a05:6808:6905:b0:4ea:b0ab:b753 with SMTP id 5614622812f47-57fc62d9c05mr1007320b6e.50.1796944379498;
        Thu, 10 Dec 2026 15:12:59 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade98a186sm428455fac.13.2026.12.10.15.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:12:58 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 17:12:34 -0600
Subject: [PATCH 2/2] iio: adc: ti-ads1018: support disabling the DOUT
 pull-up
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-ads1018-dout-pull-up-v1-2-a9857d195917@baylibre.com>
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Chris Hall <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3995; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=u6mDrvevveXKJhr5XbDZin6/l7I9AIEpmbrdojE6z5U=;
 b=owGbwMvMwMV46IwC43/G/gOMp9WSGLKlDd/2hl5ouDDF5Zed4Ky/T6T/WBfsedPZqmLUfKGxq
 ZWvfgJnJ6MxCwMjF4OsmCLLG4mb85L4mq/NuZExA2YQKxPIFAYuTgGYyGx2DoZu42taNV9fbeQz
 kq3q3DrzsHWT8e1iFVbZO9ptaltmXF38ls1NTTaSW7LvzflIizMya1nj7RlWmW1xFwl2O1daJHH
 k0rsnkizS5c/jJbL2+/iFtFd6XlWNa9bnrZ733+LyMZFoMYbt3c85qyS1cnojOB4bPnS9XRauNf
 2o3RoLHq8nlqL/nRU7d1mszDqxcN2bbzMFXr27tLFh2mPFHv0EgfLpdxNyGquYBV/O3XkgZm2O+
 wzf8In8WiozPR/vOC46h+e+UFSkgFTmvVeTa/h71vawlbH7CCzY0vPT2+JprNPzW+/nXrp99FJp
 LuOWzu+OTcoZ9+xcFkXM7MuLjPslq/LaY+9TU6EDFYH3AQ==
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Add support for the ti,dout-pull-up-disable devicetree property.

The PULL_UP_EN bit was always set. Keep the bits that go into every
config write in a per-device value, and leave PULL_UP_EN cleared when the
property is present. Also write the idle config during probe, so the
setting applies right away instead of only after the first conversion.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index ba6c5434d786f..24d5773f436e7 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -14,6 +14,7 @@
 #include <linux/interrupt.h>
 #include <linux/math.h>
 #include <linux/module.h>
+#include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 #include <linux/types.h>
@@ -31,7 +32,6 @@
 #define ADS1018_CFG_TS_MODE_EN		BIT(4)
 #define ADS1018_CFG_PULL_UP		BIT(3)
 #define ADS1018_CFG_NOP			BIT(1)
-#define ADS1018_CFG_VALID		(ADS1018_CFG_PULL_UP | ADS1018_CFG_NOP)
 
 #define ADS1018_CFG_MUX_MASK		GENMASK(14, 12)
 
@@ -93,6 +93,7 @@ struct ads1018 {
 
 	struct ads1018_chan_data chan_data[ADS1018_CHANNELS_MAX];
 	const struct ads1018_chip_info *chip_info;
+	u16 cfg_common;
 
 	struct spi_message msg_read;
 	struct spi_transfer xfer;
@@ -278,7 +279,7 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 	u16 cfg;
 	int ret;
 
-	cfg = ADS1018_CFG_VALID | ADS1018_CFG_OS_TRIG;
+	cfg = ads1018->cfg_common | ADS1018_CFG_OS_TRIG;
 	cfg |= ads1018_cfg_input(chan);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
@@ -501,7 +502,7 @@ static int ads1018_buffer_preenable(struct iio_dev *indio_dev)
 	pga = ads1018->chan_data[addr].pga_mode;
 	drate = ads1018->chan_data[addr].data_rate_mode;
 
-	cfg = ADS1018_CFG_VALID;
+	cfg = ads1018->cfg_common;
 	cfg |= ads1018_cfg_input(&chip_info->channels[addr]);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga);
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_CONTINUOUS);
@@ -513,12 +514,11 @@ static int ads1018_buffer_preenable(struct iio_dev *indio_dev)
 	return spi_write(ads1018->spi, ads1018->tx_buf, sizeof(ads1018->tx_buf));
 }
 
-static int ads1018_buffer_postdisable(struct iio_dev *indio_dev)
+static int ads1018_write_idle_cfg(struct ads1018 *ads1018)
 {
-	struct ads1018 *ads1018 = iio_priv(indio_dev);
 	u16 cfg;
 
-	cfg = ADS1018_CFG_VALID;
+	cfg = ads1018->cfg_common;
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
 
 	ads1018->tx_buf[0] = cpu_to_be16(cfg);
@@ -527,6 +527,13 @@ static int ads1018_buffer_postdisable(struct iio_dev *indio_dev)
 	return spi_write(ads1018->spi, ads1018->tx_buf, sizeof(ads1018->tx_buf));
 }
 
+static int ads1018_buffer_postdisable(struct iio_dev *indio_dev)
+{
+	struct ads1018 *ads1018 = iio_priv(indio_dev);
+
+	return ads1018_write_idle_cfg(ads1018);
+}
+
 static const struct iio_buffer_setup_ops ads1018_buffer_ops = {
 	.preenable = ads1018_buffer_preenable,
 	.postdisable = ads1018_buffer_postdisable,
@@ -668,6 +675,10 @@ static int ads1018_spi_probe(struct spi_device *spi)
 	ads1018->xfer.len = sizeof(ads1018->rx_buf);
 	spi_message_init_with_transfers(&ads1018->msg_read, &ads1018->xfer, 1);
 
+	ads1018->cfg_common = ADS1018_CFG_NOP;
+	if (!device_property_read_bool(dev, "ti,dout-pull-up-disable"))
+		ads1018->cfg_common |= ADS1018_CFG_PULL_UP;
+
 	ret = ads1018_trigger_setup(indio_dev);
 	if (ret)
 		return ret;
@@ -679,6 +690,10 @@ static int ads1018_spi_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
+	ret = ads1018_write_idle_cfg(ads1018);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to write config\n");
+
 	return devm_iio_device_register(&spi->dev, indio_dev);
 }
 

-- 
2.53.0

