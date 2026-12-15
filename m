Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349471;
	b=JNvXHTiPwrkKz+lwZXu01H+Vy/wsIZQ21bni3CosqduxN4TvHXrWqNzT9HxKgvhrDUXj
	 0Gy9aFESCxhzP3gFiFv+iYSQqOAizK8ZcD1cgXhZPi9psutLcXH3SypAN2qjqF74ld9Ei
	 urhSLeLbV1yZdlBN8su2dWp9Gy/qyNW2SCdcwa+znc5F/KrjsNfu9iWTEZgppRac95skW
	 2xChNRuZOEi3aVjPXyHHbDveXeWlkfoTv/5wzhJ7nG+1q2BRAQRQAi4IpxzR8wPyX+P1a
	 E7v9Y8fmcheUymbpIFQGntk6Tron/lAdkXEGiTRFPnDtpabuhtrg3nnnf4SbOMDaYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5jL2ZNZnfUtASOFxmiD0Ya+mPfgFcSJXy+NIkoBdXaI=;
	b=5G8H9u1OlTdXEpN60jkucD5Q1NpkABSjwXZ891T8NcI9A/MxE/+l3aNf/n2hA4PaJuDo
	 rbRKKZko2x0xMdwtNqgVB9EVbPNvDo3Yl3V538f074NXFn9um/T2abRZE/zTFSYPBGDjs
	 ubg12CXgSESVLrlLcl3+sFBXDlCDmt4bqTFwN6dPXUwzhCs/2M1jlFozcQYA0jZ6Umzgj
	 G6S9kUPQYaejLcfKG8ZfT3rPXMorL++QkJRBKOaYACcMbUfZKvYjlpVz6ZkX08EzlPmNw
	 /DEZqvpy/yfZduLbbc6X/Pb2ABk2qEwKAl922GKAY3MWcN4428HMOTdP3ZyaPohWIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vn2FvMy3;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAA960A2621
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAA960A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vn2FvMy3
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55995a9ca3so121682666b.1
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349470; x=1797954270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jL2ZNZnfUtASOFxmiD0Ya+mPfgFcSJXy+NIkoBdXaI=;
        b=Vn2FvMy3pw0CNRcxYexv1C1dYhE21NOMFHZwj4tVFyu5llAhRAlUwV6kfe308g0g3f
         pKPEJu1CFvQSkE5FuljK5n46xsV3H3dbfk4pB2y0Ix3AHevDsA8bYWQ+6yClKMEALZyM
         kJ3bHCqAs8ynJBxtY61oM8HnDcQCImIO4Bjbd4AtNKVJp3vPApuuRXJdXv0yS7wm+9m1
         VuLKYQhwE2dxkXQH/iTuyie4V6CrvnC/mso9Xwjkn7VsQV0LV2HMuzrQlDKn2o46LHlB
         QTtu2WkqfdhHDyCPqM3c79APG/xBOjGCgz0uVLqxIpUNzgm38tF44oX2FvLBXM/ZDM31
         bi1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349470; x=1797954270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jL2ZNZnfUtASOFxmiD0Ya+mPfgFcSJXy+NIkoBdXaI=;
        b=FCAbhn0aI0BHg/EihPLGaojm0w2Xz6SKf3QFx6m7OMIL86T8F3wluOLB4t9YSD1AXI
         310pU7Lf3gG2O17QrUWmSV09HKbpS3XRMbDhoBpmgpDJV/Sh3BUbJtl2Dyp2kRVieR0c
         Qgv5kl5/QfkMPcL8bECtDyp5r5B8nSMEl/D7LHj8lcrYZ75KXcsHKumhZiYGCWgYFUuS
         s0S/KwI8QrxxSJHVr5naPDWjxXDv2IHMzNlXmQudrmgeQInuew8I8OugoWGMBPzF174N
         YvROl7FFZ936izWZcDLmAmTRnHXequ7Da0XmbYbw0dFp8h0tNBxevynPsKlW0dL55bhT
         5rSw==
