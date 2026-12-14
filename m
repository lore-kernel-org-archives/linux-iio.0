Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230645;
	b=eXLOR4cvmyeZSfigqBxf0KXuwdtrLu6SUJhwFPHB2CegdZK1kxZ4JsRPg/V877gqzO23
	 E3F4hpDPSRzgDdaWIWUmrn1vEe5K3cu+iYnEc0ItGt1YE2p3xk35zzo6GNQJ2Q2rz4+sp
	 6nzTANdVTiMJShT3FNKiUjS5EavCR90kPsWGrgdh/MBbanmbW+aUCTysCF3BjGWcxeCXj
	 d79ZLNu1d13pHlQKkWuJLFyJT1OwIbbp63+eDz3Abt8wGVe/Z592ffVIT23pdbyy6A9xt
	 FYxN1xbB6qLQvUCPsYleSQXy7naKZWGIwamJeqRCxLS/t0LtjM0jw078bwvyYpxOwfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230645;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vn6Oo+D9iazZ4btx+k58aWeWO2yEZ8hk9fo7I0eL4+4=;
	b=n0cvvHNHSeeSSWa/AFuCWtZNhONK/v7yGzpEPEEvAIBO/Fbt0zwIHigLJ8quEQiSHbHP
	 JDoqchwSSIHW8yBYhbg5ZqaY+HZB/kOX8ETMUpkkXEEcoEK7zJiLZWHrhfC+5lt3F0p0G
	 SZAwKuH4kWmYct2fQh5wlYgB7Asez0A7EBwquzzjBj2v6htEZCxNXl5S+GgoCGT87LaVO
	 hiYgbtUa12Ef+b9H9hH94nmJ2CbcmImRb0nu8Iolz0qYrhs8cCdOGk5mjf42C8WS+4ZBq
	 9gWbEjUqlgDTJBFsHE8WdnkFiGKnruz/avJF4SluQQ6mUWsA1uLSpYiAavHNqkK2TbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hnb9C2ew;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D368606A330
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hnb9C2ew
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230645;
	b=funaUQC3vg8Vtjkk6YFJaMMG9XhNT8AVf66V2OX2OKjdRDE+dKOotUTQTqFSPmXCMQZ0
	 gZGFAy7/dEyvoQ7egu2je93Hoo/tR+V8MLX0x8o94aBOMjlg4CLaiZdL+jaUEVbSFRTQm
	 F/NXq4b331vAifIqy5AksBFaMI7bQFhoOeEh5NBXOQ+T5Ck2D+wT16OLFzxjAyWjzUaWa
	 gj1SGCfBDEJ/9Whoe0MqNIwiQ3sR6NTCiAq51SErO0QrIim71deLeH7IAwfmejykyrB4D
	 IMes5c5JjhnERGr60bkcb47gkEdbtzLQSUaged5UVENttoJxArbzgee0Zu8zlkfB8ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vn6Oo+D9iazZ4btx+k58aWeWO2yEZ8hk9fo7I0eL4+4=;
	b=SRJa18TeR8haFQwwhLxEHXXkR2P6vWWSZkXskDE4kcbU6ZRZxUoKobh1ySgbXnIjX3ZK
	 hBadYGDxUaEi7sxMbU9Hfv6X/yHcIkKuOiAGViXnl9sMEjedQwWOUIblTPAsoBk5qlckp
	 B5dvO/5/+BcqSi4WwJzz8nhRNFcsH6OxpksKAPuKVEDXRnPULjhsuyPKffu1tNqFaehGO
	 8Y9ueuPiZrfL3y4sCbWWCDc++jfswo5wsZ68Ql03GWhtQkRF35e5gEn64ykPsFM3VesH5
	 yTPrBcUr09xVZgw2VtmG6KdG3s+j+6EEex8PeZuJ7UI9bOWi+YplA4KpYMu80JJ/DdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD79F1F00936;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230644;
	bh=vn6Oo+D9iazZ4btx+k58aWeWO2yEZ8hk9fo7I0eL4+4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hnb9C2ewrbUGvTVbUCMIqu6+1crbeMblN4OA9WEs5IIvOnlNoX6YEaItWAh6lLCAk
	 S8nltBRe2PWlQ6IvHFQ8cMZfTBaXv3qf1H6slG5D9CM4KwtPYaDsbFGC3yAg0tb2mB
	 JOnmvE7UF2fxonjmB6u7kjyVRUE3JRUNvvdJTxNXMzAW+1GjE0aheCkgSXgv+VZz9F
	 FY0BC4jS5uys0/xJz8J3lEo3MZWKvdbqDk6ZcCF4P2s8E+dxEmvCvmWgaqkeosSsYz
	 ZltYpgwGOIrbtaAVIbYPoIXLMEZYdXWvUnGu49J2mh/MUJ/s3hkuPMHZWTroeEAxNv
	 NOdctuMoQ9Rog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D965539FD;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:05 +0800
Subject: [PATCH 5/8] iio: imu: inv_icm42600: clamp the FIFO count to the
 buffer size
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
Message-Id: <20261214-iio-register-value-checks-v1-5-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
In-Reply-To: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1621;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=OKMhg2vlOmDV80UlMtYcRXjvoj0elA8BJYGypTSfG2g=;
 b=mPDln43YOnYnHF/I+in25VzkaGI9QyjOGMecISemcTJVEkIsAhxQVSUBtZwyPCQJMViCJlmJl
 UqjU9jv5htOBIx3L4uaqlKzKZ1LOKXI9uT8dSq65dyvzn1jxjfPBhpj
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

On the hwfifo flush path, inv_icm42600_buffer_fifo_read() limits the
FIFO_COUNT read from the chip only to max * 16 bytes. max follows the
size of a read() on the buffer. With max above 130, a count above the
2080 bytes of st->fifo.data makes regmap_noinc_read() write past it.
This needs a chip or bus that returns a count it should not.

Clamp max_count to the size of st->fifo.data, as was done for
inv_icm45600 in commit 97e20f3d8630 ("iio: imu: inv_icm45600: clamp the
device-reported FIFO sample count").

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan. Not tested on hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c b/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c
index 2f72e11a6e31..34ea5c641fea 100644
--- a/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c
+++ b/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c
@@ -481,7 +481,8 @@ int inv_icm42600_buffer_fifo_read(struct inv_icm42600_state *st,
 					raw_fifo_count, sizeof(*raw_fifo_count));
 		if (ret)
 			return ret;
-		max_count = max * INV_ICM42600_FIFO_2SENSORS_PACKET_SIZE;
+		max_count = min(max * INV_ICM42600_FIFO_2SENSORS_PACKET_SIZE,
+				sizeof(st->fifo.data));
 		st->fifo.count = min(be16_to_cpup(raw_fifo_count), max_count);
 		if (st->fifo.count == 0)
 			return 0;

-- 
2.34.1


