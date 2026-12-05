Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455666;
	b=fOOH6t6orpc9QD6RcF+8Ci9oRg5EUATtb227O0xJEx/rGimkDgcfQGpr6MsGf18r54c0
	 lDu8gBrxPtZPtlq6HL30Xkm9itiIUW+qw+o82LUxMrRJgQO4DXiNPrBpDicxIpodi6E/n
	 HhRDXAkuRjOQt8eada7hxeRmDvyW0hx/ouTFKQ9eR/sH0cz4NJblgzbv+IvQjc4FbA3Iw
	 GA2AJQGvfPbb5O/LEwzrrvGY2drOf+oASqxKaQ98kF1u1KspnXNfA0nl8oV1VkddelMS4
	 PXYRBOM79gqa7TEWVBXW21MGWqhGQRFvH1Rbd4GVftqFMZrFgHdYsM9JlB35sMM6TmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Es6ge3osrE+1CZxeL9+Am9zxL0DsfzYWUF2hYI4wkEI=;
	b=iUrAfdwA51y14+S1RNL2oZgTXdbOzehTNjBRY0AhCE91lh7xjpLW7/pL2bw+F2KjLUR3
	 Bzq0EXL/Kp4nNHzlL4+3XWzGbGftgRfn/sXZbxUaJHD8G/DaWZHt0bIRNeACenhImbJEY
	 QdQx+beK054Zev1dDQnChUd2bOIVnEE22441lL/Wv3wujzvPcyReUliYHtiFenaUylzYL
	 krlNgpjwRBNskmmzJdrIveEogSqpfNnEqrW/dA/uLa2m0860rVMD4RI3L56lhE7BT+xn4
	 Kbx35jprRVicv98ibhKuTZOTT15vKwoPUwbCMoC8zUaxKBiibetPR0tDlzvdRFd2vfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NF6eLfbo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0423B606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0423B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NF6eLfbo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so2384392eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455665; x=1797060465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Es6ge3osrE+1CZxeL9+Am9zxL0DsfzYWUF2hYI4wkEI=;
        b=NF6eLfboQAwkgbXpf+0tsOjdlcdNg4Ha05SL4dhCYp8utk1eObRDe4qkayJ9kmrM4y
         dT/gg/ayRehq/mi4WjBkBiwzUxLfvE12AfktnZMnfpGTUPu25/M0pjomL744dHvt5oou
         K6UT0yWqAgnallWTUa1WW4ns8P4CZO5V06y2MIaboQyRv03t7/EYRaukWygWRCE2xJuf
         hgcDk1WI9RfjJf/yb2qpDmGlqbHxZmgbEa2+HTP5Pf1/jpxLmDpDMqFmmvDNOtjQ+3Y0
         9GdQz9m5ktI+SffFis2tgihO5sDKSLZSwhg9n5lFzfij7WaDXeS/NvQH9mlTr8ubGhzr
         dqWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455665; x=1797060465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Es6ge3osrE+1CZxeL9+Am9zxL0DsfzYWUF2hYI4wkEI=;
        b=1uPBs6NhzKLHoQiRFOnDmSOQ9Tj2Y0d6sJGCxe4km36kkU0M54eREOzKZtGzB4Su35
         0hJcFSVtsOTpxRVCbtrVDN6WFJs/8Es9g1dVWZ/ekQe8T83n512XExxAhln4916lYy3g
         sA3MHdIJSz9XEuaQcZAQBhaMUAUY4fK5rYOQj3nYDGJAYUrYBU665MF285HCw3gPnGc3
         X0ZUzO3T56CGiKMSYJ6y2VdjHDf6hRdb80oG9kURYZSNXgPV4ym4ruok111aQ+KNsKov
         Wh8W4GUn0sjJKufQRXaYCjH/Ry3OketIR1M2Kmz2hsM3ggX8JbtKDfCk8Hgx6Oerp/re
         W3Hw==
X-Forwarded-Encrypted: i=1; AL+hErFdW+6yOEJ+zfNQDFEGIoYrQXT/Wp/fdOUU7zoWoTxbhISmETkykkkzcdGU7p3tKzcqNfB2qif3x9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZGM2/8l6G3pEKBm1pCo7CVG+Tw3yv17q964LJwLeOLe3J3rGe
	dLrMQLGBLX51/j91ohLagNQS7V5QnLeWToJGucAf4EEj8g+b56LKqeye
