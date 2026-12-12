Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111911;
	b=LkMqvF0fKnd/z9QZWblfuHHGuS/bsYGI9YVI8ymhePUBv7nwJIGL4huHx1ggdKmjONGO
	 Q18T/KYDA5mVXF91UJM/KfrfY0isnBiY0onXiFKbf5GUNTuNSxtPsF7+5ti7BcRcjsziS
	 5H32VHIu43inoto9gf4uq5tmfGwbwO52jostuNYTY4bG4Dz6BAqA0G2+/pPxHBoFgOT90
	 sxoXhCV3qTWuhh1vmdpwmI+DpZP/H1hCGG9BcEPbGY89Cz39SUQe5zpqU/HD1J0Av3i+1
	 m5Zx4cj8cXNDZusUz3amxI5lXZJHz4kvUCTvQX9QbRcBenZ5UGnwxge7cNxspFQDZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HsLqrR5hX9/mIMiNvSZ97n3iQWq1/JK9MT1uDtDT9lU=;
	b=K9JGRlGE00fhE5MlJfKNOJuOlYcytCSNasIetawpzZioanPIKXUlkakb3mRj8CuSjqj2
	 /6cjx7oiag4ei/akdc7AdUQtxHw0UbPGKVltEF3MX9gSsg4eVPA+cI/w9S0smHMC2DRHA
	 Evt/N3iacensVYlaOr3BtSddD8NXovgQtLTP/aqQ8wf9unqx7C/C92MBFLVWFuis0jaOt
	 +g6RqMmVLWQV3Sw/7ZQS7d+11LvSEnQZaiigpDk/YprtKfOkK0k4ItEGB/u9jya54BpY1
	 wV/joNfJNXYnNyalOenS8j2Lt5o6LqprsWu8lWqusOyJFWbztav9ZQtVYWsPGdvEzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdLA6xwM;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFF7606A31D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 21:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdLA6xwM
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2618411c88.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 13:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797111910; x=1797716710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsLqrR5hX9/mIMiNvSZ97n3iQWq1/JK9MT1uDtDT9lU=;
        b=XdLA6xwMkisHIgZzFI3k20gGg/E+hwXZ+9VPyH9t0HeS3m9xZNKKaVZNVn5CNECgrd
         HqTJTrVdjKiUdLQRNmsC+zY9ojfeOholSX89QlasyL0jF8KPeRp2jjpD0Ialpkt1gEpk
         00+c+8QvkXLFYBgjJmSS/6BQx+ARQlXn/GtoxsDvYIUKQbtfGh2EjYIMRrjsTMU32JNb
         BIkyV7uh7ThPFtIiKwBO9Z73gnZafvXLnvVIyISECKQvj2natg2lmKezCr4ellrGFwA+
         dkVqtRk9nRJzOGE4yzauFr8ypMVNGTyHNFfXOE2gYYoTGsg4o3JFfM9oyRmdVomqsalL
         SoCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111910; x=1797716710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsLqrR5hX9/mIMiNvSZ97n3iQWq1/JK9MT1uDtDT9lU=;
        b=QtoG3bL3Tz4bOvrr540oLnMP9g5A46qvdqmLW6MwtmrdJehK/EoL82a4HSyoQLr4ih
         rj0pc7MmZZKjz5myHr4klbUvNzP8WPokyh1cpJg472MFYcRnMbATeyDTBVqaZm3CLFMR
         eIEkyd5hWndmQtWlJOmPta1zJxMWECjgWJmaGNRi0i6LxmLd0GUB9qBxbBzTInKdObei
         j84ijca2DvntIFK0rT06XOLPOZgU5XWhqPKaS+UZW8uxjRq5KmXyiQY8A8vTTcwCl4iX
         6PnPDO13lWYJALaTRSjudBNFqmovdtS2qj4dftVApOoOwelXnJqCx/7DggQas793LI0q
         ooiw==
X-Forwarded-Encrypted: i=1; AL+hErGk+jh8HaBD44zG1+lA0VWXDn+ytPfq9vn8ibjlgR6UxVA7OL1SQnsIjnXF/GKYtkiECFUbZf8Nja8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FLlE6TiiCF4UTD13OOqoxJikwe/DrQ9Rf9LT01VbWJwY49iNL
	XITd0oqrEOk0NEiBxlcRuUXHvXx9spUGgjomvpO3R2eUFcvP0QG3jEx3
