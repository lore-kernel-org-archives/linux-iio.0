Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755441;
	b=DWPwAFVOnOv3sqWj1NkHpSNs/gI98t3H1381XgndWyj6llmWNf2W3Ayg/GXA43RWke4j
	 ntCPWc3EvOnXYMkx0krvuYFxciyKBSM00Zsl1nmbA0p5Q2FBYosF2bTr0GpeYhQr96IfM
	 wSglbZHMSchDvXqGnsxyBYMkdUagmgdA2b+P7aHxXj+jcfvFHs77jpHx8m+p6JYmL+3fX
	 4Es5mQ4d/lkMjZDAleLRvOkpF49hgNwes4/+MIilALb7gaUWUcpdtmmuL2wJVIEuQMsYP
	 ccjtUb95YvbpA4xb2igwZTp/ScaiqTZzmz/oVV57EwlUy+lrAl2CaGloRNaPa/32S3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755441;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YniWVNIRxhcvAV45cGL6YoQ/4tULVpz0q4Ws37k4lSQ=;
	b=eza5WHuWDTy1CIpT75AcrBhBzAfEV4eW61wrQp7ICxVLdDTmrfIrI7AJlGOWaPRJcUwE
	 s7Em9dzrb1HjTZ6UmyqE12O4OMzZGMzAdjyEe/K/x8plZuCsPMt1lyXEiCoJixdz7Ozfl
	 Dver95oLcxdXFwL4R/jo5f33wWsVSZqvcZ1BBAMCxoYQ4eN3gWIDJ5S445oZepOBSxeHm
	 yuCsbXHXbwR1IVSXPC/B1T52pOnIQ+FwqGL24qUEQQcl8jD7A2mj+XX/QFyGE7g+wS+C4
	 ymnA9HziggY8RfAgH6vAdWkNIImz+tmgGTXmgE7qlZ2mteYFb96DjE5ErR0EnX6Ibfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HH4CCqIw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC67606A31A;
	Sun, 20 Dec 2026 08:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HH4CCqIw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755440;
	b=gfLX2j8wV3d2bTa30x83sfVAUhC3tzY0paWilnOxs/n5jE1OporpXuWk2gnKPLvb8QOV
	 yqFyKY1CGnaT/ofiRqeqf2PU4SOZNcz+qBvmytz+9TDJQRovZq5gsS2F/BFRvDemgW+32
	 i3K+3AvJxZ8TQOfDFsZRJjfJSjvshHYNK99/iEleDa8A3+lLU+gpP4jiyasJ0Ecd6Kbb9
	 OR4Jl1KJJvJztcAEVPNn6S8BelnIkhQcOVZZp+S+gn8+pQzQYMSgSneGI5cA9rKbLFlLv
	 J3OsSRR3QuRcA6zrL4KvHWM2KW4FNu9wfo2+lpSSavtajYTgLq7FSB0Qfaq0GQfs1gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755440;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YniWVNIRxhcvAV45cGL6YoQ/4tULVpz0q4Ws37k4lSQ=;
	b=JI1dLI1f/zCg9+w2Cd6CHZyMG7RPhyDYSQEgH+yNQfHHpQ76I6jkRSABQ1XzvyaYJ3eW
	 ZwpX4N1/ff95m14KCFNEpDr34t2+iDGxQa+Ruo2oikHN8DD6Tqvq2c3N37U46Wi44t9R2
	 H+fkpjYbK0olppSLFJ0v8RJXj1W3YtXb+Tp+19tUnQ5l3TxUEz96xIcLaNL9w2q70ftYV
	 eS1VIY2tlaJk/jGnuunbWVypedasBSCCruR5lHgUrpYUctPKIdRWJ6oW5g1zA3qyiZ2w5
	 gKRXEHKdeckbtFbo24COD1DduauLweKRXwpeAiDiKBl4XMJPSVeu8dCtiwxAU2VZEDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45CC61F000DA;
	Sun, 20 Dec 2026 08:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755440;
	bh=YniWVNIRxhcvAV45cGL6YoQ/4tULVpz0q4Ws37k4lSQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HH4CCqIwO1bO7W6xwUn0p9IAubC9UFFQjhhv8B5kgw7PiKGDfu7MCJNOzjO4OytR+
	 zlL89UwIKi88+xrKqihY/d6/QVVJUpLd05P+7/tB9BSBGWVA7LfQhuv76oQz1GGSjJ
	 fI6WxJpno7VsiiVbGUmysTBvYVb/8K1s9nYCI4N7weBpJQo/CkzBILE+F6r+JZcEL1
	 z+EC359REjcIW7QO90vt+J3jbz2C81Z0upDAimhHb6yGa3Obp8wepvcZTK/R0RvPwF
	 8IR3wsiQQxjXEWReHfkShngoLpxK4dyu7VZc5vCOssS2uxTPVqEyViDCCEnvy5n5q6
	 myldpeS9TJf+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B788455BA8;
	Sun, 20 Dec 2026 08:30:39 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v4 0/3] iio: adc: add NXP PCF8591 driver
Date: Sun, 20 Dec 2026 16:30:44 +0800
Message-Id: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTQrCMBAF4KuUrI1kpmnauvIe4qJJpzaC/UstS
 undTSqIIgqzefC+NzNzNFhybBfNbKDJOts2PshNxExdNCfitvSZoUAFCMCtbXlnqizJgU/AQWO
 WS5NikRDzqBuosrd18HB8ZnfVZzJjWAmN2rqxHe7rxwlC7+e4P8FzUKVJY1KQi33fb017YWF5w
 v8Wvc1ELBWmKHVafNj43eKXjb2lAgyQUkJK/bLLsjwAwiTArjMBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755447; l=3092;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=8n65iLfaIgtKRJVHEUgSSWmhjYmZSr22s+Ua40jG6QE=;
 b=CoCEBwrdGNYLIlVTWThVE2ovW2pq5gvoQ9t3DVmBrcIbbVp8kDEX9WjJQ/hkOejc8o1H/AgFz
 16DifXynRd0BWTHsclRS1xUjvdsr93uNG31GHYQkof5n5A0V0dJVGcV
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
 drivers/iio/adc/pcf8591-adc.c                      | 367 +++++++++++++++++++++
 6 files changed, 453 insertions(+), 2 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-iio-pcf8591-v1-1b2894c72a5e

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>


