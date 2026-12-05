Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455700;
	b=ZA+65cVkKqZQGmrJY8elacjzOMJpwA3PoRwdMM2J+Wdw7eRLmKUcMPpGcFoJxUndaZjE
	 VXJUPKGSy0MVFByyhNvxpYdrNO9UcziS7+1sMjyfcIqYuCBzh7U4J4KtbZ7JENMJVQKGh
	 48AupdW8x47aoRpm+bVxkD8LlB7WHQs+GegpZE5ERBJGUBzVoaD7QLD6I3exHBgNMJZ9I
	 xxR0OXvq0Ceh0aTUqQIWx5dp9+9Me/8vwl1w1zAlkK8TRqioGohDua7gnkNoTZhjKHSbh
	 qp1hQEP0gJUXbTWcn0iRazx4oqJQVdMfV5Iw8ejX2G9T4S60QjE/5Q8IaV2kX6rniSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5n9+v6j4/cnJLiAmRReb3TYynX3CkInUOqIeMUIVNfY=;
	b=S9yT5cxMUawAvX4UmV0sYxD6383/DblB1lpwCwc60O2s6bfYKVemYkryaQmYJPtcQavR
	 nWH8cpWJ4apu5c1Fc5ddpOjLAWdvC3XaWrmqDdEtksOFjNWW7zfBWSvV0CENe63HuCAKr
	 xjNtTe0n6ZZPA5mZ6gugfj+tAObNv7ck9ld2MzIpy3+hBGgindQzAFf6aNYCmdSoDPfbQ
	 9zajq3N6J/YfgV3+hEoSssCig2A3fx2f4wcbRgkQhjhk+RSxjz+odmaq+HpeUytIJlPfv
	 4dHtBNlyQIbA5m+jiArbZ6EWig65oBevcEUsGodzjvj+5PvySx8be2cV3rxL8qsrrNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YgGEmu06;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05162606A33D
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05162606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YgGEmu06
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so3019879eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455699; x=1797060499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5n9+v6j4/cnJLiAmRReb3TYynX3CkInUOqIeMUIVNfY=;
        b=YgGEmu06Vt0YJSmyGNTEZfnZfcBDr/lfHdD1NI/i8ih4vC0rFK22M+Lh6Zk0WqH6oT
         5uvArpkYQYsi1Ds1aO72RMD3SHIZOsJy0Jwyl6/nG0adf92czdVS2C09NHWSZpYYNkQP
         tZNswbr2szGK/9AsHjgJCmr1k9jxbc+BJTfQ0taUtlxFIUaVZvV7gxjvB762N5IIPJEP
         vCttNWa7hMcif/tRzuU2CeAnELKF1nfzPqbFD7MWfh49ddYFYSgSbAOeuaru/slYMYrx
         YPxDgwEMlpAzoMcUIziakVEisXWSQdPvz/xX3w1v/1CeDjiZ96sVrRM8S6xFsD2Qweai
         OYqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455699; x=1797060499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5n9+v6j4/cnJLiAmRReb3TYynX3CkInUOqIeMUIVNfY=;
        b=H5w22dVv9kj42Fp2cEd1XHBNlWw935TVaYVdeF1UjC/LtNx8wJK/r+KbsiOhpcyDHW
         6h/xLz10L8WzS6ypzwRazD8RUC+cl9uT7MrmCcIRZEwgVJ7RmJ5wlKNiCl9XACBreoZV
         S3BbVzWccwh9V5eouS4o+PTLd0tD2GYbLMAfvXh7e7GTV3Oy9wEDzKofhWWrFswfsdsd
         XctgchQD73D0IPBFwwqu2C4AqKZZLztuUd72p3p3YgDud2ufJUc0gPZ6v04du9/lJp6D
         LBJ1qAnw9qzDSf5yMlC3top/ZTFkJJNPhbl+BikxkbLDiDanHGU5Xg2lhfudzSNbLvkC
         /aGg==
X-Forwarded-Encrypted: i=1; AL+hErGZxtXyCe6DSNyTSKihe5KTFWhn0p3HhKfAqxySfAlgt7VVa+cNkriW34X8LwQLTFjJxlb+w1ibo7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcaItbEqV0Emkfdom7M7GMR/ODOJrsvNv2lI8M1RHM9VT9qaIG
	x8UieGFjP+5Riv+aJB2ioBbGaHVgOA+7Kl6eJ9KKrhHqk6mhtw9rfC6b
