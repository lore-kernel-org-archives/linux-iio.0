Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=sI5OXmW3yyjd7N45WmKAkwiQ6N7wn2rm28vT1f5FpRn8hV2Q54Cgze5EbgHBPre/vnxj
	 ANxYxMsKtKM5t5N8sZ5S+FP3iVEYdBXt2Mq7qeLYO3N5ccHqw1EpXxqWCeswoSsmep6j9
	 fEMc84qPQG6+5ju5O40rbh7WuRLymDdTlAE1T+gTEk8pBj7DGQhou7SbOO8wvOBydiq4t
	 YZL16kqwkqkdvV/4VwMJJ73ceHxo/VJRzF/mrttl791Y0BdKIH3km9brrCdjMLV15peHK
	 1H3i0sGFwR6wQ2wnsedvsC52CSu+JFImKWBUpyPK6vlHB/sZ5zKtBJUDo9SHF4Z+62g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
	b=zPq4VB8hFX9hZaA7tYBKKWdOAYubBDiJol12slzu+iJs6+5VDrxKGcVLCmvdapuK8tzl
	 MmMHw9NwSQMnS+apGHCABJ0ljELf6DQcyfXU4Dy3PORi4bTJpHof6mxLw9FC7vr3ZHtPA
	 3TSXjzibNYa1CYmkfgYcTLEweeKcQJLkM5y2ChVo3kwmN54w7JXBCE1bQsZqGoEJiCb2Q
	 +IAELJdmkH+3RZtU7Q+t7mw0Uqco0aPkdmhsUuVTd1LuzJZ1t8IgXyEX8fPIzvW+4unjr
	 4bgiPNEY0TNutBF6hmLEijrlTfpnosKAXq3pLVVXfdA9F57RImZ4xVIh0WY3180Rk9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D82560A3813
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D82560A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566b9e2899so28648066b.0
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=HLCqIQ9hxvumZhdgEmaefLxtShgxdYDwM6VAB0WzU/bpWPk7kx+Qo1qASwToBvykb1
         i2Y/6Hn7R/3VQ71LggE5ye5VxrRD0xAGMzrBdP8RtlrjAZ/MedSzk9QyWXGDbS/X2c1y
         H6MB2I4OAEsoRmBM2tRjYIj/KaQa10KQ3zksODUMcCmyFw6yQsc44d5/xg6AOID1ylU4
         og+GcuiTqQEczmsIQJYS/vw5bRdL4nq29TGR8hkQRevEU9JGmbQ52Z/gab11xIShVk16
         OpzYEeQAiwYEZZ2WsnrDcykRS6upW7e02/GEpvbRx7VyPg1XMdxh8w7SUXaoUL5Y3cxU
         8YXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=zbD6Ndjdua4YhJishCAAN3Q4SiHBp0dunuzEvmfAQxns9jDLtOuz9aOMFgsaV5SEFS
         b+OyiSZP1dohKsP7h8WrDO9BUpSu/OqbmAQwpU8jb2dpXHBbjDrptPU58Z1e/skwKVHX
         JbmmJhmfEtJFc7y1wydXYwWiPpig/nPMkVMTEvJQnNTKBYA11VZlM/XZ4peD2x6uvPO2
         FdzzrYWy1hGNDwrY/r1Vcp/rN3CknnNgIqu+RovQTdjn3giZvhd2JO8raicUAscpo1oU
         gG998jtj3bfsS5ave1ipfRm75czpvZey6Q/rEDBbUIF8tnNxcDnEbIqh/1NXvHLfzN9y
         Ckew==
X-Forwarded-Encrypted: i=1; AL+hErFFvOaVhwXWSxCBoZ3E5I4yLRcTHfDCPb25eK97dPODB+pp4kmJlZFCXvqRhACvXX/kMRi18GiUVos=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDMhh1qyCH2nlDlQEqa0dEOae6XoIb9a5O+ENxLxmr/NxJKodG
	Rquq/30B15Thsd5XEvDLBqeOspyPKathE/v7Bc8AtCqfXQZ2XyogK6+xCIZfqvoV+rg=
X-Gm-Gg: AZFdTZdL66YXp6UwLe8+nAgDCc2cEwRgSa+c8PlA6vDc9JdXcjmNAoUrCbYA3EdqzjN
	0j2s/JgqhHM5MWz/hIDbV2imuO7ngCPpCT+oreSuSsYAgE0Xp7dSbPy8NE7CGrUWJp4cJc2G3VL
	1+jUjLgjiWD5d/lA5+WZ6lEHuhR4hsEHun/lJNyZgJHvpNsFL/NOHPKlSuHoqUqeuo79oLYlWms
	xSh5nBn8mJByv921kiDXk2RVtvhXP/QkNCsDHYbDvyojqKfu2BBLiQ+pu/Uu/Jt/JVCl85zdXsv
	7ZirOhl4lHa2daK+HMx5FHGrJELHzWYEa3eTiOcTEQ/QevpxDMket7nrxE6SFy3mDGrCAlXYGYd
	5Qve3ZFgYtMU7k4gwrGa88Pl3tDa32P9ILVL93xqJKBiqkOOuzZBXEx0TbdtsDAcNF8CgM4EXDb
	OT2bpVqHSxdE5KZKNVfQHcWt085XJ1J5W9kI8HoU7tSQDgZ/yLQgmNHWB4h1yBL17d+O8O3+KKR
	Sib/RHr+a4xGucA/Pr1QQ2GTsqInPrDbo4FzRSPKD9xCt0dGe1lvLslyXvdZ0wAruODFE3MAe2N
	YzRJxaPZVlilHFcuZtN85DVjNVSBilo2cMqktmxozaF0Sve8jIZPUCTY0jbvwjCd5HkBx2UxeO3
	fm8LNCgd157kXQJMluerqzP4gGkhOWBT7fcKZC+GX
X-Received: by 2002:a17:906:4796:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c564afe44c2mr236104966b.5.1797349471551;
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:21 +0000
Subject: [PATCH 11/11] arm64: dts: exynos: gs101-raven: add power meter and
 hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-11-4e28d6b77caf@linaro.org>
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

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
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
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog

