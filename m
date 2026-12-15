Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339873;
	b=cAp6W7nmGsOV7r3sG9pFai494a1DfjpGUCeOowE57mJjKTh5IYy0s5p/6KGPpEy3Agw8
	 sBCFIg1fb07sunsicD61BETJznN7jcivEN3jztrfp+pyvQLFCrmIoPxJIVm1v+EPB42xb
	 zPz64WczKLOlbMNBwk2nARqA0As+IEZu+pXCrCSS5pfFJcIuH5lK2qtxZEqLwVKETez2S
	 cQjBMkeOQ13AbGYzbroOROmTPcJxJPwaLzTQ0+YCDLiEED/7Ju7sa8YYng0ZPI2+NJ/A1
	 RmKfH9xbZA4k2FoddCLXU8lmYtIkO6JTkBdp1Myl3Nh8Sn8FCHKENRPAsWz/7xNJtyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
	b=O+YFF1tBtnnkxQznyypfzzkTSj8Zqy3LdbSMMjYACrfxN+KnxDs6Rg+uF/2JjBRBUeiR
	 BBa1t25KKoBTqA2k/GvmGD+GSx40qi4+0FN825B8VYri69Sp7h1+vZfUPb8rglkEmb2Nt
	 uoSjafIoyWMT/AYO9aili01z0KQs/R/LRFll1wu9cbZZytBprkp2Ml1inFqhMMKXCv/4h
	 YlGPbMkrouQ7H9liwTZEVwO2SAV8hWjPwCcLM+yb7C1qqa0A7PpuAPSZpO3P90SmH4Nbq
	 Mq3oSarOywDs4iLdMI6Ov2G9SviVllv5EIm20Hfr2jqd1t5/uUi+WCnMu+EY/6K6w8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quyE3Y9M;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1FA606A322
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 13:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quyE3Y9M
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so345507b3a.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 05:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339872; x=1797944672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
        b=quyE3Y9M0lc/7VjTyYfO7eK9qAVh/nzX9e2WB1I7DSLHrTkzAZmpqLXnOHNwtpDhoS
         P+F1e3CvG6qU1Kbp/IcrtKuHLlWQqEyAA5PgC+kkKkVGag6vScSot67pqoEXrTu80kj9
         kdcXLOgwIIiC6vu7E95Clvi6pF1Bv6zladauHgPu8KcpPXCASc2BBlXxQZTfpi+87aB9
         LCjar4sdDtezquKbgTfhKvTyud5lMYrZ6OkQTTmOkxl54PMUlWEBMrjFWDmKYEzS+/9p
         LNLsSxIn9ZZ0uUEFZXIgBV6nIPmFXP+anbqTnSqZBlmaX7iD2w5oUa7pjiN2BGMcaFRi
         YjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339872; x=1797944672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
        b=Jao9+7IFoGBES/xU97DAj/HrAvbPrVUARRgsAUduCEgm/c2uVTzXxLdHEd15RhmSdD
         OY0CEqyiQfJgjYUy3I3ZZi4/watjD42dPBPNyPBJoBZf1U/E/M/RGZmInVJJQA8nh6nu
         rNa2EwiTf+KW5wEvO0LZ0Os3tN1ecqIfva5enM0dCTTvYFGjawb+QOf1NFjo053u7rbI
         Wg8eYv7xwgqHPIGocJj0V5EHlG+78ZjC2Yw4C+LGHVAiN4W4erUpfipCFwRgEIlPidtZ
         rZkTP77rEW4pBA9XOQdWkthMAn/mo8v6N5RL+crpFHtDq9WWCsujisMGv19wcCn5bdAo
         mIgQ==
X-Forwarded-Encrypted: i=1; AL+hErGzhFWt4TYUie5LTOxfyI3l6AKH1aRbnqdq9TfMH7Jb3NKRAVziTCsgtTqycm1FLVdPzIpsNmqZ9gA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF24oofn6wYmRqVYlStjp3nEZbdlsoapddJW7rsxOtUYI868vRp
	6QxVFUFTj16FbU3rzSezZ68avCj6/Vkvhg0PAhyBhu1rMH4MH7ji8NuN
