Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419505;
	b=QLavKJjmelXu+fBpjgcdikl1G9x3Scp/Zzaiwca/gy64Dr/rVwquU7DAlpree9E85piM
	 fyIdBnfrmDTexjtIDWhVvqtuHjnIkQZHEYqhA55RIE6AbC5QrLlebgqYE4SQupeHUmRxZ
	 nPbxQprujqlO5Wj61VuX4/mPQtvFgYCwBLQJJt2kMSM3Ga6gy01ALcnSluAHNZiyTbU23
	 iLxo0QtdyUbQp7ll0r2oIpgo9h/EIPZW54C2aXI0BuCNmOpL1jnDKa4CfrEBp7r48baUG
	 TwAigWhIy+4aiDBeYU9QEL3aMi8ee5t9LmFhmby6ymsvBWtW3FpOVX3Vn7fnqSIeT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3bVezgfbUj3NTQOC25P/spGqwlwkBCqGfYrKubkzFw=;
	b=04t5Hel+ZYFVbfZM+s1UKrPd7a1o6CAqeKJXsDwLYWYl2k/l0s6Iv2fIFBDVGS8nwZd+
	 AtOS3uLnjarQKAMiAUdC/shwmOUdrZ/ZhrSNuLOk5YrU8SZPj0YiTY1ebjmCwIadJU6PT
	 OY8oahbhmO0V1xk3f5/Bg1o/q3S/1idJyydKzYZ7ry4kwZRMdfiUiWH3eEN+CPFJnpN2e
	 GrsbtmOM6ycd9W+EijNTHVnaw8E74CJbxSsbZPKYwBPaHaqDLI9Xv3Ou2y1y9PkAYJOEH
	 Ch92M0AC/F023bLAuQx+8KSWIpE14TPB4iazMxou1k6A7sXE0lbBtq9MsIL5pYC3IYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArF2wo1E;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF56C606A320
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF56C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArF2wo1E
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ccca948203aso890000a12.3
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 03:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419504; x=1798024304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3bVezgfbUj3NTQOC25P/spGqwlwkBCqGfYrKubkzFw=;
        b=ArF2wo1Eo8sO9X+Ug+k9/tn3avGsAL3+9KQvd3MPcFfD8+8yo3hrTE6Krd+u7jkWe3
         tixeHUMJiOIACnzn535ZTlFPfTP3tjsiP5nBIt8/MvPj04S1B3HDPEJoR5WnnGgsoylf
         yo0jXgyNVlCOc/EKgj1ide6qHo0FA8m3uff7+FkzuYiyxY5JjSv+0ORGAIazLlReI+te
         AvPesrDUC7DH9OKq+Hq99KMFzzPj1ldv1V+injSASDJ7uQcXQNsOFKy4m1kOXwVGqXub
         dSThf7LHjTNnXzCez4U2mZosJ4aXiuT7ucrmeOFmrLNDnu/9jQ8wmdVsven8w6ozGGas
         7mLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419504; x=1798024304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3bVezgfbUj3NTQOC25P/spGqwlwkBCqGfYrKubkzFw=;
        b=tiCE9NFRotlJj5HpAXtXLqIMxKTQGVJvTsbR72iPVXVBdDoQX3a4Ip03cAdBd3BJ7O
         S/D1CEXSbzgSVxzCxZv9N9wlWSiZuRMJpIxHizuMEmdpcgPjaTv1Fl0Ghqh8u5KJZjA8
         JzspcPRzH/MEvtQdZRM2hHyvwczZMIzDbZk65MP3rGuoa2bItXNYCv09pxwKr38yYTd8
         CpmYHAf7h6dVgPwsfjTgoNcnl199kKf8TCaTVMWbUVJH2N7//c1YRlZEno7RgqkMazs/
         2qdaSVDWxPqdy7LFdUTXwgVLUvfp+rsGgXKWZu6Ia2D7d5CjDhFdbbKiWYDEQWcPasr3
         uFjw==
