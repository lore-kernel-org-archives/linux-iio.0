Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798533650;
	b=YwrwXRMp2W6d4ZSqfSJ/3zaWWhPJbd5kQaeuNo4nWV/jOr+X2dyhqMOfDA0uQGghc+Ax
	 pPvlYR9dOFUuJ+x9uVj6YN9ug/QAvH2Q1TsAYOcc8YHFG/gyfSCBz7OUkYZmQA0AIlSWN
	 qNqhOxk5SoWwNxQ96NNtznHHYloxfsGfx7/8iICJQ/zli/5W5prkS8Oon2eaQFqHiXf9a
	 ZdjnFwZAOhE37f6WtXcC7grKPHKu9cLKgbrn6L+TrzWJYDvxVnv6gFIEUDigQ8pFKC2uw
	 HapSCSUf0FK+ArKHpU8Haz3lPZysEn4vxPCqEa2W8X8pgwMFQE/KW/SGQbXFe8s1c3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9VLfATHuP7jdgL/ADpyfK1KQKVxM8ZjfySiHbzKKh/Q=;
	b=PboQKdzPBxLZxFi4GdMkO4DIspfggKigmpg+Fs1ftdYyuvzU8ioiJOw7EAG7EEF/kHgn
	 9reKhYoITsBrwHFUdS2ZQlf4aH0PX1fJ7PSS/aApq3UDB0kbV+5/VptxV95/d11jg+We3
	 TYTF5E4XkA47OE4Uy/o0udgz7o7yyLeNHpca+gwxPu7/vPqgSmiZD/+MSiEnlA386R8Em
	 sJCH7dXz0fd2zUxxbIl+B90RzDAx6P5b2aWmyjtDoeNKbqQaQnLb7uGgc3BlB/OsmzCeK
	 Gm/cKgdfNn/0XC7Lil7GbKoG8yU2zWQ/nV6pcxY7pNMD1QtNfH+gaCXeET/kJ8Fp17g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZSvf2CR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC0F606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 08:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZSvf2CR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798533649;
	b=ko1p+ELOTXpaQUwTipEnY5WIb8Vl3x8EACEBH+fp7QBxVTgMwe2SKwhlnmHckZoI+n2A
	 ZuMp0Q3IhEep59XpSLQyG8xz2FNeXU7c/MSUzD/w/g6255JLGxksihTFc4ZOKg8Vf7pKC
	 8v6NVRy1BPyJ30WxsBlRQusc7vgDooJJ9qT+abec7hKq2+5bdNejHGJ7q8yBz24pvYRU5
	 efQtbHZ7JHg3ig69hRKXYPRB+gYwM2BOJ10vQzDZTjfRwIyiCFbsPEw0EpedUG0AJBxpZ
	 5sR6i/R1Q4NtstZrzpJfDsbYJ/BO5eIkGb3qxQ3DuT3PGlda5Il5jXqANxv0M5vjEvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798533649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9VLfATHuP7jdgL/ADpyfK1KQKVxM8ZjfySiHbzKKh/Q=;
	b=ZgGxTrSFlIdXIL/jfQCNerUSN8svHORyBAcJ1BHVpUFsq4vh0ksPaZfiw0pXy1BnA1T9
	 dnZZyAYqan9McoD7s4zDVv9GEbf0x5OVRL5EOKNAc1FUTmiRMkIbBOF/vYoI8cDgiOwQy
	 WbPela0Xs2VEFltQ9feUFjAE6rhw8X0O7m/knqMDcKuxcpNL1dJTWmvGbK5YPd6h7Oxnb
	 CaN1az/1kxxaT8BldkSLYCjI8FlPAb2+W9B3sHw+QqvvxkCsUkoNOzFTTgxcSkGu8q/L4
	 8/9uICQSC75fL6iYZbH53kLBXCdSN24YRj0hwQ6Q38h1fKX3AGGGxNWAQZaZz3OjYBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1371C1F000DA;
	Tue, 29 Dec 2026 08:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533649;
	bh=9VLfATHuP7jdgL/ADpyfK1KQKVxM8ZjfySiHbzKKh/Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JZSvf2CRsv5ut0YM9dG/nGVWbGzX9NQjKBl6DOhdd4WdJUg4rTjO9gfvjlKlBw0Cf
	 xdJl32cSHwNzEp9psQT/0NkFEV3W+/rCwHBSlPSu9U+so8dBytVdeAcB1/kQrWpubF
	 ttMwJ2zNC2om8b40yyo9Ab1BsUX36oOqPYMzdrbFs3u6rt4gr+7S2pL4EcyK2sjSL5
	 jFzbZWULfd9OtrmFlxblh5JgnghtB+YdZodwbKGT7E5NpGEeFsS2m7RV9tbTgK22g8
	 mUy1gel9D4RCZV2+BWAhTBjNVulQo+DKLf8k/hc3t/WUq/C9zikM05kYCyDbdkEMZm
	 R9pN17vTf3XNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BF48585C1;
	Tue, 29 Dec 2026 08:40:48 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:40:48 +0800
