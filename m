Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288669;
	b=KWawBuMqfbx+FI29oFVsHtVZI/IDLLheBsxvvZQd1wH/5hvPAqcLA9cFSBxBEHK3Pw+k
	 JTLOXBzMaHIoGOyLalXjQFx+cjI5kh7gqcHDYuMeEEavjkHotXA94E1vI7wXZ2A7jRxrQ
	 sPM049SNUZL82EtYziLqVQCeNxP+Ad4SiEGvReqNb7tylrtxr/b2afgqSRf0JXO6PMSt9
	 H+FLqQRtuJpJDBpRMZtDVzjNk2YTq/BS3jU/oWHIQIzlGST97gKJjSXN5iMChd0PD34H0
	 T13qYRHZZwgheVWIVhU4ti4qKOnFiE6bc0OxNYcxYgLv4PL0Zwx6erxCvOIRnhOBfHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288669;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OylYbOnLfHK2qwMNJ9I7gbDvWys0eQBBOxbJ3kObiT8=;
	b=km9tS71AZMq5yrwA/39Vbs+6wGQ3WoyjVntVwoqBZ9w1eTmBPpRtO42eYFDIG0stRseV
	 KrnJ6PVHIUcLJpAAqt44AAA+wbtmAtB66sZn072UQeShpy+gtByGzyTJDzmORZ3+YYFgc
	 X9N6+dciiFJwHvOfR70phbiQPtZGKQbrOjfYENiujac6KMMDMGihytsfuifGi1W1BN9uV
	 lyxGT+Gcj5UVzHzhFuh9UmwJ4OLY34uFamXYpP+4qdOn8kQBT0kmgjI5iBIBXcxsyHWMc
	 d/QhXQ6mwwcFi4l03hgFll+9Jm2Wlb1xERigxVE9z6FvIMCd1AoYbsxVj/TyPYpdESg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+9HwVaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E277B606A324;
	Mon, 14 Dec 2026 22:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+9HwVaC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797288668;
	b=BlC5PySrcye28N6qbivekx4HbZ6RCW4I5pTUFOTcNcui28Q3cybnlcXOopSdmKXXO5XY
	 OattQypXsjkfrVSn+ADJvP60LEOp+kxsCrQPwNOLxFl5P+kxo5dtfn9+rDIOTZqxzK8X1
	 iAvuSVmX27uwwweHLDTLnzSAEtvukrcQKYJjpBxeWrdHdTtSD54Y37nOnlORaQ2sDv9/U
	 HC/ILBVlfd23tGarvaM8UHxd1xbrpSwMSsNrl6MwQ+gBeIGm/IfxLwbpd60TRJkUBDPfc
	 kZSt1d6TxG3r6N0W08ALx1Owt2dXUz/O7L9t8Ifh92Pv0d6D0xZLzvt0iGvf2oI/Q/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797288668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OylYbOnLfHK2qwMNJ9I7gbDvWys0eQBBOxbJ3kObiT8=;
	b=X6a/QSVsn2Ss7kVh20oWzLEzgpoaeoPO/s2gelnMQHiXOxI9nRbgoGS7ZvcCd9y0aZt9
	 E+3Y0zkXoC50eoWye3RuG3gosEG4CHl9k8bA71ZOoWralEQuQh+t6KssZFKJcNqRixTh5
	 SzQsLNGBregB7HC9Am/GUPMTdGSyS9ssBAg9LwlgqAfPQJWK0Egd6Ex9bjyWU5+L3OTqd
	 p9mtKfp2VoydfTvLKOPIf+o8FKqOrvN5tMwFLKj1lb6u+EyB3mkFkLK9b7uQmIIf7VA18
	 YC7ajiHBE1J4TKH/79jZoiiRdN5AcA3a7sLornjJvzPRbRcVp5750XCDWwIutMkJCBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1942A1F01565;
	Mon, 14 Dec 2026 22:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288668;
	bh=OylYbOnLfHK2qwMNJ9I7gbDvWys0eQBBOxbJ3kObiT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P+9HwVaC0ORuuHOVL1SqTamhn1RYvJDEJTRpfwUoTdHTnBiYpWNODbxDufI5k3s9/
	 D8d36WIG+L+Rzi3/P3yLO1KQEOW6M53CdStO4UIQ7T0kgxtBlrQX2VCHt+KdOthIqE
	 gA4j8e6KoMMOnPF5JVvm7bmzJwYnStJ5DlrhtFi4IN5n+khqE+Qzh3+JmAn0cbharV
	 PrSLyhiQX2zwG7Vdon59X3dIVTcY8utMfkeCbzjfIT/TXTccP5dT+2iyv5PKH0rAIj
	 GP8NHiuaydscnB46np3WaQWzhEWylpYGQznkbzq6G6EJtrE9FBMNW5L8lzB9K+jroL
	 VRk5Zch7v9Ljw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BCD353DA2;
	Mon, 14 Dec 2026 22:51:07 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:51:00 +0300
Subject: [PATCH 2/2] iio: accel: st_accel: Don't write axis enable bits on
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
Message-Id: <20261215-st-accel-lis2ds12-v1-2-103b50e633f1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797288666; l=1518;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=bEdslgDLj1skINgzj4Ut6uS6vaZhBv34CiV9WE5YkFw=;
 b=xME86YVcUOecb4WBEpNcvQz//Dl29BDGfRd9ULQUG2N6et3S2PRJ6OBdIXp/C806S3yHPu9au
 6r0NlEkU0xjB+T3HJHtYDl2PWUjy6YIMhiWdY02qasNaRvTcn8QX4M6
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com
Content-Transfer-Encoding: 7bit

From: Karp Arabachyan <karpacho8@gmail.com>

The LIS2DS12 entry uses the default axis enable field, bits 2:0 of
register 0x20. Older ST accelerometers have their X, Y and Z enable
bits there, but on the LIS2DS12 these bits of CTRL1 are FS0, HF_ODR
and BDU. st_sensors_init_sensor() sets all three after it has set the
full scale, which turns the +-2 g range into +-16 g while the driver
keeps reporting the +-2 g scale: readings are eight times too small,
1 g reads about 1.2 m/s^2. Buffer enable and disable write the scan
mask and the full mask there again.

The LIS2DS12 has no axis enable bits. Leave enable_axis unset, so
st_sensors_set_axis_enable() skips the write.

Fixes: f168a6db111b ("iio: accel: st_accel: add support for LIS2DS12")
Cc: stable@vger.kernel.org
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
 drivers/iio/accel/st_accel_core.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/iio/accel/st_accel_core.c b/drivers/iio/accel/st_accel_core.c
index 2d9809b7c..2b5adcd15 100644
--- a/drivers/iio/accel/st_accel_core.c
+++ b/drivers/iio/accel/st_accel_core.c
@@ -1019,10 +1019,7 @@ static const struct st_sensor_settings st_accel_sensors_settings[] = {
 			.mask = 0xf0,
 			.value_off = ST_SENSORS_DEFAULT_POWER_OFF_VALUE,
 		},
-		.enable_axis = {
-			.addr = ST_SENSORS_DEFAULT_AXIS_ADDR,
-			.mask = ST_SENSORS_DEFAULT_AXIS_MASK,
-		},
+		/* No axis enable bits: CTRL1[2:0] are FS0, HF_ODR and BDU */
 		.fs = {
 			.addr = 0x20,
 			.mask = 0x0c,

-- 
2.53.0


