Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819376;
	b=YU/oueiRIDZYv4c/bnVhgXdZwupBX+XcFxha6mOMLbWvfueNMW2IFqQYP+ocYCR/AgH7
	 /tU2wPNX047V+a/uhfpNeA5wRjhWXdx5dBSot+WPJ2bdMF1UzO6rNtxj50y4SSHjXAnFo
	 d68Tk4d8yn9v96XgutnyTQJWXF+CbHb03M66RbjjyXWFFqACJC+rRMEZFJUHnkF1EzfOr
	 qqevwWwtq2rqHk0FhbD6mAytJO01TCFyWPjoEQhmcFFbrkN/9by6Jl0MAAVvR2rksS3NS
	 T2I5NTZslpUB27oKEcxCiViK3SZtB7r07tC+5dxzT7oJYOCpC6tlZ6vmKm4o1Jn5mWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1fA66vXdbXaSQGieaXeCQgdbe7Es8xtCVqnLMyTAK0=;
	b=N6KODdcmvRTl9As5eNQlnSKCT6jVT8hioWCS+Wnizyh9oErcAqvOPu9/z/u7+283Qhkz
	 c4NB+25LudsGaHjEOxKG1W1skCHpuy0yuZrONqLGZHtzTBgezvGs8fg0+UlxVmb+/+c7i
	 xxqKllLjDM4l3rs0aP9uta0IxJpGot01QN+RRWYxR8ZPA3lUC9CnrNpi6jBzpJ0xXMa0r
	 +cPPTlGHrcFYMHtmUSzxvZrUgf3wpLiwTmOwwecLWwxxlsDrSJcfn3m2YJGnkhPpLmXgL
	 tg9myyl90gfZZbbTa9x4M++BCROaS9t4Juhu6PUgPoIw4vZ8EEZnc7xnrFh2Lo8ZBGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuvpPlFr;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1AA606A330
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuvpPlFr
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so1751417eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819376; x=1797424176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1fA66vXdbXaSQGieaXeCQgdbe7Es8xtCVqnLMyTAK0=;
        b=xuvpPlFrmFTMR9/rPtPAQOV9nHEZUsJTKnODAMrWY2lTKYrsP+Cw1IKhDdKv7Bneyk
         98uvPhnympEIx0wxdJfXmAL90pB5qridUu4IKRnGy8qi1qR+x2d8VoJ79IQClFBYhshP
         fvx8ovGttnzuxgZuT2lA7XU4SpmpgPlzsv33I6dzt17uK6WVGjGA6NxGfSsKMRG4qlzU
         l6ToGSpcGqYQ5Vkrke0NYeqYPuhMjcDanmNuRqPa0i5ogYcK0t1RQCcdYcGdDzukTJKt
         6Hrb0r45j3gGeOxQb60VhR32XkAry4CvDiFJB/Eqrm+KppIlOpqAQNU30kzvAoQpOctr
         3/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819376; x=1797424176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1fA66vXdbXaSQGieaXeCQgdbe7Es8xtCVqnLMyTAK0=;
        b=Me5errwG2ydHC67ij5HBsyTQJgBkEObkFNsvicRw5qvV3Rc9ZkgUUif2XwFmSw6qtY
         CnwwTTdGEjTBXB+Xx2rfoYWwL067a8ElyYaj0COzn3rJXJuxYSCcSgmzm2AMcL+3+MTv
         KHnxYCwwAKj0Ln44ywQkcmTlqkhZGEE1IYCn3iQm680e8tTxRU0+OTqHBgjWPitbCDMA
         VpDifMxnZ5jM45uAWBooX/0ONLZWV/P6DcFJIrJ0w7j6eKjysXVtNlK1Ug1W3BRBjpnn
         zsFMWO3p9nGNz7rMxevSJIJMe2IeKeo8MYUPsqOmA4fV45ps4CrENk+pYQhCuicLbBJz
         KjwA==
X-Forwarded-Encrypted: i=1; AL+hErHxconJwk9AGAuMmNIYcKhhoNGXi3WYSZ8ZLasvJFpzvwPZyk4OK36yVcn+VjKAr8Ro5HJbqJCxNp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk85E5OBaCIPhpeQi8ka2frVjacBxAHW9U1XF8Z38y0zeMss+3
	pVfLzuMlwGSihkiZ6BG4CIUudoAXdW073vzJRNOIHxATWZFEDGjqwYWq
