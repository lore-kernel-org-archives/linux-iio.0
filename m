Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796731531;
	b=xac3z7XfKU3EmLFn5VFN3u1SpT+00paU/GAQ1agIm7nFfc7MtJt6pSCp1gmNn1jrq1Lf
	 y/1JosZmYfSsepungH7yK16xF0NPUpGlIwTaDqjiO/VZGmfQYnMEPz2pHDKwMpbe7syGX
	 qvhUm5swnt+2tsobBneDoViIOQ/Esa0Hd99Pz8IWw9sDFmKXwwYzQ6j6+3Y5/+b2K6WMz
	 qCMsplR930QfxmecngGzdzY+b+lJdGyfgQ+JqkKp00e/wPdZyc+ZBpM+HMJ+tcdxQxgrH
	 hrQpkKHSghNC99NOIQqHgLOi30sIt/Ra180PP/8ZudsWDPxr5+WwE3T2c077YYkstmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QM7+cQgEAMMQilsxSexeILHpEnCrcFoWoOAZsA0LEWA=;
	b=cWcwkwkQh9nDurb/9Mrey8z29auXeXJ3Ip7fNDpTrSzw1/evHp2/chZYa46tC4CrW14w
	 um+EAgr56PipYJKvbuLUZp1G/Ml22gSVq7wMmknoaSv10Q/fB9qPI87uLjkSnOYFN5G9n
	 QWgZu2SW1q6MWCM95BGI0kf0xyGN7aKkNpK54y+AelcsR8dStpkfKuO4Dl5xKq39zcuuD
	 8JWu8jaxFu2CuELkBtp5KFGa2BdU3riF4XvVzkQ3R+prS53VIxoezXh25q8HVl33wLarW
	 Jn74g5sZvoSPb5I5vLwR/PLt0Qa9l8c32QoTSxUbDnEdaeTrG9fIIADVfvRJNqv5G7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaOrwGj3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FBC606A32D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 12:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaOrwGj3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796731530;
	b=wM+6EopQ5QX8K2GYJsMS5vFejl0lfyIL7h/eREFbRsGdQQJHB46Ss23ay6wpnqdARqqj
	 KRkXuo5JGLssZtmBi2aHkSLLxqwzDw1SGMkKbBU1s7Vo2gbm5l5nIKsLHZbUd79a+TsP5
	 QLfKiKn/IpTz+YAikIbmLDG+O7CBFymedCZlYTlsSAEEgkrkrcPAZxVWgXD+hhoggfmBG
	 Unw5a3EeJKSUMz91nSxJluoiNMkx25o5oYzKBa89t7vuxxmxN+e05xDY0kL7Tz0/szW6l
	 s2VQlTfZtq3IMrNl2/EIMgUj9n48q1WBUnoQ5bi2antHSQ2lSfWEV/raz/HzcbAUrbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731530;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QM7+cQgEAMMQilsxSexeILHpEnCrcFoWoOAZsA0LEWA=;
	b=wQdaJ+QLM8+1GF3JzZpdmFdIT25W3gQ5yxnZ7zfQhU3DScoSB4dmUK7SvAg36le7omv0
	 tL7k+KT4pZ8+Prsmq1hH9X87MnmjuAaVHcIh60AjqsmTWH3M94nxxGiP8LKWqni/5jTlH
	 CFyFVQaM+DtY2CV3NSF7fvW70VtikXalysYMtT1XGJQg5vPmGbFEulnZ/PGI2JVoKm7bV
	 ZqUxXgawkrTNXw+X0dx9AtM7v5YuhsbbcXptO/+QKRCFbXAsc+bHzLbzhyjDplPaP9l8P
	 D3PgfMda1ckZzKhzidCHJMvGoPE3WuZPlrabuUkyx+7kZcTxa3p/MHiImHDpkFq2DDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C68E01F00A17;
	Tue,  8 Dec 2026 12:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731530;
	bh=QM7+cQgEAMMQilsxSexeILHpEnCrcFoWoOAZsA0LEWA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EaOrwGj3qhBh5YJVZo9Q+4NPQX9WAzK/EcMGuUO4rjqzb2BIu7v2Hm41+ZooI7m7I
	 BZiD7ELNIxHdrFbBziVD0iny9I6vDdD1gKE8Au0jC88zoHhNKcdDetnTf7cPUNU9C7
	 +PPSE+zK7JlwGmLbl8LtmpdxeQGc5QFWPFxmeD8QGUwiYgBO08LCPpI0AhY/x1iogH
	 BUBlk302mgwqn0r8a00TjPz0YwqJJt3cuHrRsrNmw8DiRU+GCILuLHiTL16hiSXZbn
	 LZ2ioPget6P6HtWeuYzSDpGINHowPlf6pR4AxEC+FOs2JeRMTXk0zDJH2kkSyHlx96
	 h8EDBskaTX1YQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D36A5131F;
	Tue,  8 Dec 2026 12:05:29 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Tue, 08 Dec 2026 14:05:23 +0200
