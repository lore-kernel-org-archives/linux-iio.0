Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774201;
	b=te2IueHVYsvzpNNT3K08+Mkr7anegOp5O1M88QL2wOu3xaQ17t3OenpQewz82/cvEQU3
	 nzAbuZjfOq2U6e/2bb29/n6A4D8/SSximSTNOVyST44wG5jB+helZFvqPJgya4mIbxvRc
	 xYX7uHPwFttjKj3YQnJC7vJh4cFKxWB/HmT716b7P9BZImcKffpPvQLrmmjOSO9rV9VWg
	 C7eLDxmIiQR5k2JS5ARouZEa6+Hotwa9U1nW/bwmYyLNJZR+CcmwDv9A4mU8lRTYcT1Ed
	 g8NxSTbBIhUe2X3qK3bUATuqlhJx3e7MzV0IWDflmi3PndMxZNya/2iyZZk/FFzSQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9ZpRt0EDYjGUECCx1Or/XrA0a610ibknjxGGcvEFZE0=;
	b=Jv7UykPEu/F0WPu8CQHu2rFMxoH+85n9B3np8MChmxeDDYNasFxRMSLW0qyQI0tpRjsq
	 XB9HI8Lr0I0YWbLPjMGu64gZ3CNeLqhIz8zZ1WqG0X3aZIbOyh/P7uXOTTPxBaJtQbN3U
	 xiSFCZf+pQVVj2AAJ6qmlB250S9Lta3DlxNLMdvGCojCDa+lOFCuqqk1FJRMoVTqrsC32
	 JB+W9G84qb2D7OujtLDe+uExjStVDMTTMZ//hpKrAzWK38XGy7jkNKTQkLCckk7bWEjnc
	 TcfnYSdN9GACDOkns/NCU73a90z9ZSR4gJl9sz6/ogz/HvKQpuZwjn5f2PHxXKE+1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKAkcZt+;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1B2606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 23:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKAkcZt+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so665236eec.1
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 15:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774200; x=1797379000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ZpRt0EDYjGUECCx1Or/XrA0a610ibknjxGGcvEFZE0=;
        b=RKAkcZt+VHKsQLKHrtjiuZmF/W11i7ETTa+o7hp7KRla3OiaGXAEo9cpBImoctsTw5
         GURgWppwIePm6V7sA7hO74I7OZnXIXM/zosdD5YzELAq5xDXodfiChznjYKRZiQdeCkQ
         HueMtBG2QVx0+ABl5dBhBpscG0U0D1tWImh8++CQlj4qaZudqhcux9C+D0W/3wArwkQc
         2MsVGPVram3lwqqtLHRDkXtbUkdflpFSSYpzIrAT+e1d7D3G5Me+seyzldxcu2IhplJk
         5o81JHnKV+0k3bbsIVSTCU4zSo2aG1IS7QUb2z9pNxpe2eip1WXfUgEITUzRt5j6yDc6
         J8Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774200; x=1797379000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZpRt0EDYjGUECCx1Or/XrA0a610ibknjxGGcvEFZE0=;
        b=iJf8FY2JN4oLejQZ7gNPblxATfBLa0liECeodTT5UDXFer88PSM3vb6ineaQFK5A1b
         GvxkwwSSH7xDSDNkjRt/cuKJZZ85vmPJGWbgrYw2EhKebWq1l1kB+fDOzYNQFPaudlZj
         FruDzj+bdpTVdSFuetzi5HXO+ydqOZtL4CyYMaVJItY3iLNCoWWFaTalaxOM8YJJcQhj
         lSkejJqWoFRQTfL5oL6Vs638TiSp88ohqMcZ9IJzkTw16q29kuZtJKRbGYuhtHqYE65z
         P1zLZ077CD+2YQOWucuYDXa2oPHBz2wPZYAiqn6Q0q6012vOEMle3yK0sVjrCUdeeVY4
         nKaw==
X-Gm-Message-State: AB4q+uHYV0p0vSfPpxWSkqshIf3oxEWvRgj0vHf014ixQGBXaUdyjqRc
	vVQRlUQfNfH/llXsZYjLjTo5xIvlI/hqtl76tjmocRCY2WsK5V7OneQ+
