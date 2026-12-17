Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546865;
	b=LQAnultfoVbA4jT4CNt0DeY/sJ/nIQITo8u3+EyK7O55lOX1kejFben6Ub2popyVE4aL
	 YTZUx3H1o8nO4L3yACIZnGKeG5bsoLytozIvHcOyU5AmojcUhqo6zJ6iHBA2BzKDgiQ3h
	 w6KIG0NE31DxuSqYZ3FvU3HWbIhtNKqpGYwi7EsPZ9U2uPIkL6mURYXmkodYMVXnMzyoy
	 yulscFS8b7TD5g+OL0rlmq/cgbEGIQWDPs5BbPskG01oWch07K8mGesTSGEeO9M7pLCRR
	 63z5rPLslezprHY+WkiiUUn8vcyaw/RTwUHQsRGHyCPA6LxjvdlfDdImbrsUFBGMyWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
	b=yeMyIbHcg01CrnRDKvqx4cmf+lHAdKYQi9BE8zzEH9qkg+MuWpkDiMX3bmH/DdmZiNEr
	 aYmKiud0l5zG5GTslUoqcFFG7Pgv/aviayoC0pL9in3zRtDJPvoYEMJ/BGWWOgx7dZFeO
	 6eMGmWv+CtpDtkyBfRAHu7JkOodamwi2iqwedt0cgmZWGDVJ69W6XD374mIO25sPKah8N
	 q4SxN3xcsqk0wt3RNbBIePGae54LPUwz6TUWfrN58pUkvugDY5CTioQvk9e74ONSMg3pM
	 3UJu93CMHfUSt4EJH2YOWTaZrwoMX2E7DFEm2Jnvkb2dLfkybO350seAbx9C02GDhyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA8D60A5BCF
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA8D60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55abbe80d3so216139266b.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546863; x=1798151663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=Qxvq3TLXzZqgJGUZVz12a7A2noEcjE0Hz3WmDc01KTSOS+sR0icfbYJSY1FjsojdNK
         37hZie/IzfEIE7LVx6yGsWpzH6YZKDQ3JuT/PrelTG7ZnvFIHtEC50jFG0a0q9cPWIBX
         74iG0dAeDnsZuljhFs1ewY2IwsQfxlbFnic4Mq2PHb1LQ/SpgMVXESsSeoEuafLaezvC
         rDVq+O+md4D0w3H2AUX7vXgzzGmjpJ3YayQvONHXfFqKivxSZuMEGWxOKtkkYlsUmT4w
         InB8hGdsPL01gQ3As4jOkC7QxBnOVZF2jie3dvkClxtHz4nDMGnfxSO0VOq/7wTD0gGY
         c8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546863; x=1798151663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=v8o334P+D972Jre1fj3FlWQI/IklxWGz02VxcwTOSbB5WfmxqCVZGtPdKr7c38Na8f
         Sv08JE7yOpAIhvxdBJY5XMKVjQw2hLcFriUduatWX+iamc6YbnSnfNkjrEKhGPuFu2AI
         XSmNXatOiA/d7mBiBZ87wphdBBx3D64FQm6PhG+OUqQEXyyqIJzPi5xva0j0ZkYvnBiS
         UPCtpGJT2w9tOBu3M7rmHRPm65vaVoGMen6m19YJorOspMjjQ3ww9ONxVDaMaR8zR/TQ
         luJokdxRNlohyjHgCx89syQRSDS8HayxgrPdcIDMdQhrBtLrLt6ZxEwXhhsYE60kaMJO
         0xPA==
X-Forwarded-Encrypted: i=1; AL+hErF7/JKuZDKoCIwLydwil4xz8VsoXfkXfObda3YswkCMgkXWfqh9lLIY/x4WV+3k0xtH8qZIysfePJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNqtIsCcSmKxof9X0L9T4Feu/8VJiBBbrOVmrSVHFW0RA0tbTD
	IGxRoZNDPMqMJ9l3CdRJS085LMvxlK8AlnDs4L8HhVh7T5XxGDwu8+QI3jbdABrqTJ4=
X-Gm-Gg: AZFdTZcMaz/IGSYRe6LIJWmrG0Bphns5b1vunNuxHcHKBlmj+JGA9xitgs4yojh8+1D
	SBomnqhL2qlwu46lb7OEU4Rr0YDikn4jZwkbdnrhy+izlSiuKEQ5K9kFP+hNLL3b8EDAcoO2bKk
	FZtfFpR5qJCye2zRzkUF8krOa9lkTUSpwYv0LdY9qYN+KGydFPVuqe39p9OGya4qyPN1TO8YB+d
	Z2zG0kne3YRjPL107GlkfmfhOrXtUN0seyYxH2e687tJjcqRY8yXsFhyibEHay2k+gCcrFm5O+C
	euf2r3sFiCkBX//LD8oJIuF79E5YQp6xzbBNzLO25jgrKnHskHklgJXDgljsb7zH23TXOxxN5l2
	HZPNhPHa/vBlPclnflr+S1I6xYkynLfL7RpJD+uqS30kCAXojMpzRIjHRQofe/EHa5YWRmQs/AZ
	ZS37T+/HrWq/kiMbUP4kKgTo6vhKpSWTyn1Jm1ucYApu5VgY5FhGhr2pMETTrWDpJR073TOtXGv
	x9NP+YWXWDO4PgKmtjuvlHo6EpxPYV0K6ZKd6txg8eF8w94GpJx0hjeNoShZLU9m8px568s77JF
	bUnNKakRxeNT4qmfcfQagat1VqlVc1JNpOI2092pQP4ayxTbrQlBds/Od1kXZjCbYfI4Gi6sVrL
	sGgUCjXqi/MKMGv5d0f1lKcWZQrYxys9kJ2VY77c=
X-Received: by 2002:a17:907:c13:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c56a35c7923mr230381766b.20.1797546863372;
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:19 +0000
Subject: [PATCH v2 18/18] arm64: dts: exynos: gs101-raven: add power meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-18-662d53412758@linaro.org>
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
2.98.0.rc1.299.g237ac43ce3-goog

