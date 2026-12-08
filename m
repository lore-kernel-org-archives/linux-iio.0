Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739045;
	b=djmL0h8vHcDZP6hiDAGWCvKqsAzEZMrHKZZ+H9y/YrRKKPfwO+gpcZkppyGhlTZTZTHO
	 0qFaiP3GgN7WkZv9Mz5QZ+QwPpIZ6CraOFRSxiubZAxTN0V4qfQzyN2xlYao4By9xCFSH
	 7ZUmf6NtNBxC25+bamsY9IDKMdWdk/8vDxDVyuQn32vb8DE59MNeEwO0TJx9k2y3L8H0o
	 lykEAKVsJwPfP2jwzRYAwqDNAkgqCmQkCxGjcJtFKxoVdZ4Bw+2JAXEwl6t9RwCeF0vcD
	 10kxyackt7FDKG88oM8he2nunXeqeOYboeP9+8vOA3eX590OASM1W8aFTSXaI1xW7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8JLFMQUDeNEYX3KavqtabAlYs1i6xZQSFGKDM0lGzC8=;
	b=ezXm5giouju+h5ENwOnBcUq5f+q41PnbAnjvuCys3ABxu1gRkZ/yCE7cbNBNopr9mX7h
	 1+UltXt2GcLR44EOvTra69kyQZDPfWfcOZor8nQpupdL8ZqS2JI/zG7FM1bbswMhv6eAL
	 toWtXT7HGohXcqTJFekMCKe/A4D1YmTKMiFqbgctQPJppPK2OCL4C0bjX7mTgiuiq8jvC
	 YzUVAZbkBN4OiNyJ+uUFJuuaI8D+4Fpo18oV9eO+Oa2W9OXECTAdCPrp5TGFbuqs4CMaF
	 WKBb+xszpyf2clzVj3NdFfGKgnj0FYKVmFvhCQNxVYI9Vd5IDTCCNCLSJrpOlsIbpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRxia8ve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091D2606A686;
	Tue,  8 Dec 2026 14:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRxia8ve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65DF31F0092B;
	Tue,  8 Dec 2026 14:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739044;
	bh=8JLFMQUDeNEYX3KavqtabAlYs1i6xZQSFGKDM0lGzC8=;
	h=From:To:Cc:Subject:Date;
	b=dRxia8veojxBleAr5yXm/HJVF3trL99hkgTle8kkzuynTi3YfW4AucQnMNY+gOC3N
	 AlRX7vijMQ9zkKuYaBysVfQYDeX03cRLTZ3HC/IRH8z3AI2wI5Uv5c8RPzn9R2cuIh
	 YfS9HRyuFbIJd6LZIvPYBf9fqD0mrvdTB6EQXq/8B81PLfD+Dyw7uChPQffMM1Ypis
	 UAcYPumupycGrijeGCXf5yxutTDtrKI0ZUZtNOJkj353cb2yHoBGQFHMx9P6VImrEI
	 VAeRHPkP1a5dVTtJlKLB3VVbiyjLf4m82ED6/0H6b6sFk28incY6VYv7bDChAu7U0y
	 gNRFAhk5QZpMw==
From: Sasha Levin <sashal@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: temperature: max30210: include linux/interrupt.h
Date: Tue,  8 Dec 2026 09:10:42 -0500
Message-ID: <20261208141042.2466839-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The driver uses irqreturn_t, synchronize_irq() and
devm_request_threaded_irq() but does not include <linux/interrupt.h>.
It gets the header indirectly, through <linux/regulator/consumer.h>,
<linux/suspend.h> and <linux/swap.h>.

The pagemap-headers tree in linux-next removes the swap.h include from
<linux/suspend.h> ("headers: Remove swap.h from suspend.h"). With the
two trees merged, an x86_64 allmodconfig build fails:

  drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
  drivers/iio/temperature/max30210.c:241:24: error: 'IRQ_NONE' undeclared (first use in this function)
  drivers/iio/temperature/max30210.c:825:23: error: implicit declaration of function 'devm_request_threaded_irq'; did you mean 'devm_request_region'? [-Wimplicit-function-declaration]

Include <linux/interrupt.h> directly.

Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
The header change is 372c1254a107 ("headers: Remove swap.h from
suspend.h") in the pagemap-headers tree. next-20261207 has it but not
the driver yet, so it still builds; togreg (f2cfa0ca0795) merged with
it does not.

Built the driver on x86_64 allmodconfig with both trees merged and on
togreg alone.

 drivers/iio/temperature/max30210.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/temperature/max30210.c b/drivers/iio/temperature/max30210.c
index 5f704bf9a8480..d9b5e56998959 100644
--- a/drivers/iio/temperature/max30210.c
+++ b/drivers/iio/temperature/max30210.c
@@ -14,6 +14,7 @@
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
+#include <linux/interrupt.h>
 #include <linux/lockdep.h>
 #include <linux/mutex.h>
 #include <linux/regmap.h>

base-commit: f2cfa0ca07958bbcfbfba8bce75a79d8cdd6b05a
-- 
2.53.0

