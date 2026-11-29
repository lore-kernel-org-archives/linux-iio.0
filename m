Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795983896;
	b=hpyO9X/UGD7lagXD5lgk8m+S+KkSpDVln0q/TnvOzhly6YOGkKdAnw+VogEEsTVIVwDq
	 Nd3pE6H/AVU8u3C3u0rDdoFdUqqvP5BlaT+1qUBIM8UwZEsMbFEuyZZ1ucDPWcTKek4Cn
	 RD7SlxFvs9MyTor/weQgH4IVlb2t9gxBd8KEOEp3BI/GRcBiMb/QEdHMNzxQrvkuG+S5W
	 OIaxrIhPPy+KGK6yJEW/fVQXURbensz2GyU3YwhSWhAsPAdFFIkmZk7N9ydZuxWqecjrr
	 YaupbYwv5DO9JTdkN/hVWEOho5uDIedmn6LB05Q1ROnWrscMMD6d8G1yu4zhXccFHkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983896;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fE20AjajtxHorT9yMakx1Fp5Lz361LclL7lLQZuTWDs=;
	b=4tUACGKnJ1G2WkdrZ4yfK6lZaiPqRLFc2heWooT6McdKNnN/tgHpc2Oh4l7oMcqY1OUV
	 sLzMniSpSBUAI555zgR6BDIObSiKFskYIGNjNHBKPKti6xdi8D0Vbw/sFJcGXewv/MNxD
	 KlBi8rQ26HLobvKdIMa+UsQcax30gus4817sXx/DHDR1hf4wAEfmVk67/any0LMeqgaWm
	 yLebEVgckHPukO4BpFmg7l5TGjgCSXgBywkqfPc0LO5arWZtOPMfYHxWH3E6ZfKZL2YyV
	 YyBZwQP9oa22o/1ily5NzAhnG+OyDMJQS8hK3sX/RERjZsRcEgkrfJ0q+QUfB6YzyOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8vS+a47;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF49606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 20:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8vS+a47
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795983895;
	b=uNP1F/Dt5Mx8mCY0hTccIpCZrUc09iIge+q0JKnx+t+tmZi317ysQ1OPN+M53fw+iLXZ
	 Msksm0n/xc+etMHW5n6OMCQYAqMdpVwCMTCaijgoBRmBhcg+/GBpSFBKWXXvl1KXWUNX1
	 9WcWDGSWD33xgfJNRROytQzPk3c2LTjJKfvf1rKDF180kVcX4SrsjVs4gvIDUehRBfG43
	 Pfnas7Ucd+9IdYi7IbJjcidpSFdBDHjJZqqlOIJEXeJdWbOeVakDYtwjy950v6Ee+mqQD
	 PdJrlLR5pN3KbZJi0JSHM4bC6W/CXdQMVZcCediJrzoRDxTOzb8ckImjupokhjth7uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795983895;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fE20AjajtxHorT9yMakx1Fp5Lz361LclL7lLQZuTWDs=;
	b=t5G943gxZnQoeJz6EL9Om+eJTQWkZRTZNZVqj9Usv7ZowR4+H4a32hLzgIkQjnEIKKLx
	 GMIPh05uvm9lQzLrSYKotMwBYiV9PUnRwm4MFnGpjQu8u2Q5tkKJUiDVAnGgA8q2ggu9K
	 33vWoAI4jBwdo9/u/jzKv3TH3YfjT0xn4of2fxfiueAVOumKTFeFL/X9C66LjlErxvfV/
	 mexPTmoqX6lcIQ+9QYdhkUFDAB/LQVo9WnXMBwBNMWshFwff2nYXrbOBKZFYaT9iZ2YF0
	 3CwQzrX227mQJ0UdFluWDk/0gLUMxRBQSeIMzs6YDBuhNmnohTi+kF0c+v0/hpwM+mQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 990BB1F00896;
	Sun, 29 Nov 2026 20:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795983895;
	bh=fE20AjajtxHorT9yMakx1Fp5Lz361LclL7lLQZuTWDs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D8vS+a47JE987tfBsCJxEeqXPbEPiaep/mZVvu0vR8y6uTe2tvBqbW9RY2qXDFsAi
	 AFy8tnsO8M/BDk1k7684s8IJiaZ7LO5lQ/tEajr5OKx5DQO/CmLfDY48ZuHY3MW9Bw
	 DW7MX6/1REIax4MU7lafPO3cE3Z89nQHqSJk7NfLYySYoRZTJeTDy+Jr7n1RJyiQj1
	 Y8ntTAiqdScSb5BfEM4u+w68bJhml9xznJ8cFZY66EBQrFW67JOa0GxcmkS5GBDK65
	 EENP3V1NdVHltGMgQmI/04i5k0/J9FoN65Ej7NgkzrzDmXGv1S6sT2/Jkp0nfUn9Vn
	 lQJtg/PFtW/zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E99E94E595;
	Sun, 29 Nov 2026 20:24:51 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Sun, 29 Nov 2026 22:24:00 +0200
