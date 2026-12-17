Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546862;
	b=RU9DYNgoss3U845n7NSDrJnGIuPfV2vc5dSQxgkgYoQq4mTZDc+avcWIWvrss5HR9d5v
	 3ripM+z6itmhc2+bmXQkeLIWreGZ/84hkyYIU3wlsBrUaxO/aBeG8/WiusC6SDcGA6ixa
	 gNqoO1mNdnjWe6b1Mve2nToOaiVijtmhycTaZr4qWEDnwIFfp6Wd1VAkTBcbawzwi2Eok
	 qPl6VE4hIcB9O2dgbOZvD8XgwwMconO6TJnXH0cVbmQrdnlmPPhRCvQNKbYhoF5PdcN35
	 EtDko+k3y24p0U2EBOa2lVfUenPBp/HluM/ROPKJEdQifteNTRj7YDgghPdiFXET1EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
	b=Yc/XMaSjtWEQS8//Zx4ey1L/1j0zm0yGrCgPWFD1EJJOl03pBaoTVoLrym4OVv03LAlp
	 cb4IZCBJ0R02grSPpx3ly6yfa0ofJZCeGI/unl+zf2XC2WcKqB+ZBztK8eFzUlyPeybCV
	 9OdUpqlKtgL28aIW8dIb5IyG9DJ+yCS0jFCkE+CQMpyjb3kUE2LXFqzldWMncm8qHgjr4
	 aBi7L3fWOoS3atMJBADKOHvPREE6gbNltiKXNfDCsJkOQZ6porK6JoaiUMwaMabTsLLXr
	 B2d7VCwlxdVZBrosqTSRtjAbIY9liDdwinsccVqjARey8wIyW5CPgIKwE7rGdBGXN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="WiIkkMU/";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C360A382F
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704C360A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WiIkkMU/
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a574bffso236133666b.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546861; x=1798151661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=WiIkkMU/1vPbddZpISGTS/on8QZbkxSrdr367JibnX9+nBd+MndwevRxdVmIRl4tL4
         hWHIssBAjG+knriV6zMkKSX434Y9SiPs53DKp12ApD5Y25cEjhFNvqk0ZvKTBwCVG/E6
         bTFSR2gmYrx4jlTuxI6oN8BFV2j2GHx+A1ydjgLGdIkeIyaEBRFRKnWm4aPV/xAXx8zZ
         yBH6oVxzBK0WliGIOKnCZKy7XbpV4C00jwq2tY0x7La5RejijxErJyI57dGPXuojWijr
         7inWJHezFpSLn2bLHfU7WNv4i0X8uNsaW6aEAaM/GSmUGLaiSWNXod6P5d8PvzCK/xKD
         o1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546861; x=1798151661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=HDyBWns45qdksbQ7XOXHUtcFhcIdy6GfLPGLJBLR8GDPPS5BPPWwbOutxWjPba6w0T
         UrzQCDGgiI0eIiPG6wzd69A/lAY/AYEPwSo9DF0hlNNaxEFqCH2UKI87H1GtB7yMHjAZ
         hEyZUThGVRoJposbwn1dKL23kzx32q2iEuugyL59TxMlAd9F45rwiSqD0mMMj45048XO
         5Pgy+bN662lHrUqzvt+eAsXvfyW4WeVsoRt47HNfqLgUng+MMlZYDjj3ypq3OOAVyKbJ
         KZ5IsI/a8zAbxaoqoi0mBFtcjUS7NO3EX+YHqbun+dswjzVh4BhDCHklgeOSNZER5NZS
         dY/g==
X-Forwarded-Encrypted: i=1; AL+hErHlh2qanQFo6NPoYq7bHV4LAXnoQUDA4MOQ07ATmSXYzghE29fB+PiQnN+e3l4C13lmhTXstSsVOgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS1uivWuo02taJ1vRlGf7U/vN+n/q0fByX/9YxOZbxBIqQbx5X
	IGIItTqjQ6zV4Lx61dCE/E+L94I5Kxt9BPM7FIInM36G7ITEpbMJ9LNyZxw6udUyuXs=
X-Gm-Gg: AZFdTZd44QBJAslnkHnILoA3VZAYet+lhjUa2SWk9UWIW/XrUrDQWVfSuZsJvz+qHy2
	3QvEMM6jBffDR2rTCvdklQNale/Hd//DcdRjutsQEGP25s6/b2QumMvKtQItWZ8MyWJXypnq+op
	En2SZ51QwjuUvud/d58oqDrTRlnrw7xMtNVYBYMZbhEaW63YoeuiSTEs3SK2unMo8fYJ3qeE8id
	5eMW87tADlZP62NWTSYzfkS4gqVMH0iTy1YAJQhnyrLTKgRBjMAMJIWVabL4+2EeZiBKlowHUu6
	SAlWXJE1aLFw4zwDJYBRse+ibmhtKe6h6sXmcd5MjRVrmmvpNiMbvyaoFjJ2NkCKwpirn8sIOG+
	xpNRY1E4UiYEMwYMPzW4BMdsfiOvGeLg+kEc6rGX/qL30gFfpSYLLANc5+dbcPBmfi7Y3buM6tr
	2zc/qrPIcBtT2XcxcfFOXAps78d9XboBEBij9XowGI5ZjZnEIueprvedVXWuyOPnBumOyRkYfuC
	+6UMlfFoOSK85vFPPKbB4rV/N3vGOfTzCpgmxSgfOAy+dBwq1mlSxJIztRwczmURpAG8RfDp6Fo
	n6HZOe15sInLWUnwr6YkFmmBWT1qJT2UkH+IxX8vVrghozswC1HV4CZQO0QmQJyo4k3FqTC/bBA
	o9avExZd0SbUAbJyM26YjCwOr/g9KtF5uqYA0AnA=
X-Received: by 2002:a17:907:948e:b0:c55:a79d:3ffe with SMTP id a640c23a62f3a-c56a36db3bemr244543866b.27.1797546860886;
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:17 +0000
Subject: [PATCH v2 16/18] arm64: dts: exynos: gs101-pixel-common: add
 s2mpg10 power hwmon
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
Message-Id: <20261217-s2mpg1x-odpm-v2-16-662d53412758@linaro.org>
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

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.98.0.rc1.299.g237ac43ce3-goog

