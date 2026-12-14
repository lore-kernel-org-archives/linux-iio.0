Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259995;
	b=zBXsVRp5xTOj8ssLO+XjG1VYuLNw4p6yuOfMzr4WBuXzcX1VdWeCiGPfMUJvXmc7XKXK
	 S6AjJla7IF451vdDjJzUtyCSd+kS/mkoYbBrEiAxl3JOGJ3E5+wAgGAAjQqSwtZg49k9e
	 T0XExWuf1PNXFvbfXSmAeYDC0em0Yd2TqyrIIOmI97I/KFkQAFx7hmvYYTOCOgpCNtkmg
	 yTPMLlHQQCH8WFK8I8/kqBDV9sfF+V8pXIQnummN5SvFmJMA8RWgvRqq2pOb3NJHBWy/v
	 kaemtn+ZEyHUIC7nZC8YkO3XfAIAeEpK18+Ic2nX/M9pXupyxS7+vmYSnN+OsSR0LrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lGm0cIacC13xPgzwal8CZXUHnhgh8yZ3x4fZw6ywNOs=;
	b=4pZ/aMWRZuSPcyBl08mbuoeOSbp9HhKTMCakDPDCukKuNDFfR80xd5DbZuBGF4F1PUg7
	 Ww1qQ8lIoJI/twNXLSkQ07bwX/NdA0c+IWWraNSzcESmE+GrKivt9R4FEMGC6GJNDAZiF
	 YE8NNH3yqDJuGK4My8c5dvB2NoRjmJ9mGllZ8VI3IHkv4/kEk3GlJSKrnlIfeMtrkjpbo
	 NL6uXBwGx6BlfzvgxjbYpFJf10oAPC18OtHKEjWyCql545vu1N3IvgsM71CQo59+j8EWz
	 +FVLyFUxKCvKxLBGbxTHDBNz3sdcfcG2HXsivycsObTrIJ55Jf46XwVjF6Gl5+q3vnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjpugRAn;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9293606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9293606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjpugRAn
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f4b1592265so10571765ad.3
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259993; x=1797864793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lGm0cIacC13xPgzwal8CZXUHnhgh8yZ3x4fZw6ywNOs=;
        b=QjpugRAnu3veG2x4V/X/Z84ZEbIxSE3gegWDGBn0prJ3i1jNNgqGcSGcL/iWlhJWxr
         sxVRHh6q6Gidv325JSEmkOhA0NwCPyDsgmqNJHHOTl5DxyG+gfz9lG1KyvVDxH+GyEHI
         ifQZ5WZQ209kQ4eZ6J/LyF7vKWnMtBPjU/rPbsD2sCLmCjfwsNfQvvJ43zCzXmzOfIt3
         NJEjbYfUlOIm8/I6+2hYUFHoMVYTPNRK/jCS8yetbklV1rQ8TvhT+eUE17Iq7O5CoHj1
         wJp3/Kd9i1itwvuoxO3c1VuoBI8scgmwtcSc9+Iu36Ul65cqH/bgURJr6U8ZG6Kps2CD
         UE5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259993; x=1797864793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lGm0cIacC13xPgzwal8CZXUHnhgh8yZ3x4fZw6ywNOs=;
        b=eoJYSTAdZkCDPiI8/5sHLdZlhGd8bovcTf1CAsXxazWcv0VuCkXhGRKT9FYwIomIQU
         BjSlhtWxp0RNTV5vBivXA0sxvYoHjFE35ahPaaQMKbB8tjUjNuDLW4oNApplQynlmcnB
         4AZ8cxszirV7UzJHp4IE0zPtQlNM0oaiXpKYMFsVbN4dO98QpxwX8RwvTLL3Vtr/Z1Gh
         FNykVJGUVZLqfp/2VFkK2D41aKV0ArIsIUmKuNQU1r8CbLF9IGM4K19MgXwlnUw7GZN7
         ps4AMlwFGtC6MWkNvPvryCcXChEMUR8AQ0vlw2ETXB7excv3ZZZq0g/ud0HrkSJy8aaZ
         1U0A==
