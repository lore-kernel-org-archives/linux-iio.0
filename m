Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932525;
	b=MOmL50ObprAQ8GLHW3LMbBnylci6mGn5EBW79iEYe+VxmBGx4j6prDDo/XjlAc8jhZ+x
	 SGs8UMsfu6HbXf+Pd3Iq/HlhhIsEC0MKhjaOjaaXX++h8ZKRWCJp+mLVww16khPmPikr+
	 B3bIQCjs1OsE5nDQYmRlZ0kBI7nZ8YCjr3SWT7V1tKqi5r6MzEyd18NnxdWkEJzaLifbR
	 Qq+4eTLvWgDpFJsMOBuIQ2lCUpGa7Q1Qb908LrzwdS6Ix2xYH4PvlghfvrevThzoK7ALa
	 TdG/1bOUH7ksZZfOKPkhJkinr/QzmcJyiJqMzoZh0rJAArqMnLmiCKCW95pt/0c9mhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
	b=wxxIKw9pa0w8WK7fyRcsqms2PAxH9M6iGJ4RmbSJ281tKS/5mWXhNTZ8yDxrC4r5P80G
	 1hctOmUCJwAHpTKNrpWm59cleNIyRR/XBMYzeiNsDWhw1R8DAx892Dr3IFrvWEPhlHxDZ
	 e9uXWQ93CJF/aNks3aXexzFyltl9DInZJmXKQvGxa8DorxEyhjF63D2QiO5hFTPV4r5IB
	 zUWAM9DreJ76xDLo32Ak4NZyWOPM2GO5iq0vk4GkMKbr6/vw1O5mPn9i9QymI9SB+pTb0
	 Rd5RzNFzcZokb7wbKiYkpzrLmNKmZIy2HrUa5ryzvvKcBUf5XB/iKNkQm4RuOvqg9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ioE7F6/k";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ABA606A336
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 09:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9ABA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioE7F6/k
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5619955e9.2
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 01:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932523; x=1798537323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
        b=ioE7F6/k+NwMpVvGOaka51Mv2DdXMkMAtYmJhIwQuIqzB77w6RjU/frQZok0ZpXjJc
         BtoN6+WXrjLqdiLVKLZlWmQTIqIkSBujlbWtUfcLJ9sJOwlULkNkZ1UGULsdaNDAhNtC
         z3+q9nbzMftQjHeo93iyrXt9NG4Var6AjgJGGWBaU+lmD3XEKjR9PNoSMr7K3QSMiX+g
         RFeY7wewD0HXwIaeZr7a917F8MC0gRDQQn3clWY1H0eWplgjiwpu/QwlLs/NT5Nx/I+k
         8zbX7eeYMvz5UHKApMlacW6T/f1z9WOvV1n9IzKdY7cn9d1uAfrUeAWcmMCeM/H10S+n
         f5ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932523; x=1798537323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZHyGsNu40Y/on/HwP/G7jjrn2a0N/nzbCNVgyEWAn8=;
        b=ZF+c3yU0dSZPX6uOz4qJRdhvRfehi0h/qYJ+edCUwpTkBlWeFyC2G4v3L3P+q41VlP
         MFHXjQeDMfoIHNj5veU5MVX2aHskgTftnuWP+GoZoSmgiDLgGDRVZMwW1koEdINUkrVe
         RsUWO6bMTZkSo8pTcdZjE8RxIKExx09BkmBgWJsAX2UUm/qiitprxaJQDP/GRqGbP7c+
         0RfZJraNwY+8Nxu+DmgONSxtYQsJmZnJw3nGscuTUip/gl2WzgXUMXpE/FAG/MOpQis8
         12qzvAEq7/GkyHIkjLRlrvGFImknro8bISgCkOH9RkPghQSsOW9FrvauqgdWNbku/C/T
         WLng==
