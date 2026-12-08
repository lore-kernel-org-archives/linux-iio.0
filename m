Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796695688;
	b=lNCyHaMuT6TFRhImwJz/gnPbeNLKZB0Gp6bqa0fVttq3t6gKrU9yvwFOl+UJcg9ZrYpJ
	 hLeHTOqzvBdHrJfvAeN68awAN/U1czZyxTjfsBLA7QUOJfmzTAnadHlETjOmq/zjhCNQw
	 hACcaCgblm+z8EpE7C6QRwhTpyz9MWh9HeDikjJdk41TXQ8smwCj8p3dTDxuYrLm3oSCv
	 HFKK/mBABkXRFSl9owrHPtpN4oZeSLNO4KjqsKDRMTDgFyBDiuyNjThyzC+7g0ZcFe4JO
	 Xf16g+OTfXT8NRlwihvro0iFURQU3HB1l/RRTkIQNHSqH1T6Kv1jRPXFjHyD1LShImQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695688;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mq+dH4GOogaCsX5y+/fgq6fixDy0AnTPoyCFknu1A0o=;
	b=EDb/2TFNMG1WVNKQ9XwlBgcMbjJfbtH56cmLXig0GUMM3DaLZWJH8FImks+s/cBf4Tpo
	 cQ+Wji1kXbwOeqierRucs05OD1EnPFVYu5+PjfXScrrLIdsKGgmn/q21Khpu0TaUY6zOo
	 CPfJkadFMohPiMvCb9xHqTtn6ml54sMj0Ghb9kKs/iPXpe152WzR/IRrROHVtLGo+mxPx
	 TBP22AvLKAfsh67Wk5rRCviizBTRmHhgCxekOCbHr5q9qOcH6of0Gm16hoVDRkWep3VBx
	 nZtPtnmtl1VP4aY8+nDUEqaPtq9ytZ1vnjoWFgSxMKrarNCoGusNXZceEPz40Ax1uZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnhi9qre;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFBE606A31D;
	Tue,  8 Dec 2026 02:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnhi9qre
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796695688;
	b=jWFuSQu3kB+rtBe/ZH7J9MRXBAtHyc0JiQsgMOHFGSOnkgg0uqJ2xKagTfik5FURqsGK
	 YYTNW2gRrya1GND2NhJDWIESEH1fcYQusP323J6HuhN1VaoY1ZmF+5AKf91l3ArDoiHZ5
	 EbK5Svzs6jLOFufzxlRECcySGl7C0Xs5opU6oDyq2wbvqRAq53EFzFowS5GlJELQByAzf
	 2FP4gWiB0c42Mc31egS5yY10VGOikOqHgyLfdr4+53c/uC9FDTELGyLKkhzGcCU17JAr4
	 GbVSP4UdCEycEa5Ro7iEmR3ZUG+Gqfouz7B401k4mk0eMyIgh3uKxthFGaw2zmNu+FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796695688;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mq+dH4GOogaCsX5y+/fgq6fixDy0AnTPoyCFknu1A0o=;
	b=A6SwjQfLq3+ZR6NLnSWDMzXfy04ZOspHg+j6pM+TBuXoQt49eDZVkMfP6SYXQ1mTTkqf
	 q5QwFSVgp+Oy3jNKFnErtoq7MEiXFlm3yBLBHMm4TenQVFHuu0/DCNIS3/fU779mDXtj2
	 fIawBaAA3TiP6BkKqNnf+V3rgRTFoyk8CR4i2Zl3KXsv6VgGN/bAaNJWK4OoygQtplkIy
	 3dhxq0q1B+nVcLqmMOpj7t/7PEzfGMyXKByARuxrnanOYY03Xy0iOqCtSRR6o5JZsnxYw
	 1rFryzEVueTCepQsV9DcxhlEv9hSGWqPbyIrU0dcK5yDb09o820v4pWouDSDKwow30g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EC231F00936;
	Tue,  8 Dec 2026 02:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695688;
	bh=mq+dH4GOogaCsX5y+/fgq6fixDy0AnTPoyCFknu1A0o=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lnhi9qrePZb6d5sAoofyN6AgwO4R03KMfa6KmM/7J+ymuaDb7YD3GT6ZK43z7GXX+
	 O4wy2nhioztxwxHjhaJSw+YCtg68wqtdpNp4tU5SUusWJOinMRoUf1FKrhFw8o2eHK
	 ZMvYOTsx5RaInqL9yjNXyB0fXB/TZoTcEf7Z8KOrqemJCF4/QLKvq4yKxjKYFAZ4Tm
	 yIW4W3zOyp+TtcC8O8CS3DKg6GggtK3o8ITAu9Mq+Q4jTCNhSlU/IqNX+4DKjIXbf3
	 U9kJj4rDZ+DExvaQtETDUgI98T9oMr//1JvRYNsIfxDBkFmTR+L5VC9tKlhUNx3Kc9
	 FsSoMEc4uec4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E1B745108D;
	Tue,  8 Dec 2026 02:08:06 +0000 (UTC)
From: Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Subject: [PATCH 00/11] iio: frequency: add support for the ADMV1355
 upconverter
Date: Mon, 07 Dec 2026 20:07:12 -0600
Message-Id: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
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
X-B4-Tracking: v=1; b=H4sIAE9mF2sC/yXMQQrCMBBA0auUWRtwUqPBq4iLdDLVEYwyqaEQe
 vfGdvkW/1fIrMIZrl0F5SJZPqkBDx3QM6QHG4nNYI/2jGhPJsR3wd45E1UKqwmBLoTkRu89tOq
 rPMq8HW/33fk3vJim/waWZQWW2ANWcwAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695686; l=4264;
 i=rodrigo.alencar@analog.com; s=default; h=from:subject:message-id;
 bh=MBNowkeBV+857Fy+PgYyQ0bSxdNmOGT3UbrCoECjK5k=;
 b=EXmUs816yj5BZ+/8FOI3wLv3GAlGPaC+75wmTT6Nj8WDTQFv9A0ZxZORAXVNnyYfY+RkXDGyI
 tashjDa+3W1AS3GhAKrCIu/rx5XZDt3tYWgWIyh+VMYXtNXEsDUAjsk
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

 Documentation/ABI/testing/sysfs-bus-iio            |   32 +-
 .../ABI/testing/sysfs-bus-iio-frequency-admv1355   |  102 +
 .../bindings/iio/frequency/adi,admv1355.yaml       |  160 ++
 Documentation/iio/admv1355.rst                     |  547 ++++
 Documentation/iio/index.rst                        |    1 +
 MAINTAINERS                                        |   10 +
 drivers/iio/frequency/Kconfig                      |   18 +
 drivers/iio/frequency/Makefile                     |    1 +
 drivers/iio/frequency/admv1355.c                   | 2791 ++++++++++++++++++++
 9 files changed, 3659 insertions(+), 3 deletions(-)
---
base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
change-id: 20261124-admv1355-driver-aac7c1c5f888

Best regards,
--  
Rodrigo Alencar <rodrigo.alencar@analog.com>


