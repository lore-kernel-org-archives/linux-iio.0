Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848169;
	b=gZGAdhS/yIJTrxGqeTYSm/Ej8TOWp6WP392RVYqV/9zXdykbjrIuYn81MC8fsb7cPvY0
	 bki5kQbKRE2yIc5g8XAOVeyiJVmwUu0NNzAQYqDa5tUKSTVZkAXb24C/VTTBtZ8lQUvQS
	 H40pBpIdy5fD7UXcshBTAW4YbLzOqrh8ioo3gUKTEfywpN03hNs3g9Ps8LtunCoDtvBTN
	 Nl3BbLTTj7B8ReDRkuEX1m2YhPxnPlv/B0NNTgjfGMZZCC0nSQhh51tMM11aLgfKVeF9H
	 +vM2nGUPpHarW8i6pCF5RWdxB4UbEM6I7xocoUyJ5O3ntlfw/FaEWbbQSWx4cwTwz3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848169;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gyaV1r5s7weKGKTKzzBFxbEclpbc02JQy62Dc9j4wAI=;
	b=1O5Cm8MpXEWhBKPpl9elRD3O4MefYO5jZopxkPvc7Iu+dQlJ4gYj9YO8fZSBZUkPCZYV
	 XVcYKXe6aNVHJI6QmEgBuZpGVoLXeDSzuaD6z/1oP1zLV2tU3mbBCPb/fGXmh4u9F9mIS
	 7wmfP0uhn4ZxneZYwGcU4ZnfKpMLFAt0WpVj4cfZJVTBscEufpOxmYE6JD1QsV0gaE1qA
	 wcBvwyburU8kokeECgXFExCdpHbDioemQb7hjMNH7M0zSX6aHsl5PhMe+Wjk1l+Unh0bl
	 vH6pMbHr9AxSd51NSerRYcVSiezdJHi3aoqRyhrPFDVLX8fiKcqrXSugTgkF9NPiQkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEkMdf12;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE70606A31A;
	Mon, 21 Dec 2026 10:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEkMdf12
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848169;
	b=tTK7WJIPz8NBCnu2i7rSO4fopEz+LYRjZJpz4+8CWeIsEMve+BmGoj+h53xGO5gJz4wg
	 ZbI8Y+YPu3M061bPcVPOvrY7ABnf/PfV8VrEoofp3C1v7y1KWdoCriNOFHdr+ha3/Z161
	 TQ2sBzaKsiW1XWwBKphsePoQlYYRGk1U38RpKdOOCzcaWM5FsFRXjy3pkc5IAhtr2OnYt
	 fzbR6HpLgOnPneE/t83EuIqYp6xys7K1CXPGtQs3j2gCsPQOERWq7bAa1KDF6/i8EXtdY
	 S3LGXG50xPQ9dNbvHmSecPh32/tk5rNBwoSViSZEJcmrjJE+Ot+2tBpbU0VOgx7Ev9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848169;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gyaV1r5s7weKGKTKzzBFxbEclpbc02JQy62Dc9j4wAI=;
	b=cj6vulo89CaXjnNJ1OmUe+PFmdWxwBJ6IlG/fxpzTMiHmT27pubJnTaoRUO6hceduydy
	 gH8TAs2FbQit6WNu7p+zA9IccgBBsQ5h5O+YdMLYbsgm+IksVGnd+ZogHmQcww/czrJQS
	 kUJSsO/ZFtsMtoxE7XvXumAPQ1aEaAAnb2f+oozxZXLX0rbg2HlcUKe6JcYTwMtAqp3k9
	 kUT3f7ubtKgIFe1f+jcdf7JlWeUDLlqe801zzAeBzco6YcpNa+tOOZ/JLP656DafT5Nsm
	 2dFidB06VbptI19XOu7PLLraQKVznGWNH2IlwhASAGkhM3LutwQLM6oAyipK8aGfFNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A50621F000D9;
	Mon, 21 Dec 2026 10:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848169;
	bh=gyaV1r5s7weKGKTKzzBFxbEclpbc02JQy62Dc9j4wAI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZEkMdf12XTJ9BAVS6ELgY9J4RRkuWGYIMvuUXIoUc6IQv2tfoJi0DISJjAdA5MWzS
	 o9cuWA9QloUP9TslbR6fdItS9dL9RWohHM7JCxeQ6Tq+mFyRgN9/TDXt6tNTNHYdYJ
	 rZMgyW+EY3iu0lAPFRHjDkdj4MM65HlknyAr1aPir/WVr4y6W5+neaAG23wKn6R/ZI
	 VeJrzjHG8OqPlKCVHZTawnITQPVS/1yqfufma0/+yERe6b0W1aM1PxXfGPj5rT+cnn
	 EcBtoUe6bboB0rD0QaYUr4vMLWLm5f90eTRc2PebeVApqfcA0v3tvuRSAhKczlSWMI
	 JpdUEh6IeQtnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02D8F56161;
	Mon, 21 Dec 2026 10:16:08 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Subject: [PATCH v2 00/11] iio: frequency: add support for the ADMV1355
 upconverter
