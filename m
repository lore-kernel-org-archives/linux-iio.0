Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980829;
	b=T5lYeeIzQgpGYCtQd7ARAl2bIb5RsCJtS0K9/7+rE6AOY3mKM0EUQhNWmME8oHqu8dge
	 /NJodYm3Ih7mgbp60pOO9+DDnBzSClGNLCOjcC6zvuXH2E8Aif+dEKBfBBhGVUDtyk6X7
	 7wem2H0MDvOr7oJCgOBZqnPJMrw46dB1UqM9wQa+rT8YAqaP5CGsE2c/RXrYO84PzGp55
	 vUXoQDe+orBWNFaI+WZgivY5qUcOI6a6+JubQGnC0PrMW9trqMdf62l1sCBropf1fzSxa
	 Jy4PRp2dC8MTr7/m14h+Ub0hKaaDl8irgz77HeTliBuJ5eKjGOs91pt8QSX+IcYYhKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980829;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r5drpfY0o7xPb0uH/QltiC/w7zN8nvwuvMXWeGIXdmE=;
	b=K8OI3sYyqc3pwMPUh98KJTdnKHGhkVoOSs0RbW6rgGj2xMB8xIsoTJegZ7Fy51twkMUf
	 Tc6k+srExxeklL28tvq0D0meUJaQVnrMcQfKzoPThFN2iUevXeRW19Eq9WLjFfUbgMt1B
	 2dIpudfnJyenTU7eURyWTzQn+V6D2q2qoCAPd+GHzvgjnFLcgWR2eQAkiK+DP8ySYKYg7
	 ZJX95H+Fn2PHfBzbcvbd0brhuLBoglWPZPRiH4lTqEf4HChZ0N2EjHePhnxbtilSPypPB
	 i3cUe5GiEQMV7Q4fXtbMX/aUSR3fMxmLXdMSXXZishKGO5QqUuQkgeDoRLsSPN4OHYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2214TBe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A93606A329;
	Sun, 29 Nov 2026 19:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2214TBe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D081E1F00927;
	Sun, 29 Nov 2026 19:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980829;
	bh=r5drpfY0o7xPb0uH/QltiC/w7zN8nvwuvMXWeGIXdmE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=M2214TBew6+SpiaHU8F6945wPsgZnf5gasdboQ5u10uBNaOcSjLPm5/w4BWRL27+M
	 QyQ4Yxo4w/0vesB40/wq97gUgH5BTPkr0dS8djNKekkpWqN7sVtI46SXfYcs4kw/6m
	 6eQ4nSs1R3MRueEQM5+0wb7l1b+oESmTeJyUjjJ93bd/0fhH4AZ6R589OkNA2yr8uw
	 Lh6QlNCwTyx7+LVRxKjmfWM18a2jy82sp6Q2/VQ6Eur98vDWXkKUbceOaTMQGGbfVq
	 NcWqWuK/HTl74ZHkbLg9Qrw9rlqufmpv4D30Z70iMVesMN73sNz26X0UBmizbM6cqp
	 uENS5qhViEHnw==
From: Joshua Crofts <crofts@kernel.org>
Date: Sun, 29 Nov 2026 20:33:37 +0100
Subject: [PATCH v2 2/2] iio: gyro: adis16136: apply iwyu principle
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
Message-Id: <20261129-gyro-kernel-header-removal-v2-2-f5e25f2b64c4@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795980820; l=1161;
 i=crofts@kernel.org; s=20261015; h=from:subject:message-id;
 bh=2ZJ8j7tpJKG/4rmk8a7pP8salJPSmHj80XEGpJvVXzs=;
 b=FCTipAMI+f59ybzzRr/QBiU2qMSPq/wFretqR/nmA2pVFwW2XZPoLVj+duOV9xw47JN4OMOSD
 udiAV5bc6foA1tliQhlVNT3PNKdTCBLr+3Caqj8iJXcMyNCCJIYHyVf
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=RTDOoVwgeL4oFdASj9U+cxJuIjXuXk73zkjnGOJKbEo=

Remove the catch all kernel.h header and add/remove the remaining
headers in accordance with the IWYU principle.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/iio/gyro/adis16136.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/gyro/adis16136.c b/drivers/iio/gyro/adis16136.c
index b687588ada03..8312217859d0 100644
--- a/drivers/iio/gyro/adis16136.c
+++ b/drivers/iio/gyro/adis16136.c
@@ -6,17 +6,23 @@
  *   Author: Lars-Peter Clausen <lars@metafoo.de>
  */
 
+#include <linux/array_size.h>
+#include <linux/bitops.h>
+#include <linux/debugfs.h>
 #include <linux/device.h>
-#include <linux/kernel.h>
+#include <linux/errno.h>
+#include <linux/kstrtox.h>
+#include <linux/module.h>
 #include <linux/spi/spi.h>
+#include <linux/sprintf.h>
+#include <linux/stat.h>
 #include <linux/sysfs.h>
-#include <linux/module.h>
+#include <linux/types.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 #include <linux/iio/imu/adis.h>
 
-#include <linux/debugfs.h>
 
 #define ADIS16136_REG_FLASH_CNT		0x00
 #define ADIS16136_REG_TEMP_OUT		0x02

-- 
2.56.0