X-Gm-Gg: AZFdTZfAedrXfnLku5gpOqG0AzYneja13uEj+JLaYigICpnfuRXqqxn7tjw9gnpp/c/
	CEC9k9aFluMYqx7+/HKa/FStdg6d6VUH8b2VFtwSn1yy3rDG+3vLdHnZuGWLduURcY5kUOgdKvj
	OFweoHk1Sj9oCUFWN4MGNVOajXcSmnuGXpm4C8JIi9GAZbA6M5QcWKZSpWpPTjOeDt5blBixzH+
	Vxnp5T1a4/d0Cc/GEpTjZzemBmLI7cc5ZfZRXG2lIbFFbXzTlqHQs6k4Fmh/sIVGzNtj0y2KwyE
	MKAhOt9gdK64D7FdZHQTxB7RbQyj+/v2uxZZBYJuSL8BUJ/UcYAYFBCFJ76HeWPULARZgtG0/01
	Pr3vn1ulGWsVQofD5YWx/rRzD8oP8FG6BDLEFXmE6fz7aSuPZhiRF21SE6nIsZVSvol0T9LeXFL
	rBLg+qwh2UX+uDbJXZzoqrC6ODD4LPtl8Y2zvVz7Lo1Pk8QhQ1IYghjUWM9LWoUTr0nXympFciD
	oICs4sxqk48QNLToNyt9xWwro/PA7kZACrrLbF+ygHhTgYxUTZR+NRozN6We55AnVlcIKVT9uTA
	q5hzPEq6l8Lp6h5CP8wtyorcIpPPCkHUROfW1rkqrMsN3IRiNrtOEg34iYuiNak8K09Leg==
X-Received: by 2002:a17:90b:2b4d:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b931c3bffamr1803834a91.52.1797339872143;
        Tue, 15 Dec 2026 05:04:32 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:31 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH v3 2/2] staging: iio: addac: adt7316-spi: Replace spi_write_then_read() with spi_sync_transfer()
Date: Tue, 15 Dec 2026 13:03:46 +0000
Message-ID: <20261215130347.3369-3-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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

spi_write_then_read() uses a single global mutex and bounce buffer shared
across all SPI devices in the system, which can cause lock contention.

Add an IIO_DMA_MINALIGN-aligned rx_buf to struct adt7316_spi_state (kept
in its own cache line so tx_buf and rx_buf can both be mapped safely within
the same spi_message), and replace spi_write_then_read() in
adt7316_spi_multi_read() with spi_sync_transfer() followed by memcpy().

Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 33 +++++++++++++++++--------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 64b3d41b3fb3..592b1eb10800 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -29,7 +29,8 @@ struct adt7316_spi_state {
 	 * DMA (thus cache coherency maintenance) requires the
 	 * transfer buffers to live in their own cache lines.
 	 */
-	u8 buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+	u8 tx_buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+	u8 rx_buf[ADT7316_REG_MAX_ADDR] __aligned(IIO_DMA_MINALIGN);
 };
 
 /*
@@ -39,6 +40,15 @@ struct adt7316_spi_state {
 static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 {
 	struct adt7316_spi_state *st = client;
+	struct spi_transfer xfers[2] = {
+		{
+			.tx_buf = st->tx_buf,
+			.len = 1,
+		},
+		{
+			.rx_buf = st->rx_buf,
+		},
+	};
 	int ret;
 
 	if (count > ADT7316_REG_MAX_ADDR)
@@ -46,23 +56,26 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 
 	guard(mutex)(&st->lock);
 
-	st->buf[0] = ADT7316_SPI_CMD_WRITE;
-	st->buf[1] = reg;
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
 
-	ret = spi_write(st->spi, st->buf, 2);
+	ret = spi_write(st->spi, st->tx_buf, 2);
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI fail to select reg\n");
 		return ret;
 	}
 
-	st->buf[0] = ADT7316_SPI_CMD_READ;
+	st->tx_buf[0] = ADT7316_SPI_CMD_READ;
+	xfers[1].len = count;
 
-	ret = spi_write_then_read(st->spi, st->buf, 1, data, count);
+	ret = spi_sync_transfer(st->spi, xfers, ARRAY_SIZE(xfers));
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI read data error\n");
 		return ret;
 	}
 
+	memcpy(data, st->rx_buf, count);
+
 	return 0;
 }
 
@@ -76,11 +89,11 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 
 	guard(mutex)(&st->lock);
 
-	st->buf[0] = ADT7316_SPI_CMD_WRITE;
-	st->buf[1] = reg;
-	memcpy(&st->buf[2], data, count);
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
+	memcpy(&st->tx_buf[2], data, count);
 
-	ret = spi_write(st->spi, st->buf, count + 2);
+	ret = spi_write(st->spi, st->tx_buf, count + 2);
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI write error\n");
 		return ret;
-- 
2.43.0

