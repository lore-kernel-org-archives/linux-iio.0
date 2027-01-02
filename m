Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882119;
	b=pYmCim+FikC6UVuE1kjle99ZvN2LsZSd4ucyJgMHbhOLqzi98iYk+tw292E1yYYOggWp
	 VYcVorg2AyLQD4rr4Lrh8CnkLJrWC7fIdpaYoNnb4pGHnnCM3OIpPexhF27F0AzbnVi3V
	 2OiJt1B3KfoljBuurSeBa4Hnvwt8fOgN7O3roh2kQM0OBPGi9LzjKedxXG3sUTKQ+LU98
	 EzE/R4qMKBEP1TXXqMK2ovgvWQI1SWwfqbTtZGCJr8imVAlNW8Z/+QdPU42lni+9JspdM
	 6wcPNFgfHsTv6VMgC4/I0jfP/wo4hkJBttGfL29VqZmnRx61QpPQCQNZk+9tL6M6jdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7/7/LNEFOP8h2fPrrEUOU7TS7/btNGkCdr+ssrBtd9U=;
	b=KLuXN4CTb1ZkskC9C3VYgzYGz7iXOmoE1RMHRRTvhD1K3hgqN6lFbBPDVk3Utkx45bCp
	 yEr5CtQGNv8U5NC1ZoqIZY7YOIE94J0PCm/l6axtjOZw7mKNN+23MigWaSoxRHwvvNxfa
	 NXeSXSMTNIurOMPgfO7TEVCyUTUbMWuB6kkOGt+VWnRPVfdzVpLyEgudpI99XnGT4VG4X
	 LrmTwjfhdNqK2F6sOQwrOatsIwP1mKoknnRzOef6iKnG/2Fmkm8gRZiWULkDGENbnkbUr
	 jl4ngHGRbaWz7tvp9nyaE6GNNZigcVEpyoTUpnp1eR8Zyee7Ld12vAG8wwERbVLP4DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzdMxiCm;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B32606A683
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 09:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B32606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzdMxiCm
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso15693070eec.0
        for <linux-iio@vger.kernel.org>; Sat, 02 Jan 2027 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882118; x=1799486918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/7/LNEFOP8h2fPrrEUOU7TS7/btNGkCdr+ssrBtd9U=;
        b=GzdMxiCmEI3gtq5UuMg15iMcdqcNtKkqVN7dy2K0e1PVoBEHYCn2uWoyFrpMZNWfbe
         ELKn+H2qAxy9eT/2RS6Gs9nAPnvtxT/RTYJMI8ockea5IUzlW+Y7rbvv/6VIvLyX0bwX
         PS5mD2MSlSrnnYIqZ9HdJw4vBVP9V4slQaXNNvnfV0EzSCqECpBHa+d63a63mrddBuDz
         avem65gv/t08R9Y1RN6FeV8ncPEYvMGaQSLPtiX3Y9WUrEdAGNo1exNmzdliEV64nfRJ
         pNekwQfzd9wJAbf6hE43O3iQnn2vIQnbiNXZDj6KAFqO7E45QqL2hMoyILslS5RYCbSL
         9evA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882118; x=1799486918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/7/LNEFOP8h2fPrrEUOU7TS7/btNGkCdr+ssrBtd9U=;
        b=22BvooIb+zHXcWY/bBsQRSsqPBPOvyEJn9qkV2+++fwS5zTlKX1Bgan4skAtq2v/Rt
         u3g3pz1Jv1acfCiC7oxR6UdEcqx3wmsYxs5JCWbgQqgyEMfvmXZlEYpJnQVeIpfXe09Y
         ZaohR9j7ynkHWNDOX5P8oR/wfYBZ6uGD3jCmAzK0yqCTHtIXTmP3cX7XHFsN61gvi8DY
         YMfIcK6RgMjurzrlWiaQ9m0puanUoGKF6c9+Tc8dParcvY9csipTc1rOxfISVwIjAlhN
         XFTpk+j0gqYjcXWRp/fNixnE9tvQqfowxa+tH90Gsmf5A0gC/E5H8cWdqQ9CTiuvviGv
         4GAw==
