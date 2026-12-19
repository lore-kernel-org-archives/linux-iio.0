Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797692761;
	b=h3eADLujE/9Wp/U94oECnE8sW7XzThNxUnV2k6zCcTA4QXswaXnhHCM49urFnQGufFTW
	 qcTh1w5CvfKjKtA9bjKCXIiUyBxR3dd14eSqJpjdMIr4V7DF7jCt/EcEaO8P2uymN+rhw
	 MZ9uEATLEPUBOsa+NvDSt5SnENJt+Ui2LT+FBe/UR1o2L6MUn+4/58yw5nH/32CO/7LOs
	 VFIvGl1N1Ls5E/1DW8VawTQZ/WiIAUjOGceCIdjzdYsuaf7sWnvD3kg3a5anrnVg9l3xm
	 4hZ2ralzWngXVGVhwzUnIgBFwufULALol1BaGImEMOaT1s73snNLxphx6AN+LFILkJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2EgEx6SKeIo/Tfzm1LKZ+fayZGcZiFljjHJfLC5TKK0=;
	b=0HDqmD8EdK/pkdCsx4ihOwjU2cu9wCwjTBCCga/XF/xGB/iDVcbENU3920fNE5nZh5yl
	 bIlaOnR+4jq5QL/ubWVZXupo6y76lfSFTDFuHIHoaICuStGp9ctGD6omXzP03/Kg4qxPd
	 cW/Eb8PCkGqYHkYuRk2yY8Um/zfdZa6MSsDZbrTBv5mxRQO4i1y9W5P1pPDN4xIJnFFc/
	 vjYG2+f8zHYhhbFll1SwNGXrwJInEjydsIKf3DdANp+IX6NxyJilMjhrvlrKtB8wX70wd
	 P3jVhfxNwxcVf2zM88y0CUjszLvp/qzbnoV1/q0R2stt4a+WzgIXHlvyaRnEsrQYqsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoQyquxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD56F606A333;
	Sat, 19 Dec 2026 15:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoQyquxZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692761;
	b=CYfu1qGkYEArPLH4qldfO0wFz/3GNcQlS5UG9nQ5ZDpkfkS5cAA1csKGLMqOWTN9WOk1
	 5bX0RWCkyM3g0hx4ns4JtbcdrKU5Iy6UwS9XlCfjjOI6T3lvbo/0Md0sPQ/3hGxNBLGwu
	 RfSBx3nuEe+5qKgHpu7NrpeG9ED0mHlkAanPY424XSOdR/3llu9vqEnUqCY+qyOaG0pYx
	 fxRc1MipTnFHb5a8oH/mDF22kqKNFcKU60xf5/u1GBOL/gfFKKWV1hd9a0pGLeC0lC5jg
	 3HW+O06eUcDI2F67ZVsOJxzPQfsA3R7DHIzmvLDpOdUrrdvp29Ye/VWk/Nnxkhohhmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2EgEx6SKeIo/Tfzm1LKZ+fayZGcZiFljjHJfLC5TKK0=;
	b=vz4OnFjp4K13D2h9dFdsgdrIRjXmPlRSFAAji4AaGQm7xMQQgCzIFr9oTmJ6Ci7rK2dr
	 oyoUrwaB+1ZRjBnZ2XbQWjgNfuDxYNHUDv6hwQbfD6HbpE3KEMZu7VGCSyY6i0LUXBCM5
	 Qt6ThgJjXi1azmpr9nW8tpdFEzmrmsF6w6WAcMsy91CO0GRx55WpmtCfoMUCTIPMToCsB
	 eEOFpvh/D457uIR3HItLTMTYJKBSUNGDca07VGV7qvwtGa4rw5rJgZIEsxDuIix4QRmat
	 jKh71f4mBqj5AaPfAC+dZlHQYQssiFRgVXaxLMZezZ95LDJ/8gylPEz7NBIpRHEXFHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C592E1F000DE;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692761;
	bh=2EgEx6SKeIo/Tfzm1LKZ+fayZGcZiFljjHJfLC5TKK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CoQyquxZ5plvZwUI/0YEkKREbGwIBTrsfQ3XzsUqda5VDiOmvDfmSGvu9wGkYXsLe
	 oOn6mffdqqeYvvLxTEpur/UNxfj9zWElrhWrQBNzeRx9L8RgsD/GARAvQU/WVX90HS
	 3jg6FOwYOuGJQUYZK5QyXuVDv/rVFH1nZC7JB2nOLOE+zoKSQ5nVNSRrWgQwKd0NAr
	 8AVt6EWctDcz2RaRpiHbCdXctaReZrNXAtje/g/np33lWQQh6r/BmEV309ybYhOsxU
	 QxddP8CjNSxcPh2sh9s91JVVkz/xz6btXCa3+Ryq4Rt9mNsgEJkDmnEHBudQ9qVo3O
	 pk/d2kyClG1zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4ED6C5590B;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:05:00 +0200
Subject: [PATCH 4/4] iio: adc: mt6577_auxadc: Add efuse calibration support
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
Message-Id: <20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com>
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
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=4362;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=Qp6auO9ieuEIe5sEFl8+Eo+e+XpxoPHrJi6bA+oCKHQ=;
 b=k3pgrfWNp006ZJuIAzgDbZ3a/OFhHzco81qYe7G7daYujCxUjvmAONqFMFDR71z5PZ2uZnEyd
 0GE4L4o5QgSC1nwfYmTo3h32DDRK3uf4ueMfIpstvCKWTNT4wWRNWDC
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