X-Gm-Gg: AZFdTZc1SPScSiLiuu/Obnpa8TK+MZDMyoicDq80Hj+HJ404xocdLYKTxccI0OGJg+l
	rlh3L6TVjsvbszSWG52gNtv03xiHyK+p/MNauYGcQQVYRhNS88PBh9MyDiZOaA75lG9DuMx71hF
	TPuwMnZK1eUVlO8pArebGgx65joOTcD8pcX4McdT+9mbyeLdR6Nn0DhMLjBOYsiS3afMVoCVbbc
	xZXS+1zsiCtzUzAa1PTQ/kFt40iv7FnwK6SsobQBhaNHgI2E4dmKhXREWRAPw0wIK8unLjxfUKx
	4cZlgFc44/lAYZF0niTf2YoKJpQ21zXPlPzFyt1Cy9WIf/XWqmORiTIvcnuSPFAa6tv5VQe84bs
	5ckUTnRszT4knpZkcNlj8y0fSw3TRBY1EMxMz67SCfyadf8wQ8nWfrkruPcGWbuEf/YlCiFt4/t
	5EW+uIqnEmW/PHPJfM5YLXy9qgDENp+H+w1rSU/d9dzmhnFqmQrwQOMvmqyy7zTyrYs9oLkUSme
	quC0D+0vb3uc9KKpXV3zn034UtfTApTsrqEzy/Eqyvw713U0VH4sgQl20IcFBRQt/bi+Ruqu267
	ORfgbliJ3MQJy6X5GrPtSBKTtrh2IxQgSz93L3g0HQmIuheTZHa6Amw3UWYlu+w2CFWkfG8=
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr2561776eec.14.1796819375442;
        Wed, 09 Dec 2026 04:29:35 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:35 -0800 (PST)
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
Subject: [PATCH v3 4/6] staging: iio: impedance-analyzer: ad5933: keep old values on failed writes
Date: Wed,  9 Dec 2026 17:58:59 +0530
Message-ID: <20261209122901.168754-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

ad5933_store() updates the driver's copy of a setting before writing it
to the chip, and keeps it if the write fails. The attribute then reads
back a value the chip never got. For the output range and PGA gain,
ad5933_cmd() also sends the failed bits in ctrl_hb with every later
command, so the next buffer enable applies them anyway.