Subject: [PATCH] iio: accel: kionix-kx022a: Check for FIFO status read
 errors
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
Message-Id: <20261229-kx022a-fifo-status-error-v1-1-0e7212757de6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAA9yM2sC/3WMQQrCMBBFr1Jm7UA72IBeRVxM0omNQiIzbSmU3
 t1G1y7f5/23gYkmMbg2G6gsyVLJB3SnBsLI+SGYhoOBWnId0QVfa0vEGFMsaBNPs6GoFsW+6wd
 /dj1TdHDc3yoxrd/07f5jm/1TwlR71fBsgl45h7FOf8vVg33/ACOhiHisAAAA
X-Change-ID: 20261229-kx022a-fifo-status-error-515db465a2f6
To: Matti Vaittinen <mazziesaccount@gmail.com>, 
 Jonathan Cameron <jic23@kernel.org>
Cc: Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, Andy Shevchenko <andy@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798533647; l=1820;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=qEXNm/armfssAuizzr9a2MQpgxtpoAV29gv4qZKIow4=;
 b=Cdfn8rIrSC4bXO63+WbI5vBkVukZfmMHoOkXQss+ZYetNz50mTNfecqQC6cqnKEN4bUrYHNVq
 QmZyRlfFFBpDbTZntjZ9qx5cYSrEvkrANyIJjI9FMLOA4GbpVvYBXiE
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

get_fifo_bytes_available() returns a negative error code when the buffer
status read fails, but __kx022a_fifo_flush() uses the value as a byte
count. With -ENXIO, for example after a missing ACK on I2C, the sample
count becomes -1. The comparison with the unsigned number of requested
samples then sets the count to that number, which can exceed the FIFO
length.

If the next transfer works, a non-blocking read of 44 samples from a
KX022A can write 264 bytes into the 258 bytes of fifo_buffer.

Return the error, as the driver did before the status read was moved
into a callback.

Fixes: 774c3fabc9ff ("iio: accel: kionix-kx022a: Add a function to retrieve number of bytes in buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/accel/kionix-kx022a.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kionix-kx022a.c
index a132af87fb5e..77cae979dad4 100644
--- a/drivers/iio/accel/kionix-kx022a.c
+++ b/drivers/iio/accel/kionix-kx022a.c
@@ -789,6 +789,8 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
 	int ret, i;
 
 	fifo_bytes = data->chip_info->get_fifo_bytes_available(data);
+	if (fifo_bytes < 0)
+		return fifo_bytes;
 
 	if (fifo_bytes % KX022A_FIFO_SAMPLES_SIZE_BYTES)
 		dev_warn(data->dev, "Bad FIFO alignment. Data may be corrupt\n");

---
base-commit: 319efe8b5c29fc5ebdd095e9e2727b2b2ce3666d
change-id: 20261229-kx022a-fifo-status-error-515db465a2f6

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


