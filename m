Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684098;
	b=ergojulZXa0ft1LivlkAlM7TJ02YCnzqBU+4BZ3x2SzkGkhybpHOTIRA8bwymPcXgzxH
	 YiURe9UOX5nV3/Y3TDP8qA01YSiA8rbhyVtZmyaRBLWWbWES2I9P+8jnjOumVY/b+oibp
	 K+vBGsxXZjZd+u/+PjYXCKy37riSsUKkbxGm/K8o3gLJh2lElsxf8ar6ZknHWkxBpCcm7
	 7dk4LLsq/fZHgTFFYzpqqTwBNvlqi4Ton9T4vN1eUfJc4fZaZrKjksElgf09L3wwrOV2n
	 /Ojzj6usKPjjL7db523+5+tKquCpFgXwwWr51X+CznF+baXNdehEvz9aZ71+Q9NA0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HmkJlYbBM5v5+oo6ADxo1vouBv8NVBmT4pvVrTIdxVM=;
	b=FFhT4kuVCuvif4RYgMgc9/eYmgtOFi4l8aWSAHYBmyH5+W7LD/Mkxtyk5NqrhHwW7QUM
	 62TzvA5wvnadmod5hIDpyzp8qaCjApwOcudYxNWi66XqdTZ0ibF9ub9XxVNcWegvkeRoj
	 /V0LwfuDDYPbWzJSShF05HvQ5dLVBUrJvfp1j8T5CrGp8mzkYGLrdfqyhSsJ1pXR7MJQb
	 CrYJwpHS+LFLQ+f5mrVYZnqgja0/Ebh2csU2yZ7waxjGcPlUiia5x0IXTWbBVFbg43o8g
	 7sQ2K/Bq2JdQMrtPTtXJwndh7D4xcsZJqaoWwIcjmI2mALH4Aop/mZTqM88L0LgUNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBsFm9Zc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B22606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 12:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBsFm9Zc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd84544573so21270325e9.0
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 04:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797684096; x=1798288896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmkJlYbBM5v5+oo6ADxo1vouBv8NVBmT4pvVrTIdxVM=;
        b=BBsFm9ZcWg/0q1oGx25pT9Ynfld2Brq8gra84Kvgv0iSzAedGuMEm9e19u++3hScb1
         bFzi04TI5JSdjiAH0s+4ArlqDhpv2jpfEfH01vUTyyygkghQ7VYZ06ShmsUHN1Ci6Q9Z
         G3NZvUo/ZDq5qlRW3kjOEZk2iDZrF8r8GFxlckVssJZy96ms7M8PO1PSxkBTMVK5zkMa
         jLJ+fGt1YIc5hZZ4Dut/gJNHfDWphnZpz1QTsh9yqjrUX2+isBCgo5BGhOOzGQwbzmsC
         dbiWM+iwM2i/OxYf41czgdg8XOzS4Jz5HcV5xEWIhEvG/06AhzB0KI2tZIBYoIyzrChO
         Tbjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797684096; x=1798288896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmkJlYbBM5v5+oo6ADxo1vouBv8NVBmT4pvVrTIdxVM=;
        b=bvSV+8Xm9QjCGU6iWdZSkjukvEtNg4Z5yHqXRJH2osQ0WfkFvNvO7n1XvQxsgHPaWG
         0Swz1/qsAFsKo3qKAdS/JLBH85FSN111swDJuYEYoCCUYlWzXQEIOxZHTf2FahkTqPsv
         gaGO7m8uBM7wYqHl2VQuyroB7qw9sJPE/PSHyZjD01nVWrZR2tltZjXdVlDvC7YtqUjn
         SQq1nx+Dmg2rb5kuQ9H5cRC1iBQcUiWRYqiM3Z2VSe+pG411oOkKFICDcWUnVyxYrhF7
         VDJOtWXK7YmilvtCpqrWjfbv+gnlSvR8gKlcz4OQQa2/Vs+sUN99F6vYBfGZVHLcfGn4
         sd6w==
X-Gm-Message-State: AB4q+uGnx0hOL7dlPvYDHjEDl9VDTyYm06VSnIAqR0ZANi/5UXlNTGPs
	lzYr704pMlqviQztCkm2riNDILULrYXDdB4pNIfNJ9Hz1L47SFtSy+/S
