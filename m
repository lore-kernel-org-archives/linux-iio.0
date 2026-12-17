Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508404;
	b=gZr8NjDVNGKLTrGxReE7QQR98FeH+UiaqP5gHhLAR/f/eeYRKDmxeIkbWQa2XW+Wsym5
	 cbuOG2KusWeOXLO75g/ayOWXn++l3PEUssbldeABpcndguqdHJcyioO4CUQmipUBdnymn
	 4u6oK9CwfzFRSJEkxOujXRSoPuhemDiU5GD45mKEMcUIRKTt0OG/TL1VYEa4N+suffpeN
	 2zUq0yyPJNO7Uq1wNSr8MXmSC15/VBePWy7CTAbZiVmk0Fz+cuMUaVwGQzwrjqIl8FQit
	 2n1/SiPHDmfYCRfiNr7CgRaTWw7uCmqsUAQM5rHO7VwMeAObzxzchAt/AAW8Vm2i2+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508404;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ONuthgPwJtJ9zW0KS3e3j2NzuC6NTYmuLCWbrEf0yQ4=;
	b=JoBT54SA8B+XnXHv0wqRw14YIfqTzqHXDoZxHrMT9TPYZedwGi0+0C1XzY0ZMJGr1n/0
	 0/HkLX0OeJWDxm3fXBRH4ncmnT5NnLONezYwIGI0Tfgttr1fgd/2uxjb0COZHHwDRiJsj
	 zEpNKbze1TMXqZTeeueO+mpoYm6MKWfNutJmeth7a4DdOWhF2/2cCCcjOrB5BCuZACj/Q
	 WmsvQZaUahO9lWzR3JINqq6AS0Y5CpDIi7/TFO7X+C2sgbDrIzA5BEfwfGUndAFUsV+kq
	 RGHPZbPLgFLwPZlIj1mpzXLWJP5KAQ156pSCGhNUr1kiYvjHPgS3qOoJPeRrjqpF8mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkEEB+nl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F448606A332;
	Thu, 17 Dec 2026 11:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkEEB+nl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797508404;
	b=XuJ0XAQYvdC5DoTp9TINHFmt/3tDXvUvyqbH0Ky7B3krqnmvYzWAtqxgVlbPe5zkXZcj
	 3Yblf8OaKiVNov/7EqlM2bcxCb0+jxFSapJj5SDcrQXiknQCEq2lLlMosUxFD3xRyIGSb
	 C1QhIah3dIqvjbpO1PvUwMJcWAMd5VN0HZFVXDIBkh8bPiXcIbeDfsuEnRQYfFyI7Hn9p
	 0x7WJFwydCF5fYAXa6cYZuwMdqDUZYctyETgwFusvgrGZ/zFQp3h0+XPSbKLtHuP0xTeb
	 NBP3S6htIZudorXBeJY+l640trMY4DL8rWp98pmPgyQzidVrH80sIuFhWetgd276PwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ONuthgPwJtJ9zW0KS3e3j2NzuC6NTYmuLCWbrEf0yQ4=;
	b=e4nu/Ukqh6qgKXvNpOzwLF+m8NA+WT6CupBElsxcdVNGhWfHrThN33TVxkCYXM+kKJYM
	 3FClzPP1E+nBPwwpHvIDkJuX7pYhARtMawB3U3q1M5yilRcp+d9TsbjUcE9Dx02nq2QLn
	 Yg315/FEGLo4HvVCBGRNDPvhxih7UgjE2fBzKl4c1b9v2R1hA8UWDYTaCz5APqJEGy9iT
	 4UtCiwyHtXp55WlI0lHSoOF/+TsCLHqTnOfGfUSkoJeeEIUP0pR1LibdPVGBqXzLXlM5L
	 0ybB7aiNbbt1zot8GGiZW2TNMjmE+9birCu+nlr6o8OeshGHt7svDOZJewXp74uVhSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DABA61F01565;
	Thu, 17 Dec 2026 11:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508404;
	bh=ONuthgPwJtJ9zW0KS3e3j2NzuC6NTYmuLCWbrEf0yQ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jkEEB+nlcT8HzyuIAG6HWzsj7+Thgmu6lW0uqo9KUmbmxMa2m9hh9GAYSrQagCo6f
	 e5/8fhg9UTIHQZwdOTIU9W62sS1eUytrAb7Uan054xOCcQNBe9SRrohOAzF7IHjT7l
	 BKSz7g8zPqzLhc+R9gro+zW+bjb2foJcbLYdcMecQ3c8+9cdePDA5/fyMrBLBl5QMM
	 xnjLZodED5xnDZ/3wYPUImsTm+l6PqyiqyQDvBJYhjzgzu+aQ85TrmSvSJ0HZdp+FM
	 GZAu5WMJWaEXgQUj//XyGLdLPegSspNYdYiX0FN52kGrccgQ4rsTU3Lw+eyl3tk/mX
	 UThY5khQWf1PA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DC2454C19;
	Thu, 17 Dec 2026 11:53:23 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:53:23 +0300
Subject: [PATCH v2 2/2] iio: accel: st_accel: Don't write axis enable bits
 on the LIS2DS12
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
Message-Id: <20261217-st-accel-lis2ds12-v2-2-ec9e5383b73c@gmail.com>
References: <20261217-st-accel-lis2ds12-v2-0-ec9e5383b73c@gmail.com>
In-Reply-To: <20261217-st-accel-lis2ds12-v2-0-ec9e5383b73c@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Kaustabh Chakraborty <kauschluss@disroot.org>, 
 Joshua Crofts <crofts@kernel.org>, linux-iio@vger.kernel.org, 
 stable@vger.kernel.org, Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797508402; l=1566;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=TL49IkoKJaJfseBiXuSV2iv1LnzrYDWXgBKjYID0f7c=;
 b=ppJiCWRpMg1lC4j/NOmHgd019ylu7GqpkR5S1qVGtZmWflPC4GncNnm/pIktjo7hMjTv80ggT
 5uedXrGsf5MCf29lVDY75jDp7SWPPeiycH1lfcASVQOE8cMnYmbrA1g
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
Reviewed-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/iio/accel/st_accel_core.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/iio/accel/st_accel_core.c b/drivers/iio/accel/st_accel_core.c
index 30e88db11..f090bafc4 100644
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


