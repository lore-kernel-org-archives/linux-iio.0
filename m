Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230643;
	b=yTr+zseJ3DezOjMtUyy8MweFJ//klBmzjDp1+vGsob4zsu+XzoyuwvUUEBYEqFbpa9tx
	 hQdCY3hqBokgnJZhA7YvmYA9rpVUBy921eEP4U1O41UwkBlCq/NOSzk4cmQ8DIJwtjHuM
	 dz5iaXpaKY5wqnXdb/1nmKeWqGTkLQv0tBTFP5WdrXskxiRPpVGN5xDD2uQaoq5ilHW0U
	 o4FFniNvPSTmV8mVzvwileOjN855btzu+U9QYhMXpOE5bjAcWYop66wLxKiaJR4kmp6rM
	 dY1NzDbsS3AU9PJrS3V2uoZ6FuZYXtStpTaBkYsJR+cM17bug+VUPr4fpf4Rub1J5lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230643;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=33MzhGM0D7+dNXEXt9t1sD39EsQx4mgvd3craH/bajE=;
	b=EvTo6yGCHsmYRqXN5q4kw9wgZyQJZpgbdc6/545LL0zZ/mpoBGtAfHB15tcWtPXnsoNg
	 DjbZKJps7HQ3K9Vn/PDF8GGAfgOZXCAHMMKv+20/F77sJhDYZN3JNpTGnTmR/GVizd+jC
	 MoIOT6FdSdlZaLezKW66Al6qr9WSmbGX2XWPjEs7mTHT/gi2EzCYjal8VnWWQt9XnOsub
	 rUG1JWjv+VT2ud0tTSO/M5fbvWtQfgmpYrei6/+tE3mqg+VhtU0QbWG8iO0YHfWi4wWV/
	 reEZ/+qQE5YTwKUbHw7Y9c6S5eE80yoFXRM0uWybNr72wuJ9hrVIaZDsXbRmyOaNuGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b3aw/6Qt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971E9606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3aw/6Qt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230643;
	b=2MQwU11XDb6I89SJoZY9vYThEw0YUxHkvqWcneCH2z71sojGEAlHt786Bf+LKABb6nAB
	 pMVvEnCJo+Su9Px0GH217iCjuXJ69L+6SAmXQlS0nMSCsKuIF75k8FBAoH+Fokgr5g7XX
	 33xziFO/8LFSbo57ZXNjVD7O0qIJc0eNp0cu2tv7zXcJOXvs4ze+wmzJFNnGYf+uAnbBU
	 iD1xVWU9K7MXqNGlCarfAUkp66JTw84WZ/oUMHHsYb70nK5KOY4vVf1zdmyPLhDqWwsPS
	 OSsEiyH6od4x04WqYipaVqQj/srK2P0BKYxICaK6YjSO3XcwJwAj6hLXhBm3oGl7dtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230643;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=33MzhGM0D7+dNXEXt9t1sD39EsQx4mgvd3craH/bajE=;
	b=sEGd3wXO4kTH4Untaw/eE0dh4Z0UxzYisBf4rbJzjQ7F0RBzLhgevia6/FlI9BrISFo2
	 eBEvQYC62m52QBv/kkt4j4+NTsW39DpsWLRIfhj9CKiHBX1RU1CQgWPPxdTAG71OxZcS2
	 FhLc2luVJrPrF+FBm9JoPjbPCB6p5fZnR5Ojh4FA871upTX7mYSVgDVnFFd4ZaMbjwkOG
	 687nK9ThEYw9dm2iZjlwNisS4ttgsk++xXmo0yF+smMqdUZcgXUFOSPR9ZmCIy/bUBtnY
	 8yZ7p4L83Gn57ZXHJB42F0SifvOEVcF7lI+0Zj98UagRIGsXrNQQX//S4a7uIavqefg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE6381F00936;
	Mon, 14 Dec 2026 06:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230643;
	bh=33MzhGM0D7+dNXEXt9t1sD39EsQx4mgvd3craH/bajE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=b3aw/6QtQtoYJyBmGb1lU1LrDoga+lDClChYb8w6KNqKe3gt32ftbOE65gS+4OrdY
	 5jZjJJM6x1H93mJEp20cTmxHZBLou4MZddGWn+oS1uRm2naITwEIQY2/aAgMhDHtnF
	 UXmRH78YWQ0KElbbE4CKcM4HD27dmx/obJoh0jK/+0jVgf7qh/nFA9Q/a+xJQE8GXC
	 gVy0r8kgsVPkzfEgc8dMiZfp9BSymIpTEsHin2481WD/PTpMKywZ6pwtMMtqGvRbX/
	 18lIatjrboVBjiX87drfju1y9N0rmEuSkO72r9Fpqf5v98DnN4hnSfYS4VDoVKvDLN
	 YEAXfD7kPVlVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E743539DD;
	Mon, 14 Dec 2026 06:44:02 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH 0/8] iio: two fixes and more checks of register values