X-Gm-Gg: AZFdTZcm2JLc3CfCLh2CKZVp++52tWZMgtk6hmXKw02qafw4K26Qm1gIn/PEHfN2y+t
	6swa0UdIlwY3btzm9qHnaq0wdMc4rsev93EaSYGrLCqyDF/iavYHJ6MaOZ/cEmH+cLD6eBP1klZ
	fsV0M/TRNPi6GtZk4Ou/o3yx78+5hNa4W/Bikvpnlhac6TD3nK4O6dqtOJZNjVr2ZZ0+QS476pE
	wnMt7v/CwdmQFK8zIFIIh0AEpDupy0shEN69qjRHPYKBpM9EvkzXfBAeRBjPu9G6nqxX7/sIeBW
	T6QbmEiexDKmOgv/tNHTzUOZJOsAudB59lqOZcTEc/rHyhipa3MyUODJ5oBSD1puzsHf57kqeqj
	0oQeZ8ft4e/ep8wE2yMShp4TdFOkGC5AsKgZ7lcToaRPV8AEC/uF7pEzBoUke6qJl+d4PwZcK0c
	ZptuH+A+IzI2tORnAD6FQD4aM3a5Iaa4Du59t19hBOt5M2P1iJH5E+m8zZnCvMmGxlhgQXeI3u0
	l8Zb5LRGP/MbNlAjCZG5gFbwwWR2V9FXNvoKchx6zdvtETF4DTR24v3DSwLe5pIdR//Hj0Iucda
	5JXMgEPp2nerWZ+shkK47gmJlRJpw9R3PtzpJ6KBbky2pN8nxYdd1+/AIBN7JSWv+L0kg/0W4I3
	MC81MlcGSW8XI9FXjpvPJcRyBXosuRPaz0ccMhPvqKJ5zOTQOkdbIUneA1seEHPfeTPp0gYL+6k
	ouCLkAxE1hE6xkRLIuEvn48SW7kjIn8LKyFE+cI0P21w==
X-Received: by 2002:a05:701a:cc09:20b0:1b3:beea:eee5 with SMTP id a92af1059eb24-1b621ab1909mr1759989c88.1.1797111910020;
        Sat, 12 Dec 2026 13:45:10 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm1325804c88.11.2026.12.12.13.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:45:09 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Ivan Mikhaylov <fr0st61te@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: proximity: vcnl3020: reject out-of-range threshold values
Date: Sun, 13 Dec 2026 03:14:59 +0530
Message-ID: <20261212214501.20923-1-kapoorarnav43@gmail.com>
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

vcnl3020_write_event() passes the threshold straight to cpu_to_be16(),
which keeps only the low 16 bits. Writing 65536 sets the threshold to
0, 70000 sets it to 4464 and -1 sets it to 65535, and the write still
succeeds. The truncation is the same on 32-bit and 64-bit.

Return -EINVAL for values outside the 16-bit range of the threshold
registers.

Fixes: 3363fbbe19e5 ("iio: proximity: vcnl3020: add periodic mode")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Compile-tested only (W=1, checkpatch --strict clean); I don't have
VCNL3020 hardware.

 drivers/iio/proximity/vcnl3020.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/vcnl3020.c b/drivers/iio/proximity/vcnl3020.c
index 768870127ff8..8cdea357e1da 100644
--- a/drivers/iio/proximity/vcnl3020.c
+++ b/drivers/iio/proximity/vcnl3020.c
@@ -10,6 +10,7 @@
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/interrupt.h>
+#include <linux/limits.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/events.h>
@@ -330,6 +331,9 @@ static int vcnl3020_write_event(struct iio_dev *indio_dev,
 	int rc;
 	struct vcnl3020_data *data = iio_priv(indio_dev);
 
+	if (val < 0 || val > U16_MAX)
+		return -EINVAL;
+
 	mutex_lock(&data->lock);
 
 	switch (info) {

base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

