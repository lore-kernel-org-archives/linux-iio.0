Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455680;
	b=AupMK6PuB5/lR9B2Aui2LTVc8ioyw7qBa3RBIxPKRo6XOaDCu9w1eVq/tvF4bqs4ITVM
	 afWzQw1NC4n42axC8QwQ+9E1KZ+Drlub3LTgYprz+lVaO+dUH3qfdIaQyxo9SOA6rUhxm
	 gk4LG938p9EPR3lL15FBbwnrWFVFsoH9pN2/fm9JdiyWAWhWP7lEEwVGGgMS28LYnygcs
	 d3SM/W1QmfO5O+g42Z8LBfA9VrwlLOvVqmnyNdUWl+YwvNTpDS4W6byXjjDoj4IXlDFPm
	 syB3wsN9SDBBh9kvUzLwfrmaM0qzRGdfg1H4I9c8vS2RbUdeg3I8LyTyrBJLlxTeC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lipkxiypaKYqy+3YNnjUrpGCn+w1+2ny7Jr0mXzsUBQ=;
	b=QfqPevHmatIWwIlEWhZBY7GxDOV9eDcuT3Pe17b+gu5hvnESjf3wlAtRFXuOBGdSheQT
	 sClZlszA8fKV7sBsKJktV4lVac/jKFZs7jC/8eYEE9fCpDdvWzEbc/2rGKx7qpDbH2lyR
	 DvuW+NJ2CUT80h0g1dXwMAgzaWsRFJIXO+S9ZZRyM+X24SEy8LTg5NpeNv/+OSJ0h24qm
	 i3CAviomcMx3ueZN89R2dMSZzcK7FlD+A8SmWN91Q2yn0wv4LgviVVB8gHLUa++/ySKY8
	 DN5ra04Uo/vma8dTX/z5XK2WhlKyKvx7gkdcuIzx8mUVMJbFScUHGYteh977wfJRZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fa311Hv5;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3136E606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3136E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fa311Hv5
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c71feeeaso2170676eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455679; x=1797060479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lipkxiypaKYqy+3YNnjUrpGCn+w1+2ny7Jr0mXzsUBQ=;
        b=fa311Hv5b/mYwAI4hOfKOgBwoDv4cgoXI33eqJsXij78hdx6O5uWUPyZ3/OmDYEVVY
         FNNkYmOzMuezkeiT3EYVOLcOCk4X9VvzmBd4StvYsiNM6BUBBT7lLajCtQCTufccmz76
         OspiQT9PuJklb2vPrMW89oNmjAPRmvzuljCHKqqPL8gSg+EmsN1M/aHJHpqwprML98gi
         rMW8ow+obEZ1ua1s7bP41kHIeZeRajyU+2Y5ywIZ5zrhLlhamrVc4lCVuKAguPapqYY1
         ArB7Pp+EivVVKAmkFwWSHNt0RVWqbl8gVjMJtKIeJaPEcezqQRDiRFx3ymw7P6y7EOKa
         MexA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455679; x=1797060479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lipkxiypaKYqy+3YNnjUrpGCn+w1+2ny7Jr0mXzsUBQ=;
        b=KAYs8NP2IDt8LDAb4186EVQibWDDaMVT7fjZj12sCwlloltXzBbLgYsO7lHLIkl/jG
         cjsp5Cvg/5oULWh4mE6d5vkBwF+R1xYwHu36OUP4xxc4bvZb+fLjwaCTjJvbKpM38Xml
         ap+wzptRXf7UBxUn3qxL8ffJEndsYtqKc4B2ftz8m+RNzXmkcs4JVvH5/Kc9XZvVp1Tr
         ku/oFc3EPRqYIpp3umcVXo4X5KUmYP3Y7egJMp4XW4v6wvjPWfKsKmKBPOaK+vHaS7Ml
         2rH3tcE0LcvDkY9kxMX2N2A8jH920zwll+nxG/VD9Tq9Tgxl8BJkKTNVBWai4K7g9ttc
         Rrsg==
X-Forwarded-Encrypted: i=1; AL+hErH5TyA0JJi7wzz81+zraEzWCf8awErBNrBupCTuavksmyXSjXBDQq0RJ2ny0a2sXQJbYH6YWwT6iUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxHjmOLp7kkyRkALSwh35uSstBJXLNRc6ooxi2KpxViXmVO9x/
	g832dMwFl65M2vxiPoydLSNOM1P8IhQGUkgKxdudVDu1w5YNbxEvNHZy