X-Forwarded-Encrypted: i=1; AL+hErFSoJasDJkZLHONn8lCBqUNjFpk/gCdBmKHIH7HFBg5xj21Bj0oX72BROUMSwJmA5hsw6+KzeADFeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9VY+XgQhL9fn26LjCEwx3QJu2tNRk0qJNmZXI59PrBSBKxiz9
	YnjEOtdxiMR5NHRksVNGuOza/9Ts0WSWLuKfL/+lYtA23cfNhnTCmZYp
X-Gm-Gg: AZFdTZeLmN/iHFcxbFFLflc1yfbxXkS7JS768ZXfV4UNDuxKiyVbyaLoka3rlvGbMrM
	Pcqp22+0IqOBKG2qWoI3dfFMcIQUrpGch0BEkQlv4O48nmLbc/MbTrtg2h82Bz3MeSqhiXZTXs9
	3LUpqVcOsSBrWXsc8qLkuGlPmVZ0wvXp7i3Dw4TzZ4I7MaM8HE8snWUQIYsOB/THsB1JK+PM4U9
	ahubVV/R+xhJTWbHjfGP6yE4MiNpwkWHRb/diG+X74YtNT80leohUX/MQAqC9KWlBp6SGHlE46u
	DJJqRUPTXPSg9e6vx9Hl4A7JoFuwJ2lYkHvBEP8Q5d9FdAPLDGCZytRdEwruaWHyMegcVqfVG52
	HYY6/WY3iX4r4OIhUsGXjECHDRRbhvVxHplT+HJ6/K9h50zCjtYergdbST7FTx53L5zMix+Lu+I
	ouEsHHua1+V7B7WX6umD/Re6gJbcJRxs94PI+R85kZNeEvXi3BTUE0H7vYAQ2kQa0IkiTfUCN5C
	22NUkIM9X0i0nTHHebSYhfN2G6asjDQVqHOx9yBSYdikf2TE5CZ0azJMS5+mCqpxGfjXIkKhvm+
	UV2RiDpmCmOL3SCCea6dgPDtKE9cfktQw18S07lazg==
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr28439935e9.30.1797932523103;
        Tue, 22 Dec 2026 01:42:03 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:42:02 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] HID: hid-sensor-hub: Fix the values of the unit constants
Date: Tue, 22 Dec 2026 10:41:23 +0100
Message-ID: <20261222094123.30757-4-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222094123.30757-1-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HID_USAGE_SENSOR_UNITS_* constants are compared with the Unit item of
the report descriptor, which hid-core reads as little endian. All 18
multi-byte constants where byte order matters are backwards. It looks
like the bytes were copied from table 16 of HUTRR39b in the order they
appear in the descriptor. For example, Pascal is listed as 66 f1 e1, so
the value is 0xe1f1 and not 0xf1e1.

Lux and degrees/s are also wrong, but swapping the bytes doesn't explain
those two. They are defined as 0x01 and 0x15, while HUTRR39b gives
0x010000e1 and 0xf014. The old values may come from the list of unit
usages, where lux is 0x0941 and degrees/s is 0x0955.

A sensor that declares one of these units as described in HUTRR39b
doesn't match any entry in unit_conversion[], so
hid_sensor_format_scale() falls back to a scale of 1 without converting
the unit or applying the Unit Exponent. This includes the ambient light,
gyrometer and compass examples in HUTRR39b, which use lux, degrees/s and
Gauss. Sensors that leave out the unit are not affected.

Use the values from HUTRR39b.

I ran into this on a MacBookPro16,1 with a T2 chip. Its ambient light
sensor (USB 05ac:8262) declares lux with an exponent of -3. A raw reading
of 43741 was exposed with a scale of 1, which gives 43741 lux indoors.
With this patch the scale is 0.001 and the same reading gives 43.741 lux.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Link: https://usb.org/sites/default/files/hutrr39b_0.pdf#page=67
Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
 include/linux/hid-sensor-ids.h | 40 +++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/include/linux/hid-sensor-ids.h b/include/linux/hid-sensor-ids.h
index 8a03d96..26fbed8 100644
--- a/include/linux/hid-sensor-ids.h
+++ b/include/linux/hid-sensor-ids.h
@@ -105,33 +105,33 @@
 
 /* Units */
 #define HID_USAGE_SENSOR_UNITS_NOT_SPECIFIED			0x00