Subject: [PATCH] iio: imu: bmi160: fix SPI initialization and reset
 sequence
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
Message-Id: <20261129-6768-bmi160-v1-1-0182ea92e91d@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNLXTNzMwvdpNxMQzMD3eSkRNMkA4vUFLMkcyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgARI+AzbwAAAA==
X-Change-ID: 20261129-6768-bmi160-cba5b08ed6b7
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Daniel Baluta <daniel.baluta@intel.com>
Cc: linux-iio@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795983890; l=3387;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=QtOZR1joZsA4Jma11OctEQSM122U0465nKBNuTZDFzE=;
 b=HJnv23d3plpFEDcYASC8eeECvose5sMsxyGKvdl1yx6x51L+5MkLxcrNeNEXLI/SuEMep0hkJ
 gmfQTx9WaRVDRAJi02ZcGzY0cx+bzuIHJLGRXR0CXnP89svg2d/c0ZQ
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

On power-up, the BMI160 requires up to 10 ms for power-on reset to
complete and defaults to I2C mode in suspend state. According to section
3.2.1 of the datasheet, switching to SPI mode requires a rising edge on
CSB, generated by a dummy read of register 0x7F before sending valid SPI
commands.

Currently, bmi160_chip_init() issues BMI160_CMD_SOFTRESET immediately
after enabling regulators, without waiting for power-on reset or
switching to SPI mode, and reads the chip ID immediately after the
post-reset dummy read with no delay. On devices where SPI interface is
used, this causes the chip ID check to fail with "Chip id not found: 0",
leaving the accelerometer stuck in suspend mode.

Fix the initialization sequence by waiting 10 ms after enabling
regulators for power-on reset to complete, performing a dummy read to
select SPI mode before issuing BMI160_CMD_SOFTRESET, and waiting 450 us
after each dummy read so the interface is ready for the next SPI
transaction.

Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bmi160-ds000.pdf
Fixes: 77c4ad2d6a9b ("iio: imu: Add initial support for Bosch BMI160")
Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
While power-on reset is not really necessary on this board, it might
be a problem if some other board has non-always-on or non-shared
regulator.

It was observed that Xiaomi Redmi Note 9 would fail without delays after
each dummy read, so they're necessary.
---
 drivers/iio/imu/bmi160/bmi160_core.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/bmi160/bmi160_core.c b/drivers/iio/imu/bmi160/bmi160_core.c
index a27efa42e682..f52e94727c86 100644
--- a/drivers/iio/imu/bmi160/bmi160_core.c
+++ b/drivers/iio/imu/bmi160/bmi160_core.c
@@ -94,6 +94,7 @@
 
 #define BMI160_ACCEL_PMU_MIN_USLEEP	3800
 #define BMI160_GYRO_PMU_MIN_USLEEP	80000
+#define BMI160_POWER_ON_USLEEP		10000
 #define BMI160_SOFTRESET_USLEEP		1000
 
 #define BMI160_CHANNEL(_type, _axis, _index) {			\
@@ -718,20 +719,32 @@ static int bmi160_chip_init(struct bmi160_data *data, bool use_spi)
 		return ret;
 	}
 
+	/* Wait for power-on reset to complete */
+	fsleep(BMI160_POWER_ON_USLEEP);
+
+	/*
+	 * CS rising edge is needed before starting SPI, so do a dummy read
+	 * See Section 3.2.1 of the datasheet
+	 */
+	if (use_spi) {
+		ret = regmap_read(data->regmap, BMI160_REG_DUMMY, &val);
+		if (ret)
+			goto disable_regulator;
+		fsleep(BMI160_SUSPENDED_WRITE_USLEEP);
+	}
+
 	ret = regmap_write(data->regmap, BMI160_REG_CMD, BMI160_CMD_SOFTRESET);
 	if (ret)
 		goto disable_regulator;
 
 	usleep_range(BMI160_SOFTRESET_USLEEP, BMI160_SOFTRESET_USLEEP + 1);
 
-	/*
-	 * CS rising edge is needed before starting SPI, so do a dummy read
-	 * See Section 3.2.1, page 86 of the datasheet
-	 */
+	/* Soft reset switches interface back to I2C, perform dummy read again */
 	if (use_spi) {
 		ret = regmap_read(data->regmap, BMI160_REG_DUMMY, &val);
 		if (ret)
 			goto disable_regulator;
+		fsleep(BMI160_SUSPENDED_WRITE_USLEEP);
 	}
 
 	ret = regmap_read(data->regmap, BMI160_REG_CHIP_ID, &val);

---
base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
change-id: 20261129-6768-bmi160-cba5b08ed6b7

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


