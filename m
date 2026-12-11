Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003105;
	b=KHQwQ7/v9Nm2UA6Bq7XU3WjnfRdSjKOYb4Rw1Qlm8YCxa9nJT5IK2cMRyibOfUn6AhmA
	 QKAJX4/WhVjU93Z7KZI1GIKvCqHxQNuwcuO2nU3FoGM9XILibeVbMbgN+xkv75iXM6U6i
	 WyTLz9c/ssXYhrTtZDuBBUku+q/62eqpLc+lfPmCRWd6+2am284I0tB368U0/k4yqbMMD
	 rO7UQm6VK7rj21Bx5QjHseMS0RLop3nkGyO/B1Ljd8YtrNpK4FtJpOQ6WvoqztYq96h6L
	 0WdUc1BoIbQNvD2o5J8vfFP/dn5GVpuYM0myL77M7z7fP4E1YzzxwOVdcL7aAs59waQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TgQMeE9n1d4IhZ9sjNwEutSq0WKz93tjqstVFKVMZQs=;
	b=vMsuYEcP7iBHnqfWq5g50Plh3mJJLZINarz9/AwnpNTzQvXpZpL5XCM+cCiHjQgpQKek
	 ojWFKqX1XB6BQhRKuYx0N5wV28BEQ9qSdFdakiuFhIkHd/JdDDXaFWNJ6c5UcqDKEFCdD
	 yrE9cNiMM055XkfkVztLCUe3NseooNik3YSk8X/XvtFv/ZIAo6/AcJQYLYDkzPC/9Jwhg
	 iCQQXRPYZzMvUwXxBN0fccxPSp/VG87YXFsZHgXA+6REfpue3SudjlBryfduBeJJ+wjEg
	 8K8JIdXGVVUylfmMspRl2Oi9wMHDwpOiuqdT2sh+y+8dgiiN+dVC9bJvFwUXmDSfu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIdE0ZIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F3D606A31A;
	Fri, 11 Dec 2026 15:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIdE0ZIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17BA1F01564;
	Fri, 11 Dec 2026 15:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003105;
	bh=TgQMeE9n1d4IhZ9sjNwEutSq0WKz93tjqstVFKVMZQs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cIdE0ZIxfxVUibQNNQGlyWwPuGagHu7FIVMfXBIm9j9WHHhk4ntjV1aJQBQuHNOUp
	 0vug2s87Gj97UUiKW9zES91x54L0HIFeWS075rWuSa84Ai0TqoQBV7bAfHXFTR5Vt1
	 ATEmZ0BcVad1iQhG5gnqPnHqsjD0+f8vN2DiY1PrQ0GY8rs9Sk0PDC023V0cj4CJxg
	 b9fE4klUC8e2PXxhLGzPcRjDUsPPfJSPSXfOAanuZ/PLMbwYWudp7QNn0TimhWeBWk
	 MlvLaGPkFMlMpuDlLpMAlaC6x3fkOMV7M8iqXeTAUxOaGEKSRJBD4wbdj+q4T69LiF
	 pV+L73vWmHc/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcus Folkesson <marcus.folkesson@gmail.com>,
	Kent Gustavsson <kent@minoris.se>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/12] iio: adc: mcp3911: Use spi_write_then_read() for DMA-safe SPI writes
Date: Fri, 11 Dec 2026 15:29:22 +0000
Message-ID: <20261211153035.4095032-9-lee@kernel.org>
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

mcp3911_write() passes the stack parameter &val directly to spi_write(),
violating SPI DMA buffer requirements.

Use spi_write_then_read() with a zero-length read instead, matching
mcp3911_read().

Fixes: 3a89b289df5d ("iio: adc: add support for mcp3911")
Closes: https://sashiko.dev/#/bug/linux-16f4c2df-3e6d-4a9e-8366-019c5659fb1c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/adc/mcp3911.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/mcp3911.c b/drivers/iio/adc/mcp3911.c
index 90167930f913..8c8cc47d0a69 100644
--- a/drivers/iio/adc/mcp3911.c
+++ b/drivers/iio/adc/mcp3911.c
@@ -157,7 +157,7 @@ static int mcp3911_write(struct mcp3911 *adc, u8 reg, u32 val, u8 len)
 	cpu_to_be32s(&val);
 	val |= MCP3911_REG_WRITE(reg, adc->dev_addr);
 
-	return spi_write(adc->spi, &val, len + 1);
+	return spi_write_then_read(adc->spi, &val, len + 1, NULL, 0);
 }
 
 static int mcp3911_update(struct mcp3911 *adc, u8 reg, u32 mask, u32 val, u8 len)
-- 
2.56.1.987.g2ec0ab4260-goog