X-Gm-Gg: AZFdTZf9wkxxSJ/a6udZ1bYAV2YOz7Uk06SB66gcnZmyj+0HM+3rYLCB0Ll8+ysgaTU
	ojxvkz5LSRj1Kvq7iRtIGnYV5r5I5VGDJOX4ARQJFS4pi5hM57bKqDljh8zvJdWUCH7aK/baAvk
	0onu4AxS1Z3soFOQ/Eik34k45Ra0e1DKK1gmJ9nOLFpuSW8HJXH6486bAKCJ2yIzYcg11haElnt
	TOsri6nR31TU9UG6CplBVo74OLPJAehg/Tlm1behnuWeRsGZ2ERE2o5B4VswCxCkWKD7A7GEHcH
	vv9W9/h18dR8C7S3hiOXtpFrXUHdUSj18VUMmBUtcEd/9JTzpQOrCzz8JggreH1OEUkA1FNTUSt
	HsAPSsN7rXY90nCX39p07kGEMJWVlEsyOuJWthbvAT1ZNSVR2BTEBmJwEPitCfvzRMD+PyXnG25
	v1YSdcgXHLHrT7mRJSlJffhtHfAiSdwg/jilAe3ck2vIWQIsuQ0K73c6BhwIe1fSyoaKIVNTVHQ
	ZvgC6+wsI32znr4FyM3Kmyx0KqE7YwZrQOieYbM+gfdMcY2JXTqgzk63gY7uiJgE66tydhMQ7Pc
	c62Yv8FEAlfMeuHFa/QRrNvdAy1eiecxC/VyZZc9pPSvfrFrXaDGcYeJVNLldcDqDGUuWVM=
X-Received: by 2002:a05:693c:2113:b0:386:a193:9afa with SMTP id 5a478bee46e88-387521540f3mr4099077eec.11.1796455679321;
        Fri, 04 Dec 2026 23:27:59 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:58 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v2 3/7] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Sat,  5 Dec 2026 12:57:23 +0530
Message-ID: <20261205072727.72026-4-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

Writing 1023 to out_altvoltage0_settling_cycles reads back 1023, but
the chip uses 1020. The cycle count in the register is 9 bits, so the
driver programs 255 with the x4 multiplier. Odd values from 513 to
1021 read back 1 too high. Values from 1023 to 2044 that are not a
multiple of 4 read back up to 3 too high.

ad5933_store() saves the value in st->settling_cycles before it
divides it by 2 or 4 for the register. ad5933_show() then returns the
saved value, not the count the chip uses. The ABI says the attribute
is the number of cycles before the ADC starts a conversion.

The 511 and 1022 limits follow from the register layout in Table 13 of
the datasheet. The count is 9 bits, so it holds up to 511, and 1022
(511 * 2) is the most the x2 multiplier gives before the driver
switches to x4.

Save the value rounded down to a multiple of 2 or 4, which is the
count the chip uses.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: say in the message where 511 and 1022 come from. The code is
    unchanged. The casts and the plain numbers are handled in patches 6 and
    7, after the fixes.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    this checks the register value with i2cget but not the real settling
    time.
    
    Before: 1023 reads back 1023, but 0x8A/0x8B hold 0x06FF, which is
    255 x 4 = 1020. A write of 513 reads back 513, but the chip uses 512.
    
    After: 1023 reads back 1020, and 513 reads back 512. 1022 and 2044 read
    back the same as before.
    
    I also wrote every value from 0 to 65535. Before, 1021 of them read
    back a count that does not match 0x8A/0x8B. After, all of them match.
    The values in 0x8A/0x8B are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index f675b52eecc4..f92dbcaaf034 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -414,13 +414,17 @@ static ssize_t ad5933_store(struct device *dev,
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
 		val = clamp(val, (u16)0, (u16)0x7FC);
-		st->settling_cycles = val;
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022)
+		if (val > 1022) {
+			st->settling_cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
-		else if (val > 511)
+		} else if (val > 511) {
+			st->settling_cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
+		} else {
+			st->settling_cycles = val;
+		}
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
-- 
2.56.1