Work out the new value in a local and only store it once the write has
succeeded. Use IIO_DEV_ACQUIRE_DIRECT_MODE() and guard() for the mutex
at the same time, so the error paths can return directly.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: reworked as Jonathan suggested. The new value is kept in a local
    and stored only after the write succeeds, so nothing is saved and
    restored. Direct mode uses IIO_DEV_ACQUIRE_DIRECT_MODE(), the lock uses
    guard(mutex), and errors are returned directly. v2 patch 4 (group
    cached settings in a struct) is dropped, as this no longer needs it.
    The note about a failed second byte moved from the commit message to
    here.
    
    Tested in a virtme-ng VM with a throwaway copy of i2c-stub that makes
    the next write fail with -EIO. The copy is test code only. I have no
    AD5933 hardware, so this does not show a real bus error.
    
    Before: echo 198 > out_altvoltage0_raw fails with -EIO but reads back
    198. echo 1 > in_voltage0_scale fails but reads back 1. After a buffer
    enable and disable, 0x80 is 0xa3, so the chip got both failed settings.
    A failed settling_cycles write of 1023 reads back 1020, but 0x8A/0x8B
    still hold 100. A failed freq_points write of 200 reads back 200,
    but 0x88/0x89 still hold 100.
    
    After: each failed write reads back the old value, and 0x80 stays 0xa0.
    The same writes without a failure give the same results as before. I
    also wrote every value from 0 to 65535 to settling_cycles and
    freq_points. The return codes, readback and register bytes are the
    same as with patch 3.
    
    I also wrote each attribute 10 times with the buffer enabled (all
    -EBUSY), then invalid values (all -EINVAL), then valid values, which
    all worked. So direct mode and the lock are released on every path.
    The base tree gives the same results. No lockdep or KASAN reports.
    
    smatch prints one warning for this patch, from the helper itself:
    include/linux/iio/iio.h:792 "passing zero to 'ERR_PTR'". ad7768.c,
    which already uses IIO_DEV_ACQUIRE_DIRECT_MODE(), gets the same line.
    
    Not covered: a write that fails halfway. settling_cycles and
    freq_points are two bytes each, and ad5933_i2c_write() sends them one
    byte at a time. If only the second byte fails, the chip keeps the new
    first byte until the next good write to that attribute. The driver did
    the same before. With byte 2 failing, settling_cycles 100 -> 1023
    leaves 0x0664 in 0x8A/0x8B (400 cycles), and points 100 -> 511 leaves
    0x0164 (356) in 0x88/0x89. Both attributes read back 100. The registers
    are the same on the base tree, but the attributes read back 1023 and
    511 there.

 .../staging/iio/impedance-analyzer/ad5933.c   | 73 ++++++++++++-------
 1 file changed, 45 insertions(+), 28 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 829e3be8c86d..94c5fff77949 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -391,8 +391,9 @@ static ssize_t ad5933_store(struct device *dev,
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
-	u16 val;
-	int i, ret = 0;
+	unsigned char ctrl_hb;
+	u16 val, cycles;
+	int i, ret;
 	__be16 dat;
 
 	if (this_attr->address != AD5933_IN_PGA_GAIN) {
@@ -401,67 +402,83 @@ static ssize_t ad5933_store(struct device *dev,
 			return ret;
 	}
 
-	if (!iio_device_claim_direct(indio_dev))
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
 		return -EBUSY;
 
-	mutex_lock(&st->lock);
+	guard(mutex)(&st->lock);
+
 	switch ((u32)this_attr->address) {
 	case AD5933_OUT_RANGE:
-		ret = -EINVAL;
 		for (i = 0; i < 4; i++)
-			if (val == st->range_avail[i]) {
-				st->ctrl_hb &= ~AD5933_CTRL_RANGE(0x3);
-				st->ctrl_hb |= AD5933_CTRL_RANGE(i);
-				ret = ad5933_cmd(st, 0);
+			if (val == st->range_avail[i])
 				break;
-			}
+		if (i == 4)
+			return -EINVAL;
+
+		ctrl_hb = st->ctrl_hb & ~AD5933_CTRL_RANGE(0x3);
+		ctrl_hb |= AD5933_CTRL_RANGE(i);
+		ret = ad5933_i2c_write(st->client, AD5933_REG_CONTROL_HB, 1,
+				       &ctrl_hb);
+		if (ret)
+			return ret;
+
+		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_IN_PGA_GAIN:
-		if (sysfs_streq(buf, "1")) {
-			st->ctrl_hb |= AD5933_CTRL_PGA_GAIN_1;
-		} else if (sysfs_streq(buf, "0.2")) {
-			st->ctrl_hb &= ~AD5933_CTRL_PGA_GAIN_1;
-		} else {
-			ret = -EINVAL;
-			break;
-		}
-		ret = ad5933_cmd(st, 0);
+		if (sysfs_streq(buf, "1"))
+			ctrl_hb = st->ctrl_hb | AD5933_CTRL_PGA_GAIN_1;
+		else if (sysfs_streq(buf, "0.2"))
+			ctrl_hb = st->ctrl_hb & ~AD5933_CTRL_PGA_GAIN_1;
+		else
+			return -EINVAL;
+
+		ret = ad5933_i2c_write(st->client, AD5933_REG_CONTROL_HB, 1,
+				       &ctrl_hb);
+		if (ret)
+			return ret;
+
+		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
 		val = clamp(val, (u16)0, (u16)0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
-			st->settling_cycles = round_down(val, 4);
+			cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
 		} else if (val > 511) {
-			st->settling_cycles = round_down(val, 2);
+			cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
 		} else {
-			st->settling_cycles = val;
+			cycles = val;
 		}
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
 				       AD5933_REG_SETTLING_CYCLES,
 				       2, (u8 *)&dat);
+		if (ret)
+			return ret;
+
+		st->settling_cycles = cycles;
 		break;
 	case AD5933_FREQ_POINTS:
 		val = clamp(val, (u16)0, (u16)511);
-		st->freq_points = val;
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
 				       (u8 *)&dat);
+		if (ret)
+			return ret;
+
+		st->freq_points = val;
 		break;
 	default:
-		ret = -EINVAL;
+		return -EINVAL;
 	}
 
-	mutex_unlock(&st->lock);
-
-	iio_device_release_direct(indio_dev);
-	return ret ? ret : len;
+	return len;
 }
 
 static IIO_DEVICE_ATTR(out_altvoltage0_raw, 0644,
-- 
2.56.1