Subject: [PATCH v2 6/6] iio: imu: adis16607: Report loss of external sync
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
Message-Id: <20261208-adis-fifo-v2-6-7641a629553d@analog.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
In-Reply-To: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796731526; l=1798;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=D/3JQHtEbEblBts1hroWUCOSYvXFIQIdEskdL+Ap2yw=;
 b=PpEbZW+g1bgi+rwoaTpj+gzMcGMMprZppvXWrrk/wdPkBaLdxgEWUNEkoqinwQPWMMhcU1UFH
 bNeabik3BL0ACGbGYp08cmacqi0Q7EgqRVkMl+NsyuVKvwU3+Mn74mf
X-Developer-Key: i=radu.sabau@analog.com; a=ed25519;
 pk=XOZSO/Ut8qfYw7khL8lUF65Pgl+VLihISyS+Iy9jY8c=
X-Endpoint-Received: by B4 Relay for radu.sabau@analog.com/20261001 with
 auth_id=1094
X-Original-From: Radu Sabau <radu.sabau@analog.com>
Reply-To: radu.sabau@analog.com
Content-Transfer-Encoding: 7bit

From: Radu Sabau <radu.sabau@analog.com>

Loss of the external clock or of the sync PLL lock raises DEV_NOK like any
other DIAG_STAT flag, and the interrupt handler already reads DIAG_STAT.
Warn about SYNC_LOST and DPLL_UNLOCKED there, rate limited, without
stopping the capture, since a short loss of the clock can recover. An
interrupt raised by one of these flags is handled even when the FIFO
threshold is not met.

Signed-off-by: Radu Sabau <radu.sabau@analog.com>
---
 drivers/iio/imu/adis16607.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/imu/adis16607.c b/drivers/iio/imu/adis16607.c
index 4a7e063f8854..d259d2709fb1 100644
--- a/drivers/iio/imu/adis16607.c
+++ b/drivers/iio/imu/adis16607.c
@@ -84,6 +84,10 @@
 #define ADIS16607_FIFO_THR_MET_MASK	BIT(0)
 #define ADIS16607_FIFO_DATA_CMD		0xA9
 
+/* DIAG_STAT sync flags */
+#define ADIS16607_DIAG_DPLL_UNLOCKED	BIT(1)
+#define ADIS16607_DIAG_SYNC_LOST	BIT(2)
+
 /* FIFO limits */
 #define ADIS16607_MAX_FIFO_WM		38
 #define ADIS16607_FIFO_WORDS_PER_SAMPLE	26
@@ -397,8 +401,17 @@ static irqreturn_t adis16607_irq_thread(int irq, void *p)
 	if (ret)
 		return IRQ_HANDLED;
 
+	/* Only warn: a short loss of the clock should not stop the capture */
+	if (diag_stat & ADIS16607_DIAG_SYNC_LOST)
+		dev_warn_ratelimited(&st->adis.spi->dev, "external sync lost\n");
+
+	if (diag_stat & ADIS16607_DIAG_DPLL_UNLOCKED)
+		dev_warn_ratelimited(&st->adis.spi->dev, "sync PLL unlocked\n");
+
 	if (!(diag_stat & ADIS16607_FIFO_THR_MET_MASK))
-		return IRQ_NONE;
+		return diag_stat & (ADIS16607_DIAG_SYNC_LOST |
+				    ADIS16607_DIAG_DPLL_UNLOCKED) ?
+		       IRQ_HANDLED : IRQ_NONE;
 
 	ret = __adis_read_reg_16(&st->adis, ADIS16607_REG_FIFO_WORD_CNT, &word_cnt);
 	if (ret)

-- 
2.43.0


