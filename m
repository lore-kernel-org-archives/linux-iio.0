Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159166;
	b=HRgo7Kv/jz8V9MgVr1sNI/BbN8qxq4THceC/gB1/MVBAaxzOk8OfJWtTZByQ+D7Okgjd
	 wPL7gr91nLeqjlQe0eqUJYs48e1GOftrAhvCOwpYMvpkbJDxbG1b9JwPsDzx9QuGNzG1o
	 b1Yezhd2ytpSMKM8oNpDN+zTCFwBH7v5R7b4NtqFeflDZ745v7ocMiur0ci/b4oQmrZSW
	 /GuqJKVzybH8OaSGOFA/E5YP2SP5cbnDDSQ6JynkF59g7uE3ZXKv27er8cyqUIpzE/PXN
	 bexNKPGr+kMJOmoExtxnemp9ebTwJv0tZZj6Tbv6cPxCHf635Gxl6UASClxllBOfS0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aaUWxKBq27VbWMIRZPV7Vk+BmxHqBAF6hCDu356jtRY=;
	b=tQFZ/HSCeFuv47i57aeVcBrpmRPzbOcTXLS9jiKX9F0xonCqpA+4treZofGfEjGfjp7T
	 40ST3ldJHtOrH+YtFniI5lRj/Hz+GAsMzZWVMi69v9W6dakgCJX0+rRpIqRDEwmnUXMA1
	 GKWXD0bbCIIA/5ZYBBrp93Rv/wU0icjfmMcxL7w+sHZuugU9N2E4clRyuNauxWh4KX7zU
	 e8FkIKXLALhmwNrbdU6cq3UMvoLmLfHyX29lT+eEO+XaMkO4B4RpvSOnrq9CEVOeaIWRe
	 17sgbHX8NzLQcoC1zqoMUYx69vsOSe8uel8Sju6JmkknYSh1ppzkd/i1eZ5axQhfCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtSIuYV3;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274AB606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtSIuYV3
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so3599689eec.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 02:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159165; x=1797763965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aaUWxKBq27VbWMIRZPV7Vk+BmxHqBAF6hCDu356jtRY=;
        b=LtSIuYV3RvmGg3aSDNRajM992Tlg6R/ZWgWJASRUlPHHi6cYzXRJD3QcX5xh9dLHC6
         /TU+xxGR15ZHLSWNC6S0IQKr+Q88D8XKD94QlE+HmeWoKhVlVIv/Us+iwR82UQRUnt/F
         qL7QXXV6UtinF+njJKF8meCgFdADpZSw/oRErG7nwFyPtjuqxBa+wi6GLHzytNjWvPa8
         0AVyzH6alVlbU3I+nUOck15UJOUBU1Dj2Fk/cCae3eaw3IM+N3yFEyOzDg8axa7GnwDT
         alPR6yisddZIIoHMD83DWwXy99v1WX9p/+BJfutz1dqTKwZjgFIOBHJW+GYbB/pZqpb/
         yThA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159165; x=1797763965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aaUWxKBq27VbWMIRZPV7Vk+BmxHqBAF6hCDu356jtRY=;
        b=RkkRey4BM4FuaphiHSZUAjAW+gvNUBZXD6BKZLr9o6McwX4O8Du1YXyLUHRrGiulsP
         s97jzyHZK1wW/jwdunudE4YRqst5YIJdiDm2SfXzLXOsM/6oNu/kz735WtjfV76MD25k
         wh3Fd/OqRnuCDCi7YoEzlCTLgUd/M0Niv1oQrft9jm4tFfACt5uxh+XFvG7Xy1gYws9o
         VaQUjiCtLGwCR7+M1Kk4d7WUFJo79YR+rNY9ji6lbBtQcNqLkFj5rpbQK52VoIxlAfTV
         fL9uLNoQme20TCXy89oAmIYfMG97u3UNeAnPybOWnrp0T+/GvtoSxM4ctAncyxSwouc7
         d8ww==
