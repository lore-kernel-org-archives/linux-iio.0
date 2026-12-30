Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622759;
	b=Rar9NAP3DT/I0cq0BPBPubGKQGWJyeowCmbJc1H8xmIr7N4B6+f6V2zmqoFfFpKiEAP4
	 GcMaRfTAdkKrT7XdR5rBZ1VlpJZpD15L1d40V7cadg9LKCBdlkcUVbXc7frfnFKXI9OGS
	 y6O6HRGimaKkfXsXRHcdtzefxE4D26oLMox/0YS5jYaXUXUqiHRegG+nCIxyHhOjYKDJL
	 vU2idUXyDMu+NKuoWk4GqXshg1/T9E2N3gK/V7M3jV6Nm+Zzj8iia/G3PR2E/IK5kQ1ch
	 dfpjfdarr50aSz6q0aD2pL8w7up0IVl7Gf/8okHI8ilcQeffV++gf1F7yYNejcaBYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JE7exmqbkKFV7XEXEtIxBhsgINFlLJhau5SRSpBDR/Y=;
	b=JJz5xPyp8rj1sG1MTmkrogrh7UwpNuqk2lsfTNXgdZFV4SI9eQT7cX++niyAZBtrSy7k
	 8fmK9o9z9OQjVtuNhPEk0xfh3OPVwZaS3PaixCv9mqN+iU2cYxjs2Ia91f3KO3dQ0V8Hl
	 QkRNSv5mjbVTdI+N3tk6YPv/uRr2xozIU6H1KYCtpAAEAHkUvfUulwcZIMl/0K5sdNh2t
	 tyqGTgOtrP/EJgT3bUM7pk/otUVRopvYv50toPVoZiug2TKwWTO6H9IX64ldNGwovxf4d
	 y613vUKrKzuMvNCe3NDqRh7qWMC5aLKbeBTfIWAlfbtRrCJjdnI5ijFCeVFMYvgWrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBw9DiHY;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082C9606A68D
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082C9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBw9DiHY
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16599350eec.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622758; x=1799227558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE7exmqbkKFV7XEXEtIxBhsgINFlLJhau5SRSpBDR/Y=;
        b=yBw9DiHYYgESvcUGx5SVCODueuQxwigi2l76qWcKwqEZZwsx93fzMpyL22ehsIYNi6
         5TOvIggswCC1RXTeR0m80LN+SfTqxwc8WPqAKXsZdivz9V2aKFmxVDd/WQdxFrQDxFTY
         HyvmN/u45TGseJKSz46iTOQsAvyoom9H7+poz+CKLtX0mJ7vtotpziYpft4pPew6MnwQ
         2HexRPjsNC3YTmWtyQo5pu36dycKSUV+oYWEnfXu+57K1Lg+K8y0xEUk+wov7cnYJwzG
         E+EnsUfu1F5+Bya52k4V9vURdP6FzoHZPJmQwazESaQaQhorSFaDgM4dPR639IdelNid
         c8JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622758; x=1799227558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE7exmqbkKFV7XEXEtIxBhsgINFlLJhau5SRSpBDR/Y=;
        b=MiZAZTwciojL7vmo/OyLp2mCIe+VutBJ+dO8ULSCx/NeRXhK1KtvW0vi+u0U2eTfz3
         TO+F1gJY1A6f/ah8yd1NDM7M6eoLXq/9ofbuVB4Nepnk/A9bWEdBCmomhYvxKa7SPAPr
         r9czSkNx97Sjtqm5OnK+eU0CFPNfZVjGssMoC5prFRIn+2b4OhBkjhjvkROeAHR8+6cq
         gR60aO77DhoziVphAo17JQ3uwK17Ivavr48P97dl8ZEdD0zSPCyv0UAcFNSyRum5xPMb
         MP7s+jbgKXDQN/rRSNpCGrHh/Jgml+tqj9dZkOgdoyQ3ls1zQil7QwzKPdflb4mrO0C2
         Vt4w==