X-Gm-Gg: AZFdTZdO2+s4ouLoG+bD+P5bn15Oyx112sG9dGGOQy9jtYhCR8dyP5ttyMHvbnZEleQ
	WFLczu2kqIi9OTIjomTWRLOJFNidrk39GFwJnNa1VoyibzINwC7cDR1y4wjyGPoyCHWOagqd5L5
	bqz61Ba7Udnl7TBAU6LRQwdgsrOQip+Mzqq8AbrBoiCGbSv2TTMcydIpyCxSzxRi5+UOwxZTnb4
	nvitcvm/CU4HPVCwzQnPoE3ivIY3lqK4HHFQ9zHEKoa6gZr6MAfuQTAve2z+gI2dEidFqot5JVX
	XShJr1giVJfZ8bSqfr4ZBryBqtfNgn5/s1Kd4mXAKbWdRN1kdHn2YacfguUk05OhRvgmLhAyTmT
	KbcLm4AcKKKdjoRXOqGbf3tHfjoaASZefFkgRww5S66x2TXmn6qNx8VzRF9uTVZdNO8DaofCsUk
	5rRSPoKuLj/QgKSeWPk2cUASnD1bXgSlgnGiY79zromjQkJIopLWPtzgLzW7K/23//tE9e9GpJ8
	OCtU9Y0XYPo629F0KCDlVvPmjgV/Y46jYZO9u3zsrJ0tXkKAMJGkGVuWvGcu8QQ8uKqjGKbFS20
	46l03jk6AvFnH0o4/njI/jVRFXgpGnXRfndONMct8J/6704miMVD6mILjXKCR/PIPbd6NZA=
X-Received: by 2002:a05:7301:5156:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-387520ee706mr4579124eec.6.1796455665009;
        Fri, 04 Dec 2026 23:27:45 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:44 -0800 (PST)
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
Subject: [PATCH v2 0/7] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Sat,  5 Dec 2026 12:57:20 +0530
Message-ID: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

Four bug fixes for ad5933, plus three small patches from Andy's review
of v1.

Patch 1 fixes buffer data when only one of the real and imag channels
is enabled. The driver reads the wrong register, so you get the other
value and no error. It's been broken since 2011 and the fix is one
line, so it's tagged for stable.

Patches 2, 3 and 5 fix sysfs attributes that don't match the chip.
Patch 2 rejects frequencies that overflow the 24-bit frequency
registers, which only happens with an external MCLK of 3.2 MHz or
less. Patch 3 makes out_altvoltage0_settling_cycles report the count
the chip actually uses. Patch 5 keeps the old value in the driver when
a write to the chip fails. These are less severe than patch 1, so no
stable tag.

Patch 4 only moves three fields into a struct, so patch 5 can copy
them in one go. Patches 6 and 7 are cleanups with no functional
change, and they come after the fixes.

I don't have AD5933 hardware. I tested in a virtme-ng VM with i2c-stub,
KASAN and lockdep. The stub can't run a real sweep or give real ADC
data, so the tests cover register values and the sysfs and buffer
paths. Each patch has its test results after the --- line.

Every patch builds with W=1 and no new warnings on x86_64 (gcc and
clang) and on i386. sparse, smatch, coccicheck and checkpatch --strict
are clean.

I used Opus 5.5 to help me fix bugs.

Thanks Andy for the review.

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

v1: https://lore.kernel.org/linux-iio/20261127123303.144052-1-punnaysharma805@gmail.com/

Punnay Sharma (7):
  staging: iio: impedance-analyzer: ad5933: fix swapped real and imag
    data
  staging: iio: impedance-analyzer: ad5933: reject frequency code
    overflow
  staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
  staging: iio: impedance-analyzer: ad5933: group cached settings in a
    struct
  staging: iio: impedance-analyzer: ad5933: keep old values on failed
    writes
  staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
  staging: iio: impedance-analyzer: ad5933: use masks for settling
    cycles

 .../staging/iio/impedance-analyzer/ad5933.c   | 90 +++++++++++++------
 1 file changed, 64 insertions(+), 26 deletions(-)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.56.1