X-Forwarded-Encrypted: i=1; AL+hErFTle/HoAQXpXugs4InP3txaqf7JKdDAakLaZvmjdvUlIwxMSyFGaBlN6BpQZOGAi5iXV3ZGeAhbJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyFaY/HSAW+zV25c20xV/rh8C8U9G+1eVUglMRwvvjxgInacsz
	/AcuaRY2ATp6fwd33/8/XzYItL0JBlm7U1Y3n/NDaGY8FjUwqSUOVUXj
X-Gm-Gg: AZFdTZfllMS0QXpzfXWHND6UuTG14LoCBym+7rW2V2Y9fXCXtVsB0KygOCc8C3Xgk5C
	WQFm7JINKQfzi15IEIfaGsuiee+0qwc5P5b8J1Ua2eXD8kVc+OBzfxFJB0QPt8ZkrM2qOvYAA1m
	vgBLNlZch6MY479bfaCrjQTuw+aSe6wztHh0imcI9B+iTuOua3NEE3rUkgqhm2o+ahz8nxpPUEP
	VtbN37TN6WukpNVRXaj34LJW4Q+n52vsprslSBFcQL+fgJQxrt7rAv1Q2LcEpcrdr6u7QF0j3W1
	adHF5w+9YyW2D9aphh2Ab1w/yxWYXFP3aBm0f+eMQBF/HE9DzRzXRudvQn7EP29tx1cJP0ncCcB
	NNq3uuoBHjHh2VScRrl4IpHCIJegRYl/K6QE09fFSVoMri3eSxs0uHfGQEIyMzbmHULUU6POl9t
	XB5LLtRy9R7rc3i96hp1oKUfWtIF4pTYyJaZ5M8Bc0I3yKvjp1Svb3m2wdFekdapwGBbLDxe/SY
	tsU89NGPlmNQ6KsFBcO7nj/xkyIxC7geNhcrgQiQoeCiTz8TX4eEfCqPMvpVgTT9F9tpR3GO8Er
	i3z7BstqgVDXiaEufDH0cU9KXXgFl/rfPXPcZEfdv3nc922hj8EIIJZMq/+Xhm0YOxukHfL6BNN
	BXvM/ain1ZPdGskem3aHv8C82BV62PPBtYyYUp00w
X-Received: by 2002:a05:6a20:a10f:b0:424:ca6:f932 with SMTP id adf61e73a8af0-428300ffc15mr2277767637.23.1797419503860;
        Wed, 16 Dec 2026 03:11:43 -0800 (PST)
Received: from fedora (ec2-13-214-30-162.ap-southeast-1.compute.amazonaws.com. [13.214.30.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm2441963a12.23.2026.12.16.03.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:11:43 -0800 (PST)
From: nihil-sum <pxyforeverlove1314@gmail.com>
X-Google-Original-From: nihil-sum <dylanliu050903@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: [PATCH v1 0/2] staging: iio: adt7316: fix interrupt mask and add locking
Date: Wed, 16 Dec 2026 19:11:20 +0800
Message-ID: <20261216111122.166865-1-dylanliu050903@protonmail.com>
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

This two-patch series addresses the highest-priority correctness and
concurrency issues in the adt7316 staging IIO driver:

1. Fix adt7316_set_int_mask() mask calculation (including ADT75xx AIN2-AIN4
   bits and combined 0..0x1FF masks), avoid stale INT_MASK2 values being
   written to INT_MASK1, propagate write failures, and preserve active-high
   logical state in chip->int_mask.
2. Add struct mutex lock to struct adt7316_chip_info (initialized via
   devm_mutex_init()) and protect shadow register updates, multi-register
   ADC/DAC accesses, PM callbacks, and the threaded IRQ handler with
   guard(mutex)(&chip->lock).

Compile-tested only with make W=1 C=1; no physical hardware attached.

nihil-sum (2):
  staging: iio: adt7316: fix adt7316_set_int_mask() mask and error
    handling
  staging: iio: adt7316: protect chip state and bus ops with mutex

 drivers/staging/iio/addac/adt7316.c | 149 +++++++++++++++++++++++++---
 1 file changed, 133 insertions(+), 16 deletions(-)

-- 
2.56.1

