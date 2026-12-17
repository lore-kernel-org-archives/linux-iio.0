Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546864;
	b=dnm/YDAr74CXmuZrQXQ4q8jAdIkxLbzl2y7P6Mj2wkeXahReirYFLwn5I/UZMrk2rkhY
	 9esi5l68jvQYrE2/gPWMNcD+KKgP9yzPhjb9L8l6Pq3TBhDrMvz+5l7vpnNsksiemXj7v
	 biMGzUemY+uQLezsw86BqWp3D0JBDwr4X+5vfR/BblCFyEMiYvK3+l6d6AytBqiDKId71
	 xii2mPtxn2cIX90Vo6af4ki3+hV1LdgNGdTYoWCeRAam2TWug2zI1UK5N6W2Vz9ywJtVo
	 xUtLscJbGTa+D42dxjwjYe5Lu1nOkr7B2NysMsaG5mJWAoA9QDgJU7pBJNXFT0Dpbnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
	b=FoLK+dsWKBCOnFx1IflHh3QtBXOtOdnvQjYQRqb+fCZ/azJzX1WtQ+VVXFcrPLHq5Zh8
	 gYEhCv/YHCLW+uQ7oazT7JD+VK8EiLdTtzEBK9Dft8xmkjRbDIcCsgF56W4W6NrX86bqs
	 PzMuC0JUolzrCqWL8ifoeE4mVq/NRVZhwXz0pYS58YE8h7GIEyq3tiXjBBFZscQ/iVzjo
	 zGgfpQAgUuf6nzH3hHw4TwVzegZpN7VIY3UL772FbHKTDyy2qBIVKcm7fyS09MBRq+G2X
	 b62+KcCsXFB6W1yjo1WXdw4eYEyIJDcpWiAVV+Y28pOBy0ipWOaHVAONoNmOn8Hbh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gNa2BSY+;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23C460A261A
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23C460A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gNa2BSY+
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so201036366b.0
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546862; x=1798151662; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=gNa2BSY+Fr3dQGGAIJ3HRC4ZSsNckKoacjTd93RHrPvUFwUp52JQ+iWRtPLcQW3ecj
         kV5NeJD4ulrSHc71lSU6Fje5UVGh7bcLnbMVTAal43uVA/xY+vvFjq7B4kZPv5ruJcv+
         vKbRflBR1iDQRUDsf5TUTQqvcmg36EgH5nYA1XspPxzz7ubi2UBc2ZxeKlYzhCLsZpMJ
         yNSj1eMrHfuPDWbh0sYP8vHETEEhU8OfaHN9HY0F50yjxmJtgZ6JdBP52RtGoE098a/Z
         wxdOTR9A0es/34BWlgy21FKZjJYDuLqVqEScS1PM79Mqsj+3vNeof12gL/RRQvWxTdZK
         vrIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546862; x=1798151662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=OtSzqJkz/U3L2yTnTNM0pPlQmRUOiN/+TZCwFe6/kKhVtCa/0bfvlbE9/CmULb+Xhq
         FGWhx+wiHAzM/wsTMYa8gkEiX/6H9yjgrLBClxmr3thu98VzXjRea/BIToTOe1hADjl7
         FbgzC9LioTyzwNsVOgr8x6wXfugcCnnhANq4tjA23sYpDDhykM2LB/LF3YZKFYQyVMv0
         uKJPw7pt1lseCknnZSosPzqL5+2Te2+1Ev5o4lo/JFWwjd+PdO4kmVO2AxNjR6kUCIZi
         DdgYPxGGpxPMV72hBk/3jMJZrs8Nkh3TbS1gYeuuuWXwwBNqUmoxz1g8LNdA8UcvzCjh
         W1Hg==
X-Forwarded-Encrypted: i=1; AL+hErHoqiBgFU/aBn636RmINUuwWU+dmF4drG+brcBCYd4StpAk01rYBLPdQNlIJtk0hL20SYNQY90VwOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7LQeFFkW+OltWEk7Xu7R3Hyy628Di8P9jZY09IujQu1XNVa/X
	EblfDK5JRHkQ8d/UmDf1MNgqXl1zppcTo5rE8KEZeJ04acJ5VL+v7VNObehWht1Kocw=
X-Gm-Gg: AZFdTZc3M+xZsR+/LjoaWU9esA5WDV8R1VhCp+KMJ8TZ6fJPyE7gQchsgGJa2urygid
	J0hl2oZ8XTf7K57Yi5ruQOOHvGicMzkMgFWsBb3kt+dj4lJYZtSgdEDgC9qu+Nf1eTkQmoGfo/Y
	L+R7BK2WSNkb+XL2USK7z+guwD8GlGR840k/V7lEsWpzHP49r6TfrAqX8rmWCpbUaT6oOhBDw7+
	6FIdYe0xC3QvV3QdOQEuiTtKmNbjh3NGVpvayRqOQbtAIWZoigJkaLaa20CWsMXOB1+CHw0QbMk
	C8frD9ZbiFAeNrMsjFnHJ8+hkZnrwKjgDLE2IFOeqo3+Mlp64uj4PyaUH7gNgls9TOgmHNm9zLN
	a8AcgQ18j9w9LL+l30YX7zXCS5rQ13aAKWeBG5dhKBobpjI9rCd41oOfinvwbHtWQSG6xtYKGWx
	W38lExelKTyNCuZjPjdyT5BfH11qbhODeE4Bv7CVQO7nTy2OeUPBXeHfunbHJ7HmXGOSqwyCnSf
	UsYWhDb74zJrlg0r39SkJq6acVOEn1kywr6jcgD2L9WXxrk9jqscM00bFqWZQl34xkyH7ZYM8tc
	dViNuiU2BjA2TMMr6JT6cOUKcZPFXersgvrYDuD30nZF3K+H0tUStR4Zi5mVQTIyaVfzkyxBDZB
	DNfdwHipCWudJnQr8/B9yhJjgx3ye9ijsMXiYA14=
X-Received: by 2002:a17:907:2d91:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c56a3525c02mr233077766b.16.1797546862113;
        Thu, 17 Dec 2026 14:34:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:18 +0000
Subject: [PATCH v2 17/18] arm64: dts: exynos: gs101-oriole: add power meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-17-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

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
2.98.0.rc1.299.g237ac43ce3-goog

