Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768609;
	b=rdM7Srvh5dmdGN9miOVOOhx2MBcgO2TyxLmtldU4REoWTLioDY2jVzSnWCQl6wqSRoXR
	 4U8fOOjSBIQ+BlLOsG3mhux0irCTZIXwYw/cao6f89KY9sD58LN8E7xfKMjMfthLbxW+o
	 FwQDSNG3GFH3ZHlD4A1OuFZUHmSk0tZJ91Tx9pnYPH6h0PQvPE9TD70bGQgbc3DIkTcOr
	 wnZMNsvX/9kBzoGMsJ7v3CQwcn3NDkUmCpsEP5r7xih8110C5WaFu6HfmDMkjLa5nsNRy
	 os0rwJOOyqDPG6mSU7I+SgdpP1aRGT9QksRZUqS/AitiBuS8W5d517kyU/iWHLqd0EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZaNf5sxZcaD2MXcdENYAA44QvG3rmJI3nxJPPcYJg6o=;
	b=4XY/058kP+1gZwlWT7uXBBp6Utcm7/3Cmfn8BR+6ejoEScSLF2IG3q7r9mEGs30tkG/B
	 rdmzwD/iwe4ed2Isfxi4ab0cnIfFkFUVRVgZj6vfISv6mOVNib5X7GlqzQ0A+18lP4YuR
	 4+mVdm1iyg4b4+GS+AmX39+FODndOa3mLE5Vvvb823gzD8gaEuBRdiU7qv24AMFDiT/xu
	 26mABG/8Ad6D2rFRhsmkE4b7el9M4DesfOtsLU+YSu8E7FS83b1XwhYyCT1zrAvt9G8l9
	 RtktKOnH31cJaopImXj1fmvEWUPzvN6/9tcH0EGOmKJGKmBBBxkR+f3gSs1EETduz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp1gJ8ol;
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B36606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp1gJ8ol
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bf40abef56so13660905e9.0
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768607; x=1799373407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZaNf5sxZcaD2MXcdENYAA44QvG3rmJI3nxJPPcYJg6o=;
        b=kp1gJ8oloZOoDlY1OMqs+dD9hhWTPFUcOcZN9uK0HUZQ9zUOYXV2UX6NbM6WVhwn+L
         Uw0syhoyIVUMDPK6WxAdERgdvbPtAKQpDqKJfhhxx/LMVQSOrQWvYcSVPLn1av4NBwqi
         yo1rlE+O8duPH1JH3I3fACVtaRctf+KAxzkBIeBJ/mn+tg2GZ3DbNaNeUptsB4S6zFjo
         kpy+GzBNiw8cvffRByepD8xv7ApRTm7XFWJuI6x+9FkbLDKbnQ3B/QrhVlVOJL8pDs8O
         qm4SB5PGN0K5UZNIctXoD/CrbyBbd0H2/0snJL9htyS9NwivohLQLPIRF/vuneUIF3jU
         2Kiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768607; x=1799373407;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZaNf5sxZcaD2MXcdENYAA44QvG3rmJI3nxJPPcYJg6o=;
        b=aI2QMY+iajpZYfqtfRC6NZa6kyLdDsbYJ2f5ystAEKT1byFtl4YdxUV2qNZ+BlbD7n
         HIwD4iJRXVEXpig54b1YzS03j0OVMFg6ZCqrNKknhMKWJ7AOK3IWAfQimHX3Ykjqe8a4
         M7KUDMCLED450m422KCXAeuxOMjG4Wpz+9QndBFuglpoUOEVM1nKl9mzfc44lugHJzw3
         KlLJYONregOnnjXL/6y3KPgMpe25+pO1/mzn9KRaXnxQOjVi8s5t5LwZs8KJwtIJAwlj
         4xY0VIpYb6BhoRQcKYuZ7PSuGn2/HHhsLOSb1KncItQefINAwlDH1P/DDP72Lb276gn2
         AUsw==
X-Forwarded-Encrypted: i=1; AL+hErGrQMnkXcffh+t1+teql/QHOhsqkg7H950ds7bRfk31s47RdJQ7nurtXNHS0uFOdD2hbwsMn8wCV8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8iLV+OD2i6Nj9sA74nCYpVFRKH/cYSu15cC/xzABTOoNkYLDw
	IpxxJ1a8Nq/pA2A3j2gVFyLUhpfxrYZ7c74gZCysGD+cg9rBv3GAU23f
