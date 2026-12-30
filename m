Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624152;
	b=WALz0uym3eNWvU4cyj/bVDzDczh3ueGnMQSs8JCS/ZunqJ28aAe/SpR694zfJo26Qk7n
	 WAXAXA0Sz/lGDvdZIMIoztjpzyQsbVTWXHU3hlaB+8euHzgmQIyPDofcJY3fIDwBCGfI0
	 PAptO4DAOnwc/X0L51pO8jT08PGJ3X0gfs+CleSJP8Vfqg1LRMhq3PeDxD6JoKa8UOtfx
	 qbnNOMc3KBXSsrm4sm0JTaaxgU2TQhc3oXNmXD4i9mn5t1mbDBkUZN5oJm4bUn5QYdq3I
	 Az0eMxDIZ0Rk7QFnZrFa9alRuXiQb3D9VPSegM+/05BuRgYU/tyB/8N02vyP8uTu8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
	b=ndqobLpxAi1vZxQHgyIDF5taNGBcPSjtdWDKiQLrou84j5u5hFQSoyLe7OfdAeVAnXkl
	 PnUNhWq10YqFqUxQjztpyrdYp0yPelofE3WN5Ts4F0m7dXfdXgk9DcwVnmJMRw/hQdiK8
	 qkZrBuiLc4GZCvdgAMxazwS6CdWtLkStOLYGSV1SZrToD4kP2gciUM1ZTPQ3bRdfUPqg0
	 xukx9yzQaLAKvZH1bQWNbAmHb9ALWn2WUi5L8wV8HJ92YXSVyHpepv/GX8ZJzw5KBBY/f
	 0zhs4j3T7D+pZgmORS2pYzpGBwMTpfUpyZeM3+gc7hdbWrSLuV8eD/0d7QYP7qVXoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5jneTtZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7402F606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7402F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5jneTtZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso15508646eec.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624152; x=1799228952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
        b=B5jneTtZYnxwWXEP1PudVLgGhCAxwMOjmdpvL4edgiP0IMgMFTq4gujbOOP2H5lXT1
         x0Es9v5nSKUVdSS8GF/Mp0bRs6I1OmAp/aVSfCRzRGXW2vC0FyKKqXX64E56smkYzXYR
         HVZOqR0hQDF/NGdLED5pDvMT1BGC6p7IxUpz+Afl9HNxfxVJelFuP0vvgRvqVfcB5nkL
         0MiKaKNyPVRcpRkH0ZZYscttjmedpYQumiKflP9y3M3SsyIfMXdzAw6vq4CHLm4hmQQJ
         bVvXyBrBBff9QnX9lYmYg6z2icjDt8NqYPKWLpzhivKSC9twAJREwKeVzMKZfTjkfMqJ
         KLMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624152; x=1799228952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
        b=sqS4rItIUu0cGSZlRJXGbGfHkL1KhkyezAoSLyVMXmkTn6NvIMbGry8YbFfsbcWlLm
         PH8qua7ZzYlvkD/01dk3OlJk1D/xgKvD1uhiHMyxonJLSV7F9VJR4mdnHj4Snc6oJMNb
         Utmml2IgbKMPEX961uItpiMwcj7jGDFPtPRJvyvOQ88iZBDc5WTVpaFPrMGHUvoCMfd0
         vR36G4iAeLoJ5sUTW4do52l/e0+/HzKypS5cEiNJuqQGR7kKxJhe1IZ2fl3o1nycsFVz
         Ix/CU6rOj7vT1tBQcZ7iJyqz8If9AcNiLL8fGNeMpCOA4gdgHN2Cpp2J2/+N12fWQNb1
         I03A==
X-Forwarded-Encrypted: i=1; AL+hErHtbGXoUgpyHSSeUEmtRPTe0sypsTSyjtdAijs9bu8UJb1wC57zl1y2QxOzAz8EEvW07c/eYB8qXg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeBhJlTI5bfuz9UHyT0z9JXF4IDR+3hhVLhD5PTMQxVHWDouzB
	w7BuHMYzdXanAK2dhTm0fTApN5DKZq/bwHm/rguW0FquFWPhxyS2dwrR
