Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798598298;
	b=sPK30Z5DHaKudGU2IyamFRJI4v01eldXmzysMXTXBPw0d79Su81VBpFJ7uJGjvZyvsi8
	 VqhlgJLd0ttvzJF+vvg+R5GXvFTpJJLh08NdDhDY7FlzHETNNfs1HdSN+lx5f653HB4cF
	 6/JcP/oGnx65xE+sF0YNz9wJhBlu1Rvoal/e90UaT6Mv6yqd4uBFm6FyrZefBrQE2IsP+
	 huczxe3SYu12d9q98b6yjzkWn77YB3EMk6Zv6cqxGQO65WOEN8LYooOXJJWN4gNlOUSa/
	 Bwar2THsMSOelF82VkdOXGEOp7cTtO5bCeX1ZqEj/gZYJFpwHHxSt+ogP5O8C4vxaZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598298;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jvmTwdZnPRqCklpDPYAPb5+krINx22r1DpYYcDAc/g0=;
	b=1fBHAtKKyv68brufoRGlrcow+rIKM6iGiPiFAY/uz8p4z7eui9KFnRPkrDUM5SiTveNG
	 mDmPNoOuUsNVssJPO9eyCydwBTtIUcVNlx9sQxiWbheP1fpwZ+uu4NwBfGA3ghUW3GbSM
	 MJQ+j6X5Wb3t38a9MeEUzeK/at3r6sy9tt+GMbKC3/wb0yqh4hMSx/LcR2+MJzrU2ckAT
	 E4G2nTM2LzHQNVOilPFMIP4NJsYNKRa3gMp//LE5rJSS/1qFxXlzxveChWXEE+VOVXTro
	 1/tjhZy9Rkm5ZlggLIrhBtW51wxsnCPVNLV3AkZD8FThMAjand4+riSCNVfCqrsFykQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ72kLXd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A572B606A68B;
	Wed, 30 Dec 2026 02:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ72kLXd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798598298;
	b=ZLjf7LFruFWzznE5hxhwY6W5LFl8wHQ1s0Qt2MgqQr3IBzx/u7PCYbl/lIqR3k977Wm1
	 M534Z8bq1k5Z3tUTx/GZs2UtD0am6yWdeHeJsKQhrpIJnEsYl0RIZFhPW9uNRPTWrnUh6
	 5hkDhStAhoSjdF/5hJd8lVFGP3k1ykUUE7Cwm6tEM2nBWzcwz1zUGxsmzdBT6GVB9SWXU
	 qUgoUJ36gWvWs82SzYKUJMGVdfd87ZoGKulbizEHbxBIigwbBpTSh7vkW3cGA/JbAYvvc
	 b4/8rt3xUDSq8qlXaqCh8qQZskBLRa0rhyTT76mIsxWGpoIANmyO3zNzcsEDfr1sG/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598298;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jvmTwdZnPRqCklpDPYAPb5+krINx22r1DpYYcDAc/g0=;
	b=2XqE5HjIpgO6rxvo22ReztUMFII7NskUtsd1L9NPIzIrUGZDdBihgerAdKbqDYVp42pt
	 diw95EfJtFjOY+sAimrEvQk7dxGhtcen8FoIz46qKaVql+3zoqtBJyzfxPE5g7lfXh2Ck
	 kojFdY+bjp/nsN+nirjN/JXWdCs2FMGBnitVQlRmMFUhjPtYk92KbI/o5x8UJyy4XUvDD
	 ySR5acy/BfSAzTldLnWCpkoWs1CFjRxc+sK92OjpORL49e3YhMyD3GPB3hrD1YzAj3GCd
	 1wuAXxcrPh3NKtY1yp8Hn336P8Vq7UEJLqz0uftWiGJz20bsEJRo6HAY1oPdc2GFPDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5DD11F000DA;
	Wed, 30 Dec 2026 02:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598298;
	bh=jvmTwdZnPRqCklpDPYAPb5+krINx22r1DpYYcDAc/g0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JJ72kLXdb3ohmqaXzzfZY+rjFepl3uJTwunrsmqg6IRGPe/H9s3mSn3yY1/K+//kp
	 jqq88O12dNEgt57xNeKFi+pCFbyU2CCXd2RlLwodeAp/elzoRE9B6sELMh0u5Z2XWD
	 zHDic+HSB5Emy/qbEcwtvDtPxYBosPv0MlouuGaV0Om0AFabQEc5SqtIBVyAB8rXeq
	 aTMEmbUvr4s0RV8Q9Um3AkPnwaEzWCgobbW5L28JHJ5k4/StxKWDvwFD/ic42YlzY7
	 ktXdfLHTjxCxUtjo7Maj+NnilywcvSPDbdXtkBm8OYAAdl8j3VrIWzUa/xiKPpr99I
	 LqiysI1EPn+sQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 328F558955;
	Wed, 30 Dec 2026 02:38:17 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v5 0/3] iio: adc: add NXP PCF8591 driver