X-Forwarded-Encrypted: i=1; AL+hErGG11Gt928oMTQnvPaTaLcWagdFou36KCtIUY2SLM5MIyzggnVFsxLd7B6Fxy9cRl3Pxdg3I+l1HT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTS6rIB4RUgzvnMeiBasGG+GIsjLkAxOXh0rmAo1fmrFsBC05n
	mx9W/hkVz3XJRNcotlk5fTO+3bV2328ZTYV9aH2uc3e1HsehpInw3cX4
X-Gm-Gg: AZFdTZcC0GodL5jvCxku1y2bGmYScCKHega3ahuXq8GbM2WQm6xlJCsEiOuU1gsIjTx
	9tB9sZa+8qp7/rLJEQlzxT5/AuA6nje5hEdITJ70IbWTo6seYDEMu51Qqb1EGC/pfHm4QsTHFIX
	xB188M2NrYzHkQRHtIy9re+YDriD2BJ6j5jhlHEEcgos4UG4YZ+4Mrfm8reU35TndC/u6TtofDG
	WONRGlKAN99RMuQ7US6J7m1t+EEgdofbH6I2ZTiQaL6amCqYYPaFv9We3eNBDekByY33vrW3Zc1
	Dkip7eTcye3pYXvnP5+WpaZHf5lOgOALURTP+2DnTA3TbfKPyH9EihH1rhF6Zei633fM3x6k+Ca
	8FDCvKXOImtEIgzhtMOmagbcpuTLVKB4f0GtWptrKO8baPayPuMARlA1zcVT1FmgGjDsE6YAzjL
	pivu+nPjJ8ViYrYOTscbV2LyI5FsHzJKuwmOui98affQv6BaZbH1MggEjnx37iH/12/IJfWPEIt
	D94L5DDdin1/FKIG91twM0FiCmwIO2IICkwWHAuhBPfgI+sXU2Z/WMsco2lhejPrjCU0PxWfin4
	mXGgtSoduu6OyXBIhiRyv/1oomAKVOTugidcF1o4
X-Received: by 2002:a05:7300:231c:b0:387:435c:c225 with SMTP id 5a478bee46e88-389fc953683mr3261109eec.24.1797159165298;
        Sun, 13 Dec 2026 02:52:45 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm21907621eec.16.2026.12.13.02.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:52:44 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	ktsai@capellamicro.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: light: cm32181: reject invalid calibscale values
Date: Sun, 13 Dec 2026 10:52:24 +0000
Message-ID: <20261213105224.237106-1-vineet789thakran@gmail.com>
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

cm32181_write_raw() stores any value written to
in_illuminance_calibscale and ignores the fractional part. A value of
zero makes every lux reading zero. A negative value is converted to a
large u64 when cm32181_get_lux() multiplies by it, so every non-zero
reading is clamped to 0xffff. A fractional value such as 1.5 is
silently truncated.

Return -EINVAL for a value with a fractional part, which the driver
does not support, and -ERANGE for a value that is zero or negative. No
upper bound is needed: with the default lux_per_bit, the largest product
in cm32181_get_lux(), with the shortest integration time, a full-scale
ALS count and INT_MAX as calibscale, still fits in a u64.

Fixes: 971672c0b3cc ("iio: add Capella CM32181 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    This is the same check as the one applied for cm3232:
    https://lore.kernel.org/linux-iio/20261212100252.119056-4-vineet789thakran@gmail.com/
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    CM32181 hardware.

 drivers/iio/light/cm32181.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/cm32181.c b/drivers/iio/light/cm32181.c
index a151f7d209ad..2bf2a8ff7077 100644
--- a/drivers/iio/light/cm32181.c
+++ b/drivers/iio/light/cm32181.c
@@ -374,6 +374,10 @@ static int cm32181_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val2 != 0)
+			return -EINVAL;
+		if (val < 0 || val == 0)
+			return -ERANGE;
 		cm32181->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

