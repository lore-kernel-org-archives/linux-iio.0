Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743278;
	b=UWTJRYJcYD5ovHbD4X1r/dTgqh+KgYhmbaDtJl1w0YsSEohM5c+d+ueTASxTsnPWKjDB
	 pDFwht0i1drxncTDc87bOEinzKcEc8Jv1P0jSkdi/wneOq3ofXxxTEX+ZZUhHHvbMbwwG
	 hUifnw/qyLV+q0p2Qgc5X9ZD7E4qL6LyR4JBpI6gEiLKBfERjlrDHcHVPDifsVfXXnJzt
	 uQWy4mpRpuufnN0zz2S5A9Ne35I4yiElnV7oU5tVuP1nh1Z0YMiTuQZU2Wpj9Y7moT7Xb
	 UV3rlVoiiFmZjk2KBDn9q3DAKzT1RLDnvzTZgwURczQZ7+FoFR9cOdIT2/xgbRog+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WkbhmXINVCGppufy+KHK5LfI6KMtIQ3l9UmO/EiApfk=;
	b=C80KOEobqLNbYlWjsXMLaELWw/D++RpZ+p8zlb/+V9OQewuqRETUCh6HbN7duD0PVGm7
	 SbfkXqzUDNAwTUtZ5wop85aPYf97stElhiNIZ3/ZGdTkISv2ULOWYE7h6JLM7xB686szu
	 mQ3QtkGDk/gZu7wXyZa/kKtV4wGhr/ozXACQqNzL599rQiHzO2M1eaAWXZ6UJifzfrcKd
	 6E/3+RsmC1TJ6OMSKT5UE+0bX6CPd5tiD4cS/a6DaK2PtHWtCYp7D+9Hp1zee8LqrVKcZ
	 SyBo63d6VY+mIsoLGOmKQj3yoUU4tb2DGrGjyu56DDxtx1NUlNpVzbRb5C9/HwaJ4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLO1bawI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EED606A32D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 15:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLO1bawI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207E71F0092B;
	Tue,  8 Dec 2026 15:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743278;
	bh=WkbhmXINVCGppufy+KHK5LfI6KMtIQ3l9UmO/EiApfk=;
	h=From:To:Cc:Subject:Date;
	b=jLO1bawIPnEAHoHojDTZRzWeE5tBAR97k39bXQimGmkU8W6pRIB6zE3i9NmPmSAKN
	 lyEBs1qYc+xqjAbQFUbEL9hdkkPWk+4AzD3h9a+ughxF3INQNpDHwehiUWzVszzULa
	 WT3xqQjMBizJ57rBOlhdTuloAZIbffuCRCl76imZczVWrhMB5iC83n3mUb4gmqASOk
	 9OLrzj4FxNA75xmL9TBx5Fip/nCZF9CbjCjNm/EvnD4sCxFLEBejqaFZOWXay4hlV1
	 o7dAF7y86ROueF4wEiuJUfLXG42HNN/e+vFtQE+uTYs3kpD6EnUKVdg07rkekNlPWl
	 WhR0MRAAtHjow==
From: Mark Brown <broonie@kernel.org>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-iio@vger.kernel.org,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH] iio: max320210 Fix missing header in max30210
Date: Tue,  8 Dec 2026 15:19:57 +0000
Message-ID: <20261208151957.1079882-1-broonie@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The new driver implicitly relies on linux/interrupt.h:

/tmp/next/build/drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
  231 | static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
      |        ^
/tmp/next/build/drivers/iio/temperature/max30210.c:241:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  241 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
   18 |         TT_NONE         = 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:248:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  248 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
   18 |         TT_NONE         = 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:255:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  255 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
   18 |         TT_NONE         = 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:274:9: error: use of undeclared identifier 'IRQ_HANDLED'
  274 |         return IRQ_HANDLED;
      |                ^
/tmp/next/build/drivers/iio/temperature/max30210.c:645:2: error: call to undeclared function 'synchronize_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  645 |         synchronize_irq(st->irq);
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:825:9: error: call to undeclared function 'devm_request_threaded_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  825 |                 ret = devm_request_threaded_irq(dev, client->irq, NULL,
      |                       ^
/tmp/next/build/drivers/iio/temperature/max30210.c:826:29: error: use of undeclared identifier 'IRQF_ONESHOT'
  826 |                                                 max30210_irq_handler, IRQF_ONESHOT,
      |                                                                       ^

Signed-off-by: Mark Brown <broonie@kernel.org>
---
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
-- 
2.47.3

