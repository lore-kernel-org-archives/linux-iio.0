Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508404;
	b=4rLi/yLBUQK6vh0c7sKwmAuWSptdRjtwWDce4Ra1I0XsWVJyhYDrHOcMZR0pbe+3rmEj
	 fp9qJk4RUYlGtoMIQYzv0vaa3zjRF/UmKYv1mgadO2SaVDPQ2/+oVVaBfq5+UmeAmgAHT
	 FbAgBjiaQ69fDMR0icc01oHpJpFJuz+n4/V7Uw1V7QWDSc6jgHDGs30Rf2gB6UwmcXbAB
	 NxRoi0TKYvrGUjgSMMgP06JqhXE8yambXDrlpL8xdH0nzGMcIBmiywOTRST2EC2creJsM
	 +BLUlgIZur5RFeTsTIACIQUIL2AkF/ZdVy5o6jCvB5jOpa4fDfLcDtU0r3QP8I8/Jvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508404;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=smD5eK5BEP9oGosAn6oq5E5KNi1/cVPsUjdc4PSmaNQ=;
	b=UodEt0yULGp9ibW4cs3Kyp1XuMOyc4H83zU7CsO6mZRmKORSRTnlw5+uP2PDTsLHVyp3
	 3dTYj+gQnPmFIe5vZdvWDsTP/ZQi/24xlM6HYVOeCk0bIAL2ULwS3fHiFWyX+ZUY5PhtH
	 hsOpw6wQBsKEsEaEJ7piDFhKbKj9xZGfFqPNThwvlJEvZ5Ymq/RV0iQhO6GimQohhzTGA
	 7X060yOXjs2nrV9T3ra915kOWXYFV0yc82wHHx9YjKiWAoG/zVNtClYG9+OQJ+zfAP/Fl
	 xhbDKbG2RQSLQUw3UXPF5sQwr9yW25GAfPptrOii+m7assG2Nnj5/yRRnHW5Lszx6JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtWCRxmB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52209606A32D;
	Thu, 17 Dec 2026 11:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtWCRxmB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797508404;
	b=GOcdM502zY5APcTyeIfC0v1Sqw1LwfmCIn5KFwM5UAQzoLconLYLiQBuoJXHokxGWQAa
	 /Hpha7GzKMeC9crPcrP1ef6E+4lZZbpVYHHtde2hLoa7SktG4hSSuH/XiYdfGOyaQE/9D
	 8DmC3D8IsKIZNKzoykwvPYeDb3XBcPXmF/fO8WVyyPOWg+qdB7Cr5v0y5CEI3Fcq4Isq7
	 QZv/GfgZXLIWN+l4OJ9esRDVKSqDV+Nvs1cIUBjLWj5MsQfFtoMrTeXzQLsHBREJcT4RW
	 sVYToNs3CGYjxGrXH/8xBAz0qF12NZYRpbtW6VJVEpOg0Alv5+qvOlTG3aWaTtv0pWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=smD5eK5BEP9oGosAn6oq5E5KNi1/cVPsUjdc4PSmaNQ=;
	b=O/vSrGjH8Urfd73+BfDwOT7qIfeQ6zCxXRF9H1cAPa50m7oiuFblPb4eXvjMdmjmHHY5
	 oTV3kL6s61jRqbtkCk02ontEZg9T3D6WsrNtufI8ZGciU4wVZbCgW+eeaYJTuZ/neyA4O
	 MjJcQ6CIv7hwjDhRpg6/D8Iz0V3EDuHNrKDnh7FFnp26WjEaySs8lss5F/WiAJESB4wnQ
	 YQYb3wD9kKIKSN2R3HD2BkZXK7oIpcL4o58Q1UIl5joihRKAes7i5ivTKPY1eBoCm0Jk5
	 729bJ1JvjOHo54VxrsVYTud2TOpPMoknD9Q6QtaEY/gHjIqAZUNpqH9j89yk3gwyAYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A45961F01564;
	Thu, 17 Dec 2026 11:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508404;
	bh=smD5eK5BEP9oGosAn6oq5E5KNi1/cVPsUjdc4PSmaNQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TtWCRxmBRx5w/GhC9zIr/A0t4LsTgGK880jjuvoR+4IXNEhysNAbNoaN/ZjTtzL4g
	 qD8O3AMqtxLqCyJRsqVDoICh4G6r8M6xgRZxAd1ZiYc28ODCK51OA5aUng9ubmv6c3
	 8t+inJfkCl3OqXB3VpI6pGSVd0cmQHMl1pNmkzGQjOmCy7s/lIxrgE+9Ob719TRPRO
	 no4qVRrBm8b6hgU9e2jiW0kSWni+7WWxpx8Mih6PYF/7+BoBPI5XO9zRlhIUFXbkeU
	 RqyFUy3KRr49lgbnKEL6RnqNno22JQqX+aHSd2oyn5KOKEGMhu94hGqysTyYGwYekB
	 JEMqpBaHlLeIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 372D154C0F;
	Thu, 17 Dec 2026 11:53:23 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:53:22 +0300
Subject: [PATCH v2 1/2] iio: accel: st_accel: Fix register reads over SPI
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
Message-Id: <20261217-st-accel-lis2ds12-v2-1-ec9e5383b73c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797508402; l=1600;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=aHDGHMTs7/GgHJn6DIoKIsgRKEqjOAs0A9JOi2l5J78=;
 b=G0HdyswLaYJMi57BxLpJyIf3BKGyGWpC+eoVEvTQRssRwvi6rjmv09touOv+rMToEybc+hy9Y
 dFJGXPLcuKHA9Mqm3hATTYjMNjaEAxGgCamqaP3+UIbi188nYE9svAf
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
CTRL2.IF_ADD_INC, which is set at reset (CTRL2 reads 0x04).

In 3-wire mode, st_sensors_spi writes sim.value to CTRL2, which
replaces the whole register and so cleared IF_ADD_INC: keep it set
there too.

Fixes: f168a6db111b ("iio: accel: st_accel: add support for LIS2DS12")
Cc: stable@vger.kernel.org
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
 drivers/iio/accel/st_accel_core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/accel/st_accel_core.c b/drivers/iio/accel/st_accel_core.c
index 1a9447c81..30e88db11 100644
--- a/drivers/iio/accel/st_accel_core.c
+++ b/drivers/iio/accel/st_accel_core.c
@@ -1071,9 +1071,11 @@ static const struct st_sensor_settings st_accel_sensors_settings[] = {
 		},
 		.sim = {
 			.addr = 0x21,
-			.value = BIT(0),
+			/* SIM, keeping IF_ADD_INC set: the write replaces CTRL2 */
+			.value = BIT(2) | BIT(0),
 		},
-		.multi_read_bit = true,
+		/* Address auto-increment is CTRL2.IF_ADD_INC, set at reset */
+		.multi_read_bit = false,
 		.bootime = 2,
 	},
 	{

-- 
2.53.0