X-Gm-Gg: AZFdTZdD7erjqzkFgeTsURhZ+oDYkJVl0ghWhJHtyVTJ3ECTuZngyndThZOgbzdu1gP
	bs/dt6cNaT9GJ/S4ax4RY41ZU3724LVlT5+sU696ybME+ImYv6Gbf+sDbIBnfFixwqX3IUQ2lVa
	FE53RTRrKUccBmZG5VrSZEwnVrUahrm+JFgWFRT4IIT4LDGzdxW1tLZDM4jRmKiS3cUCTruMLwT
	HXJqFSz0SDP5izMcF8FnbwoKPA9uXGvwKsoxxse8DaAvkI66/gavvtpVHpNIu2qHP5fZeNj8g8E
	t4Z7rKmwySAQF6tVz2bjDyea4zEe/coo48ruCgPluMzYOT0bRSvICBEDtEB2qyEETFf6M0y/wxn
	2EnRAVuPLzZkLGr8eV6lotfggBzvf68QMECrA5ilVfxc7ZJ5F69alZoPhL/LE1h/Bpw8O6smKLO
	FXOwipfyHv5UDK+nTKK4WYw7qgLxy8+hnwivUNvVYv7RcEtZRA63aj1uIGAF0n1rrImekQ3tQG6
	ktSqK4ZnCyyklyyuJ80w/W7/odSXOq8vTS3ru4MUobjCaD8auE1R5qJCKtjqlAd/d1fwkQs725C
	RsJoJuzRN6qw+SIJaT5tCX+lMKZ3Ut2YGBxlJrMayHJc0DT3bJ2CMvx0GmV9L2lG8JovD7SSGoQ
	WGSHKO0Eit9aofIaJRkGKgbvl3lLe9CPtPkVt4R2SwH6dzc4D+HI=
X-Received: by 2002:a05:7301:fc86:b0:387:30df:333 with SMTP id 5a478bee46e88-389bc4fc88fmr944983eec.11.1796774199907;
        Tue, 08 Dec 2026 15:56:39 -0800 (PST)
Received: from andreesc ([2804:7f0:77c0:883:1fdc:70b9:f224:7e0c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm1383794eec.19.2026.12.08.15.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:56:39 -0800 (PST)
From: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
To: Matteo Martelli <matteomartelli3@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Victor Duicu <victor.duicu@microchip.com>,
	Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
Subject: [PATCH v2] iio: adc: pac1921: Reject negative fractional shunt resistance
Date: Tue,  8 Dec 2026 20:55:50 -0300
Message-ID: <20261208235550.58780-1-andrescgoncalves@gmail.com>
X-Mailer: git-send-email 2.56.1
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

pac1921_write_shunt_resistor() already rejects values with a negative
integer part. It still accepts values with a zero integer part and a
negative fractional part, such as -0.120 ohms. This results in
negative current and power scales.

The scale calculation (pac1921_calc_scale()) uses the shunt resistance
in micro-ohms as an int divisor, so the value must be greater than zero
and fit in an int. Compute it as an s64 and reject non-positive values
and values above INT_MAX before storing it.

Tested in x86_64 QEMU with i2c-stub. Verified that negative values
and zero are rejected, that 2147.483647 ohms is accepted, and that
2147.483648 ohms is rejected without changing the shunt or scales.

Fixes: 9fdf1d033316 ("iio: adc: pac1921: Add ACPI support to Microchip pac1921")
Signed-off-by: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
---
Changes in v2:
- Compute the full shunt resistance as an s64 before checking its range.
- Explain why the shunt resistance must fit in an int.
- Test the upper boundary in QEMU with i2c-stub.

I used an AI coding assistant to help identify the issue.
I reviewed and tested the fix myself.

v1: https://lore.kernel.org/r/20261206215639.104032-1-andrescgoncalves@gmail.com/

 drivers/iio/adc/pac1921.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/adc/pac1921.c b/drivers/iio/adc/pac1921.c
index 730416ba147b..b00dbf7f2392 100644
--- a/drivers/iio/adc/pac1921.c
+++ b/drivers/iio/adc/pac1921.c
@@ -792,7 +792,7 @@ static ssize_t pac1921_write_shunt_resistor(struct iio_dev *indio_dev,
 					    const char *buf, size_t len)
 {
 	struct pac1921_priv *priv = iio_priv(indio_dev);
-	u32 rshunt_uohm;
+	s64 rshunt_uohm;
 	int val, val_fract;
 	int ret;
 
@@ -803,16 +803,11 @@ static ssize_t pac1921_write_shunt_resistor(struct iio_dev *indio_dev,
 	if (ret)
 		return ret;
 
-	/*
-	 * This check validates the shunt is not zero and does not surpass
-	 * INT_MAX. The check is done before calculating in order to avoid
-	 * val * MICRO overflowing.
-	 */
-	if ((!val && !val_fract) || val > INT_MAX / MICRO ||
-	    (val == INT_MAX / MICRO && val_fract > INT_MAX % MICRO))
-		return -EINVAL;
+	rshunt_uohm = (s64)val * (s64)MICRO + val_fract;
 
-	rshunt_uohm = val * MICRO + val_fract;
+	/* The scale calculation uses the shunt resistance as an int divisor. */
+	if (rshunt_uohm <= 0 || rshunt_uohm > INT_MAX)
+		return -EINVAL;
 
 	guard(mutex)(&priv->lock);
 

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.56.1

