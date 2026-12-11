Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002473;
	b=syk0rhbsW4c8HWdH4CyiYi6CbSeW6bXJjDVWR4/tIOca/9giZR711IUiHK6Hp+rWc/j5
	 9VIEaguxnCBFOAzBPZEiyUUdObSziy/Urp8AkYIFyMT1iFVoOe6phQiqorvwKCfyXLO0Q
	 3HCoTBW2Crzq961Na4yk8PqtVji3259g3+Wv5hKEM0yQIABIsamc1IG7GQdAVTG8y4GOZ
	 TVtXA5KCnD5ytihKDYzMVRcbZ9WWk9rGCFwirdzcjvCbPSpoUiIs/xK+XNmR3TGReNSAI
	 9NXhKzaZcCRI7zNveEPEC0jZaXBBoW9Fv2CVWVhFJKqhNP9+GMpBN/TqgH6S1QL4ntA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002473;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0Wdz5t9KGpgV+ZTnPzrgIh72/IXTO8KZoruofkf4k9g=;
	b=Q8Yb+8zN5x0ulOMJqOTHq9q1mT8X8sC/XGpwr6KDqlyRVaQq54bX3G9FsBUQ7bsdmiDI
	 joWFSHu9eIe12vx7PohBj3goZmQs6l0HTF6RPjwfOyUzgToQ72rde1oRu6139CGyNtGj0
	 vITgMea104RqV+QweuAx08RY09ASM0JbGK/Z0oVIR5mSEMMn7zP67UtDLti9mrINYvC/o
	 Myhvguu48HO7Ul+X6V9reorNYir/iu0AsBbMXjO4OHyVWeYoV5QZR0TqIUqxbvEtaLnF2
	 +jEI/qy3YOvKtuO2S4DiFbWkY6rRb0RG0rcfyH4E/xSFvO1TLChL/StQmTEmOonpfrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA7Kl+G4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6A6606A31D;
	Fri, 11 Dec 2026 15:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA7Kl+G4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797002472;
	b=o7lUERADcep06hwBTFKCtM/7CcA6QYhCsrK9JcIKO3YN1jTVrUkdhSW8j4KBFEgtGGyY
	 sUUyuT5/ao3EiB4ovqDD4riVPZUhf4uHZpcRf/CJfsbCk2wIQd5ygjs6w4hd5ifrlEXAS
	 kgL5Vc2B3yRBHn3VeV0yubKw7yD4jByI8vuPruWIScMwv4p+W3YtPD+AnSNDJ6CMje1er
	 VklcBqwZzeRa8CtxXML3Ubaa/1xqlNwq/eHBy1RoPNvGHmrhOoKPBiq9HdKj50qEfCg1K
	 gG3ljNS48FTZb06ckIAqnmj5lFJ4ZoP/kn6ARPzirLikfGTcTDOn09B1SBoKOXEIKRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797002472;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0Wdz5t9KGpgV+ZTnPzrgIh72/IXTO8KZoruofkf4k9g=;
	b=flId1a56NDXSDkSAo38Zn0V2WCKcrQ1uMddb7T78tvYMiQJpV7zp4a1KJH/CNRpt6yyb
	 sUTfSLzT63Al1oKUtB4PEg3Sp0+cURHbL2+L4OO27veiFG+YitL0C2TKvZTXXZF0jMrpa
	 5OE9palL++bdp0U9NgyoB4+RW5t/IRF0vsYCbE2Q+sUVtmeHkxLR5U0zhgzCs0zVRYZ5x
	 IgFKX5QZA9EhveofFEjRVTY3+fi1/a1b8c955k/dO2sWNzjaADEjSNlIulUd7zg7EJmhk
	 yjtQ4/xh1YkYzo2PoFAAlOdtISkY09vWXTLfAOZnqNBaWRrehJCo/dRI0aBcgH4nXNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E4D31F01562;
	Fri, 11 Dec 2026 15:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002472;
	bh=0Wdz5t9KGpgV+ZTnPzrgIh72/IXTO8KZoruofkf4k9g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aA7Kl+G45CfXwgBwiLnuviEKqpwJkmkqNMSgXeVvSPPwh4ngF9jjUjlTxr6El2dzI
	 bOC7NoUrRlsG2lhCBROKFHl1okbkXj3CPLuBXfU0cKtrYhNWz7Huh6W/losFbgQ/jJ
	 I9sxLWTzJqQsIs1nV5ewciLOTrD6R3aJnNR23TJCEx6moIcGLbw4Mqx8pRXe0taNI4
	 AuckrdDEzvPOhA8tSqfGNTpOZPrNo4N6W8QnznVEv2CCN7ud8RWfFNdLmV0KBZNgne
	 lBPc7tAvWNdwzVq1sEDR/jlO5GVUms5uiwyhxZ65eYfBfKEzQa7MRxELRFWvsExCAH
	 HHIErkBpuw3iQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 597D94D860;
	Fri, 11 Dec 2026 15:21:11 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v2 0/3] iio: adc: add NXP PCF8591 driver
