Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881211;
	b=Z24yEFWUKrXtCw8IgCLrxG10Nyo/m5FxfqqtUJC/Ei+aar4CCWYxD92V9+kkMVsLCG4x
	 DgAII61ngWHazeDY7yUxd48wX/2HIQ49zTfqhvRkEtLuecbUzuNtQjMQwf24KJrVD6eTd
	 TRYvZpGalBkdagSRDrWs4FMywYB/zLHQk/RtVm7kXHAnUdKlk0UiSrN2WwVyAVjor45lv
	 KaJiz5pqkgLfTYFgn+EAqDWeyFohUVFYW0VvQJa6OfwiNSbT1TFNfhTdX5nbKKHCb33OI
	 +EaK4qvuNMj7z1+28RfiJ1Nq+YGwnvAtgF/tt/rN7CTq4gXBOPLH6gAfy2/zoBEmkEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0hHP4/5GlyaAkd9nKTxHsxKjUMXYtW0tjikK2DfWL7I=;
	b=EDB8ctENUBHBL/hMsKA6987vu0UNNEZIoEuXLZsM5FficDvCgEfxdZCTWdwaqwrfOZd0
	 y7fv3sRFASj38LShq8fFY4EWoH53vJoX+FPzcyf27cj56r3k0n1sGcNOZYPMx+KHkO0J4
	 nXs+sgOh7Gafqs2q5F6rA5ZjVD4qR+3QPyZVBwjXLpm/cDr6IWrEtiDhMr5noRN3NatDL
	 0X2XDWAhTF7rv9li7GV/VTu0LkYLGz0oK42X0h39KqtIymBQuhvrpXI9hyJ/DKohSU0sY
	 R+Vb/68S2j2jvDr84sAaefgjtN3jaeIct2dcpcr5/I3+6DFpQx3HsI2WPcXVjzy0A+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywFKxWER;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FE5606A330
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 19:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FE5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywFKxWER
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so986665e9.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 11:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881209; x=1798486009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hHP4/5GlyaAkd9nKTxHsxKjUMXYtW0tjikK2DfWL7I=;
        b=ywFKxWER8fl10ExbuviG+z4wb/578WGPysiBEdVwxxrgDhjlrXkGY9QvjTFXzc7OpZ
         49QSHFGKon3dLPSvaj95oRsA3N+ne5FAuzJ6On2Z/ETjWEWEDZyNE+sfuoU39WwB3LRt
         05dvddNGyZ2jSc/V0Hgx4gWJXMgvhdFMpQiWb+PPsVS8AT0hLtiBtZC3RFJVqeQtFITr
         sF6hB+goty8acaONfJIAdE7GZ9G7sYb7F+p3QDGALFHZyOe+zwGuOn2dIJvjPnt68KVn
         uEyIaa5MVqAqGZwJUirlZdYZI3QrXauyMSpsaghpjowJ6pjmUCVgPaNr/98bT4CfYqdP
         YdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881209; x=1798486009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hHP4/5GlyaAkd9nKTxHsxKjUMXYtW0tjikK2DfWL7I=;
        b=G+0KF6J6DgY2+yo7ZLjK54i/iQLwyh8nm8Z0ce4jJxYOUGihi7seNLPknv3ZE70zp/
         SpLOynEZlWi7aOsCztIs94KN/e37JFnwFnerqhQIl+xFwWbh29YCqTfUVyOIYzSQkq+S
         gE0RTvEwdsq7o32XCFJmO0rnLwiu2id0eH/YxTFkUkH5CvXF5IGFhRV5KyMgd1vOqgVF
         /sUE5x/GV7q4zHIbb2O8rsNDT4dUmaPoEVg5YQOoCOhRyk2r4qSzsfklVnBNzkI/q8ki
         FK0adqXebpWkiQj7jx7l6qHIGSdXS++8cGoeDvQCQJZa1I0/Qm7BPNJkb86prrSJl2OE
         p/sg==
X-Forwarded-Encrypted: i=1; AL+hErGGFXCO26muzA4bKC6X7GDUBQBr/SbTECrMC7Zx3obxNo5D4S1ug6GFniTifMiQDkI2Q/pQ+xcht3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRVtkQhzT+fYPLLoD7NkgxfSzaWokmlWyDPK+eNpCTA0/M+s0o
	wpv8iQRpMtUH8eIDiUgbTPYwVb+DoV81U5eWOcBJoruSy1oXGFx5bERC
X-Gm-Gg: AZFdTZdzdMJZbFTXMtZlda3nspBMeguZJFFDYzzyUnWFdsM6jli9XUP4iyopy+PED70
	WUAXIRmVuWeB7XMpqycZeRImyXLpXcq1uaV2h1Nr4i9KgEn4PEaQhRNJuW0vcHg/Jk9Zu7maL8G
	1+sY/ZznQHYRDvVXprpNHrUL8eHbs/+dQyYbzY/wcbY525tEjMTnbsY5Ai8mFpyIPO7BsccmT3u
	wIBXPtO9j/ALRbg+JafkibPjQELS0qbJ06nFikx2sE+Fybu82OX0tHWhkCSWQRAvM+GFaoCtkdI
	8s+8zHbex0xhcy9ZaFx6Ch8nnVAXsYmnSntsQFxsxA5LiaANMHrvlVfx8mQ5P5RNAiAnnt+F3KN
	/hITpdu1BUKFdlayJQ21plf0Urd+NeFhNpq2lQMM2PrVtYCAovwtQ3MztMJG12do2NgIb887XGk
	eCpGsOWvMynld2lBHDaZNGl5JbFy/+tj1rpbrvtDUoxe1zEjTnmPFTKLSvhkScLsRazcZubCqWc
	qbMp5tIHM0F/OFNUllBz1lIxiS6mzs+H1fBhOIFNDrrNw0hW4wZ8g1JZbPNDOQEl1yEjTd818cw
	h/KmKsVLKkLSn6jb8WZjQjodPGhleaDHvFPe75OEKFmM78IKYfZCcrlsgEG3btTvVVsx+zHoZg8
	1D3zWjYGY3AGLFy8V7jzx