Date: Mon, 21 Dec 2026 10:15:55 +0000
Message-Id: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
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
X-B4-Tracking: v=1; b=H4sIAFz8KGsC/2WNyw6CMBBFf4XM2pp2pEJc+R+GRZkOUCOUtNhoC
 P8uj6XLk5x77gyRg+MIt2yGwMlF54cV8JQBdWZoWTi7MqDEq1KYC2P7pC5aCxtc4iCMoYIU6aY
 sS1hXY+DGffbiozo4vusn07RlNqNzcfLhu18mtXlHHWXxV09KSJFbibrWskBNdzOYl2/P5Huol
 mX5AWiDZO7BAAAA
X-Change-ID: 20261124-admv1355-driver-aac7c1c5f888
To: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
 linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848167; l=6295;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=PYeGhl4tiNgJ0Pu3EF0FN/lyVTfUWUh//3y+Bt2g/YY=;
 b=4fy5iTdhVWqD3oDBrWlXBreh2x/45aSP5Q1IcdeH/6ok5cFTm8oArMMQ4bHJwU9S9+eNudlgS
 g6ifCMi4wNKAtDh1pUcKy/VEG2HK/eL9vI65bSMnIRtPAsJ+2tnCvbY
X-Developer-Key: i=rodrigo.alencar@analog.com; a=ed25519;
 pk=ULeHbgU/OYh/PG/4anHDfLgldFItQHAhOktYRVLMFRo=
X-Endpoint-Received: by B4 Relay for rodrigo.alencar@analog.com/default
 with auth_id=561
X-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Reply-To: rodrigo.alencar@analog.com

The ADMV1355 is a 17.7 GHz to 55 GHz wideband microwave upconverter,
with baseband I/Q, complex IF and IF hybrid mixer inputs, an LO chain
with tunable filters and I/Q phase/offset trims, low and high band RF
chains with filters and attenuators, a temperature sensor, and two
lookup tables (LUTs) for fast switching of its settings.

It is a brand new driver, as the ADMV1355 shares nothing with the
existing ADMV1013 upconverter driver, besides being a microwave
upconverter:
- SPI interface: the ADMV1013 uses 24-bit frames with a 6-bit address
  and 16-bit data, while the ADMV1355 uses the standard ADI SPI
  interface, with 16-bit addresses and 8-bit registers.
- Register map: the ADMV1013 has about 10 registers, while the ADMV1355
  has a different map, with NVM, LUTs, an ADC and temperature sensor,
  automatic LO nulling, dual RF chains and RF filters.

The channels follow the signal chain: the RF output (out_altvoltage0),
the LO input (in_altvoltage0) with I/Q children for the phase trims and
nulling offsets, the temperature sensor (in_temp0), and the complex IF
input (in_altvoltage1) with I/Q children for the IF attenuators. The
input is selected by the adi,input-mode property, and the IF channels
are left out with the baseband input. Existing ABI is used where it
fits: hardwaregain for the attenuators, calibphase and calibbias for
the LO trims, and filter_type, extended with "narrowband", for the LO
filters.

What is left custom, documented in generic terms in
sysfs-bus-iio-frequency-admv1355:

- band (low/high), on the RF output and the complex IF input: the
  chains overlap in frequency, so the selection cannot be derived from
  a frequency attribute.
- sideband (lower/upper), on the LO input: it depends on the IF
  frequency plan, unknown to the driver.