Date: Mon, 14 Dec 2026 14:44:00 +0800
Message-Id: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADCQH2sC/3WMQQrCMBBFr1Jm7YCJIsWriItkOmlGpZWZthRK7
 26ia5fv8/7bwFiFDa7NBsqLmIxDAXdogHIYekbpCoM/+ovzzqPIiMq92MSKS3jNjJSZnoYUuti
 G5NtzOkH5v5WTrN/27f5jm+ODaarBasRgjFHDQLlO/9NVhH3/AK6/7leuAAAA
X-Change-ID: 20261212-iio-register-value-checks-cadb8af284f3
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Jagath Jog J <jagathjog1996@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1784;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=Bq8corXzAKgt6RYSp+/0KOsrR9YT+wzzIhL6ytFaO3E=;
 b=pqkmxQDoJe19cm5R0DQogV3WF1VTuLm2FhdtCnNyW1m4r8dgQZlDtJFdr63BS8z8pUv8y+X+O
 IdD4P2Jy4HZBVKGVNFbu12ku+mrgDU7YC4v9U6T1GXpsKF/h1Co5/2k
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

Patches 1 and 2 are fixes. Patch 1 fixes the objtool warning that the
kernel test robot reported for the bmi323 patch of [1]. Patch 2 fixes
the IIR code that mlx90614 writes for the MLX90615. Each can be applied
on its own.

The other patches add the same kind of hardening check as the two
earlier series [1] [2].

[1] https://lore.kernel.org/linux-iio/20261123135554.2983499-1-maoyixie.tju@gmail.com/
[2] https://lore.kernel.org/linux-iio/20261130122853.2473023-1-maoyixie.tju@gmail.com/

---
Maoyi Xie (8):
      iio: imu: bmi323: check the sensor type in bmi323_read_raw()
      iio: temperature: mlx90614: fix the IIR code written on the MLX90615
      iio: temperature: mlx90614: check the IIR code in mlx90614_read_raw()
      iio: accel: adxl372: check the FIFO count in adxl372_trigger_handler()
      iio: imu: inv_icm42600: clamp the FIFO count to the buffer size
      iio: imu: adis16475: check FILT_CTRL in adis16475_get_filter()
      iio: gyro: adxrs290: check the HPF index in adxrs290_read_raw()
      iio: magnetometer: yamaha-yas530: handle unknown YAS530 versions

 drivers/iio/accel/adxl372.c                        | 4 ++++
 drivers/iio/gyro/adxrs290.c                        | 3 +++
 drivers/iio/imu/adis16475.c                        | 7 +++++--
 drivers/iio/imu/bmi323/bmi323_core.c               | 9 ++++++---
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c | 3 ++-
 drivers/iio/magnetometer/yamaha-yas530.c           | 6 ++++++
 drivers/iio/temperature/mlx90614.c                 | 8 +++++---
 7 files changed, 31 insertions(+), 9 deletions(-)
---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261212-iio-register-value-checks-cadb8af284f3

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