X-Received: by 2002:a05:600c:2908:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bdccf5c75fmr14776195e9.11.1797881209094;
        Mon, 21 Dec 2026 11:26:49 -0800 (PST)
Received: from legion.localdomain ([176.88.88.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm892866f8f.14.2026.12.21.11.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:48 -0800 (PST)
From: Batu Ada Tutkun <batuadatutkun@gmail.com>
To: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Batu Ada Tutkun <batuadatutkun@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: imu: inv_icm42600: fix negative calibration bias conversion
Date: Mon, 21 Dec 2026 22:26:44 +0300
Message-ID: <20261221192644.1571-1-batuadatutkun@gmail.com>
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

The IIO core represents negative fixed-point values with the
sign on the integer part, or on the fractional part when the
integer part is zero.

The accelerometer and gyroscope offset write functions
unconditionally add the fractional part to the scaled integer
part, resulting in incorrect negative calibration biases.

The minimum calibration bias is also calculated using the
same incorrect sign convention.

For example, writing an accelerometer calibration bias of
-1.5 m/s^2 is interpreted as -0.5 m/s^2. Writing -10 m/s^2
is rejected despite being within the supported range, while
-10.9 m/s^2 is interpreted as -9.1 m/s^2 and incorrectly
accepted.

Writing a gyroscope calibration bias of -1 rad/s is also
incorrectly rejected.

Subtract the fractional part when the integer part is negative
and correct the calculation of the minimum calibration bias,
matching the conversion used by inv_icm45600 and the
accelerometer implementation in inv_icm42607.

Fixes: a47c1cdcb901 ("iio: imu: inv_icm42600: add accelerometer IIO device")
Fixes: a095fadb443b ("iio: imu: inv_icm42600: add gyroscope IIO device")
Cc: stable@vger.kernel.org
Signed-off-by: Batu Ada Tutkun <batuadatutkun@gmail.com>
---
Not tested on hardware.

Verified using a userspace model of the driver arithmetic and
IIO fixed-point parsing and formatting. All 4096 possible
register offsets round-trip correctly for each sensor after
the fix.

Build-tested with GCC and Clang on x86_64 and GCC on i386
with W=1. Sparse and checkpatch report no warnings.

I found the bug and wrote the fix. An AI assistant was used to
review the patch, write the userspace model and run the build
checks above.

Hardware testing by someone with an ICM-426xx device would
be appreciated.

 drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c | 8 ++++++--
 drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c  | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c b/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c
index cc8c074777c..925a20c2d66 100644
--- a/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c
+++ b/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c
@@ -802,11 +802,15 @@ static int inv_icm42600_accel_write_offset(struct inv_icm42600_state *st,
 	}
 
 	/* inv_icm42600_accel_calibbias: min - step - max in micro */
-	min = inv_icm42600_accel_calibbias[0] * 1000000L +
+	min = inv_icm42600_accel_calibbias[0] * 1000000L -
 	      inv_icm42600_accel_calibbias[1];
 	max = inv_icm42600_accel_calibbias[4] * 1000000L +
 	      inv_icm42600_accel_calibbias[5];
-	val64 = (s64)val * 1000000LL + (s64)val2;
+	val64 = (s64)val * 1000000LL;
+	if (val >= 0)
+		val64 += (s64)val2;
+	else
+		val64 -= (s64)val2;
 	if (val64 < min || val64 > max)
 		return -EINVAL;
 
diff --git a/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c b/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c
index 4e20d61d897..afbee5fcf94 100644
--- a/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c
+++ b/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c
@@ -504,11 +504,15 @@ static int inv_icm42600_gyro_write_offset(struct inv_icm42600_state *st,
 	}
 
 	/* inv_icm42600_gyro_calibbias: min - step - max in nano */
-	min = (s64)inv_icm42600_gyro_calibbias[0] * 1000000000LL +
+	min = (s64)inv_icm42600_gyro_calibbias[0] * 1000000000LL -
 	      (s64)inv_icm42600_gyro_calibbias[1];
 	max = (s64)inv_icm42600_gyro_calibbias[4] * 1000000000LL +
 	      (s64)inv_icm42600_gyro_calibbias[5];
-	val64 = (s64)val * 1000000000LL + (s64)val2;
+	val64 = (s64)val * 1000000000LL;
+	if (val >= 0)
+		val64 += (s64)val2;
+	else
+		val64 -= (s64)val2;
 	if (val64 < min || val64 > max)
 		return -EINVAL;
 
-- 
2.43.0