Date: Fri, 11 Dec 2026 23:21:55 +0800
Message-Id: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2Rq2SqGe/A/DAcoiayKFFhsN6
 b9b8Gwyl5fMvFnBk2PycMlWcBTYsx0TyEMGZmjGOwnuEoPMpUKJKJitmExfFRpFQIGtrPTZlLI
 pCNJoctTzexfe6h/7V/sgs2yWrTGwX6z77I8Bt95feUouNKrOlCdSqPPrPB+NfUIdY/wCAeRLg
 7sAAAA=
X-Change-ID: 20261211-iio-pcf8591-v1-1b2894c72a5e
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002519; l=2276;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=inAyu+lzKw8LYYxE4u/izxW9n111T8/sDieF31YbgZM=;
 b=gDDuhJOnwLcFpp6wqXhL6l1CrYlaznce6wU+ItDghni/xWLELb32UW4a742NU/4aFT4xiZ8Cz
 Hl9yryfQcS9CAHj6CTZyBGIQTMy82p6hgHEmS+dYdQGBxARSTUjdECa
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

The NXP PCF8591 is an 8-bit A/D and D/A converter that has so far only
been supported by the hwmon subsystem. As Guenter pointed out, it is a
pure A/D converter with a single D/A output and belongs in IIO, so this
series adds an IIO driver and a devicetree binding for it. It replaces
the earlier hwmon conversion series.

The chip is still used on embedded boards to read simple analog sensors
(thermistors, light sensors, potentiometers), and its DAC output is
useful for setpoints and control signals.

Patch 1 adds the binding, patch 2 the driver. Patch 3 marks the hwmon
driver as deprecated and makes it depend on !PCF8591_ADC, so that both
drivers cannot be built for the same device.

I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a
PCF8591 on i2c3, including sysfs reads, DAC writes and a basic loopback
check.

Changes in v2:
- Keep the reference to the original hwmon driver and its copyright in
  the header, and drop the MODULE_AUTHOR() entry for the original
  author; the patches are not his work, so no Co-developed-by is added.
- Add a patch which makes SENSORS_PCF8591 depend on !PCF8591_ADC and
  documents the deprecation, as suggested by Guenter.
- Address review comments: remove unneeded includes, add a scope for
  guard() in pcf8591_read_raw(), return -ERANGE for out-of-range DAC
  values and add the missing blank lines.
- Describe the supplies as required in the binding, and add the optional
  clock and the IIO channel cells.

---
Miao Tianzhong (3):
      dt-bindings: iio: adc: add NXP PCF8591
      iio: adc: add NXP PCF8591 driver
      hwmon: (pcf8591) deprecate the driver

 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   |  59 ++++
 Documentation/hwmon/pcf8591.rst                    |   6 +
 drivers/hwmon/Kconfig                              |   8 +-
 drivers/iio/adc/Kconfig                            |  10 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/pcf8591-adc.c                      | 358 +++++++++++++++++++++
 6 files changed, 440 insertions(+), 2 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-iio-pcf8591-v1-1b2894c72a5e

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>