X-Gm-Gg: AZFdTZf9GUNvmfmyg0MqMWVqE7mmMv7emRv9rQ3yZESq58XrjJBAdreENmKQGtaaWCg
	awLF2EHdZMkDZXNNUmBez8ZKEClcB6sC45Vv6mYxUB9oad/QfIBJLqSaj28uIPZrF3Af2zOq77R
	aUg3SZ/db3oq5/jxm/p4xVPZ1Afk5iFcoZibfax2pocdEfttgrElzacrVP7E0r+CiH7wwXqKfZ6
	XAvAhnwaKFoeQJlnX9ACdvW6xBz2z+WkAGysK3quEtjxbw4TCmygOP7UaAai1CJ+iAQrDXslK1J
	ioGp+jPlbkT6Sma9h17REX9Ad20VLn+bnCHzDlsBixaJNYAqpVJ7ZUj+Vx7vI1WaV+qQGr6U0c8
	TbXy7PGwASlp+xw93O+/QCXdD4znpBKW4uvDnm69iJQOgw17CxnSx2sn6yvYi5wOnQibuzsFc3s
	8rbI9XDQRgVdAnHktAo41wzRMvb9PhN8ihBD0d7EAGXsKug+1CRkCG24T54QeRLZ3nneXK3Dkbr
	jkfit2FyHa910NqabJR1lPpJrcOUSxPWza9vY9TQ9bQsmmpWYi/XmcTRUqHoBNLiq/inMyzENoD
	tQVSQKlGyCOUECv+hbyal9UVk6U45gUKV2aVamrpFisfA4uz2tMzmSUp73RWlVY5fIdKMYfjTS0
	2dvFGoyTQuInntlX5OL8mfyY5Mkd9ukT5qJnnv6HAJP5AjI/ZIgXshdajeAKo22yoG4piUAhk+v
	GeTLs7LJ/oa/NLaZuESVVNoJ5u3iP8HDmy0bGsU4Zb1CzCP8ZXFDlFo9iYvvN1Uw==
X-Received: by 2002:a05:600c:474c:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdb2555f4cmr26147915e9.19.1797684096275;
        Sat, 19 Dec 2026 04:41:36 -0800 (PST)
Received: from istiaq-Laptop-13-AMD-Ryzen-7040Series.. (p200300f0172027007d1ed6704f757003.dip0.t-ipconnect.de. [2003:f0:1720:2700:7d1e:d670:4f75:7003])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm3573622f8f.50.2026.12.19.04.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:41:35 -0800 (PST)
From: "Md. Istiaq" <istiaqmahbub84@gmail.com>
To: Javier Carrasco <javier.carrasco.cruz@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rishi Gupta <gupt21@gmail.com>
Subject: [PATCH] iio: light: veml6030: Mark interrupt status register volatile
Date: Sat, 19 Dec 2026 13:40:50 +0100
Message-ID: <20261219124125.40401-1-istiaqmahbub84@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The driver reads VEML6030_REG_ALS_INT during initialization. Because
the volatile range ends at VEML6030_REG_WH_DATA, regmap caches the
first successful status read. The interrupt handler then sees stale
flags. If the cached value is zero, it returns IRQ_NONE even when a
threshold is crossed. If a flag was set, it keeps reporting the same
event on subsequent interrupts.

Extend the volatile range through VEML6030_REG_ALS_INT so the handler
reads the current threshold flags from the device.

Fixes: 46e288675404 ("iio: light: veml6030: extend regmap to support caching")
Cc: stable@vger.kernel.org
Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
---
Built for arm64 with W=1 and loaded the full driver in QEMU using
a mock I2C adapter and software-generated interrupts. With an initial
status of zero, the original driver delivered no events. With the high
flag initially set, every interrupt produced a rising event. With the
fix, userspace received rising and falling events for high and low
flags respectively on both emulated VEML6030 and VEML6035 devices.
The emulated VEML7700 also probed without an event interface.

No physical hardware was tested. Each IRQ was injected separately.
The test does not establish whether reading ALS_INT clears flags on
silicon or whether an asserted interrupt line retriggers the handler.

A regmap debugfs register dump now reads ALS_INT from the bus. Can
anyone with hardware confirm whether this consumes a pending event
and whether ALS_INT should also be marked precious?

 drivers/iio/light/veml6030.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/light/veml6030.c b/drivers/iio/light/veml6030.c
index ec9c127e7..e508b6a00 100644
--- a/drivers/iio/light/veml6030.c
+++ b/drivers/iio/light/veml6030.c
@@ -370,7 +370,7 @@ static const struct regmap_access_table veml6030_writable_table = {
 };
 
 static const struct regmap_range veml6030_volatile_ranges[] = {
-	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_WH_DATA),
+	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_ALS_INT),
 };
 
 static const struct regmap_access_table veml6030_volatile_table = {

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
