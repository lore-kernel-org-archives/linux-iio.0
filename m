Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218030;
	b=zwvWYP46ItL+2aqAWDK8EJhtS4hMidHkoB5oQv6nAgPlF8ptELLInl+pckfDeYO5N2Si
	 5WtFkpVna79MjF+hA2dY5d7vcEbH8TrjRfRb88IZEmnlJOMoUsQz86Bxfni01aECusR8q
	 TtjcZk5D2ZRq2a3cf6PKlZogxlmFqVU4e4Lr+cuX/KDPgUuThhKbacI/ZYg7/vGnc+dlV
	 ysadECqY0QjD/JdXHJHRpTM1aHBI+fVgpCI+bV3udQ7rILpUG9kUKsbVVmU4vby8uAFLG
	 AVyPPty+hBuAdpwIH02ev/2bN3tDqNNjzIcbuM74VlbXy/weLU3g3mMH3xH8Bqgz+MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218030;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=H42k9xQJoQl808qlrhsBCbp5ztUQDa6n9ixWk5VbUW4=;
	b=i9KcKIZH4EFvQwfHEqQLH0JzEwdyqprhEqL4zHQbsvGpjRzozNF6Oo65tqMxRCugR9YA
	 QujYcZGnOmX1cU4AYbq/iLp43vTL3SDrKUTIId8C7Fr3VxrkZYeGZVryBolE8eE8We7IO
	 viLsqtwGzNViMR6sW2T60S5EEpHiAgeGtULAmGqgh4wd12dVg6gJTxWp4Fvu4ExxMlRuk
	 s8r+VmxR6wF5GDq8nkB9iazofsGk8CbZ7TLuBAw1v/eHMs83heGJ8TZRDkihcBTW1finz
	 JBn5Am4YnJuCPy+gSdome8yUrOixpFnBM4Yo+nGyqbGcdwqtGskUWdM9CS6XcfT/ADg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExkEkQ6t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B041E606A327;
	Mon, 14 Dec 2026 03:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExkEkQ6t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797218030;
	b=1MNaZ8TkWORazTWjx/wFt37B0KIkiWjwq3Rq0zRIET6EsoklZSQbDJxVPZAXLbO+YAKi
	 PFK4c3AAVT1aR/F0WzcBKnmaE5rmGwqXgeEL/w2wZCM7UobyhrpdWfeI8y9eTMrDihFYQ
	 DBOTmJZ2v9AM8zryho66dciDmprazSlG7a0xmrePOiCRtY/6Fa/xkCTwUMVUtWkeo3ZCH
	 /PTzJIO1pdbvmHF9G4f3s/f00OxfN+40uthODRA+azx3bSMufrsGYkOIZrpSfm/TVJtkS
	 Zi+bwOL1XU8BmYVlDGovNFNDe28fEI+8Si5ccs3F/uJoIZk+XY0nMPEQOsHrzxzpKNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797218030;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=H42k9xQJoQl808qlrhsBCbp5ztUQDa6n9ixWk5VbUW4=;
	b=c/w8+YnWonmu35IiFsUGBEKA7GYHprjkLL+kuV7pbFfc3pgbGjP/0+wCFMGL5KVuISgo
	 WbiQ8OSiaKe5Su3ZiQo79UO5iC8ExcPYJUBIo42KZdcQQ96igXh8347dk+Lxg07yqlnhG
	 QTjYKW9lV29QRpP+2oBFxrlViXyBgSiC9/nbADKdN1uH6FrQnoTDHYCv3k4YCEzOWhhqP
	 hoe/MIaRbLGzk51cvk3T5ghOdlrsawWxIrs25nTtQbPgqnlceMOStLOb75KEnsvJrLuyQ
	 1H3BY6qRJg9wUM/a6uP50oJZsKby8ArXrdwafYjHrAeiA0DXhkZ3VeEtl5yn2qC7vpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A73B1F00936;
	Mon, 14 Dec 2026 03:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218030;
	bh=H42k9xQJoQl808qlrhsBCbp5ztUQDa6n9ixWk5VbUW4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ExkEkQ6te8GjYRIpGWlWuJTd+JYJ0gcXawsixmTHAe4gzeCKtRCuq52UQm1g3YPXv
	 XEkUkq9dUD7n6bVZ1Lx4m2M8CWZ8bqdvQckPASh//uM1ONzLBKOxdBaRJGTp5L/8W/
	 3GV3lTMP68DTp0ENGBG1quK4hVyaA7JiKcjl69JjEWoQlbO5TWGGPmd3hMWzMZI93q
	 FicYuSfB4siq1xv/3iQk9AWPIxr7vHl5+4sVnj7tloIuFuCKHT+IqsLKyZFnhpu42Z
	 pAxoum7t3nJFBZdWIQFvZf2XxAxfdIMItlGY29ujnOToFZCEBufg94N4aRG472k4x1
	 /py5lxBjPIzeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF518538B8;
	Mon, 14 Dec 2026 03:13:48 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Subject: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
Date: Sun, 13 Dec 2026 22:13:27 -0500
Message-Id: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBBA0avIrDsYU9OGXkW6mMQxzqJJmYgUx
 Ls37fLB5x9QWYUrPLoDlHepUnLDcOkgrpQTo8zNYI29DdZ4DCOGF7mrQYr2Ps6OvDMeWv9WXuT
 zf03P5kCVMSjluP4OIqXfSlJOcJ5fm0iVJngAAAA=
X-Change-ID: 20261208-b4-bma530-ac274d5a8508
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797218028; l=1151;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=KfzV8joC616Grc9B9PSr3JI7SPx/sp6qMCFl2IVMHio=;
 b=LoxFO4rJ0qCpPlZQx9wkYs2R+hRyECYQ9xPvH+7KIpk1u28EndFkP2QoZmr/AF3U9Uu0L/zUT
 rrk7ata4XgEDDkQFzY0E8Yg1DiJy7APEYjvCIj+3xEcgfuZp14nllG3
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com

Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
accelerometer. The driver currently supports acceleration, temperature,
a mount matrix, and selectable range and output data rate via direct
reads.

Feature tested on a Motorola Moto Pad 2026 (XT2575) with BMA530 via
iio-sensor-proxy and screen rotation.

LLM was used to draft the initial version of the driver which was later
cross-checked against datasheets, and for testing on-device.

---
Haipeng Lin (2):
      dt-bindings: iio: accel: add the Bosch BMA530 and BMA580
      iio: accel: add a driver for the Bosch BMA530 and BMA580

 .../bindings/iio/accel/bosch,bma530.yaml           |  65 +++
 MAINTAINERS                                        |   7 +
 drivers/iio/accel/Kconfig                          |  11 +
 drivers/iio/accel/Makefile                         |   1 +
 drivers/iio/accel/bma530.c                         | 543 +++++++++++++++++++++
 5 files changed, 627 insertions(+)
---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
change-id: 20261208-b4-bma530-ac274d5a8508

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