X-Forwarded-Encrypted: i=1; AL+hErEEYtvX3EWVC2JyXYumbZ7g8E6iK9iYu2vYJoJgX3HOA0CWa4sLXIJLWDR3vZOo4QDEbGIhN/W3bdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE2M0FkofN2Tv/L5/DnXG89wAKetqu0wWTOAV4hd0ikcQV1V45
	k21hGr5f1vJp+tQSgmJvgaEWKmdqXxMlW4Pa3KE0ztkgdbaj0qYuSk0d2AkeV8Ar
X-Gm-Gg: AZFdTZcruVfcCjQ4d+XY9KvwQvWir02iqHTJVhq7L49UZJnh3BAhx9bIAJHhNZ9dGk6
	Jgv0N4Op+ytyrnLxxgovK8RngMeWRHczK0FZiZclA9s02yLR83Xy2PQaRxjGj0p54CGZDVlWJnx
	kIz7pfmR4g5p1diGDacM6ivosh58hvmy7Xuu0XOeGCUdTB+4ZOrSNeepo7Q6uCNbzP46d8OwYd0
	7qT3jYvsVgDlkCuUX4znmHfjZcduBxN7/RE94P5aIGa4mnjqsht4Tr907Nw8Bvh/ShcqB6qWF5c
	V62+nSnI7Hwav8PhBzQWov7cFU+bAnchyMyLZlB96Ud5M/akoJc0Cz7bIMDDSbnhtG0JJREQTsc
	HokqttEnPbprN9KiutBPcy+2g8YCkgI6XiLP4gDTr1tXSGpkRwx/yqtVm8AQwydcS7oF8aDdCMq
	mCB+NtzOPXInBgkEtGLBd1Fj5gJFEY0RluAxo/A8yhD/JNgH2ENLKvzK6tjYrQc0K9MbENQnxmp
	0Vp3PMoHAis8MVWMRcBJUd5TXm94RM0NhWk6Un+UjfIT3FNLt2bCRgn+kN0iVsoFcXeW1JIcy1U
	VeF9d0NI26f8HPrODDoNq4N1o0wG1UBUVARrJ+IszNF76qBs4PKN/eMzjSbsSVZ34el+R+JF/cy
	o35yd0SwLwhF2MOZs
X-Received: by 2002:a17:902:e787:b0:2f1:8c0b:891e with SMTP id d9443c01a7336-2f49f5286d5mr50643885ad.15.1797259993035;
        Mon, 14 Dec 2026 06:53:13 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:12 -0800 (PST)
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
Subject: [PATCH v4 0/8] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Mon, 14 Dec 2026 20:22:48 +0530
Message-ID: <20261214145256.196744-1-punnaysharma805@gmail.com>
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

Four bug fixes for ad5933, a small rounding change, and three cleanups
that came up in review.

Patch 1 fixes buffer data when only one of the real and imag channels
is enabled. The driver reads the wrong register, so you get the other
value and no error. It's been broken since 2011 and the fix is one
line, so it's tagged for stable.

Patches 2 to 4 fix sysfs attributes that don't match the chip. Patch 2
rejects frequencies that overflow the 24-bit frequency registers, which
can only happen with an external MCLK of about 3.2 MHz or less. It also
lowers the probe defaults when they don't fit. Patch 3 makes
out_altvoltage0_settling_cycles report the count the chip actually uses.
Patch 4 keeps the old value in the driver when a write to the chip
fails. These are less severe than patch 1, so no stable tag.

Patches 5, 6 and 8 are cleanups with no functional change. Patch 7
changes one value: 1023 settling cycles now gives 1022 instead of 1020.

I don't have AD5933 hardware. I tested in a virtme-ng VM with i2c-stub,
KASAN and lockdep. The stub can't run a real sweep or give real ADC
data, so the tests cover register values and the sysfs and buffer
paths. Each patch has its test results after the --- line.

Each patch builds with W=1 and no new warnings on x86_64 (gcc and
clang) and i386. sparse, coccicheck and checkpatch --strict are clean.
smatch only reports the ERR_PTR(0) line in include/linux/iio/iio.h that
every IIO_DEV_ACQUIRE_DIRECT_MODE() user gets.

I used Opus 5.5 to help me fix bugs.

