Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768610;
	b=LimgK518TS1MQ5BDxNWmPz9h2zR3hf+Kqj0z0ZvpziYq+G3t63V/DGAdit3IaqPtYv0L
	 2g5+Jhe55/kUcdDjniBvii6aXwJseR1gfzoZ9odN1FvUlNdNxBCMAjGykkI1t8zF2hObf
	 78yBu5kzHKhtvJ7qhDpqchNJpCibFuHziKmXULTvSnJ3XHvbnWYkLmupKKtQG82/6h9Xh
	 77fZOQpoxeKdgBAecLWPoHZ1/aeZFK9lP4yE8P1hHDfqCFyXQ60KJK94JtmtpZ4z0r7go
	 IawL7NGgi8+hP9+qBOl/bKGpku+moXbqRTYNc23DbalDd7UwhSOBiDRzi37dkStTYVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tqEmQWaW9tc01ynA7Qjp9BYkcDz+hSfvltZBJMjI+oE=;
	b=Tytmbk8GCjGcDUhn+Z8rDYNrC7puDZXYS7lfIsTn56eiNfTPcRJHZe9P6rpQaLCEUgqN
	 lmOTJtm9hxVIXmdS/mB+xn9GizyPD/w8jMbU9pJpEQK7neVRDTXy81WJXj0y2ovYXB4qU
	 WVTEs5hEmrbq5+mPW2s0rBu6IvntpcjVNpS2KFWRSfYVpgBjbmUt8P8pc7O65WSLS1Kxo
	 2pgutCyF9r4rAjxnU0OWQeXaYsexeXvtQB5rQJrhlIiMIbF1+/hS1kp9Qv3nbEeaI9ZP7
	 F5ZB9yAaQv7qGtCStY9ZgxiWFfGquK6G7i/dRcxxnT3l4ckYK6gAilcsKKdMDRypD2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuYRoUkE;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40D1606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuYRoUkE
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4effe6c23fbso2434329f8f.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768608; x=1799373408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tqEmQWaW9tc01ynA7Qjp9BYkcDz+hSfvltZBJMjI+oE=;
        b=PuYRoUkEFwUpA9oNg+18FfgbO1D45EHDh2AUCKkoa0Tp0yRsDYprJcMTqep45QiGK7
         6OB83/n7wHOmR52Vw8c1otw4MRn1lKZ57N74QEVxQeblTSKbK7NNfGbgYa2tZ0yJfone
         e35aBJNjwiELJGEhTXl5XhxkvnevLKaUIjLauuiliICf3PACmq6B2tn/VGneTIC/P3Eg
         LKdMCmgA5KFeoiz252XeqheDDyYLsHvJsyWH4WPAHuHH1+ztPzEovtS+bx/e74xl5FLG
         GpFkjJzFq+7HWMDy1yVXvdW/DTw6wDCgV7RHPdRL1mCUa4eXvgG/lTaLXn66ZOlsJFp7
         l1QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768608; x=1799373408;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqEmQWaW9tc01ynA7Qjp9BYkcDz+hSfvltZBJMjI+oE=;
        b=UNTsl8NtzFs5XqGN9fT099MmfFbR79cNDHHAyrwy80VL2YjdLY2CIYuhfoL3BZnxXH
         h5yTZgvmM8fPWyNno2Okj7Gnv6BxfKy+8ryapH9VXOega4GQaw1VQsb/abjHRGgUQABt
         lblV4GHxg6oVV91M66EXsT1RtondfiRuK4Qj0JJ9X8/J6ziYjCjnIn87SBGou+tluxM2
         fQsxl3sKdvNACgwBddPKcIi5o3occSPMsKrl3MLrrff3Ay4nkm5qiTZe3lXMvSWJFq+U
         q/FOS7Q1uKFHI0Y7Hy6t5Y5QEa3qYDV0rU3O/ljgqoues1OjeC/PwOEvGJmP3clIwL2W
         TVAw==
X-Forwarded-Encrypted: i=1; AL+hErEp8xw1SLAPDGOHIRKjmwrsMvle3zMc0lhNZ/h+PmNjkHTtVLwFDd93gEmnIDNXu2BJHL7T7ItpWVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+ZX+iWD+e+RKjydiDs4eTfThdwHwSzODTiLHVd5EOF322rTNb
	7/MGfPZXx4K3SPzJdMm+QRnbnNPvjRi103SpmvbmamvqHt/H/ZFp+8soxZXk0A8FQx+77PDK
