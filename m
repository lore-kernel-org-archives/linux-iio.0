Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093097;
	b=3L6SAMu5Rzn1J98eUMEmTBslQgXk11v05GAlpkPMCzRIbMKH6MkOjdKEL3m/i7fW8+Ls
	 0Ey0mVUNtO3fUbYSL2VsqI3Ip5TOyeUdTAjNPAXlzIBT4+RlwqvIXCKRpX6ua6CG+0kMJ
	 zLo82tHZ4dmpPYRmyJtuGr0xXoJ7bbp1NINNmIqHq7aiCNyS1QfNb/Skh1Jvt5myF/KDp
	 +jRxOUCVnPO5ii6JWd42DgAADifzA29358uCXhUcICDA99uvN2gDLZiTslksXwkrsBSSd
	 P+Loyls0tcX60vx7LKuA93HGmH3dqD3jvS2zofOH8O5lyZ2HkJzN3MCt7IE+9WCoirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hoiSdUWgLVAEYPFDXdZDJfo41ccAbEPVHCesQNJ0iBg=;
	b=enI8+EBunWPHJ24FitEYTFoY0astdejPQ0gngt/06dEXmFRuS2931qW4BdPNK89lU5Kq
	 qF2WilP/1DQE/UZIoOd0ms8hd3P6mbTw/cJbt4e5B5pC99Ubx32KwAbpSHL2D9bLj/LRu
	 2q54e5F0Xhg7LBh0ct3tmM89Zum1e6I4UEMdOjYgtuZLevtw9DzN5idiN26HjgIbr3uit
	 J76YZMjfN3PuLyVSXxe+9lS5e7wX22hjrRV25q3CkvjLXp/5n+GvpPdQM9Akt/MO+Njpk
	 vgpOtRw/Lc3i4mBSt2QXWjzXR9BkfcsFVcQJ8G7168EjGQv0SO1P8N5SXdTWkqfqYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9w3s7mv;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A464606A31D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A464606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9w3s7mv
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d822a548so159492eec.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093096; x=1797697896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoiSdUWgLVAEYPFDXdZDJfo41ccAbEPVHCesQNJ0iBg=;
        b=l9w3s7mvF1Vm7Yh0tGHgBJQA9EHhAYrXXP1B/QONh9H8UgnCfJ5aw/uhGRTsjoR6mW
         N1/BtGq6fj+huYelLVzS04xiF3OMnYcIK9dX9z1FrCBMeT41RAPBQ9OoEdn1VuMIRgoA
         8LxARIpjsOSAnIKAbTz137nXKlfMqIY+jqaysBbQv9ZZueqauFDtzjEJfuwaHFlZIAEU
         Z0i9TC9MxlsjhGUnDxHfw0BGwLXPRcOM7z3go3uJfu/8NB0gc3SJPgduSYV2LjLMuESL
         3E/mjJ39T9CvjUB5WV7a+t6LEZ1BceFbYYKrDOTd3SHCKyu1S796dq7TJG4SaNN2wH++
         QeYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093096; x=1797697896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoiSdUWgLVAEYPFDXdZDJfo41ccAbEPVHCesQNJ0iBg=;
        b=cQhWvMBdYK/JyVchn0B1asV0ue7dm+/W3iFq8RWFFVCt3JTrilN4TyJ36iFNIcSF6X
         ocHWZkogm4EN1xw9I/FAT3C1eIXFrmK7KXb1lkhvQqZKhy0p2E4CNCA2WYsnr6sOYyz9
         AGtgnZ2Lidl4mp1QAr1jc364sPfl3SAiMK56qAAUD/X94WxaWdV9ExEhpOWBEayD+vGz
         pTaBqZa3q0B2iI6CNIMTdDGL1rquYpjtFWxVuaUEeoayh3BfLKKIMLSzoGWhQwi3l5E+
         4shgs4Lhw54+9h3/FF5aYtcw7LhGfW7WMldrYljbz9P6VL0mcoMnh+cls356L6/W0Vvp
         URsw==