X-Forwarded-Encrypted: i=1; AL+hErGD8VYm55ta+uktV1z1MgFt/28po+Y2n7sCjNA3ZuYP1b54eFvv1ebLMm0mdtrS8LWJdp4KP6AReFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJhdaCS9xVFmwdt1GSua7WPSEy39lmG9vTgGvq7NpVgkTvKzI0
	iqJVJ0A3JthKWLoqdJFxUT0ajh0l4DmE/Mmgg960lh8nUdodsEFMSj+vl4VteBMOx64=
X-Gm-Gg: AZFdTZeHHGyXS4CKs4OV3jx+fHfLr4RZe3fMBpiK/rlZXMBGRNH8AaEjJSR40V3p0vU
	T2/xY1J9Tl9Tj2y4Z67XKDJDwhRKiUkcGZliyqyJGzQPm8ZOMjDq+aM/mf0X1uyrBZ1my+tgU0o
	eDTzNLwc4+s3vBl9jSYAobp5yu/so5+jW91EWj+e+BLqMxsnJvHXEypgIvBvznsAGkxqPLDQ5un
	RVGdjtpvCWVpxJsYH3XGlohLALU9XA+Aj3fbWOnXaVLUdWnjGi2Yjw4rpYCfEWYqpZKPbi1SeXF
	9eqP35c7ofpOzln2laL2bP0+9bRYmIOuzwTTQUgCPNAzMyp07sc+PZxtMLvxl1tPIcV2a+ZKZzu
	o3G/yxMfeB8zL/lU6vLjFhpsXKs1ip0OqVRZl7Xv6lH41oOML56nLsvIyufAVrzRDcaxrqkZ26p
	C7dmxyW3DX7hkcM2PFV7chDy4oJM0eVqOa6iZRTeYj60/b2xhhBWA8eTj9Af8A+v2eyxU/nfj62
	qKlERcUKAt4DeshHb1gRfsIiGfAxmyKSUDxkLJVt82GjruBa6u0i4QWzk0wVQ10ZnbI/BCs1moH
	QaQbAOlDWFRovmiOf8g7LX82lyiv6Qxg1IfrOFTPYlL15fZeia1DAPXUbZ9tJahFi5dYHsl1NHZ
	rz2rJSj3/ipimG3GV/R28Rr+Hn1Gwmet3yqYuJWqMiqK0rR4R1sJmKn3wb34w3bbe5arhU2cwW0
	qQTGy3owyBFaWuksSYmd0=
X-Received: by 2002:a05:693c:88d7:10b0:38d:387b:3453 with SMTP id 5a478bee46e88-38d387b372bmr13318767eec.30.1798622757891;
        Wed, 30 Dec 2026 01:25:57 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.25.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:25:57 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>
Subject: [PATCH v5 1/3] iio: accel: bmc150: sort header inclusions alphabetically
Date: Wed, 30 Dec 2026 06:20:46 -0300
Message-ID: <20261230092048.59286-2-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092048.59286-1-grondon@gmail.com>
References: <20261230092048.59286-1-grondon@gmail.com>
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

Sort the header inclusions alphabetically. This eases maintenance and
prepares the file for adding a new include in a follow-up patch without
introducing an out-of-order entry. No functional change.

Reviewed-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/bmc150-accel-core.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/accel/bmc150-accel-core.c b/drivers/iio/accel/bmc150-accel-core.c
index 6ee0ae6..bd8fe1f 100644
--- a/drivers/iio/accel/bmc150-accel-core.c
+++ b/drivers/iio/accel/bmc150-accel-core.c
@@ -4,24 +4,24 @@
  * Copyright (c) 2014, Intel Corporation.
  */
 
-#include <linux/module.h>
-#include <linux/i2c.h>
-#include <linux/interrupt.h>
-#include <linux/delay.h>
-#include <linux/slab.h>
 #include <linux/acpi.h>
-#include <linux/pm.h>
-#include <linux/pm_runtime.h>
-#include <linux/property.h>
-#include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
+#include <linux/delay.h>
+#include <linux/i2c.h>
 #include <linux/iio/buffer.h>
 #include <linux/iio/events.h>
+#include <linux/iio/iio.h>
+#include <linux/iio/sysfs.h>
 #include <linux/iio/trigger.h>
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/pm.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/slab.h>
 
 #include "bmc150-accel.h"
 
-- 
2.56.1

