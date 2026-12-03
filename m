Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317021;
	b=1lAjFf8TRFfX6HOhip4dIqYJk5Nlk5e2nV5V9WDBWG0ptcA/AclWiQdkzSp0lS6iQCLY
	 tKEcMMYmbufnIEbGT1XeE7/5WDTX9CyHaHp6kv9iIQRnNUfoWDbaaToQ2RhYymr7P4AhT
	 0VwIZeqAo5JdSiE91/Yw1EKTiTBvdSVTHjj2eFewaclof507+UhGLRHDwNsh/cUeO5b6S
	 qgqElAvUg4wyJAGZoowUOVJQJt6Lk6CrzyauhAttyM9onK0VE+QH1vSZXP6uO8OTZ0JNB
	 5r1yQHazYANBKRbFhs/3l0ejJGCgn1l/dG7T9M3kzifzD9ESIwlzU8i2Z+qxdIE4S6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
	b=mkN7IFBPNkL1SIF896DpurQhCWSAh4d/BsM17UoUkJKPP0VsewGBv33BtYaWwlSbCg2z
	 FcETtRwGDsZ75m5b/SJMQRTlTh+lwYgEZ5fPjkvlIhrI4xfYaZmsHxW5bigRrUJOoDg84
	 dZxZAMQ7hJb80k6hVzg7Hai3IyiMJf3Lge+N7lp4k1DwA9hiY8aR6sBVvIysZrZwCBy6V
	 CIxiAH/Vs/OkqhnANYoExGvN7/JOhelKiT3MoBOb5+/bz62MRw3BFLth+MMR2Ldcx6nbS
	 fMIEItHPLfmcGwIgnbBhrlTE/ZvIHC7t10kzvz+pfCbHmriNW7CWjzrYq2brK3I7wWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BMljSb1m;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26986606A691
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26986606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BMljSb1m
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso82709055e9.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317019; x=1796921819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
        b=BMljSb1mGmY9m8bl17iloTW0J+x5TgPR4kG4JTJU9Prgb40eQ+DOFTkvGiwyPrgjgT
         5xUqXBSAS8ulcYIDbXnx30RcVVbj4AuJcrQSSJlit1lby5eoaAoD1ZMlARO1hcrUlIId
         5MoH3bPMo1slc6FsS19QxoYyFDCOir6fjmU10Jxa/QrgEioeXnXbh10LzOf17+1mNvYn
         AtaPOc/KEi6GSkSV7N3ZRCmzRDVbIH9Kxa6iHUFh9jaidEOPH1tie/Y7ltnrpkZfmPph
         UXTXzJ6GRTOhdJZcar8zcCx1VWbLBJEK0Z1s6BGWsgfbLIN+3hLIww1JirwRP2YLZycf
         EIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317019; x=1796921819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
        b=pPC4lRGp3UA9zEVr29E1Xm/Ua42EWN5m7nq7YY9doCLN/SiDFpd//u+jadWhK5h1YW
         PsFlqxvzeeupSfGLzIz+micLlEGBysW8gOVwawx6QR6LG3OjXwzNNTHeqvZyoFHelBAa
         l8jZA+QziWqifNSR26PBMzw3lTfZamX2uuqiPT8e5Mg/u/jnv2+82BZlIZ1S412kmTLr
         K+4OsCsQwusE0JAkUVvIeEkC8dlhmX/OyBqCBlPyjkV6wPN00BFO4yBTGPSoZ6zFxuQX
         iFUXBObZZwVQNOnMyZ5n6nlpheZBeBhGSkq+wc5s1Mrk9QuLxY0QpHa2RdtkJ3NZTn6I
         atVg==
X-Forwarded-Encrypted: i=1; AL+hErEE9PiFyrSKp6umeZvv3/9nIuFkUhk5XM4KdDraQ1/HfQWpVxGcB+wV/wkOEXKMWHFpdxj96Qa31Gw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A8cp5MLkz94mP8FCrqhuATI4N76xDJyGZXhwZfj3CtD9l94Go
	bLhbVb4bNdAa2Rs6WqGzdF9K+EbUwqoAFq+tS7r32hB9krQuzLZBXx1Xb6aTls3C1j4=
X-Gm-Gg: AZFdTZc66kIL9Y1NLN+tHbkk+0Prvg91BOlslh1rTLij8/8kASX4a0iuSvz4Wqwx92+
	c7m7ea5licmTrAPjLRU3d0PsepN+l09ftRn9zMwsBopyi3QIrgFeTR0zcDoeLBrJgTteW0GRYHA
	Oe6YezA6FN35GHhxW5fw8Y+fzck5M6KRCKYRdCOhBeeO2O0DX9V73y7hAyc6PmQ/ffPMTlOIwvU
	bPEjxvY3GL7QiSEIDwXGvcgkyHMirbeJur+4aBl/zvPeFmc2OPyXSESwmKk+Mv+2TLnAJCX01gY
	p2YgE1+OApr/x6x6fgoYZ88UH8K4qhxw8rViYP/GBz/By9weNJihmWmQAvi/1psxzSEITzRMKky
	ZsXRLfCdZEc87//dM3EBqjbb/8ZJiHcJE92IxaBVSYhU4Sb3NjWgea1wCrjabS5hQc1YGB8EYtu
	Ame3enjVhOsACeyp/eYJ742IcxqutHHNkkFoxBTJFjN96X0Woa4AEeOLmfjBEcKBh3kg5Qr6i0j
	NPHxV1Z4L5FNfgSOs1O6w9FyYKNqxGnI0P3dQh65cTq5r9jLMrV2s2qzk35aiPaNf98kirhYNfg
	W51eQQfmwYYOrAZQTGOAhZ0jGLfG1acPBEDCBf4SR7BuAfRvq8+ahNk6iYRwiTdDHrBYR9k+NNh
	vu7jajTGLs831lFua0bEQJtwjUoUu5wsn
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bb88800134mr857006785e9.11.1796317019556;
        Thu, 03 Dec 2026 08:56:59 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:59 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/4] iio: magnetometer: mmc5633: Enable the VDD supply
Date: Thu,  3 Dec 2026 17:56:53 +0100
Message-ID: <20261203165654.54866-4-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

Boards may switch the supply of the sensor, so get and enable it before
initialising the chip, and wait the 5 ms both parts need after VDD is
valid before they can be operated.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 8142ba741ddc..08bebc8eb5f6 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -27,6 +27,7 @@
 #include <linux/mutex.h>
 #include <linux/pm.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/time.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
@@ -70,6 +71,13 @@
  * - MMC5633NJL datasheet (Rev. A, page 23)
  */
 #define MMC5633_WAIT_SET_RESET_US	(1 * USEC_PER_MSEC)
+/*
+ * tOp, time to operate the device after VDD is valid, per
+ * Operating Timing Diagram section in
+ * - MMC5603NJ datasheet (Rev. B, page 15)
+ * - MMC5633NJL datasheet (Rev. A, page 23)
+ */
+#define MMC5633_POWER_ON_US		(5 * USEC_PER_MSEC)
 
 #define MMC5633_HDR_CTRL0_MEAS_M	0x01
 #define MMC5633_HDR_CTRL0_MEAS_T	0x03
@@ -474,6 +482,12 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable VDD regulator\n");
+
+	fsleep(MMC5633_POWER_ON_US);
+
 	indio_dev->info = &mmc5633_info;
 	indio_dev->name = name;
 	indio_dev->channels = mmc5633_channels;
-- 
2.45.2