From: Ben Grisdale <bengris32@protonmail.ch>

Commit 6d97024dce23 ("iio: adc: mediatek: mt6577-auxadc, add mt6765
support") added mt6765 support with mt_auxadc_get_cali_data() that
returned passed parameter as-is, without any processing. However, SoCs
compatible with the mt6765 auxadc support calibration for better voltage
reporting. Add support for efuse calibration in the auxadc driver.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6768
[rva333: reword commit, clamp result to 0, use FIELD_* APIs]
Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/iio/adc/mt6577_auxadc.c | 66 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 62 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/mt6577_auxadc.c b/drivers/iio/adc/mt6577_auxadc.c
index bd856c6b8bbb..adb46bd8fa92 100644
--- a/drivers/iio/adc/mt6577_auxadc.c
+++ b/drivers/iio/adc/mt6577_auxadc.c
@@ -4,13 +4,17 @@
  * Author: Zhiyong Tao <zhiyong.tao@mediatek.com>
  */
 
+#include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/kernel.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/iopoll.h>
@@ -40,10 +44,17 @@ struct mtk_auxadc_compatible {
 	bool check_global_idle;
 };
 
+struct mt6577_adc_cali_info {
+	bool cali_en;
+	s32 cali_ge;
+	s32 cali_oe;
+};
+
 struct mt6577_auxadc_device {
 	void __iomem *reg_base;
 	struct clk *adc_clk;
 	struct mutex lock;
+	struct mt6577_adc_cali_info cali;
 	const struct mtk_auxadc_compatible *dev_comp;
 };
 
@@ -92,9 +103,50 @@ static const struct iio_chan_spec mt6577_auxadc_iio_channels[] = {
 #define VOLTAGE_FULL_RANGE  1500	/* VA voltage */
 #define AUXADC_PRECISE      4096	/* 12 bits */
 
-static int mt_auxadc_get_cali_data(int rawdata, bool enable_cali)
+/* For calibration */
+#define MT6765_AUXADC_CALI_OE_MASK	GENMASK(9, 0)
+#define MT6765_AUXADC_CALI_GE_MASK	GENMASK(19, 10)
+#define MT6765_AUXADC_CALI_EN_MASK	BIT(20)
+#define MT6765_AUXADC_CALI_OFFSET	512
+
+static int mt6577_auxadc_update_cali(struct device *dev,
+				     struct mt6577_auxadc_device *adc_dev)
+{
+	struct mt6577_adc_cali_info *adc_cali = &adc_dev->cali;
+	u32 val;
+	int ret;
+
+	if (!device_property_present(dev, "nvmem-cells"))
+		return 0;
+
+	ret = nvmem_cell_read_u32(dev, NULL, &val);
+	if (ret) {
+		if (ret == -EOPNOTSUPP)
+			return 0;
+
+		return dev_err_probe(dev, ret, "failed to read calibration data\n");
+	}
+
+	adc_cali->cali_en = FIELD_GET(MT6765_AUXADC_CALI_EN_MASK, val);
+	if (adc_cali->cali_en) {
+		adc_cali->cali_oe = (s32)FIELD_GET(MT6765_AUXADC_CALI_OE_MASK, val) -
+				    MT6765_AUXADC_CALI_OFFSET;
+		adc_cali->cali_ge = (s32)FIELD_GET(MT6765_AUXADC_CALI_GE_MASK, val) -
+				    MT6765_AUXADC_CALI_OFFSET;
+	} else {
+		dev_info(dev, "Device not calibrated, using default calibration values\n");
+	}
+
+	return 0;
+}
+
+static int mt6577_auxadc_get_cali_data(const struct mt6577_adc_cali_info *adc_cali,
+				       int rawdata)
 {
-	return rawdata;
+	int val = (AUXADC_PRECISE * (rawdata - adc_cali->cali_oe)) /
+		  (AUXADC_PRECISE + adc_cali->cali_ge);
+
+	return max(0, val);
 }
 
 static inline void mt6577_auxadc_mod_reg(void __iomem *reg,
@@ -190,8 +242,8 @@ static int mt6577_auxadc_read_raw(struct iio_dev *indio_dev,
 				chan->channel);
 			return *val;
 		}
-		if (adc_dev->dev_comp->sample_data_cali)
-			*val = mt_auxadc_get_cali_data(*val, true);
+		if (adc_dev->dev_comp->sample_data_cali && adc_dev->cali.cali_en)
+			*val = mt6577_auxadc_get_cali_data(&adc_dev->cali, *val);
 
 		/* Convert adc raw data to voltage: 0 - 1500 mV */
 		*val = *val * VOLTAGE_FULL_RANGE / AUXADC_PRECISE;
@@ -285,6 +337,12 @@ static int mt6577_auxadc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (adc_dev->dev_comp->sample_data_cali) {
+		ret = mt6577_auxadc_update_cali(dev, adc_dev);
+		if (ret)
+			return ret;
+	}
+
 	mt6577_auxadc_mod_reg(adc_dev->reg_base + MT6577_AUXADC_MISC,
 			      MT6577_AUXADC_PDN_EN, 0);
 	mdelay(MT6577_AUXADC_POWER_READY_MS);

-- 
2.56.1


