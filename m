Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516730;
	b=uwZrw1/Bx3D8KScQ7lsXSpfogKILtEpXxi82GuMhVicb+P9cI+Hiv2HBqSdNYd4xVQPW
	 qmUBAypGANzDM26LDNqIm82z8OY7k73E3vW94dRELPB0gMOdLq2QIDQH7J/rsSb0x3eZ/
	 77WeaBMHwFRAAZ7QA8KIiUuT4iHmMMWMW0F9FyHqsbVbeV0kIus/vnNc/HaDN0Rq8ahAC
	 FlZ9mhvsgUxF1KuOkb3po56a8MlgXzjob01ZoiXsN4eXIgGUWbhyEoJlddCvobPuskQFS
	 k18kBzXGhmZRxXDtoBuAm6JJLJWlfBdBlUmksqMyOlYw9uiOj3GdmXlzPEk2nSVE3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEFjSFJ1LajOiMLRgOMZq6w3YSLqqNpZDLq4ahXFaU0=;
	b=eOZmDu+I8bfh8C/QXtAYOIO/am6qEO63wGH2MeCLXLO4/GotLtPcwRWSYyGpyfIl0pEt
	 oXsDlMK0ufd6dsjNZDJOZLDR3ZH7h0A8AGF5g63alJio7LbLNE/njUK8Kb5S5Hdpng77N
	 ES9s9CnkcypEDxSnUdrCvLuOV8kwBiqqGpUWhMWdPK7qDsWHPGQe/YZXxz99Kvhc9wWJV
	 fvmQi2PRSPPMH4w/2vvdsr8fGH4gFMTsyW+MG1rOgc5h3LsXuzwG06AVQodITT6uqEWIl
	 +e0KP3blPBcSAnatwrcJyzhUOJfMhV5RhAuriI2Mw+yRPTMDLFQ777gsU1X7pZkX13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ke9fc6la;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5387F606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5387F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ke9fc6la
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f045b921caso4518805ad.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516729; x=1798121529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEFjSFJ1LajOiMLRgOMZq6w3YSLqqNpZDLq4ahXFaU0=;
        b=Ke9fc6la5/ZekQbTKPInyJfhPSGrlo6h9mwzDmCkstwF+RUkrfBMnzawVLeIPnluw+
         EqIS7WLv0QomOS7DDeHVJykCwfBvtuRP8/h1qZ3yd2OFeVZs69m9+beta7zE+/mMNQY/
         8OFD+KEIm7JKyIedRneBGuo6YE+z2m9b+FexXA3PYkmW69s6Y3QISNxDNRp/6RNZ9NUa
         1hPSVu5YO+hE28QSZkYZVa0pgdE1194KEzmky9Asidz+MZY12/Ze/4u20nh7SJskSSuL
         BYHXDqGmTUzcCoFbnlLZTyOtAcXUL4cAR0wluhs7yzTiPSQnljvx6mzotLMiqq9ea5BY
         mJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516729; x=1798121529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEFjSFJ1LajOiMLRgOMZq6w3YSLqqNpZDLq4ahXFaU0=;
        b=bNpFDQU/SUrgUSlrqMIG/i2KHCx0t67cG4fyhhJQwHpbCjPye1Z1Tw0X/ab45Lo6vA
         7+hnERMXuGzH7N7hCq69r+CUkOYlAjEpIyCZzzuQJ81tM+B9aGzo1+Gis+RrgJzRjM79
         P26OvLf6ifxF9Kd7aRnATLAvsMuZvW7rIIKCWry8zIbhhX2Y6gv3ZzL8YjYe8j4vjSNK
         pqBy1a3Bm/lr4VzRolM+qjHSIgknoZLf5b+YS7yZjVaVB1vxCwbNgChTOCHY3xW4Kda9
         Q3jOpjfjFrFEd7XW1hCtfXN72T3DQXf3dxpFNdUGnmpxaavu0B8Y3tsQDxbogHczap2B
         VoyA==
X-Forwarded-Encrypted: i=1; AL+hErFOY2fU0rud3WUdh2bfOEeaF+UamIXt/k6YaAnGoMHa80xHxMREIBWvz7IAB2LDNofXJlRE13iCARM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/8BjaiosFoE6dAARmN0j8UnzrsGuOy7SE8Pa6Kf75kD8rMFON
	dxXsWPMM2+rajiyTLJ75v9a/x2nGidpESedyDuW3//xEPnNOPB3Xdews
