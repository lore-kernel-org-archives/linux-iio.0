Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=ExXeURpOTQDQoaTS+FsbKtGpmYT/jTGyTsuPg5+3zRLC3LP8UVPJMq2eKAlDBRNaWEvQ
	 zfdNAUrtrgU6ED3WOQdpD/xZvasgc9FOXbfoz85VA+pTRF2x+KdIas3MaW+0PxPiLo6U5
	 /tFpWQExqQDfCrwvAPYUln4KIMTwWXvxMMMLa9GDIrKil9BHJWmDtRf+8C2dm69g+PopK
	 Kmv60QXzKMcp64+oiOtGBiCPs14fhj8v24S4phHodVqFsN+0Xi/d84O05z8j3LdzndSjW
	 GhMTUyC/kNOd6fUCd2KDrMrT6boZDrZaHDVd0MtRmALgVs/3aR0PGUwuRWEUQ4mXp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
	b=TsPPr3599zyrXkFZBz2Nq511YKLa21BvmbMlZWmFZWPflbdSN2iVINvHGjmik+IunXOp
	 GwOYl/kRFkhs849D+6wm1mXGajLDmYuBYLmHDBkDOQzeCQhn9zu451pCC6gYJytFNBXlA
	 UcG6KsMbW+v1dLy7Q75Ub4f6mU3lghF8SESJMibMYnkUixONU342s90VerW8pnuGxt2hg
	 H/9/rWtrANO57nlEEyxs/ivz7S19E797VxHSaXP1v9R10Vbe8N2w27JO8JmSOKXkJFhww
	 Pe0HiUKsQ5W+Gvuoi41JDhINXoM1NuFpTgmJTItlHihDdC6v7xQBuKSzjdL2pla6/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CFF60A2628
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CFF60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559e9bf774so128804166b.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349470; x=1797954270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=drE+YMrP0jHkebLavZMdmCretn7ws7g4tHixT9jfpuHxDid+hJTdeObaGS2dT3+GdR
         3gurcecky81kdaPIX1c5/dwdkGIw7yyJyXtO679ef8OOqdYn2pEWiijbH0mcwgAybeZu
         /inyVW6/qw+Sjgr754iJGDHm+O+w82s287R92unNLKgyvkSyZvbHDw/KCTQWkA3/TnGD
         HepOfg2CBSnGf3qynrGjcvAX5gXJrvMcZGyyFwIPNn7AIrlOKaYblcQ1zA2VJtxEy2AS
         HI8/A8cEL8BOJfPfu4sbt089ivaPRbUqXKDa8p7hcL8/8VE4N5/Ymz4tT53C6TufZDfh
         iodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349470; x=1797954270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=QD7yESwpny9B5pR4KSiI5oQ+fDXHMmx83UM9quJ+tssjrlZ53hMgGLQ3nS3+GSMq3m
         /d4we5ekryqR/ga4NbOPwjzqdsB14FA1e2bM69HDTUiOf7mM8N9eGXdUFVp05UWNvBbs
         X6XS+EAqokv2DILyFoC1/0UmpabLOxqQaQqOx/JvEnrn+sURDcKjftvpOMnpXJ7XNqdQ
         AkpM/aXtIZ+ul72CMFr2bfPJ9wILRUtqdfGdw/Xayk1jpME9tMxKUucKlEZb7+/+SqPi
         s2Zl2Sjx4MNIJ5mUuuKbnhe0jDoYj1sy++6QUYU+fwJMioE1cf34xtHCLhGFrfE9Jbs8
         VQjg==
X-Forwarded-Encrypted: i=1; AL+hErE/RUTHn5+n5wGU0ZYBBhYfEeIPDCjFTu98Hb4HsIqcdzABv9EX6KAiSgB6GRbRN5Si90LwSHGUqWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGqSZnlOh/2h78NZgr9mIWFhB79UzZl1e440ok/40xv/sV4Mii
	1akXAInaaf1es/O0dJkAePLYI9VLc57zmlub09a1kQAw/XJ/xXXoEEKHhFld01tBys0=
X-Gm-Gg: AZFdTZckzZeMIDc8T9uY8RAQbtZ/gKRk048c5EMs39Jipf9F6/89LBS6QuItkaYBsDV
	VyNiOYe8syIGJTrhp9x+1xg+1sLv6dtOuEs1M0hRWEuAEjSGyBF22LSotGG8J2Vq3g4SIwmB33V
	1xoxzVGr4CT/3rIZM6L8sAcFQhWLNX0cfKRlkpyp7NMz4Fjn1B3dAu2cXMWT0CTeTLgpk6GgBnz
	HRlfllzQIJ6mewMl6DV5AEWINXbRtDiLjtx0Q5ZDdXTMMQufJWQaNin/G+YCLYMsE1EiTsQhPP8
	G5qG4hbCDV5U1pmOliiXk9k9LnN5g2P8d5B9S7jwwl7wvdUWXKqjulGvAbq+jWgFJ7fIPh39CBQ
	mxXzvhs4O/NZQPQ8nsTEgI6BEpStSUW5W+uxVqgi4sqy2iy5gO698VnoS5dwF1xEYg++Ue9huFQ
	Nvam1e+MgPaWcSVuggSHnsgzOQGOUFX+Lb6u5DBeZrU/QPrM2pEx3wUt9tSsU0K0E7WG0t216uf
	Dd2iLr7HjFAFLbhsuB/xO78LQQT+qV8LL7+agONCRsva7MYBvJjMgYRjIw8EWPNGjdCppfcKIQh
	F+qfGePUB2S04wn4gZgQPewhPxkWNq9nIbphz4ERKsDk8TtPgSogxYES7O+cOk88DGVvcmye7Qp
	ugT0iSBjG2CAY8EDXJbf+8nK3/2dZOgLw5HKNJK8=
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr725601766b.28.1797349470223;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:19 +0000
Subject: [PATCH 09/11] arm64: dts: exynos: gs101-pixel-common: add s2mpg10
 power hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-9-4e28d6b77caf@linaro.org>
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
2.56.1.987.g2ec0ab4260-goog