X-Forwarded-Encrypted: i=1; AL+hErF49xToZ/fVH4SXrGfr5zGcORSNslGIJTsEygbWLygXSPDQY7HaGCSALee3PLPWUrMuf1aR+nI4Nts=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpMogH3qUvlfGeWLphrLb8oOYrGy+bxLUU5p4v8UaXE2KGdttp
	4nklLh48UxRB1FRL3N2QQ1btMoidX18uvkVitPFxnv43NX9AF16lvmE+
X-Gm-Gg: AZFdTZd9HwqdRM8ARCEoWPLkYEvgJFKmyLAmCodZoORt6yHLXDbbhStF1WhJGOx3ob9
	4UaBDrmgNuj52NKutlJg33VXAKuBdsqzITBlP5o8NnJ4DXyOU/zIWt66KWjqYR4nB9i/X534hma
	o4gbk9hnd4Udy35ClaUc09/7FPzGNKAFiXuHAKTip1cHotdSoIsSu4r0JVNo42pe/dKW7ZJzx6a
	SQdFgb5HaEBHHKQ2c3BF4r9YvfX+0Ds8Wtv8VMa1sSh/2GtgH3IQxmDag+30ibi5E75eyF+EMIq
	I7pn3SEYMAojQPliJKrd4+Hv6L8GMwHxxYIYpJgAHPmvsmhEWJJuUArKKm7kB/eXbPCWzbc947m
	Amnjx44h5VVdg4yPzFtTVdoqc/d1czV2+TIIxWuzu6NnEk8oo7fBg+J+gzB/c5Hn9wm0be0zUyI
	3exP3d65nplcLQUbOceBL0n+OUEu7qBgY3RjOcF12a/95HWvTMKtMAqFPWpRUjiWicb8ZPcNtCW
	2EqyLdOy425K+82CtlUnSF/wBQL2Bu/zZ9P5eB7/QB+x79Xs6ggv5F5fwZhqtyp6mJcQTKfSr0h
	BMsbjeIzM451PfiYTFZOmBP/zJoYL2XtAHm2lntXHLC8goqO1bx+3SmCpXUWt05cL5bDLMo6F+6
	5z1PwGV1UpkyrY7LMMSQ+TmJ7Pe6zIPtV2NpunG8RjvVXgSp20xusmN0cJA4FR0zyVdbhF3ciMG
	rvQ4dfNyE=
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr448199eec.1.1797093096401;
        Sat, 12 Dec 2026 08:31:36 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm8558267eec.5.2026.12.12.08.31.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:31:36 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2 0/2] iio: temperature: fix out-of-bounds reads of sampling_frequency
Date: Sat, 12 Dec 2026 22:00:48 +0530
Message-ID: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tmp006 and tmp007 index their sampling frequency tables with a rate
field read from the chip, without checking it against the table. A
chip left at a rate the table does not describe, for example by
firmware before the driver probed, makes a read of sampling_frequency
return memory past the end of the table. Each patch returns -EINVAL for
such a rate.

Found by a test harness that runs each driver's unmodified source
against simulated chips with random register contents, with UBSAN
enabled. Tested on Linux 6.8 with each driver bound to a simulated
chip, with and without its fix: without it UBSAN reports the index out
of range, with it the file fails with -EINVAL and UBSAN is quiet. Not
tested on hardware.

The patches, and the harness that found the bugs, were written with
the help of an AI coding assistant (Claude).

Changes in v2:
- Moved the notes on how the bugs were found and tested out of the
  commit messages, into this letter (Andy, Jonathan).

v1: https://lore.kernel.org/all/20261211202328.70660-1-ayushkumar2.0ds@gmail.com/

Ayush Kumar (2):
  iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
  iio: temperature: tmp007: fix out-of-bounds read of sampling_frequency

 drivers/iio/temperature/tmp006.c | 2 ++
 drivers/iio/temperature/tmp007.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.55.0

