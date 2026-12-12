Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089038;
	b=jb+s+2YTxjsbYWJ0EX8EBMjxpYPlLlURbSZCc80BQH+5XtYlhUtRbGHCN2gBzARwdUq9
	 XPXRgmb4qfk68inQetVIvGM6ynsVb2hcpWG4q35I/8UAghi4riRHRNGvRrT6ivWW0+ONv
	 A9gQ6kMgCP1b5OnwXgpjNgmZVJXE8S450lr4YdMI0DQovjpWqIjOkieFI4i19GqS9fCVR
	 lNp5xj73bn7CbV4qzcAzMePc8hKZuaeS8blorGYCT4uJ/bMGXaJtAnIBHhfltnXc6vSqd
	 tdAXxOKNyr3ZaMCacxt3K3/ERXl2zoLCCjPaCwsYfnyAVdPYTJkfkWrP6dBMBCRiV6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089038;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gGcZdeG/ayJaIA61IHgSjAJRdP2bSytDCj++NKdZQJE=;
	b=AwhCCM9DMLuRyawOU9YeFcrFLoofSXtC1MpR1rIeyh33ct6e66uWZJJECpZ5rjGqH+Ks
	 XTe9HK7ssgKPZSqN1yRPeVXDFS2HD/uA5pBt8booZRFFqypO7duZMx+G5heKprflQA2p6
	 v9Zbm6Fcz7w3JR3+Cn417DtdcEm/J+4fkTE8k8xJad6I7369qubH1VdfX9NpsHiBEDqqg
	 A5Y9AjYngPRW7zFe5WMUGkXrE1CvQas0xqoB6PXkC5xi31uxI1jraoOtYQ7RuLdS4IE3D
	 TttD3N3QT0FCJ6CLoE/ii3jPG0O3smWfIJlFdw92GbkZ4C6IFjkRandbnUdANojjx4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYdldHFb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5140F606A31A;
	Sat, 12 Dec 2026 15:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYdldHFb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797089038;
	b=rgsGo//I10HDsIXKbjMMakeyX8z7IB2YrwQVfN0zGJmXtIxzQRdCbyIAVfaAr7E68xey
	 2nteUS/h534O+niQ+qYezSHpjoYJ2YEo/KfAANeFNIOY336pk6oNTq6VYHOxkqUounvk0
	 k6rEVLoRDoiXEvWWPscFD30/3R8gVAVB6HbXqICHA84nirUKmOluY8/wcLoeC05e+mum8
	 w3Q/V1TzHx/Jo5/qGlXjwDuJ9nx01xY2PapyighcmJ1FkYf1mPjOu9bU1Ep53DCOCpUkl
	 2K77+rJuJBMbV4TJfsPkLLtHKMeTes/RmyAJ7JgPFV3r5sKzpRm1n1Ghulbi5vOro5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089038;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gGcZdeG/ayJaIA61IHgSjAJRdP2bSytDCj++NKdZQJE=;
	b=NwmTpVAPv/kwB5tiihpReWcYBcLsWaAW/+w5tpTQS4R9DADAWrDrH4RFtEjgT+O3QpEk
	 wU9NdZ7/UUnSkLfZ236hqkHB/kWmvpklfDFwi+f34kChtaxoEuQelUVGqeulo05ev78i7
	 az6amKr3cxK5SRILY0PCRkW5l0jiToA2nUTLZQ8/ay3aJzbLN2ZOhlE33FzdUjuOo/770
	 okEHPJHwMwkOmhmSUzYOHKb7IktxUR3diQq3UfuPw1BgEdmjz1ztfALfo4Eym59grw4zY
	 MWoXnatbYudy8FWS54NpV2ACjmLC8reHcUNMM4DV951UvF1PLgJPhHdPA1vWt+HzFnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E6C11F00936;
	Sat, 12 Dec 2026 15:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089038;
	bh=gGcZdeG/ayJaIA61IHgSjAJRdP2bSytDCj++NKdZQJE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eYdldHFbhUOv8UlxpuORKndQlbSdI/luzIc1CO2uaQ6u8U668QhyjLLVHLI7Drx0Y
	 D+4ohMCkLyQVH0LSRCW1zgUsGhZnM8skw0EbC5EA2nOCr7ThdqpmPzdZN/ESfRVG+u
	 MESqKaIh7YIZu9YkHWcm+D9gumu+1l2gG5xTmGcwMkjHRmRi7JUloF0YccPEe85u0/
	 0e7fm5hFJUPUf1nmNZwu0EBJGZ+GzhRm8tePLTjXK14s1imhtyqzQsaz3r1/ungWrm
	 DFR4l7BQMDcpW9prxBKwvxt4ZQa3jAmH3/mJE0bfQpNCpv/tnsZhtDZbuWc+ufOEds
	 ovunuVFaGIRSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3CB452F59;
	Sat, 12 Dec 2026 15:23:56 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v3 0/3] iio: adc: add NXP PCF8591 driver
Date: Sat, 12 Dec 2026 23:24:42 +0800
Message-Id: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBAGX4X0bE13+Sn15HsYD1CqrIkUWmw0h
 He3xcSbJnuZ5JvZhXnjyHh2yBbmTCBPdoiQ7zKm+2a4Gk5dZIYCK0AATmT5qC91qYAH4NBirQo
 tsSkNi9LozIWeW/B0/rB/tDej51RJi578bN1r+xgg7X7G4wmuoOq0zE0FShynaa/tnaVywP8uR
 rcWeVGhxKKVzddd1/UNyT0dyPcAAAA=
X-Change-ID: 20261211-iio-pcf8591-v1-1b2894c72a5e
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>, 
 Miao Tianzhong <3514767322@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797089085; l=2260;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=8+AyRwiw/Rjpm+tshOhmYVWWdnkO/eSoh7uNfCbb800=;
 b=OA0HlskKz+RkHumi9dppYjCzhiu68JJNa7skYbn6KcMToo5wZqyp84Af23xMxPfYo4tiKsPDA
 sQXCZrWFFJnBqsKSTnp21mRyarWOQPOm0vQUw85RPiqq06I6EoA6Ri/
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
check. Thanks to Aurelien Jarno for confirming that moving the driver to
IIO is the right direction.

Changes in v3:
- Use the #io-channel-cells property name in the binding commit message
  instead of referring to IIO channel cells.
- Drop the | from the binding description and document the channel
  mapping through the #io-channel-cells property.
- Add Guenter's Acked-by to the hwmon deprecation patch.
- Keep only the copyright reference to the original hwmon driver and do
  not carry over an authorship entry for it.
- No functional changes in the driver; it was rebuilt and re-tested on
  the board for this revision.

---
Miao Tianzhong (3):
      dt-bindings: iio: adc: add NXP PCF8591
      iio: adc: add NXP PCF8591 driver
      hwmon: (pcf8591) deprecate the driver

 .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   |  62 ++++
 Documentation/hwmon/pcf8591.rst                    |   6 +
 drivers/hwmon/Kconfig                              |   8 +-
 drivers/iio/adc/Kconfig                            |  10 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/pcf8591-adc.c                      | 358 +++++++++++++++++++++
 6 files changed, 443 insertions(+), 2 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-iio-pcf8591-v1-1b2894c72a5e

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>