X-Gm-Gg: AZFdTZca5pEIjEDzbQaQ7ls66g1FX8D6BpYP2nT9CDKH6Sjg+NmC95gmjhO4LpWHXk8
	D6PS7dK10a9hrz5Pvhr5sO6c7ARi0FkSF8olxflIDzVCrlK9MYdnYDNMU7U5YacoN7ge5TkEksN
	YfGgNWj3q1FPP5w78vVsogViAz8HJbHObxMS9vc83CXvn0LkRo69CFCoh8g/lY1BrqsiJpaEnDO
	RrmXLwpZhNqTCdWfalldsAJx+HzAmH+mFyE1kciNWLbiJfPT3dwH25oza90tHa9xmYjSPJRcHxr
	TbMYv+VaV+3F6mTRhd7ge+T7NiFtcrUNsxJjwTCCr18sJIFLjxoC9lOkzVvKCuF0N7yvkO6Umu8
	GltzEiiNF7+rG0bcZFnQcg++MXB5FS+ehfzZ1B+GVBFpjofLI7oej6+rNohKC51RrQopyX3FWEN
	q/85IZj/+oebMEypaPjqM/O3+LMLgxq9+pRobidgLYhZh6tc4x2TSrVF2EvcsUjtxmwWdYHXbp1
	qTSAI2E1Is+ImpZpHmE6VA8g7RszvHO+IC/DVApnbK//ubtNldQiuhAdkzi0+5ttbx6PhLqUZ/g
	y6IwruA7N5tO0ISMA6p2NiCXqYOhxok0UboQS/BclROerQc=
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr454149005e9.25.1798768606986;
        Thu, 31 Dec 2026 17:56:46 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1005195435e9.6.2026.12.31.17.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:56:46 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Jianping Shen <Jianping.Shen@de.bosch.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2 5/6] iio: imu: smi240: Report the scales in m/s^2 and rad/s
Date: Fri,  1 Jan 2027 04:56:31 +0300
Message-ID: <20270101015632.1437-6-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20270101015632.1437-1-bayramgokdev@gmail.com>
References: <20270101015632.1437-1-bayramgokdev@gmail.com>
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

The IIO ABI defines the units after applying the scale as m/s^2 for
acceleration and radians per second for angular velocity. The driver
reports g and degrees per second instead, which is off by a factor of
9.8 and 57.3.

Convert the scales and report them with nano precision. They follow from
100 LSB/dps and 2000 LSB/g, see sections 5.2.1.5 and 5.2.2.5
("Sensitivity") of the SMI240 Technical Customer Documentation,
version 1.2. The same values are given on the product page.

This changes the values user space reads from in_accel_scale and
in_anglvel_scale.

Fixes: 99918e786a76 ("iio: imu: smi240: add driver")
Link: https://www.bosch-semiconductors.com/products/mems-sensors/adas/smi240/
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
Changes in v2:
- Add the data sheet reference
- Move the notes on tools and testing out of the commit message

Testing: build tested. Not tested on hardware.
---
 drivers/iio/imu/smi240.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/smi240.c b/drivers/iio/imu/smi240.c
index a9d9600be..1bdbd174d 100644
--- a/drivers/iio/imu/smi240.c
+++ b/drivers/iio/imu/smi240.c
@@ -60,8 +60,8 @@
 #define SMI240_TEMP_OFFSET 6400   /* 25 * 256 */
 #define SMI240_TEMP_SCALE 3906250 /* (1 / 256) * 1e9 */
 
-#define SMI240_ACCEL_SCALE 500  /* (1 / 2000) * 1e6 */
-#define SMI240_GYRO_SCALE 10000 /* (1 /  100) * 1e6 */
+#define SMI240_ACCEL_SCALE 4903325 /* (1 / 2000) g in m/s^2 * 1e9 */
+#define SMI240_GYRO_SCALE 174533   /* (1 / 100) deg/s in rad/s * 1e9 */
 
 #define SMI240_LOW_BANDWIDTH_HZ 50
 #define SMI240_HIGH_BANDWIDTH_HZ 400
@@ -430,11 +430,11 @@ static int smi240_read_raw(struct iio_dev *indio_dev,
 		case IIO_ACCEL:
 			*val = 0;
 			*val2 = SMI240_ACCEL_SCALE;
-			return IIO_VAL_INT_PLUS_MICRO;
+			return IIO_VAL_INT_PLUS_NANO;
 		case IIO_ANGL_VEL:
 			*val = 0;
 			*val2 = SMI240_GYRO_SCALE;
-			return IIO_VAL_INT_PLUS_MICRO;
+			return IIO_VAL_INT_PLUS_NANO;
 		default:
 			return -EINVAL;
 		}
-- 
2.43.0

