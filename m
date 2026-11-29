Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980826;
	b=q0ruXidJvD6h+semlNOkwcEJNy4cSJkyJXEdl3FGF8PzlsNcMhCsRZ1ps9VhUwvPl8YG
	 0jN9TwAyM0HcbLzgwDnKl68TKFfHvLfCYR6iTil6raAu5Ofprcc6QDrC52UxZjYPoNppr
	 b925GzvdGL+J+GGfdN0r1OP2IFulZbA5FahvwnjGWzD4MCSFm+/sqkeettSQKE1sToiD7
	 3aOyhGfRqIdCZTb+j3mHURmWYKu2j3yfCvLiUYwsETBZQl6yLt5HxaLGoMAAIysBAI5pa
	 Gp5llb0lnzj0K/4buCBmvd0QOL0XaJ0kkFxta8AfGYHTq2HJKr7WeCCSNb2+PjeksRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980826;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7HmBGLRZNSpGZ2WAgnTuGnOtLmgRfEd7LBNE8TPQEfY=;
	b=dH1yYeh6yk98IIw2BLnFCzPeKIY7PMPKiYX/JiM8QwvMuwj6ddAgtONYtIOh/JdN0tbx
	 knyHbrEg2nJXeSSgihqxt23/GCysVrtaPSuO0L+J7Z80vZAX9A+jejlvWm4sFETx5UPKY
	 xgDP+vVsD+R7YS4zojZjwzFO7NsFdOgBDBVy5AmemYHJvyLiXpyUt5XlIS6pD+NxIx9oT
	 A5oNmvWOpYySas+JLnW8Vuhx1kTOjeuj4YG9pmqcKmpHlAXPxdLQuo4AAhD6ltlOIlLDn
	 5w2y6jUCXuTuFnJxS8EGw8EwVli9K6IpKfhmjT/G+J4JF3vZxGPqqMa6i8oLdMj2JNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqSMkWjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D166606A33E;
	Sun, 29 Nov 2026 19:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqSMkWjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036811F000C1;
	Sun, 29 Nov 2026 19:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980826;
	bh=7HmBGLRZNSpGZ2WAgnTuGnOtLmgRfEd7LBNE8TPQEfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VqSMkWjhDPOylMt4OqXguOjExVX4GCll5IiR+sSXm6EYV9mWU4OYjDlm2RTTLyDin
	 D8BOoJnERM3UO1LeAUOEIm0CX0VOkSsREgFLIoW8SyVI1WnsTM5vGTfS0qMhBsjmjy
	 qcenbEDIJ3nOnyQ3hNARaWn2s9GhgU0qeuA74xNWo6/GVjIFtSVU0ohJJWlbpVoFvc
	 rTc+haoOKmstXvBf4w6aOCFfwbC0RJRtsXbeUzqoR5Zg9+SeatohSD1ac3G9tZgve0
	 K8U9BQBlQiyezqjtlj9ZBXW376JhCGNEux27YBo/o6hThjSK6NWaWszhFdKvy4a184
	 Msn9q32bvUyyg==
From: Joshua Crofts <crofts@kernel.org>
Date: Sun, 29 Nov 2026 20:33:36 +0100
Subject: [PATCH v2 1/2] iio: gyro: adis16080: apply iwyu principle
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
Message-Id: <20261129-gyro-kernel-header-removal-v2-1-f5e25f2b64c4@kernel.org>
References: <20261129-gyro-kernel-header-removal-v2-0-f5e25f2b64c4@kernel.org>
In-Reply-To: <20261129-gyro-kernel-header-removal-v2-0-f5e25f2b64c4@kernel.org>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795980820; l=1137;
 i=crofts@kernel.org; s=20261015; h=from:subject:message-id;
 bh=VwJ5zOcJUoN5AR6XiBrvwv3APcwTHLQhVsGBhCKHW+4=;
 b=O8T9zm9dYQQZLdMUAUWp0QUeZRIscMbeo/yE0GkX1k2hWemFic/VaOCCohof3KcagnQ/reb/G
 B/pwrTbEzpIBR7OstcaU7IckHwXLCKpgwBReCt2e7+y+YOOTJ+LbY7Y
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=RTDOoVwgeL4oFdASj9U+cxJuIjXuXk73zkjnGOJKbEo=

Remove the catch all kernel.h header and add/remove the remaining
headers in accordance with the IWYU principle.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/iio/gyro/adis16080.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/gyro/adis16080.c b/drivers/iio/gyro/adis16080.c
index 27e6f28c69d5..cb75a5b6d342 100644
--- a/drivers/iio/gyro/adis16080.c
+++ b/drivers/iio/gyro/adis16080.c
@@ -4,17 +4,20 @@
  *
  * Copyright 2010 Analog Devices Inc.
  */
-#include <linux/delay.h>
+
+#include <linux/array_size.h>
+#include <linux/bitops.h>
 #include <linux/device.h>
-#include <linux/kernel.h>
+#include <linux/errno.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
-#include <linux/slab.h>
 #include <linux/spi/spi.h>
-#include <linux/sysfs.h>
+#include <linux/types.h>
+
+#include <asm/byteorder.h>
 
 #include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
 
 #define ADIS16080_DIN_GYRO   (0 << 10) /* Gyroscope output */
 #define ADIS16080_DIN_TEMP   (1 << 10) /* Temperature output */

-- 
2.56.0