X-Gm-Gg: AZFdTZdifXU/Z3Tyv3iUQwiAdMAi+CseqrmWckkXYwo5kK0eJa2nX5EMvUffYp4evYx
	yRV8GcrNjaGqlZcSCsifC76vbmE4+r04mYOejC4J8eTfI7Q4n636GQ7EMUGwXj4iF6cwIcyM5nS
	NpxVaywkIOZ1wtuVEkgeepdpleB4VVWlD8dff+k58XNCmoqGyiDHCDsEC3qMUFH/e1ehTemRnxG
	uyFIQG2LgtFK2fYxSpFuxAYDu2VEgzUBKAvgncT0JS8GD1/YsHJQGlje8fzrNiCu2kArrV0NTU6
	8ghIQH9oldr4A1dX7n2OZGNcn6pXmH26sjbpbQmKWW5NgzCx4wxjziae1LeS+L6lZcO7J0ABWCf
	W/y8Dvm2PQMn8ru0n+VkVgxD/soVMjf2fGEH8uyrNLNZRpcZW8K1Q1MLFIRtzdKNWs7zjDGXq/x
	1JTzcW9WtzJmE9bKjpxWjA38mNflLudCjNCeWAjkzOAcpGIgSXsmXfEmtjjIvgKzMLKQe91egBj
	WLEBxoFFO5/GErHnBzWbATvDDSEzUIXIvenf5i38UfHMXTO2zGp5B0gxsI+cyJHHTaLHWgkglYc
	cBGK0DFcabT2W5LCcQIGcWsjpg+arOsQydHbOVCOXlzxZ72bP+rDdI+zlT7Zasbj2E7fowSBsLz
	CRlgldxAcJv8CElGWXZKi3Ph1Wqqfjx2AKVbYzNRkGhd3PFSZfTdh3KPIcCwMK5lTiJIsdJTqxU
	/o2ZUW/bpLnol9vroLbmI=
X-Received: by 2002:a05:693c:a8cb:20b0:38d:24ee:596f with SMTP id 5a478bee46e88-38d24ee74bbmr17873001eec.29.1798624151493;
        Wed, 30 Dec 2026 01:49:11 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:11 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime suspend and resume
Date: Wed, 30 Dec 2026 06:48:54 -0300
Message-ID: <20261230094856.66025-2-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230094856.66025-1-grondon@gmail.com>
References: <20261230094856.66025-1-grondon@gmail.com>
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

kmx61_set_power_state() is called with data->lock held, and resumes the
device with pm_runtime_resume_and_get(). If an autosuspend has already
started by then, the runtime PM core waits for it to finish, but
kmx61_runtime_suspend() itself waits for data->lock, so neither makes
progress. Everything that needs the lock after that hangs as well.

The window is widest when reading one sensor while the other is still
powered, as kmx61_set_power_state() then writes the operating mode over
I2C before taking the runtime PM reference.

Do not wait for the lock in the runtime suspend callback. If it is taken,
return -EBUSY and update the last busy time, so that the runtime PM core
schedules another autosuspend.

Fixes: aff8609addd0 ("iio: imu: kmx61: Add PM runtime support")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index b181484..f7e44a9 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -1454,10 +1454,21 @@ static int kmx61_resume(struct device *dev)
 static int kmx61_runtime_suspend(struct device *dev)
 {
 	struct kmx61_data *data = i2c_get_clientdata(to_i2c_client(dev));
+	int ret;
 
-	guard(mutex)(&data->lock);
+	/*
+	 * The lock is held across pm_runtime_resume_and_get(), which waits for
+	 * a suspend in progress to finish, so do not wait for the lock here.
+	 */
+	if (!mutex_trylock(&data->lock)) {
+		pm_runtime_mark_last_busy(dev);
+		return -EBUSY;
+	}
+
+	ret = kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
+	mutex_unlock(&data->lock);
 
-	return kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
+	return ret;
 }
 
 static int kmx61_runtime_resume(struct device *dev)
-- 
2.56.1