- calibbias_calibration, on the LO input: runs the automatic LO
  nulling. The temperature sensor shares its ADC, so the nulling runs
  again after a temperature read.
- filter_low_pass_raw and filter_high_pass_raw, on the RF output: the
  datasheet gives no cutoff frequencies for the RF filters.
- filter_preset and hardwaregain_preset, for the LUT entries.

The LUT contents and configuration are loaded through the firmware
upload framework, as iio:deviceX:filter_lut and
iio:deviceX:hardwaregain_lut. Each LUT entry is a preset: writing
filter_preset (0 to 63) or hardwaregain_preset (0 to 66) applies it and
enables the LUT, and writing -1 disables it. While a LUT is enabled,
the settings it controls read back the applied values, and writing them
returns -EBUSY, except for the RF filters, whose bypass overrides the
LUT until the next filter preset.

The LO input clock is optional, as the LO source is not always a clock
provider. Without it, userspace writes the LO frequency, used to set the
LO filters. On 32-bit platforms, the LO rate does not fit an unsigned
long clock rate, so the LO frequency has to be written there.

Documentation/iio/admv1355.rst describes all the attributes and the LUT
blob format. Feedback on the ABI is welcome, as I am not entirely happy
with it!

This patch series was created with AI assistance, using Claude Code with
the Claude Opus 5.5 model.

Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
---
Changes in v2:
- dt-bindings: allow spi-3wire, drop the generic clock rate
  guidance and name the clock-less LO sources in the clocks description,
- drop the L: entry in MAINTAINERS.
- Update the LO filters from a work item queued by the clock notifier,
  instead of doing SPI transfers with the clock prepare lock held, and
  pick up a rate change from before the notifier registration.
- Define the register fields under their register.
- Rely on <linux/spi/spi.h> for the device ID tables, use a named
  initializer for the SPI device ID, a loop scoped iterator, and a bulk
  read of the product ID.
- Keep the RF_HS block powered down during temperature reads.
- Restore the chip enable if suspend fails.
- Keep the previous LO nulling offsets selected if the loop fails to
  start, and run the LO nulling again after a failed temperature
  conversion, and after disabling the filter LUT.
- Clear GAIN_LUT_EN when disabling the gain LUT.
- Return -EBUSY for the LO frequency while the filter LUT is enabled.
- Only use the 3 bits of the LUT low band LPF setting.
- ABI: document -ENODATA and -EBUSY for the presets, the LUT page
  selection with a hardware pointer source, and the I/Q and temperature
  label and parent attributes.
- docs: fix the upload error name, the failed upload behavior and the
  Parent column, and wait for the upload in the examples.
- Link to v1: https://patch.msgid.link/20261207-admv1355-driver-v1-0-4d025b50725c@analog.com

---
Rodrigo Alencar (11):
      dt-bindings: iio: frequency: add adi,admv1355
      iio: frequency: admv1355: add driver
      iio: frequency: admv1355: add temperature sensor support
      iio: frequency: admv1355: support low baseband common-mode voltages
      iio: frequency: admv1355: add suspend and resume support
      iio: frequency: admv1355: add automatic LO nulling
      iio: frequency: admv1355: add filter and gain LUT support
      iio: frequency: admv1355: add wideband LO filter settings
      iio: frequency: admv1355: add RF filter control
      iio: ABI: add docs for admv1355 sysfs entries
      docs: iio: add documentation for the admv1355 driver

 Documentation/ABI/testing/sysfs-bus-iio            |   37 +-
 .../ABI/testing/sysfs-bus-iio-frequency-admv1355   |  105 +
 .../bindings/iio/frequency/adi,admv1355.yaml       |  162 ++
 Documentation/iio/admv1355.rst                     |  556 ++++
 Documentation/iio/index.rst                        |    1 +
 MAINTAINERS                                        |    9 +
 drivers/iio/frequency/Kconfig                      |   18 +
 drivers/iio/frequency/Makefile                     |    1 +
 drivers/iio/frequency/admv1355.c                   | 2863 ++++++++++++++++++++
 9 files changed, 3749 insertions(+), 3 deletions(-)
---
base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
change-id: 20261124-admv1355-driver-aac7c1c5f888

Best regards,
--  
Rodrigo Alencar <rodrigo.alencar@analog.com>


