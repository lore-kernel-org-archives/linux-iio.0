Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003098;
	b=hz/+dwhR9uMpJ8SyBLd2KF1bC8OBR/njWAEY2v0WOX0Zr1hmnQ/Rwygils9tDP71j5dF
	 hQB94CoE9DoaKQ0MeVI2GmqOwkhdTGrQRPob4om5HvRuBtZP0T6b1h7O5vugqmicJaIMg
	 R+0Pa91WIBQT7FS+nW0WHjetauVyIuDnFaeProgj7g8Eq9RxVyYkS6k/k44o4UAkj9XOP
	 F8lnppaHsVQzfUoE6G1gDpvZf/k5yUaYFP4dku0oFMMu7dEdIF6Sge65mu66oVpGiemuH
	 yiuDKBTD8gH6TFQ9ihm8egB9dF5GlXUdwWH5ekTVIjwxTJojAWkthzFwNV2k0r2oLOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003098;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aDVHRJVQLwzVsLOR5lb/UhguGiHlXmCJ/WNio2T1Drw=;
	b=OnDN2ABYsrQwTksLoqifR80EaCDYkkhvTYeTxMEuvF7/ne8DigqQpjy/XSeaaQTK4VyW
	 SIKrdSOo44Mv0y0P3RVjm3qqTUzMxYuMtq5WwCHzJ1WnngUOM6bT+xnkwu8ojkNC+fuGZ
	 1savXJUppDm2ANsLB9UsKDf/RZNg1lp+rzV61qzUbWbXdNuN4FiyDVbtwXQqkbgy/ny4s
	 VkG9U5cDcaHQ1cmmH5eTNmXjc35pVnpbeq0t8CgZ96vSGgauvdOaw9CLQGrC/QsiER9Xh
	 ZLc/6u5s5dtiQd7QKfiYqQ+FR8RhIkh+FNZlbVU+Y29KX6bTNDv0ppC1Zb0Ri6h5zFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMfjG22K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B5C606A334;
	Fri, 11 Dec 2026 15:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMfjG22K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B43B1F01565;
	Fri, 11 Dec 2026 15:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003098;
	bh=aDVHRJVQLwzVsLOR5lb/UhguGiHlXmCJ/WNio2T1Drw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RMfjG22K904b+HtQr3/MGYSoYfG9DthJuIxDQxL1IqU5DQHQGhqktQlbm5No1V7a7
	 sPknW8MjNWRz0LxfjaebBm0VsgFe5iT5n9TE0kiHZfRB+HCzgg8x6AN1nd6fai/Wke
	 UOx8FsHKDT/ZuCaibWhXBJ7h230aXa1teLXAggRQvu2D/pqyVtvhRlcEQFtdu9YBYe
	 y7rkujelDASlsXI84MPZ8sjy7FJSpYo13FUAvhKr7C+d+k5LWE7p0FS2f6q5xfxb/W
	 6gEHBHMVf245PkYxvhpbDh0fd5CNr5/o4MrPzReO56hZjuSQP51suJoHq5ZzGJgDD1
	 FdjG1cnIv24Ig==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Anshul Dalal <anshulusr@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nikhil Gautam <nikhilgtr@gmail.com>,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/12] iio: dac: mcp4821: Use spi_write_then_read() for DMA-safe SPI writes
Date: Fri, 11 Dec 2026 15:29:21 +0000
Message-ID: <20261211153035.4095032-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mcp4821_write_raw() passes a stack-allocated __be16 buffer directly to
spi_write(), which requires a DMA-safe buffer.

Use spi_write_then_read() with a zero-length read instead so the SPI
core copies the 2-byte transfer through its DMA-safe bounce buffer.

Fixes: cdf3ecb0d8d0 ("iio: dac: driver for MCP4821")
Closes: https://sashiko.dev/#/bug/linux-a9e53594-83cd-4fd0-9d21-f7f058cbec66
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/dac/mcp4821.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/dac/mcp4821.c b/drivers/iio/dac/mcp4821.c
index 59defb1b5e62..300f574e18c0 100644
--- a/drivers/iio/dac/mcp4821.c
+++ b/drivers/iio/dac/mcp4821.c
@@ -192,7 +192,8 @@ static int mcp4821_write_raw(struct iio_dev *indio_dev,
 			write_val |= MCP4821_GAIN_ENABLE;
 
 		write_buffer = cpu_to_be16(write_val);
-		ret = spi_write(state->spi, &write_buffer, sizeof(write_buffer));
+		ret = spi_write_then_read(state->spi, &write_buffer,
+					  sizeof(write_buffer), NULL, 0);
 		if (ret) {
 			dev_err(&state->spi->dev, "Failed to write to device: %d", ret);
 			return ret;
-- 
2.56.1.987.g2ec0ab4260-goog