X-Forwarded-Encrypted: i=1; AL+hErE6mwpN570Y828KAPlDmvKkYKR4BS9AfsuuM70yN1gSIFn0rpO/qylL+ZXsSfborU5u6DdUlFmjw5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFep3M72HE5oG4RnyrN55UIhyolHAmOjyeNpB1xDT6C9OKLcdOO
	V7zw4T+kuGHAVw41BfmQZji9Pqc3bo9Ym8ryx63wK3cVJFxt+gECIfsBg61QRfVpuA8=
X-Gm-Gg: AZFdTZeWvkoTgkzRHEsLwECg6iLJW9t9uv3ZR9lI8UomgLdPRwg5kEaY6lR20WLlRw4
	Z3gJZuljIwKnRLosCUypguZoUscmZQheiJDNNUuHyrqTDSCMqt0RHn72gjf6XAMqiQcEf1eR4gm
	3Xw8mPuR5nTZPpE0qD9CVE5Bn8XYaqzOAuC7CHUJr5Ks+xeRxnnABo8dQmX7nokCYpsrWYOyMe8
	RjuMIrClnwY/JgR5tolHXJGHonhloe4DsDS8s1NBIdnC29ONpTlepPX+QXBWDdFsqAq4VZ442QS
	jBV/jUPDGDXzaBTax4AdTKbZKIi+R2imr72HP06LBToZcYw9hoc3+6gpYrpOeQnFpookQitD11P
	gZNkI7VYM/Xl11vKrBQ6CoDsENF6EJhb5WAW8oTT4b3b2nruNBjBsJmqz81lkHRALyOLZvz3wS4
	3YmV/vKSYrx1Q+/l1lHMDdkIzWsqmNqU5P+Z8qYKLQAqJJx1y1G5kliB9w+I6q7ovryVTx+ieQS
	5gX4dFucUDu36O84RNZoJbv1ifDvxQYYN0BAeAq17UQERgJZ/MDUpam+jsgK2qn3y9zUjTq4CTi
	UnAsAnO6rhhEQbVzKDtJcp9mlVHuGWPC9MVvrhPoC4E7N+2y2MVWr3NUZ3WOJYjliuNUCyHNE07
	ijyqQr/4LeQwR9H8ggDoSqot2qNGInZ7Ct8XaaSk=
X-Received: by 2002:a17:907:d27:b0:c55:d76e:92be with SMTP id a640c23a62f3a-c55f396ebd5mr715527366b.19.1797349469697;
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:18 +0000
Subject: [PATCH 08/11] arm64: dts: exynos: gs101-pixel-common: add power
 meters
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
Message-Id: <20261215-s2mpg1x-odpm-v1-8-4e28d6b77caf@linaro.org>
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

Add the S2MPG10 and S2MPG11 power-monitor nodes, label all populated
common regulator rails whose schematic name differs from the default
regulator name, and describe the external shunt rails common to Oriole
and Raven:
  * S2MPG10 external: vsys_pwr_modem (VSEN2, 5 mOhm), vsys_pwr_rffe
    (VSEN3, 5 mOhm)
  * S2MPG11 external: vsys_pwr_display (VSEN4, 10 mOhm)

ldo3m, ldo4m, bucka and buckboost already use those names by default
and need no channel node. The mmWave shunt on S2MPG11 VSEN6 is not
fitted on sub-6 variants of Oriole, and no mmWave variant was available
for testing, so VSEN6 is not described.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 312 +++++++++++++++++++++
 1 file changed, 312 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index 13cc8a90a3b3..e6d6e0c90bb6 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -9,6 +9,7 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 #include <dt-bindings/usb/pd.h>
@@ -137,6 +138,195 @@ clocks {
 					     "peri32k2";
 		};
 