X-Gm-Gg: AZFdTZcUNxDAefTRf5APwPxYqxWI7Ec5fqpvtjctIBeynywRM71LOKdTLb3dxdCqKsf
	TpbRPqbfdp75prvYRNtLZr0uyppzVlVbgZlXF1KwIeyMIEURyfDBgZnzH1h2uettIHfqD9aYZ89
	4WLpRuRdD02inGChVcnwP3tXoN9/4838TqL+2HTAnB5fbdX9B5QI0Xr8IbqUhtdw1lDihg5PxT9
	6dtDQ2doermOedmXKpeEPkSq8RGTXyNCV47U0yz16CVIagaAe4sw3ZFN3Jc1T8gqqOg1YAl8SQh
	rT+9chRXNfBwF7BXGSegkjeCEHOUUdZZaqyqb3qgYr/uNMn8lRa/WMGMdZmBzn3euGsoGi0QXXl
	wCXbTnSv1oYVMGkxp+VOpK81PcBp1Y94zSpBcClOlsB8Dh43apkzhzUTlHD7pmN1q/YoZwRz+y7
	7kT0x3oJ+BNpSuv0msbRMgPGSjVjMifb5odfmJnLyO0BoOYRfyhBgIYV5ymZOrCn2+YkyLD25o+
	YcLNvyz6XlZ9aFTEdgPa2Kh+/V7v2zC/7maIql3vfiDfhvJkCIUr3N11JPI2mAHY+YQ5dzLB14/
	6GYcfogerS4SrHj6kZTvirzkEqKbjO/LvSFVDku9zX3Oo/h3MiIOHOvfytnu0bmfMghgNGgWPSZ
	qWdSWEL6GQAA0wao8
X-Received: by 2002:a05:7300:e9d6:10b0:387:5d44:942c with SMTP id 5a478bee46e88-3875d449641mr2547088eec.16.1796455699073;
        Fri, 04 Dec 2026 23:28:19 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:18 -0800 (PST)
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
Subject: [PATCH v2 7/7] staging: iio: impedance-analyzer: ad5933: use masks for settling cycles
Date: Sat,  5 Dec 2026 12:57:27 +0530
Message-ID: <20261205072727.72026-8-punnaysharma805@gmail.com>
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

ad5933_store() builds the settling cycles register with a shift by 9
and plain numbers like 511 and 1022. Table 13 of the datasheet
(Rev. F) splits the register into two fields. D8 to D0 hold the number
of cycles. D10 and D9 pick the multiplier, where 00 is the default, 01
is x2, 11 is x4 and 10 is reserved.

Describe the register in a comment above the defines, add a mask for
each field and defines for the x2 and x4 values, and build the register
with FIELD_PREP(). Take the limits from FIELD_MAX() of the cycles mask.
The datasheet only gives 511 and 2044 (511 * 4) as numbers, 1022 is
just 511 * 2. No functional change.

Link: https://lore.kernel.org/linux-iio/20250418163743.4f9379a1@jic23-huawei/
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Suggested-by: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    New in v2. The comment above the defines adds the register layout from
    the datasheet. The masks, the defines and FIELD_PREP() are what Jonathan
    and Marcelo asked for in April 2025.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as unsigned now. In a
    virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535 to
    settling_cycles and freq_points. The readback and the registers
    are the same before and after.
    
    FIELD_MAX() is in a local variable because sparse fails with "too long
    token expansion" when it is inside clamp().

 .../staging/iio/impedance-analyzer/ad5933.c   | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 00ac5cdddab3..65bb44c98ad6 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -5,6 +5,7 @@
  * Copyright 2011 Analog Devices Inc.
  */
 
+#include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
@@ -59,6 +60,18 @@
 #define AD5933_CTRL_INT_SYSCLK		(0x0 << 3)
 #define AD5933_CTRL_EXT_SYSCLK		(0x1 << 3)
 
+/*
+ * AD5933_REG_SETTLING_CYCLES Bits
+ * D15 to D11: don't care
+ * D10 to D9:  multiplier, 00 default, 01 x2, 10 reserved, 11 x4
+ * D8 to D0:   number of settling time cycles
+ * The maximum is 511 * 4 = 2044 cycles, or 511 * 2 = 1022 with x2.
+ */
+#define AD5933_SETTLING_CYCLES_MSK	GENMASK(8, 0)
+#define AD5933_SETTLING_MUL_MSK		GENMASK(10, 9)
+#define AD5933_SETTLING_MUL_2X		0x1
+#define AD5933_SETTLING_MUL_4X		0x3
+
 /* AD5933_REG_STATUS Bits */
 #define AD5933_STAT_TEMP_VALID		(0x1 << 0)
 #define AD5933_STAT_DATA_VALID		(0x1 << 1)
@@ -377,6 +390,7 @@ static ssize_t ad5933_store(struct device *dev,
 			    const char *buf,
 			    size_t len)
 {
+	const unsigned int max_cycles = FIELD_MAX(AD5933_SETTLING_CYCLES_MSK);
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
@@ -420,15 +434,17 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = ad5933_cmd(st, 0);
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, 0, 0x7FC);
+		val = clamp(val, 0, max_cycles * 4);
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022) {
+		if (val > max_cycles * 2) {
 			st->settings.settling_cycles = round_down(val, 4);
-			val = (val >> 2) | (3 << 9);
-		} else if (val > 511) {
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, AD5933_SETTLING_MUL_4X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 2);
+		} else if (val > max_cycles) {
 			st->settings.settling_cycles = round_down(val, 2);
-			val = (val >> 1) | BIT(9);
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, AD5933_SETTLING_MUL_2X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 1);
 		} else {
 			st->settings.settling_cycles = val;
 		}
-- 
2.56.1

