Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419286;
	b=YtY+I1u3KIWcp0kMTCpRQQ3te1h9N8HZMcyotRL3I7VNIA1V5A/Hid0OIzJ/hETwRSs3
	 CQ7N5AetxDQO92jzkyMyGzYnVeFm9/zIiCaQLf9gFyBl8ApEq04BPa0dL4HKA6sYw5m23
	 MoI1cTBcqoKtNqQqRt+2f4Hd9T6eNQbmNXPNKjfpq5NNsP/KG5s3K8wu4li3cmVgfEQyg
	 tmY7/Fu2v6h0cjok+IZfuBuLGS8djDfBdKZhvslS+TA44uF0wShC858fXd60/FGFtaXvX
	 5rA4S/VyYhxbK5t1WEQbgN0Glrrhmb8lu1vv6iCoUYAl8OHwh7/rI1zA+vu5LRzGE5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419286;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gxtnON566+nbLQdpp3/UmPYehfcM5ilqBSLGn48xUeU=;
	b=oKhtGVmT9dgbwg59fNN561LSg4T6LqYsFxeABSR9pat0n40Z1kmUQFOwzVAP3rsu8En2
	 Mk5dBN81Vjv68h8vkyqSnMAndDKnp8kdUU0ALTnjwx+nYKe1yq4uG/kzbK1p0zccnJd54
	 laxFEcg6A26S5ZN23MUvhYQlUL30A6WmLKoISfSG/pv7ua9+H7sL5zADdOsoQQb/4LshT
	 RaZDBajxJW5p+gWmkD9EBgL8xRpBJDpjAiNDztrjyCEzngj6Pc1Hy6qWCPBSM8F9ufOLS
	 9dGZSrQ3wCk9lfP7TstPl4Awo/Yctst9+MdDchzvIDFSQau0qePrCzbd+n9INzoYSsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4fcxI3x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E78606A332
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4fcxI3x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797419286;
	b=0jBf+62SgQukFjuA92vVESYmB7S40ENp/GB988N1cnalgM24w/cB0gZfGNl/lHO4MWWB
	 4wjuuxQb1yad8yOSXWEEjaIrzuyZj6C3CXNGwJTUe1x8Br1jIMcNbI6XfSXx/kCASG/e+
	 jqR+YCDkyBufYGFBxDsBBjIc2+0aEchSI8fWal1CNKuL8VC9qlRcSitfecD/hSi5D2iKY
	 7ex6B1ood0RLo0raiCrg+HB50/tcNGX+jNwwp3slgSDzzjtMQzFQAFj4t0HXXKFV24a19
	 dLEgZvDv4RDbb3TIZFKTYHNwRTdsdDcbU6jrj5bgabmdO6lF6y6C/Cz8zheJwgqt4aQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797419286;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gxtnON566+nbLQdpp3/UmPYehfcM5ilqBSLGn48xUeU=;
	b=JAOJM8c2ZJY8ZB0+hjN54W/FJleKcFdn+Jzb3ljPAUUa2fwp5uXhhnEi1hyziPoM8W+B
	 IF2fNR8hSIds+rAtnlR4CvMLB3WX/tx6JfX62KO1++K6pRvgg6KcE0ittPzB+b69xECtF
	 +UFK0GywbHKGVkSxWTsicKHbJ6C/tc8qov4+g/OeugbniwIhZ6Q69CsC5q5elpdYRWcwg
	 QlqFhOE3LZ03V9rXJGZhy1WNIXlVXnjglBWKIyN/DbfuZ+cKeueL6Q8Zub3fwI0bJ9WVD
	 dBhJN5yaRt9QJFrfV75omKa4zhvAOPLrbSQMBQvY7K9i9k9n65hBuB6iMcbxBx+TdxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B63131F01562;
	Wed, 16 Dec 2026 11:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419286;
	bh=gxtnON566+nbLQdpp3/UmPYehfcM5ilqBSLGn48xUeU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U4fcxI3xOjwLT91FjQY9qyLCo7L2PNYEJbsUt4I+zERxzsY9044w6BqTZcMIO8Xt6
	 8zP5eaKTsAwlePLhbAqnRLdf+MJB2gP2rku3fSwbQC+DjaYyMBZyvKqZOJQoP69qtS
	 NfHwbelyqSeGU+PrAA0doEYlA0k2YlcEszKskput5Cyew/NAjVzo54eWR657gmfpaR
	 yKLQNS6UDNvHvDRxm9twuqDrsfpwWDIU+ClqCuQdNM25xi1SAjEchPLZFr4ENs5j/h
	 RVKQwW9P7fsk9fz2qO0Yn3W9HjhUqnYtGhwhs5bERnT7IGB3Xv0Ivl9EdNfqEY6br8
	 v7xMSwEhGN5mA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4236454645;
	Wed, 16 Dec 2026 11:08:05 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Wed, 16 Dec 2026 13:08:05 +0200
Subject: [PATCH v3 6/6] iio: imu: adis16607: Report loss of external sync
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
Message-Id: <20261216-adis-fifo-v3-6-10f8af60e9f0@analog.com>
References: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
In-Reply-To: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797419282; l=1453;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=5D39nkoBc5VgqxkYqlX9uMMv9bf3nKI68wEUR6cFj0Y=;
 b=2Gj5Mv33D5C1eg1sz4TH34hy456pYcR8o+CO8IsNPqmJ2C1lFyNpQZe0q7x8dvmbhHyhaWcco
 eT4yLBIyblrCgZHhpaOd5v+msaeHaQCjMGujcweJPm0/xdTAVylaFwP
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
stopping the capture, since a short loss of the clock can recover.

Signed-off-by: Radu Sabau <radu.sabau@analog.com>
---
 drivers/iio/imu/adis16607.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/iio/imu/adis16607.c b/drivers/iio/imu/adis16607.c
index b824ac120183..9c7ec954d450 100644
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
@@ -397,6 +401,13 @@ static irqreturn_t adis16607_irq_thread(int irq, void *p)
 	if (ret)
 		goto err;
 
+	/* Only warn: a short loss of the clock should not stop the capture */
+	if (diag_stat & ADIS16607_DIAG_SYNC_LOST)
+		dev_warn_ratelimited(&st->adis.spi->dev, "external sync lost\n");
+
+	if (diag_stat & ADIS16607_DIAG_DPLL_UNLOCKED)
+		dev_warn_ratelimited(&st->adis.spi->dev, "sync PLL unlocked\n");
+
 	if (!(diag_stat & ADIS16607_FIFO_THR_MET_MASK))
 		return IRQ_NONE;
 

-- 
2.43.0


