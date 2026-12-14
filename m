Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288668;
	b=PksJMEpKWFlpF9QxnwxI8SDjFSD7SZmffqlujQZMC4DsPCdpvvHMgZ8LpL83fUVdiXSt
	 qeAfmjJe5q5lmIKwBHz/uuXZvk/dxdUKAz0gC3L3cn+t8Ok3R1XorP6rt/zzX3mmWB7Ki
	 5Hle4PHB7ueTgtQekMRRrd4R12e6IaG+OGRbSyL1sZnVTGmJlqjiYfEku+xQdAMToy6Fg
	 ZiR9T2eXv4XduF754T2V2QTWfnCNgla1/HACJdY+am9cFup9XGvrxB8806c9qJ7j2sw43
	 jwY5lvadpC5BpB3VKA60w0EKAfFMOhs08vZVubddzoTs784ollUalz5KzOD9ZkotD+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LRZMCdJwWV9jFJxepK/y1JTXgYxuosGwsSk85Al1ZJA=;
	b=NvD1vgadsdeCRTqhGMZeRM+CqM61L16f83FowNh2t4rfDzKtlsD84K4TISED5lJGpg5h
	 S1zHqVL1paiP4v4wwN4Nb1O8+wKaIW5Gn9u4xVR54T6xb9joH/bhpOJn5/sLe9COD9RIT
	 EtnXSND3WoEaMVpvbKSSYTlNTRYLl30LWIG/4HPkCI9+qw2ZsmH1JxbcTM2j2PoG8WjrW
	 mWJMGqT8i0nLmfavx91+kElFJoFF5JsoqhAKZ21/QHy8dNP8gqyjzYTK5ts+sRHly1TD2
	 6MwrrA/v5rH8H0lLj4HLtpr9ovGMGoCPHK0zxr5YFkWIaI9hudU+agGE1STakcfF7qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd+MPRu7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E4F606A31F;
	Mon, 14 Dec 2026 22:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd+MPRu7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797288668;
	b=K+bQd1AgkSF9MIbP0Ua3sG4mzY7f+ah0oMwwTeXC/J6mI6hZMM+3WdRhSOLYE6XiMmMI
	 +R+HillKz3pfsGX6ZKeT0J7Tg2qDJ0539CE8w4WNCLoKnNj+kjhnKuSUDYV2YebkicgC8
	 9ElrxEo8sQP7OJIBmek6otES7Vtmv2W69Hv/VMrjnbunIiOfZLdWts8Ny70sb1gldFfsB
	 JINlkcYZj7UG1E2EIPCRZC0tK8IZGBpmqMsRyM86vB/uTNLANhL48z6GQAIod413tAsto
	 WXcHsaaPA6DsQf18EJRyYtydlxv59Ce8puT7c3hTGU3U14QT+u9iEmHRVahhWOROsmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797288668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LRZMCdJwWV9jFJxepK/y1JTXgYxuosGwsSk85Al1ZJA=;
	b=fFS/p1ucHUVFEREnnHZsmwn+epZ93XkeNZT/LAF215l6ENfryRF3elzeI6iGj63FlAz5
	 4l11ffws2h+UNH7CYOQqfkPc0oeDVsNsw2Q2rLg12Pe0RrEmaybg35XRkr2D7Y/zw6rHy
	 yL4qWSjFgmuTcihC5U2fstzwEnU0AKNevX4Bun+f38vq0VhEUnqR8yBw47GVvdskHNQih
	 RsZHeDNR0eoEDNqXYTLlmgPdGH+5wUdF/vStmtMJUF4qDghxLcBDFwaLCWLjLizngO+OY
	 UfgchQUoHtOuId/mGthCLGfFYHPA/xnDMU9fKkwj9G+xYjzIsj9bdkL+fDouxQDkw3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC4C41F01564;
	Mon, 14 Dec 2026 22:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288668;
	bh=LRZMCdJwWV9jFJxepK/y1JTXgYxuosGwsSk85Al1ZJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dd+MPRu7N7DTOr+3gMVbBzll7CtieM1iuOVQrPeRM2pLPUswm5b5HJLsolnfdGoNy
	 /oO8LTubgc37t+hVu7TszYrad35bzK8qoqpXg+jcFaAlQbeaQy6GF6WOCiUdFo4xiv
	 RP1QBF+YxaLL1ZfPbB26wITdxUaqxrc+n9tvpuDv38+L5liq8Ji+E3r3hjReBGtEPn
	 8y+/XcPsGODGIqorDSgHnDlSNE31+lsYGjKiCWTLlOO0GUMEASVjj0NTEZVfCs4dlj
	 AfIPFORvOv1FRVYECprlE155amX1p4lYq9VZdzZCzRvDAjRfiIMKoh+s2RCf5LFhoB
	 L2qlJ9919LI1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AD9C53D9E;
	Mon, 14 Dec 2026 22:51:07 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:50:59 +0300
Subject: [PATCH 1/2] iio: accel: st_accel: Fix register reads over SPI on
 the LIS2DS12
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
Message-Id: <20261215-st-accel-lis2ds12-v1-1-103b50e633f1@gmail.com>
References: <20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com>
In-Reply-To: <20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Kaustabh Chakraborty <kauschluss@disroot.org>, 
 linux-iio@vger.kernel.org, stable@vger.kernel.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797288666; l=1313;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=SyHYYD7eBrNKq34eJkDh4hlIM/NmNDW3pamBeQfGUww=;
 b=+p/50RS9ckkbAIfmwi4TAavmz0Ni/SynNUUXP8gHCeTa3Lo1qa8RLIL6Zpa5cAiCiejWzx5kE
 DOO3+Q6pa3GDwuRA22avO26MuSbwzsxIJFOPnZI4dWDqG20UCIrb2OM
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com
Content-Transfer-Encoding: 7bit

From: Karp Arabachyan <karpacho8@gmail.com>

The LIS2DS12 entry sets multi_read_bit, so st_sensors_spi sets bits 7
and 6 in every SPI read command. The LIS2DS12 command byte is the R/W
bit followed by a 7-bit register address, with no auto-increment bit,
so bit 6 selects another register: a read of WHO_AM_I (0x0f) reads
0x4f, which does not exist, the chip does not drive SDO and the driver
reads 0xff. Probe warns "WhoAmI mismatch (0xff)" and every channel
reads -1.

Clear multi_read_bit. Multi-byte reads still auto-increment, through
CTRL2.IF_ADD_INC, which is set at reset.

Fixes: f168a6db111b ("iio: accel: st_accel: add support for LIS2DS12")
Cc: stable@vger.kernel.org
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
 drivers/iio/accel/st_accel_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/st_accel_core.c b/drivers/iio/accel/st_accel_core.c
index 1a9447c81..2d9809b7c 100644
--- a/drivers/iio/accel/st_accel_core.c
+++ b/drivers/iio/accel/st_accel_core.c
@@ -1073,7 +1073,8 @@ static const struct st_sensor_settings st_accel_sensors_settings[] = {
 			.addr = 0x21,
 			.value = BIT(0),
 		},
-		.multi_read_bit = true,
+		/* Address auto-increment is CTRL2.IF_ADD_INC, set at reset */
+		.multi_read_bit = false,
 		.bootime = 2,
 	},
 	{

-- 
2.53.0