Thanks Andy for the review.

Changes in v4:
- "reject frequency code overflow": add AD5933_FREQ_BITS and
  AD5933_FREQ_REG_BITS and use them instead of BIT_ULL(27) and
  BIT_ULL(24). ad5933_freq_to_code() and ad5933_fit_freq() take the
  frequency as unsigned int, as it is never above 100 kHz. Put the two
  ad5933_set_freq() calls in ad5933_setup() back on one line (Andy).
- "fix settling cycles readback": include <linux/math.h> for
  round_down(). Nothing else changed.
- "clean up frequency handling": new. Use the new defines in
  ad5933_show_frequency(), drop two u64 casts that weren't needed, and
  take unsigned int in ad5933_set_freq() too (Andy).
- "use x2 for 1023 settling cycles": new. Split out of the masks patch,
  so that one has no functional change.
- "use masks for settling cycles": pick the multiplier with one fls()
  call instead of three branches, and add AD5933_SETTLING_CYCLES_MAX
  for 511, so the max_cycles local and the x2/x4 defines are gone
  (Andy).
- "fix swapped real and imag data", "keep old values on failed writes"
  and "drop casts in clamp() calls": no changes.
- Keep the fixes first, though Andy said patch 4 would be smaller after
  the settling cycles cleanup. Patches 1 to 4 have Fixes: tags and
  patch 1 is Cc: stable, so they need to apply without the cleanups.

Changes in v3:
- Rebase on current iio/testing.
- Shorten the commit messages (Jonathan).
- "reject frequency code overflow": if the 10 kHz start or 200 Hz
  increment default doesn't fit in 24 bits at probe, program the
  highest frequency that does (Jonathan).
- "keep old values on failed writes": keep the new value in a local and
  store it only after the write succeeds, use
  IIO_DEV_ACQUIRE_DIRECT_MODE() and guard(mutex), and return errors
  directly (Jonathan). The note about a failed second byte moved below
  the --- line.
- "group cached settings in a struct": dropped. Jonathan's approach
  above made it unnecessary, so Andy's pahole and ctrl_lb comments on
  it no longer apply.
- "use masks for settling cycles": wrap the FIELD_PREP() lines at 80
  columns.

Changes in v2:
- Rebase on current iio/testing.
- "reject frequency code overflow": use >= BIT_ULL(24) (Andy). Fix the
  example frequency in the message (about 14375 Hz, not 14374), and
  say that the 10 kHz probe default also overflows at 320 kHz or less.
- "fix settling cycles readback": say in the commit message where 511
  and 1022 come from (Andy). The code is unchanged.
- "group cached settings in a struct": new (Andy).
- "keep old values on failed writes": save and restore one struct, and
  keep the new declaration in reverse xmas tree order (Andy). Say what
  happens when only the second byte of a write fails.
- "drop casts in clamp() calls": new (Andy).
- "use masks for settling cycles": new. Andy asked about the plain
  numbers, and Jonathan and Marcelo asked for masks in April 2025.
  Add the register layout from the datasheet as a comment (Andy).
- "fix swapped real and imag data": no changes.

v3: https://lore.kernel.org/linux-iio/20261209122901.168754-1-punnaysharma805@gmail.com/
v2: https://lore.kernel.org/linux-iio/20261205072727.72026-1-punnaysharma805@gmail.com/
v1: https://lore.kernel.org/linux-iio/20261127123303.144052-1-punnaysharma805@gmail.com/

Punnay Sharma (8):
  staging: iio: impedance-analyzer: ad5933: fix swapped real and imag
    data
  staging: iio: impedance-analyzer: ad5933: reject frequency code
    overflow
  staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
  staging: iio: impedance-analyzer: ad5933: keep old values on failed
    writes
  staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
  staging: iio: impedance-analyzer: ad5933: clean up frequency handling
  staging: iio: impedance-analyzer: ad5933: use x2 for 1023 settling
    cycles
  staging: iio: impedance-analyzer: ad5933: use masks for settling
    cycles

 .../staging/iio/impedance-analyzer/ad5933.c   | 140 +++++++++++++-----
 1 file changed, 99 insertions(+), 41 deletions(-)


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.56.1

