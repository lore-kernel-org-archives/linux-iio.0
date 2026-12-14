Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260013;
	b=fycFCwsJaLF78qQO1bHI/77dtw/7Annxo7a4hsrfK+IWkIUwGcuzLRqjLo+Wzb7VMpfI
	 WutBAEmlkSP1Xv/SXBT4mFJhwY+Ln8oB6y80+C+aLNqLUajlNvYV3yH/dYTK1McVPnBTt
	 WUefF5rg/jEaHfYtR0cUHhPTYCpblrJVx4+ug/rseXJCamcwfzRBbNQ+X4FtaM4KCJ/em
	 8hgcrIVNjerPseBfd3pYz3gVXrWrbOID2GtXlQQB1O8/dkP0e6/plQhvjo7vbruAMR8T5
	 mbmcmlRNUkIAjN4gO0bUInFGFu6jt/C5Z08d2LdHlahJ+tVwtF8fhD8SbQxDxsRBUhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8TtX3mgLQe1Wxc1BkxKTRouHtQCf+NKcdtqtBoWcGUY=;
	b=RkeYw1Gu1VxnFW1Npoa46yLBdGi0OZDNQK0nOy3NqaUHTy45+3MVJ0tZXgRG58SQv9RQ
	 gCPFJhOMXNqCNiLo+cnZ63D1sdIyLa5ApCymXNVplvroGZ08ZXIc6Cyzs0r6muf4NreCq
	 ltwgi0HBV/prVv/75p1/iMU3dVTyC9op6TZSBc09jf+Z1+EAX4r422m8/SkNZpjLbR/8u
	 YyiItooFX+YSztHdlQMJIOgZShosCaOn/ODn/Hho0Ifg/LBCDh0sshifboVpSwrjF/HY5
	 tUnO9GrNEj4X2G/K9LPS+Qv/OapUMLgHFtxSV79VXGgadcBJ7kmnrqaSWOEd5qlMewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDEcA9Te;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC1F606A327
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDEcA9Te
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0213202fdso19302805ad.3
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260012; x=1797864812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8TtX3mgLQe1Wxc1BkxKTRouHtQCf+NKcdtqtBoWcGUY=;
        b=FDEcA9TeSXyKvSqUnM9njx1/kzDvVHygDtHKdn0ntmUxJSXujQqy80ZpaB1Bjovr2d
         NZ++JQbqM7AazzhJRtYuhqXz0qHG/Z9D/vdmmqAag1dw/8Pck2ylS1zLa4TkMmHZ4gPa
         qHW+9IX9JiDlCT/+7z2u3a6lHWm2+ub8gfNkCnbRzYltPp3aj94TPOS20Wib/JFuNJgV
         ekg8mnovNNrW84lQkA9gutWVo3YE9d71cu9Wy2KmqQkJ5yuKWETt7miVotOsRv8GOAgj
         bRxrJD79tOFItGWjFddpIS81A4KCVxXsuGBhXeZuuqhN25wWotIY4Pj7WF4OdD3uiajT
         y+mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260012; x=1797864812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8TtX3mgLQe1Wxc1BkxKTRouHtQCf+NKcdtqtBoWcGUY=;
        b=fJk8poj+aBMTSHVAL3vNpW3lkfukcBV6pbFuV54bnU2aJ7O7DhMopj4C8QS+qnaXzi
         XJmJ1ohgRFt/vPeiZ2mmCKCk+spldKmHKhK+UQaglautRFJHQi6r0bwpEyk/sgLe3Ip2
         rCAlBPlz8IX8N3fAvJhVTSXQ/TczqSbNkiXz0MiGk2fjxHcZvCccYkSaZ4UPPBeh8uH+
         yFUSXt7rgutt67aZZ2RpkMxG5OmrwlFkojPK6KpS+Xq5PozpSzluDbzu791f+MFpKyW7
         kZJwAAIR17ClvmfIazdyrLiKNIMRkN9s3XTXX0vXZWwxAJ1+AHRKaWP8Z04CiiV+lxri
         lg4g==
X-Forwarded-Encrypted: i=1; AL+hErGXVGutf7Z8uGCzDZG6QYo8IDFgOdu+EtmFRfDq0meEKD7RjSQQngwQVycR8NyhicvDdFEUBPCaNnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPfz3HwD2bPl0AvrGnyMS+RIRqot8mrOVJvlV+JSs/yvYwxx6J
	ns1sHk0sGly8vh23YaxLkiljZiNtNbGer5fKG3RFOutyXRiGXZy3xCRxJ8Nj3VBD
X-Gm-Gg: AZFdTZdrfPY5EzhdTc/BDPk/vzlvVeihDRhQ/HEPL5xk+0gtKMY5jvYSAVEQOcXolzL
	L/lSCsl7BTGDqss+S10j/RBGZ0JkUhv1bmQn03FKYWaNuFoieFVefNmC5YFdTfv72+DJaw6MFuS
	38SdJN1jJC6isQkrrwxXklmpir4VLjK2mahokSy0MRifRFe9XneDxJmxaLcKnQ0R5snFoMrZSET
	qG/m52zDftDPRq4G/3gAxLIhlhxBQWwb0Kj1JfPJ7G561KkTiuBcXHGQLIp+XTOholsiIH5qgHL
	1OMw5LfKLzdwXQ/jxx4NblpfOQc8xkiN/VxHe+ptJ/e86CXNNfqhRS4rwHc3dwfoTlfdlb+y80Q
	3geDotmYQIYwW2H+JcPeeW25nZyomSmkYqzHhmZxs4sYjJ9yn8EkQb5qoV8JA3OCvDh5PJrVbxT
	uA3yBfsIvo+0CnPbhWw2g44r+soJd8RDGmHQK9AtxgSh3/LL5McjeoiNwSalurfvBqnq+td47qf
	o9V/PDgTlmzPi3wOcZ4KFOK8UAvtHdHJV9QfLAF+D2uzvABfJ4nIemV9IYgDydQEYR4FomErnbe
	JRohTYT5D0iDY1gse1NQWarZs5IV0TJHc7af6AlinMNWDRzeu003w10GfJdV0Y/tDJXNGatNz5w
	m5Ec6+f87blRea38+
X-Received: by 2002:a17:902:f791:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f49f59a53bmr55426815ad.23.1797260012419;
        Mon, 14 Dec 2026 06:53:32 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:32 -0800 (PST)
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
Subject: [PATCH v4 4/8] staging: iio: impedance-analyzer: ad5933: keep old values on failed writes
Date: Mon, 14 Dec 2026 20:22:52 +0530
Message-ID: <20261214145256.196744-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145256.196744-1-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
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
    v4: no change. Andy pointed out that this gets smaller if the settling
    cycles math is reworked first. I kept the fixes first instead. Patches
    1 to 4 have Fixes: tags and patch 1 is Cc: stable, so they must apply
    without the cleanups. Andy wrote the same in an si1133 review in April:
    "Also note, fixes should go first in the series."
    https://lore.kernel.org/linux-iio/afJbshe8SURhqKqA@ashevche-desk.local/
    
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
index 048898a6fa2f..b58acae62042 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -397,8 +397,9 @@ static ssize_t ad5933_store(struct device *dev,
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
@@ -407,67 +408,83 @@ static ssize_t ad5933_store(struct device *dev,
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