X-Gm-Gg: AZFdTZf4YfRDzXU6iY66MPXv0+SgjmXWpqzpvCNY2YDOLpNwaqtJdxYl+8nVl0LhumG
	1SFc4SDyWiiQn3AY9VOI2wH5ytsLpknWsmo3+SM+08znqAqXWhfxQgp1JzCOgu3v3cQ/FuXevwn
	W0wUjXRfRrIqdKA9DwUvG5yIQKVF1IM5SAHM9vzSc1yhiduH4zixcoXcikV1bYbh2pOel52VL37
	qQV2M/LvuIdLTIyM6BQIY3YrjAIQ/6m1tB1Kgh4EvSU1PYFxFjzEJehM6eIzg5n31YdHgRdy24s
	6mF+z+VlZBQj8C7LUqP4edXLC9eEc/Ihj2KvIohNsLa6QGxlZudAuZUXaPR+jWuETkd3h7cXiBf
	gueXIW9a3eCSLYFRYgWzMr7F+hmf/2/gqpcUYCKhkXdw1Mj2lxObWKPUZNTOJr7ZIxIdGhl24KR
	QpYxGOx2X203CI6m3LOnnhgTTqVYblIgeGR2XD4o4uzTkiW417hfRXDR3lYdEL6G5qTTsvAzJpa
	00bmu7MIxybGGU3v1877qjhsTbBvXoPPZjDDReDILmn4BnwWvnx2b/Vbud5GCxMCmhO2R1RhlmC
	4KWyn8bDCZn04u+TKhLwKJzhaEwjcOzf+XFt3qw0iL5bS//TKhYy2ZuC/kvVkVacwgxr2I0oPY4
	r5LLoHXM=
X-Received: by 2002:a17:902:db0f:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f549028758mr22505505ad.36.1797516728372;
        Thu, 17 Dec 2026 06:12:08 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm75739195ad.26.2026.12.17.06.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:12:07 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] iio: light: gp2ap020a00f: fix the lifetime of the scan buffer
Date: Thu, 17 Dec 2026 14:11:15 +0000
Message-ID: <20261217141116.191004-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217141116.191004-1-vineet789thakran@gmail.com>
References: <20261217141116.191004-1-vineet789thakran@gmail.com>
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

The scan buffer used by gp2ap020a00f_trigger_handler() is allocated at
the end of the postenable callback and freed at the end of the
predisable callback. This has several problems:

- predisable returns early if disabling the trigger mode of a channel
  fails, so the buffer is leaked, and the next buffer enable allocates
  a new one.
- predisable runs before the IIO core detaches the poll function, so a
  trigger handler that runs before the detach writes to the freed
  buffer. The driver does not restrict which trigger is used, so with
  an hrtimer trigger, for example, the handler can run at any time
  while the poll function is attached.
- postenable runs after the poll function is attached, so a trigger
  handler that runs before the allocation writes through the pointer
  left over from the previous buffer disable, which was freed.
- the buffer is not zeroed, so the padding bytes in a scan expose
  uninitialized heap memory to user space.

The buffer needs at most 24 bytes, so there is no reason to allocate it
at runtime. Embed it in struct gp2ap020a00f_data, which is zeroed when
it is allocated and outlives the poll function.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Fixes: a305b0c9edd2 ("iio: light: gp2ap020a00f: fix iio_triggered_buffer_{predisable,postenable} positions")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.
    
    v2: embed the buffer in the driver data instead of moving the allocation
        to preenable/postdisable (Jonathan); mention the uninitialized
        padding.

 drivers/iio/light/gp2ap020a00f.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 773bd751c4fa3..170356f800b49 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -44,7 +44,6 @@
 #include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
-#include <linux/slab.h>
 #include <linux/unaligned.h>
 
 #include <linux/iio/buffer.h>
@@ -254,7 +253,6 @@ struct gp2ap020a00f_data {
 	const struct gp2ap020a00f_chip_info *chip_info;
 	struct i2c_client *client;
 	struct mutex lock;
-	char *buffer;
 	struct regulator *vled_reg;
 	unsigned long flags;
 	enum gp2ap020a00f_opmode cur_opmode;
@@ -262,6 +260,8 @@ struct gp2ap020a00f_data {
 	struct regmap *regmap;
 	unsigned int thresh_val[4];
 	wait_queue_head_t data_ready_queue;
+	/* Two 32-bit light channels, one 16-bit proximity channel, timestamp */
+	IIO_DECLARE_BUFFER_WITH_TS(u8, buffer, 10);
 };
 
 static const u8 gp2ap020a00f_reg_init_tab[] = {
@@ -1451,10 +1451,6 @@ static int gp2ap020a00f_buffer_postenable(struct iio_dev *indio_dev)
 			return err;
 	}
 
-	data->buffer = kmalloc(indio_dev->scan_bytes, GFP_KERNEL);
-	if (!data->buffer)
-		return -ENOMEM;
-
 	return 0;
 }
 
@@ -1487,7 +1483,6 @@ static int gp2ap020a00f_buffer_predisable(struct iio_dev *indio_dev)
 			return err;
 	}
 
-	kfree(data->buffer);
 	return 0;
 }
 
-- 
2.43.0

