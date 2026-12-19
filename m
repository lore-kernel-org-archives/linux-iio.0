Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797692761;
	b=qUgBasaqc0c8f0URpnWRCA8GBUmBotCha5RKXrjvh9TkrbCrXgZW23dY5r85Hh9yafuP
	 xnNWoc1zXb/zAfIKLwMC47LvQ5HlDye0uCTEIVigwNt6lsKgCeusGTmPJwjZ8xJgzeLRa
	 +4d4jsMLAAsHqsjVRzh7leaM8+DS8YuR5vKU6l1WdxR4HHRciPey3DN7Qq8JAZnSAEaPJ
	 KkGE750GpG02TumWAYPCXCUndFBZN8EK1Kydm6lTAuJHtsXyovIR77qCEokUuSSJFxJQk
	 qmXr2c+BudHZVOQz0dCuUvp4cWk52Rhi6dOWE0/JCR4MlA8sRynJWz1ipGie3RJG0HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692761;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/48EWTN0oOig7niPeB7lgluko+x+uCGK2VjR6ahdIAY=;
	b=FtXzVlt/itCzL3fUXNTc2sGHDh2WaZzSDT/jKKnd3v/Y/Amhq8gQm9YlF7LbrTqzapJZ
	 abMfuUSKT1nXyZHj5cXdg9Y8sGB/Wrqfp9qSBrlCt87tIOys3SzW2fKAaYmO0YF7zP/gI
	 bw+SdAbZ6/wJmAJyu1V8MMpi0J9VTHhqVrruZOgU70QL0k8IiCjqMwWcdefvBaOKXEzpk
	 bQrgVIlfCnpKwdMxpbhuHIJQJKaM8QJPQNuIRg5B9I/xIB8kJUeGzg3tMFFeNChB3A2+G
	 r1H5I6JYigOII9RS6NpGH8uy3Pm3Shre5TyAw8GzT9D8pFR7FA4fTy3cDVW2v9PaWQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxKzgcBl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3144E606A32F;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxKzgcBl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692760;
	b=kNCSymzEGbKlhehJS1G6un3WAEsatTZBl0vld3mnTijn7Quph0nIuVwtI9P8Ls5cWA+H
	 jxdo2HRlU+APcvvXNnnHwDzdaWq3QlgmTFpntTYTfi9y5HILGlBqKNI/ZOOi3iv8zjMMd
	 TGdrXvhLX4JX2a9lMN03ZS/t8kVIbjRlts/fuWnYuDI73oFuPAbkf/LtOwkXP9yVeDXB2
	 VeM2Vu1z8Hj0tgMMkWjAv0ptYUI9NSzszc5hwwTNEZOIIHtbjfBmGskIlLZAZoA89F/yX
	 zxcGkTR4oVlsELTuwrvWYFgXrZDYwv2191IhYgHBKkn620VvbdZNQucVN2rTH7CSkbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692760;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/48EWTN0oOig7niPeB7lgluko+x+uCGK2VjR6ahdIAY=;
	b=SAi2pcSuWTkaO79F3vv18fNWq992z18f+F03CJCsozUXmnLVs3UKCryiW9QeYDT+TosQ
	 MhL3w3aBNSx3Rrg4bpZlbtlWoH0UnjGujVzwV0iixFZfPXHkYdnqaopbzpPaAZyt6KRbB
	 HYNE7vROUW3yL9FHH0ragrQKlL4NRTnlnNOG56eiXVPB1fyUDE/uCuHmb1dDD1FxZfTL2
	 1dTQHl16EBj2q2FhSD7qGT4ltx6LLzMqXcE2deZD535YOGeioqkiTNWMQWszBEhhp4mYb
	 Gjs/3BnFO6AGa5gDakEZEoSTFvq0KHSuPHBn/dz9642wLz0Hv8G2Iiod74XOuG8I9/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DF1A1F000D9;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692760;
	bh=/48EWTN0oOig7niPeB7lgluko+x+uCGK2VjR6ahdIAY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HxKzgcBlcfhEC/BsVGE6wkDK1Re924mbZYo4EvFb5WxSmvZV+TddDA5VtjtKbIW5L
	 eN9ua/pj7wJ/eKbN8PnokGw2YeAwbAHNkvxOvsh0KNxWECnPM7rL5abiXVm1GqI56x
	 YK9MNhgUHgsrpxzlmmdHYRShit3t6QohphA8TzCwM1ajcaoJt7+RpOgja5n0QCZgLO
	 HkpQI2CiALp/1E4jXgli8SRcXSltkgo/J509hpX71j8HScwqEVYPp4Cxtorqo24WsR
	 B2ZcT8HNgBwfOBPCvfOemBrcRae53Sb2ZhLfWKZQeTgffv+NbZizt8P44Pl5LXrcBF
	 nQcwsOW3VIXKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6286B558FF;
	Sat, 19 Dec 2026 15:05:59 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/4] iio: adc: mt6577_auxadc: modernize driver, add efuse
 calibration and mt6768
Date: Sat, 19 Dec 2026 17:04:56 +0200
Message-Id: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeRWSfkgHZ5lWhhNtW0sNCKIHr3r
 JYf/OdcECkwRajFBYEOjrz4BJUJcJP1I0nukwFzNApVIU1hSml7JwfSaDFXttIVpHwNNPD5XTX
 t77h3M7nt3cN9P2qjv5ZsAAAA
X-Change-ID: 20261217-6768-adc-fe52a201a959
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=1196;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=66PtIHGWlhSeqYVv9aQlQEfbFPBB1wFtXMHptgL4XmY=;
 b=VwgM93QVjeJG/zMjY9tyTaTIAdH2YsdWxr3gcC7sl5VjCh3fuYmRfAPY3yz5NqAe9Cj7bHKdI
 bk1g7pbtU7uCtjGz1a3E09uHwaMtiWTj9OBF+sYcGCWEWto9EC1719s
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

This patch series refactors mt6577 auxadc driver to use modern kernel
APIs like devm_* and guard(). It also adds calibration for mt6765-compatible
AuxADCs for better results. While thermal driver already has calibration,
it applies only to SoC-wide thermal. MediaTek boards routinely have
external board NTCs connected to this ADC. This change helps to provide
better thermal reporting on such boards.

Tested on Xiaomi Redmi Note 9 and Realme C3.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Ben Grisdale (2):
      dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add support for calibration
      iio: adc: mt6577_auxadc: Add efuse calibration support

Roman Vivchar (2):
      dt-bindings: iio: adc: mediatek,mt2701-auxadc: add mt6768
      iio: adc: mt6577_auxadc: convert driver to modern APIs

 .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml   |  22 ++++-
 drivers/iio/adc/mt6577_auxadc.c                    | 110 +++++++++++++++------
 2 files changed, 103 insertions(+), 29 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-6768-adc-fe52a201a959

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