Date: Wed, 30 Dec 2026 10:38:33 +0800
Message-Id: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQrCMBAF0KtI1kYykzRtXHkPcZGMo0bQaqNFk
 d7dtIJURGE2H/778xCJm8hJzCcP0XAbU6yPORTTiaCdP25ZxnXOAhVaQAAZYy1PtKkKB7IFCQE
 rZ6hEX7DI6NTwJt6GweXqldM17Jku/Urf2MV0qZv78LGFvvdzPJ+SDuyaSs0WnFqczzOqD6Jfb
 vG/xWwrpY3FEk0o/YfVY4tfVmfLHgjYWmVM+LBmZFF9WZNtERhIea2A3Nt2XfcEfzmhf28BAAA
 =
X-Change-ID: 20261211-iio-pcf8591-v1-1b2894c72a5e
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798598317; l=3443;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=WnxaLCdGQZPvkHKNsc0TRi4Aiag/BSFND+kmLNGJdMg=;
 b=UqH9aVyE7eRf/ZnT0V4UavN8oq3QAZWIN3Xvome4DD1DEVJwsjQn2jiI2+Tl8zD+SLtApIRfy
 dbCVxY697ZVBEvEFSlAsIp3KzKgv/3NlB2iNvm7P8451rygChDQKC4g
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

The NXP PCF8591 is an 8-bit A/D and D/A converter with four analog inputs
(single-ended or differential), one analog output, VDD and VREF supplies,
and an optional external clock input. It is currently supported by the
hwmon driver; since it is primarily an A/D converter with a single D/A
output, this series adds an IIO driver and devicetree binding and marks
the hwmon driver as deprecated.

The chip is still used on embedded boards for simple analog sensors
(thermistors, light sensors, potentiometers); its DAC output is useful
for setpoints and control signals.

Patch 1 adds the binding, patch 2 the driver, and patch 3 deprecates the
hwmon driver and makes it depend on PCF8591_ADC = n.

I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a
PCF8591 on i2c3, including sysfs reads, DAC writes and a basic loopback
check. Thanks to Aurelien Jarno for confirming the direction.

Changes in v5:
- Enable vdd-supply before the optional external clock input, so the clock
  is not driven into an unpowered chip and devres disables the clock
  before the supply.
- Replace the verbose control byte comment with a define for the AINC bit.
- Link to v4: https://patch.msgid.link/20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com

Changes in v4:
- The hwmon driver depends on PCF8591_ADC = n, so SENSORS_PCF8591 is also
  excluded when the IIO driver is built as a module.
- The binding documents the one-cell channel mapping used by the driver:
  channels 0-3 single-ended, 4-7 differential, 8 output.
- The optional external clock input is enabled by the driver.
- The driver requires vdd-supply and falls back to raw values when
  vref-supply is not available (e.g. for manually instantiated devices);
  the binding requires both supplies for devicetree.
- Link to v3: https://patch.msgid.link/20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com

Changes in v3:
- The binding uses the #io-channel-cells property name and documents the
  channel mapping through it.
- Guenter's Acked-by is on the hwmon deprecation patch.
- The header keeps only the copyright reference to the original driver.
- Link to v2: https://patch.msgid.link/20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com

Changes in v2:
- The binding describes the supplies, the optional clock and the channel
  cells.
- The hwmon deprecation patch was added with the Kconfig dependency.
- The driver drops unneeded includes, adds a guard() scope, returns
  -ERANGE for out-of-range DAC values, and keeps only the copyright
  reference to the original driver.
- Link to v1: https://patch.msgid.link/20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com

---
Miao Tianzhong (3):
      dt-bindings: iio: adc: add NXP PCF8591
      iio: adc: add NXP PCF8591 driver
      hwmon: (pcf8591) deprecate the driver

 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   |  63 ++++
 Documentation/hwmon/pcf8591.rst                    |   6 +
 drivers/hwmon/Kconfig                              |   8 +-
 drivers/iio/adc/Kconfig                            |  10 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/pcf8591-adc.c                      | 364 +++++++++++++++++++++
 6 files changed, 450 insertions(+), 2 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-iio-pcf8591-v1-1b2894c72a5e

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>