X-Forwarded-Encrypted: i=1; AL+hErELGRoHE182QgQUuw/qv62ELJndqC+TnPeOgcn/CNHBwD/KMDavjmVmG1vta2+C9FfGEZutEaVwsIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiBtK23MEOfEdV46Q92mY9DJedR/z5/HznYKkzBmLZNV9i7EZj
	lnuAFy+9b5RpfI0RZNolym/EBVOWsNbW1D5erQ6jUHD8WXp/3vQ+9IYvGxh3hvNlJIo=
X-Gm-Gg: AZFdTZfMeXPEFId0Z6ZzeQgeZEM8UwUiLGntAfmUFXsW0tci6I402QEn49nCsyOijZ7
	Ael5dV/8ey8dukenWakXZx/SuHkgZSMkxTXrY60ys2qhtFFTyZpgKmUP6erOLHh8ZGeAUNt5ODS
	Lq0WvXRc+J9RCpRF3TnXOA4sJ8BaQNk/+bsu55h8rLA13U7UVOQMi8XC6v9UUMGzMLO5tHGU8hH
	140xP9AlBYCorvBAxLPnkhANxUuBPHvV6MiF30jE1lWzUJ8t1OZSBKhXABDoAf5QNe91ril6mjZ
	nHJOgQrlbhztjCUgcs7MOII6h8ijBxJvGJDjD8mIxki38d61TlM6yp8eE+ZlFwjmmRyLiDV+ehD
	2Gj9pwhc69r7kk2FbWMdoQ6r3yC8eJaLPw4EBHQBX2wp1lAaEFlJt9p8QH2oAEBus6ab0/1cCiz
	lJ/w9DfaPwZYj/GW3gsvpGfgL9943jjiMQTu0nt6C22RsbAsS0aJ2GzmgO6G5FrweXFXExk1orb
	wHuARSoaFUFp9uxL2fwk9nfTE9OgYDEYbWCrs8McD70SuqyC7hJxBYlr1dH8u9J1EEBUy0EYadL
	hrT2wpZtXOXJbQIFlMX2H4Jm9cyxfjgy3y14RGUIIH3woPgbPv1lbGP43cRxl9OtcHNVLp0musl
	L+28D5/5Y6MDnLBmkWQJn9sYFBNKA8iXEOLnsiwWAB6sVN8hp9nQzgBqwHjP+we3r/Y6hexGm6b
	261vuOwkKUmbThEvu/zak=
X-Received: by 2002:a05:7300:fd0a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38b1487b239mr44468964eec.2.1798882117577;
        Sat, 02 Jan 2027 01:28:37 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:37 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] iio: imu: kmx61: fix runtime PM deadlock and reference leaks
Date: Sat,  2 Jan 2027 06:28:30 -0300
Message-ID: <20270102092833.58448-1-grondon@gmail.com>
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

Patch 1 fixes a deadlock between runtime suspend and resume. Patch 2 fixes
the event enable race Maxwell sent a fix for in May [1]. Patch 3 fixes the
reference leak Jonathan suspected while reviewing it.

I do not have the hardware. This was tested as v1 was, in QEMU on a v7.4
kernel with lockdep enabled, on top of an emulated SMBus:

                                         mainline  series
  deadlock, reading accel and magn       4/4       0/4 boots
  sensor left on while suspended, after
  setting the sampling frequency         0/800     0/800
  leaked references, racing enables      100/100   0/100
  usage count left after event and
  any-motion trigger, all four orders    1         0

[1] https://lore.kernel.org/r/20260513013638.147606-1-m32285159@gmail.com

Changes in v2:
- Patch 1: instead of using mutex_trylock() in the suspend callback, take
  the runtime PM reference before the lock (Jonathan). The callback keeps
  the lock and kmx61_write_raw() is not changed. This also removes acc_ps,
  mag_ps and the runtime resume callback, which have no use after that
- Patch 2: drop the reference again if the event is already enabled. Fixed
  the description, the enable attributes are per axis, not per axis and
  direction (Sashiko)
- Patch 3: no longer needs to care about acc_ps
Link to v1: https://lore.kernel.org/r/20261230094856.66025-1-grondon@gmail.com

Gabriel Rondon (3):
  iio: imu: kmx61: fix deadlock between runtime suspend and resume
  iio: imu: kmx61: take the lock before checking ev_enable_state
  iio: imu: kmx61: fix runtime PM leak when event and trigger overlap

 drivers/iio/imu/kmx61.c | 129 ++++++++++++++++++----------------------
 1 file changed, 59 insertions(+), 70 deletions(-)

-- 
2.56.1

