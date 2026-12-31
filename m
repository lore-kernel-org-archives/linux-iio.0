Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728358;
	b=ld1XZjlyQgRbXTB6wyV36EWKtgzkmvHltxxJBHi8Mp6SpLsVTcCruQ+48cu2RldSRd8j
	 GQyI1yOxMjwd2LLAnsoJv2zJ6YG9uoQTjugeCh8CBFbkZ8zsUB5fx/SXTisDX/8Ld9f6g
	 Ag6ueykELZQEGkoJHwe4k0EEjSiZmi2LV9q98V6Onmvx5E/SyUGGU+609rpsRbTZcIMOB
	 0grm+Q1/8/m4hcnMmGPBaF9hQuoKfm2bdCQx3IG3JlMnUZULOM3aXdfKQphoY66eQ5M83
	 8RvFcpUJ8Mx0U3W2G6IqJsMmtZp9Jj0EIo2MBDFzr9+7bJFNDOsaD2G5msO8zuG2iyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xziy4oknmCaiUpj5sSS59iMaM00MH/Z+d7ywFdpWStg=;
	b=2+fCkN8z4kVbijxwT9+2R8ekAIgKlK+ujMOwPVBvAIxD6/fMdo2hKVhAkly72Zm96wpV
	 GSMdgADTF8VtC89EoG9Y3gmpD4q/5mt+AruOY1B4XHMzCuzvsnh5U7gPP1lgYJo1enOiF
	 LTRslAPQZE+UdDdMb+1SSc6DGRFucNSDv9qyuvam4NpCLYqdbOI8Fn6oCBRP3aSYAtY4D
	 E8HSFxTzlr2zgVUXgFolpepXoIwS2iRxB1IPgpBaXc0yrLjZCBbQri/QcUAeakHbO3OvJ
	 a2LILpXcamNiDI081MgOYHMthD1u2fjYMqM5WEtaJ0sbSd3IsW55F+qt0RYaLZ0NQaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIqMfkfK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C4D60A2601;
	Thu, 31 Dec 2026 14:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIqMfkfK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728358;
	b=UI9GxnsispBr9QEMrxN9u4q6Vbu1vKDY+XNgYgweCWeQxI8gK3JiHdMuyfZT9ZUbXx75
	 QGWMwe2NgcErzZuJr8ST4PGoSQvsO91aE1hQkoaMriZcZEfhEp+N1n31ggVGSdCbPgi5e
	 v1ks+ZWS+UgfNIm01oGx8urFA7ct4Bz5lbbcsbs3nMeSjcAf5zjo6mM/G7TsBPuUKtnQ+
	 TD1PSilAtZg8boPd+5YeVxZIYMjCx/CIk4//3jpKK3pecmQlXR8rv1k5QCwIgGOR5qDA9
	 zNIgqbLVLZeUwzT5k14oOOW5VTPrulSar9RuvtlRXlJHQ61Jf4kPpCFWDMAWnq7MGPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xziy4oknmCaiUpj5sSS59iMaM00MH/Z+d7ywFdpWStg=;
	b=00XVOPCOVgmPEpmqI+n0I+MkM8yq8nsDyX76uPMJLQxNQMn8rk+4v6pAf3vG62qmWnVy
	 vaXcd5twVdz9KxS1nlo3f58XyOaMhTA3EPYzwI7N6vk+4nZlijZUtMA3Zt3aGBLv9uhNi
	 8Ki7weHmwCjYLzTzRLo/Ub9Wv3W8PUWlCyprmI9TtT/BlF2Z5FFLPBRCevWTFC4+690nx
	 jwbenIlkMtVPMuWrTxO1wAIkXVJPEoVLM5vAgHML+/skEchlm7T+xePzatgYmUVODD7ru
	 iPVNAweJaoRjeNnq4HPnFu8yNbTlWNKtpYoFWwAIjBdAinpVcgduNqY8v7WThcnn/5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 327961F00AC4;
	Thu, 31 Dec 2026 14:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728358;
	bh=Xziy4oknmCaiUpj5sSS59iMaM00MH/Z+d7ywFdpWStg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YIqMfkfKRyYj5YGJJrZJA+pc8hyzDbvFCiKLgVuw4E9w9ei29emTcpHBLWJ/DaOHh
	 cXJ52uYrC/MKEmGs1EyVf/lYJ/UB4rHxVHyadP1hEiBn66+wUahn4+wVjgrRI4/j9s
	 6NBQmheojngqnP1PR/+INVFdFAHmHdwP5wWM2mDlcVw8uloUje4rBgQuKEO8Qu+JYi
	 rTgE3s/XU3H3uKNwOU8GLByWfv5jNkJAjv1aJS/NE+0OyAc16soSEPpR8zt5UNd21h
	 jRBJLSGMJrSSPqz8EBdw0YRhmxmox+vYhoQJg7QvppHKFMr6IX1ui2JWqv9LSSjQvD
	 2GozRIPdoxbVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B13CC58EE9;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:44 +0800
Subject: [PATCH v3 8/9] iio: dac: ad5758: use MICRO for the full scale
 constant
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
Message-Id: <20261231-ad5413-upstream-v3-8-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
In-Reply-To: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=1015;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=rY4D57rmZ+mFvbj6SXoBeax0n0gBU1qKHgznoUAbsns=;
 b=TGVd1tJNP2KiVVABcFOP5nQrjdHsIPyZEhUVbKVb/FK6yzOOI6m2iF5dRNr7dkhqLuUOA4A/2
 p779E6o0Ur8DQK0Jm/ctjFzqJQrNpNN2cHpg4vf2J86kxrnBWPnRahA
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

Write the full scale constant as 65535ULL * MICRO instead of a literal
with six trailing zeros, so that the scaling by one million is visible
at a glance.

No functional change intended: the value is still 65535000000.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/ad5758.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index de74335e6b29..7fb416f2875e 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -17,6 +17,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 #include <linux/unaligned.h>
+#include <linux/units.h>
 #include <linux/gpio/consumer.h>
 
 #include <linux/iio/iio.h>
@@ -93,7 +94,7 @@
 
 #define AD5758_WR_FLAG_MSK(x)		(0x80 | ((x) & 0x1F))
 
-#define AD5758_FULL_SCALE_MICRO	65535000000ULL
+#define AD5758_FULL_SCALE_MICRO	(65535ULL * MICRO)
 
 /**
  * struct ad5758_chip_info - chip specific information

-- 
2.53.0