-#define HID_USAGE_SENSOR_UNITS_LUX				0x01
-#define HID_USAGE_SENSOR_UNITS_KELVIN				0x01000100
-#define HID_USAGE_SENSOR_UNITS_FAHRENHEIT			0x03000100
-#define HID_USAGE_SENSOR_UNITS_PASCAL				0xF1E1
-#define HID_USAGE_SENSOR_UNITS_NEWTON				0x11E1
-#define HID_USAGE_SENSOR_UNITS_METERS_PER_SECOND		0x11F0
-#define HID_USAGE_SENSOR_UNITS_METERS_PER_SEC_SQRD		0x11E0
-#define HID_USAGE_SENSOR_UNITS_FARAD				0xE14F2000
-#define HID_USAGE_SENSOR_UNITS_AMPERE				0x01001000
-#define HID_USAGE_SENSOR_UNITS_WATT				0x21d1
-#define HID_USAGE_SENSOR_UNITS_HENRY				0x21E1E000
-#define HID_USAGE_SENSOR_UNITS_OHM				0x21D1E000
-#define HID_USAGE_SENSOR_UNITS_VOLT				0x21D1F000
-#define HID_USAGE_SENSOR_UNITS_HERTZ				0x01F0
-#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SEC_SQRD		0x14E0
+#define HID_USAGE_SENSOR_UNITS_LUX				0x010000E1
+#define HID_USAGE_SENSOR_UNITS_KELVIN				0x00010001
+#define HID_USAGE_SENSOR_UNITS_FAHRENHEIT			0x00010003
+#define HID_USAGE_SENSOR_UNITS_PASCAL				0xE1F1
+#define HID_USAGE_SENSOR_UNITS_NEWTON				0xE111
+#define HID_USAGE_SENSOR_UNITS_METERS_PER_SECOND		0xF011
+#define HID_USAGE_SENSOR_UNITS_METERS_PER_SEC_SQRD		0xE011
+#define HID_USAGE_SENSOR_UNITS_FARAD				0x00204FE1
+#define HID_USAGE_SENSOR_UNITS_AMPERE				0x00100001
+#define HID_USAGE_SENSOR_UNITS_WATT				0xD121
+#define HID_USAGE_SENSOR_UNITS_HENRY				0x00E0E121
+#define HID_USAGE_SENSOR_UNITS_OHM				0x00E0D121
+#define HID_USAGE_SENSOR_UNITS_VOLT				0x00F0D121
+#define HID_USAGE_SENSOR_UNITS_HERTZ				0xF001
+#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SEC_SQRD		0xE014
 #define HID_USAGE_SENSOR_UNITS_RADIANS				0x12
-#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SECOND		0x12F0
-#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SEC_SQRD		0x12E0
-#define HID_USAGE_SENSOR_UNITS_SECOND				0x0110
-#define HID_USAGE_SENSOR_UNITS_GAUSS				0x01E1F000
+#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SECOND		0xF012
+#define HID_USAGE_SENSOR_UNITS_RADIANS_PER_SEC_SQRD		0xE012
+#define HID_USAGE_SENSOR_UNITS_SECOND				0x1001
+#define HID_USAGE_SENSOR_UNITS_GAUSS				0x00F0E101
 #define HID_USAGE_SENSOR_UNITS_GRAM				0x0101
 #define HID_USAGE_SENSOR_UNITS_CENTIMETER			0x11
 #define HID_USAGE_SENSOR_UNITS_G				0x1A
 #define HID_USAGE_SENSOR_UNITS_MILLISECOND			0x19
 #define HID_USAGE_SENSOR_UNITS_PERCENT				0x17
 #define HID_USAGE_SENSOR_UNITS_DEGREES				0x14
-#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SECOND		0x15
+#define HID_USAGE_SENSOR_UNITS_DEGREES_PER_SECOND		0xF014
 
 /* Common selectors */
 #define HID_USAGE_SENSOR_PROP_DESC				0x200300
-- 
2.56.1