+		s2mpg10_meter: power-monitor {
+			compatible = "samsung,s2mpg10-meter";
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <2>;
+
+			/* VSEN_P2 / VSEN_N2 */
+			channel@2 {
+				reg = <S2MPG10_METER_EXT2>;
+				label = "vsys_pwr_modem";
+				shunt-resistor-micro-ohms = <5000>;
+			};
+
+			/* VSEN_P3 / VSEN_N3 */
+			channel@3 {
+				reg = <S2MPG10_METER_EXT3>;
+				label = "vsys_pwr_rffe";
+				shunt-resistor-micro-ohms = <5000>;
+			};
+
+			channel@4 {
+				reg = <S2MPG10_METER_BUCK1>;
+				label = "vdd_mif";
+			};
+
+			channel@5 {
+				reg = <S2MPG10_METER_BUCK2>;
+				label = "vdd_cpucl2";
+			};
+
+			channel@6 {
+				reg = <S2MPG10_METER_BUCK3>;
+				label = "vdd_cpucl1";
+			};
+
+			channel@7 {
+				reg = <S2MPG10_METER_BUCK4>;
+				label = "vdd_cpucl0";
+			};
+
+			channel@8 {
+				reg = <S2MPG10_METER_BUCK5>;
+				label = "vdd_int";
+			};
+
+			channel@9 {
+				reg = <S2MPG10_METER_BUCK6>;
+				label = "vdd_cpucl2_m";
+			};
+
+			channel@a {
+				reg = <S2MPG10_METER_BUCK7>;
+				label = "vdd_int_m";
+			};
+
+			channel@b {
+				reg = <S2MPG10_METER_BUCK8>;
+				label = "lldo2";
+			};
+
+			channel@c {
+				reg = <S2MPG10_METER_BUCK9>;
+				label = "lldo3";
+			};
+
+			channel@d {
+				reg = <S2MPG10_METER_BUCK10>;
+				label = "vdd_tpu";
+			};
+
+			channel@11 {
+				reg = <S2MPG10_METER_LDO1>;
+				label = "vdd_l1m_alive";
+			};
+
+			channel@12 {
+				reg = <S2MPG10_METER_LDO2>;
+				label = "vdd_l2m_alive";
+			};
+
+			/* ldo3m and ldo4m keep default names */
+
+			channel@15 {
+				reg = <S2MPG10_METER_LDO5>;
+				label = "avdd075_tcxo";
+			};
+
+			channel@16 {
+				reg = <S2MPG10_METER_LDO6>;
+				label = "vdd_pll";
+			};
+
+			channel@17 {
+				reg = <S2MPG10_METER_LDO7>;
+				label = "vdd_hsi";
+			};
+
+			channel@18 {
+				reg = <S2MPG10_METER_LDO8>;
+				label = "vdd085_usb";
+			};
+
+			channel@19 {
+				reg = <S2MPG10_METER_LDO9>;
+				label = "vdd18_usb";
+			};
+
+			channel@1a {
+				reg = <S2MPG10_METER_LDO10>;
+				label = "vdd33_usb";
+			};
+
+			channel@1b {
+				reg = <S2MPG10_METER_LDO11>;
+				label = "vdd_cpucl1_m";
+			};
+
+			channel@1c {
+				reg = <S2MPG10_METER_LDO12>;
+				label = "vdd_cpucl0_m";
+			};
+
+			channel@1d {
+				reg = <S2MPG10_METER_LDO13>;
+				label = "vdd_tpu_m";
+			};
+
+			/* ldo14m is board specific */
+
+			channel@1f {
+				reg = <S2MPG10_METER_LDO15>;
+				label = "vdd_slc_m";
+			};
+
+			channel@20 {
+				reg = <S2MPG10_METER_LDO16>;
+				label = "vdd085_pcie0";
+			};
+
+			channel@21 {
+				reg = <S2MPG10_METER_LDO17>;
+				label = "vdd085_pcie1";
+			};
+
+			channel@22 {
+				reg = <S2MPG10_METER_LDO18>;
+				label = "vdd18_pcie0";
+			};
+
+			channel@23 {
+				reg = <S2MPG10_METER_LDO19>;
+				label = "vdd18_pcie1";
+			};
+
+			channel@24 {
+				reg = <S2MPG10_METER_LDO20>;
+				label = "vddq_aoc_pdm";
+			};
+
+			channel@25 {
+				reg = <S2MPG10_METER_LDO21>;
+				label = "vdd_dtls";
+			};
+
+			channel@26 {
+				reg = <S2MPG10_METER_LDO22>;
+				label = "vci_disp";
+			};
+
+			/* ldo23m & ldo24m are unused */
+
+			channel@29 {
+				reg = <S2MPG10_METER_LDO25>;
+				label = "dvdd_tsp";
+			};
+
+			channel@2a {
+				reg = <S2MPG10_METER_LDO26>;
+				label = "avdd_ts";
+			};
+
+			channel@2b {
+				reg = <S2MPG10_METER_LDO27>;
+				label = "avdd_udfps";
+			};
+
+			/* ldo28m .. ldo30m are unused, ldo31m is board specific */
+		};
+
 		regulators {
 			buck1m {
 				regulator-name = "vdd_mif";
@@ -441,6 +631,128 @@ pmic-2 {
 		vinl6s-supply = <&s2mpg11_buckboost>;
 		vinbd-supply = <&s2mpg11_buckboost>;
 
+		s2mpg11_meter: power-monitor {
+			compatible = "samsung,s2mpg11-meter";
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <2>;
+
+			/* VSEN_P4 / VSEN_N4 */
+			channel@1 {
+				reg = <S2MPG10_METER_EXT1>;
+				label = "vsys_pwr_display";
+				shunt-resistor-micro-ohms = <10000>;
+			};
+
+			channel@4 {
+				reg = <S2MPG10_METER_BUCK1>;
+				label = "vdd_cam";
+			};
+
+			channel@5 {
+				reg = <S2MPG10_METER_BUCK2>;
+				label = "vdd_g3d";
+			};
+
+			channel@6 {
+				reg = <S2MPG10_METER_BUCK3>;
+				label = "lldo1";
+			};
+
+			channel@7 {
+				reg = <S2MPG10_METER_BUCK4>;
+				label = "vdd2h_mem";
+			};
+
+			channel@8 {
+				reg = <S2MPG10_METER_BUCK5>;
+				label = "vddq_mem";
+			};
+
+			channel@9 {
+				reg = <S2MPG10_METER_BUCK6>;
+				label = "lldo4";
+			};
+
+			channel@a {
+				reg = <S2MPG10_METER_BUCK7>;
+				label = "mldo";
+			};
+
+			channel@b {
+				reg = <S2MPG10_METER_BUCK8>;
+				label = "vdd_g3d_l2";
+			};
+
+			channel@c {
+				reg = <S2MPG10_METER_BUCK9>;
+				label = "vdd_aoc";
+			};
+
+			channel@d {
+				reg = <S2MPG10_METER_BUCK10>;
+				label = "vdd2l_mem";
+			};
+
+			channel@e {
+				reg = <S2MPG10_METER_BUCKD>;
+				label = "vcc_ufs";
+			};
+
+			/* bucka and buckboost keep default names */
+
+			channel@11 {
+				reg = <S2MPG10_METER_LDO1>;
+				label = "vdd_g3d_m";
+			};
+
+			channel@12 {
+				reg = <S2MPG10_METER_LDO2>;
+				label = "vdd_aoc_ret";
+			};
+
+			/* ldo3s & ldo5s are unused, ldo4s is board specific */
+
+			channel@16 {
+				reg = <S2MPG10_METER_LDO6>;
+				label = "vdd_prox";
+			};
+
+			channel@17 {
+				reg = <S2MPG10_METER_LDO7>;
+				label = "vdd_sensors";
+			};
+
+			channel@18 {
+				reg = <S2MPG10_METER_LDO8>;
+				label = "vccq_ufs";
+			};
+
+			channel@19 {
+				reg = <S2MPG10_METER_LDO9>;
+				label = "vdd_gnss";
+			};
+
+			channel@1a {
+				reg = <S2MPG10_METER_LDO10>;
+				label = "vdd_gnss_rf";
+			};
+
+			channel@1b {
+				reg = <S2MPG10_METER_LDO11>;
+				label = "vdd_gnss_aux";
+			};
+
+			/* ldo12s is unused */
+
+			channel@1d {
+				reg = <S2MPG10_METER_LDO13>;
+				label = "vddq_mmc";
+			};
+
+			/* ldo14s is board specific, ldo15s is unused */
+		};
+
 		regulators {
 			buck1s {
 				/* multimedia */

-- 
2.56.1.987.g2ec0ab4260-goog