X-Gm-Gg: AZFdTZeqm2wE6jNU/3cWKAE+489C0z1hBhtx5j+m3fzn6bWB4Uo0QtIpk+9uf6U+YsB
	GjBZaCbfalWk7fgg6hbAA5fnHVvNGYxAVgnv3llBR2bEo/F/TTE/Qfjtsou0AJdp/Rx3Ft7U4MK
	kliEIJ+7FrCUq9KDupgC35tXTKdepnU9T+2AkD5P0n630/7J2Nxb5KQWi1Y2yk5vRW64OiSlGDf
	up/xz0F4Rg7yQzar1x4b/QweSGkDQrdSuiG3zcPyfXUdB4ceibLUttqMfvw4wCikhh2WZRGudP5
	ykl/WWqF93yxZtD6pXSQSXmNrVaezmaKahzj/EwQ91PhjiSYcaYxQQXvqKWJqcQ+Wi1uLmw4kdu
	UJydh/gagQsoNLX6Rkzliei+Eisxj/sv+p1j7siUBST5EdYgJHqAGtbo0a7Yz+QQI/HZwmPd0Pi
	e8Uv4MnV/iL145x2AnIf91DNtyDPzxcO4DkF/Rk0mQeEevuOAc8BcUFABICulm38ODl8LMQ/iTS
	OfMHdQHr6o/FhYhqVvmY/iXo+wJAy9BhvuPuSU/DXb94r489sMeeRET2rcRz0rEtHMomxXpggUj
	/5zjTzzFDv+zbztyPoMTts4jorHohjKVGKOALtuLIP3JuiE=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr503794265e9.29.1798768608116;
        Thu, 31 Dec 2026 17:56:48 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1005195435e9.6.2026.12.31.17.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:56:47 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Jianping Shen <Jianping.Shen@de.bosch.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2 6/6] iio: imu: smi330: Report the scales in m/s^2 and rad/s
Date: Fri,  1 Jan 2027 04:56:32 +0300
Message-ID: <20270101015632.1437-7-bayramgokdev@gmail.com>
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

Convert the scales to the ABI units. They follow from 262.144 LSB/dps in
the 125 dps range and 16384 LSB/g in the 2 g range, halving with each
larger range, see tables 14 and 15 of the SMI330 Technical Customer
Documentation, version 1.2.

This changes the values user space reads from and writes to
in_accel_scale and in_anglvel_scale.

Fixes: 6f3d8de8886d ("iio: imu: smi330: Add driver")
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
Changes in v2:
- Add the data sheet reference
- Move the notes on tools and testing out of the commit message

Testing: build tested. Not tested on hardware.
---
 drivers/iio/imu/smi330/smi330_core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/smi330/smi330_core.c b/drivers/iio/imu/smi330/smi330_core.c
index de9a0ea15..b48751c6a 100644
--- a/drivers/iio/imu/smi330/smi330_core.c
+++ b/drivers/iio/imu/smi330/smi330_core.c
@@ -248,19 +248,21 @@ static const unsigned long smi330_avail_scan_masks[] = {
 	0
 };
 
+/* range / 2^15, converted from g to m/s^2 */
 static const struct smi330_attributes smi330_accel_scale_attr = {
 	.reg_vals = (int[]){ SMI330_ACCEL_RANGE_2G, SMI330_ACCEL_RANGE_4G,
 			     SMI330_ACCEL_RANGE_8G, SMI330_ACCEL_RANGE_16G },
-	.vals = (int[]){ 0, 61035, 0, 122070, 0, 244140, 0, 488281 },
+	.vals = (int[]){ 0, 598550, 0, 1197101, 0, 2394202, 0, 4788403 },
 	.len = 8,
 	.type = IIO_VAL_INT_PLUS_NANO,
 	.mask = SMI330_CFG_RANGE_MASK
 };
 
+/* range / 2^15, converted from deg/s to rad/s */
 static const struct smi330_attributes smi330_gyro_scale_attr = {
 	.reg_vals = (int[]){ SMI330_GYRO_RANGE_125, SMI330_GYRO_RANGE_250,
 			     SMI330_GYRO_RANGE_500 },
-	.vals = (int[]){ 0, 3814697, 0, 7629395, 0, 15258789 },
+	.vals = (int[]){ 0, 66579, 0, 133158, 0, 266316 },
 	.len = 6,
 	.type = IIO_VAL_INT_PLUS_NANO,
 	.mask = SMI330_CFG_RANGE_MASK
-- 
2.43.0

