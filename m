Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349474;
	b=JsAufFzzifBQfMpJbM/BoOJT9IYV7yOA8gcSXBGDk+hvdW7pdEc5f2/kFtdb6xsDdLb+
	 Q9sihPGr0KzT3cN3HTXwFYgFvr/PM8lLh7c6CtjTc+PKJtuY8icG5Lymx2ETtjpC0sx/L
	 WdpVpMGzzBoQFy6c707EokssF4yp3HNBAJ8MrcRFqlCHPnnxjuKyCT93+AwW6Hm1O4Nl/
	 5E9MlBksqxBDlIh1KDhYwgxlE+sK914Z9OpSkxlfOBP7nUrTurkmo5q8+6um0ojfWUkwY
	 j/9lJ0fBeAE9BtwN4ir/DTxa0BW/Kpj5vHk87GIr/u4e2rWmlgR0lwvbmFqlrXtEr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
	b=qREqOMqGdpruNGFy5tXlx1RMLlKIRF6vLaVM7fE8ho3d9KqREPaKsF+IZdGZx5MoKJ9j
	 S2RnsYZVq+A2lsD6T5hyQKhvB3MFu3peBKOWBpK3UYejC+VrrXsUqkJKXfqFbyZ2htaly
	 9vC0rGPWZ8rVkbOn5MFTAeHVceyLq4XEqeFJtnZejI0/KBndasKrlYe5322AFH81bsEBK
	 5d/1nJ1JKMsfTVpxk+EfpbaCzkmrRZRmZ/MhOcQT+FYKAyMmg5BPmWr5dnJjyAP741wnh
	 DLoMBTlnBHDg2uATUeORG0GudXGfkkScmrEuRoULKqWHyCMioleULUksC21dk0AuWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7F460A3809
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7F460A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso133697466b.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=QDvg+unuV78x7y46o4sQ30Qn7gezMGoSMEvv1xfUeZSqJtmKZaZh21flQrBwHKvEwr
         MdocMv/+G6Fx7VNDNMGqR8liLhzToHuOu9/M1iKzTpgwB0+NncKZhiaKkY+L5zZ5XTXL
         H+SlOSSoN13cBMtFCfiEF65u0/WnVx+bWibIMShdF7P8zZBXqRQe4bnhAx4tQcOwf4ik
         r8sM28VNSF8wJiVmJCFGAi2GxFU9A7ZEAGHl9XSyxywNB9lQeY/IbIoww9Ci/3VunGaJ
         1cqb67pUFdJEaMpfBHedhxSpF5YTVlqJMfW2WSVy45hOptR3F8iMqD5j85bXUym+hh98
         evCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=NHPCYsRLth97xSTzcBNGzWMcApjRg+4OI/a5ZBQovSoFYJGvr+1siGDqg7zDeLEeuI
         U2TTp7637BEQXGah1cUKDBMEsFUsLtRfbMsMyuVzTE/V2pW1nsbM3vUwqQCT0k4ZTjPR
         mIhr2HsCZgqlMRCU6Lilg62UIprgchZSF3G6vsAQeRZ5T+8f91RSoyyWdMzHcgrZXOnI
         fpQEXTov5qwDxvmSInEq5ruIvYjjPylsZJr+c4VKD/kt0boveiLBCXWkJWX2XaNA5GUf
         cbM0f7eP+BaQuq6+KIyeBH1dUDzM+2dQ1cbPwynV089GA0h10OTB3SvKFkqeBZkd0Mqw
         OLQA==
X-Forwarded-Encrypted: i=1; AL+hErHZUdxsV3o7OHUAGLlpFUxeO969QfoWt9+VQ1BD/Zrvt5Zow3RJ372uhO4EWFNxvlIUEEiwoZWEJkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4xPWpWc5kDCaY9kjdsZwvYE2iUiRqHM8Cm6kCrzpaj9GUUODM
	66LxPPfkfH5FUDh8a4fMEDEfw3ot2p53BLtGV1KukmqqQz7wQVRO+hxtWn3nQ0OSGB0=
X-Gm-Gg: AZFdTZeB/7RKVJhwa1/h0fjjNEpYQ4f5nctt6Va3DvSOw5e5A742b2rua+7fKIaERbR
	Dua8TTq2xRWYUeA9ZQw4EhjTMV0alrTsxf+PTTyw31AQ0+TachI/VZhxkTGC7/UOqnEt2DZFpOV
	PSN/PqMdSa4sv9RZiJqkg+QzgnrOZz9X8TqzqhfflpD5oBhgcbQ+ZDMMmaOCvviL5ADMIEGVUws
	De/up7F+R/SQ6dGVFEZ8CAwV5DUFB8x2Wh3i2fZsnJ6fYgf7Oavfp2EmqnajcVT1BbZrFbZlxFk
	+H1d7ntL8e5E+fsi2D630wlTARbP8WiHvqjxdEXUxZalD2FZlTZqSy2HdGvgIUxarj4V7Ny59cb
	4E51I9ZZsowZrhHi8V7vM5jscMBgjjZHKMePqmp6TOMU+88MrmhEs4hlsHn6XaPW+UJBC/6btZm
	lvT5lJD6M0MO4xsoB0Cd8oSZfHlXm6krUxc+bkEaGPLRFcQWJXaxTHeMmbytToPeBlsssBtn9Mp
	1+Opjn3qcZxXmR2KONdCK+bEw3Gpg3ddj4ZbkIqTsbvc8FlMvboBVgq962iM2bLcNnqeER38UAr
	KTnTwKE238vp/RkcQ8ctDSCa2QUst2HDX+M1xcKprmS6lZKS/0z8jrjE95OeVUDV3kGeqLUrPgm
	s+4sfe9LK8PdfGWNV2ymOpvAC5uonYV8WXaDVvKM=
X-Received: by 2002:a17:907:2d29:b0:c55:9a54:403e with SMTP id a640c23a62f3a-c55f3a7bd67mr747277966b.15.1797349470714;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:20 +0000
Subject: [PATCH 10/11] arm64: dts: exynos: gs101-oriole: add power meter
 and hwmon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-10-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Oriole has two board-specific S2MPG10 LDOs (ldo14m as avdd18_tcxo and
ldo31m as nfc) and an additional shunt resistor connected to external
sense input VSEN5 of its S2MPG11 power meter (unconnected on Raven).

Label the two S2MPG10 LDOs, add the VSEN5 channel node
(vsys_pwr_wlan_bt, 10 mOhm) from the downstream DT, and add Oriole's
iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem, vdd_aoc,
vdd2l_mem, vdd_aoc_ret, vsys_pwr_display, and vsys_pwr_wlan_bt.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
index c5a3958c2320..f3ad7a1f8f49 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
@@ -14,6 +14,36 @@
 / {
 	model = "Oriole";
 	compatible = "google,gs101-oriole", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>,
+			      /* vsys_pwr_wlan_bt */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>;
+	};
 };
 
 &acpm_ipc {
@@ -51,3 +81,24 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg10_meter {
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "avdd18_tcxo";
+	};
+
+	channel@2f {
+		reg = <S2MPG10_METER_LDO31>;
+		label = "nfc";
+	};
+};
+
+&s2mpg11_meter {
+	/* VSEN_P5 / VSEN_N5 */
+	channel@2 {
+		reg = <S2MPG10_METER_EXT2>;
+		label = "vsys_pwr_wlan_bt";
+		shunt-resistor-micro-ohms = <10000>;
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog

