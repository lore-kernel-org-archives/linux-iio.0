Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514364;
	b=iLur0JQYpNSzbmlkxtLA+IbF8h2PCJcjuS8XWjiRP7N4R/4Xhft24yKfBBmR1jqr9+2x
	 PgHbUKU4Ilt9K2jWAMpB3HdeytQ6oXG24Vq8ek3IzZswiT6Q5lxi3lKQNGxugYUqTl453
	 m29cWOXcmYSvLe4wVc46y+GyCCZTnh4SgZnYp230IJdicNz5XRnrG69C4PW24eCw9Ggqm
	 RDlU5zaqow9qwAA9pQDXEyNMOYdOH5oXdD5IY6vMoGA4C3KC+XgJwldkoLQBh52JegZW+
	 jy/A1fobtNiv+1xG069ZE3cCcB+Ng97UpyXu/tMpov+9vfzj5C3KIhqraCZLvPXurvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514364;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6Uc0IA7lTFGK7RNG0GMSdxBu5U4Cc37fgHmwSRS5/Dk=;
	b=uIhA369JszQrYtop7qwiZZbgNDkNkwrdosoQmI6TZ0WsYekNzu2g9nUPxFDsbyZItmRb
	 vq763zD6gWZHhJ9ctGyDJQ+UQAfnuouvkZNT035oMjHtz6BUrIB9QUZTMm7sfQEFt2o9y
	 P0ssPeeMa+CxtEcZ7lBUY/XoBl0Le/25Bjtixa8UdUwD5KWItx6DMPmkPj/2VWreYC3n4
	 1wb4hK5ygma/rPkWPFPyJv9nW31BYRSPbUMSIzt4+ffz8Sbl0bkVflV8yABtFk7zh5RV+
	 NjqphlhaqXyAWW8disuMoNobXlmPhzFcIxMi0LoK5fYzHTtIj//gyKT1tT+vExhJPFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajisEwdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20041606A31D;
	Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajisEwdS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514364;
	b=r8oINFgZ1F4SLJK27tRv3TWilpig9FT24vZnDOKyTZRwSsbqpCYpEkBh9hFTz/r7wCBT
	 AAwi4SA55tuprEKdTT6OuDS1pT0ICD6tVdD2xnzaAs8dhrADXk/3fIkfWf/lZCvnIOo6J
	 LDpXPyIK5JRZ/B4UZv3ItfKkecElX3OLJ0JNGLxt5lqGRo7AkcRwgSOU4i+LAqxyVj64L
	 FGrjz0WEk0Fyv4l6hsT3vCMYw6qrE6aAvWCIPwT5wxIPrcXY5/bc69XqEAkz7uNSJxhkZ
	 u/e/dMDR0tsmfaEPW/jewWEItUb+B4eNkGr/gRdkyMaIN1gKKA2Fho2M6NGyqVSBmDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514364;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6Uc0IA7lTFGK7RNG0GMSdxBu5U4Cc37fgHmwSRS5/Dk=;
	b=X21n7kgmjbwCTTBtiSqO+x5bN6MZVK0GoKmCcXEOAPXUjkce18Ga/mm2jPeBJPOTLJxk
	 tqH9v3sFpB/6gDyycaz4O0b9wOfRCaIJEFSxqEbTQf0Nfec1/RuoaJOSBmuBPXtjku53K
	 q9PXmb1zq2XuPIUUAqXyYOvltUl/bOqh6BJ3Nd0HuyJehQLL+FOjBNteyweAEQxV3vtp4
	 8QGQ9GgATYjFQtK2CasddsDHU5tQZzWsAiGsrSGpOnzcN5u4VxU1tdzQzN0MwQpPGx4tb
	 rGRV9C366CzDZVeqKD2eNX5jj/HcPvJnK0UWNw/S+N/gXkNEVH2n+LZ/pa6l/2fMINg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42FB71F00936;
	Thu, 17 Dec 2026 13:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514363;
	bh=6Uc0IA7lTFGK7RNG0GMSdxBu5U4Cc37fgHmwSRS5/Dk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ajisEwdSgAuNk283bAoDVJAnnAdU2GX0Bc9PZkw9IMXHCMWFDMDk+C+d5rp0f0rkh
	 nzi1nJCt2jjbRhK72AY/us3GPS4/fyRDJiFPsC4kbF17Z5Q7M5mppAW5okhxK1oeZS
	 cLVEhsktkc7R0ZOfAeEXx/KJ73YAkVubY4KjZ9oD1HR4T5S8hxCX3WfvFhmhoov+EZ
	 mcqdYYtcQRAryIu/XaOv+nRIydAyp+02Z1F+G0Llc4eT6Bzvr5iBNDD/QO2okfCCJ0
	 Gfn9ndTp8UHoJ/Jdq/JyAnsOHC1tchSx/DDK0gj72cftth4K57gqsOezhUAo+mK9V7
	 fA7GHFhFUhCxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C788354CB6;
	Thu, 17 Dec 2026 13:32:42 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/4] iio: accel: kx022a: add support for KX120-1089
Date: Thu, 17 Dec 2026 15:30:57 +0200
Message-Id: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRQYuriAU1GBKkRSTi7orlW
 /x/gSPL5KAILrB0sONl9pBhAGao554Et96AESqJUgulVSamM0IUeZtSnBmtk1qBD1ZLHZ/frKx
 +u70ZyWzvAe77AQDiiy5uAAAA
X-Change-ID: 20261217-6768-kx022-9d5e38c774a6
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matti Vaittinen <mazziesaccount@gmail.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514361; l=1391;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=iGyoDgORx26e70ZtRKDaBw5SNqZWzJCNTXti+Ezy5FI=;
 b=BcqE8ovI++Emv3fDvM0yViuXAzTMj+1eFvsh2FAEXdS3ZN2KGKfwpiZZih1JcsMgB0MfHuBI7
 T5BU0waMN9xAzx37eoFRbXTU7Fvx7ykQc11KPUB8YEf8yCTadcNW32D
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

This patch series adds support for KX120-1089 accelerometer found in
Realme C3 phone.

It appears to be KX122-1037 sibling with unknown differences due to lack
of public datasheet. Register map is based on the KX122 datasheet [1],
while chip ID and register compatibility were verified against vendor
firmware.

Based on next-20261215 tag.

[1] https://fscdn.rohm.com/kionix/en/datasheet/KX122-1037-Specifications-Rev-6.0.pdf

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Roman Vivchar (4):
      dt-bindings: iio: accel: kionix,kx022a: allow SPI properties
      dt-bindings: iio: accel: kionix,kx022a: add KX120-1089
      iio: accel: kx022a: support per-chip ODR mapping and watermark callbacks
      iio: accel: kx022a: add KX120-1089 support

 .../bindings/iio/accel/kionix,kx022a.yaml          |  16 ++-
 drivers/iio/accel/Kconfig                          |   4 +-
 drivers/iio/accel/kionix-kx022a-i2c.c              |   2 +
 drivers/iio/accel/kionix-kx022a-spi.c              |   2 +
 drivers/iio/accel/kionix-kx022a.c                  | 153 ++++++++++++++++++---
 drivers/iio/accel/kionix-kx022a.h                  |  10 ++
 6 files changed, 163 insertions(+), 24 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-6768-kx022-9d5e38c774a6

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


