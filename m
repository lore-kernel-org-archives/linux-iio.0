Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819357;
	b=gHiE01JZfKKcLlecfaUM2aVMbEyducZPw5WdXuwnW4PhFwhYZtCMFGaxxXSLdR9xHI9A
	 TE+xHJ3d4h64IUIX4wOfpHpN80E/xDH37jIa2hfvSVcOSailxBDXhpFFXGfKptjLha26z
	 MQTWVKooG2Q6+vfML9O+oJX921ekaVsEHX1dBHPkVN484HsdnU9Lo0caGSGzD4tiw7juz
	 BqFTj4JIdKxmmVB/sM1Wkzl04yHWpOS77kKXWhBTHyuIZlOjcNvK/6T6YSnU6JEyuPuCP
	 urLYnZF+CcdUiOOTDNCXXfneDk5U4K8RBvE+R7Wj3y8cW3IRDfbzN/ddEYY7EsNFVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9gEVYpxwdyU0ZpdH8OoDCWTOq8JyFWTTztoha19bE=;
	b=ts6gp9EeTQSqiIZVF0+08LaKOoitWdzrjPZy5AqsrDCn9P+xFUWrDcxCuTr6sLHC0j11
	 5OZAgNmxaNZdXkT2KmuUVV6kuw0EBzskh5cAECAR/3wJMpIG3dC66Cmco+CpRlU+eSs2O
	 uii700mD5Ovlfc/Hl2GVu52KgIR0iGlZfol+g6v+sI5Ue3D/5dQEVddE/+4hwYRFx1cbc
	 kvQo64U4KQvVMAJ5kvG1gPh5pDdOZNncjC3JHBDCUZmIsvED1tuBwImKJ+EvntittWv6E
	 v0IR5YadsD8y+86ZpV9DCRJsJfImJy77fuaJVBJb+hmoZR3LwVgDZEH16k9N9GZDrIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRaKd+js;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C82606A32F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C82606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRaKd+js
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so1917782eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819356; x=1797424156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9gEVYpxwdyU0ZpdH8OoDCWTOq8JyFWTTztoha19bE=;
        b=HRaKd+jsJtv9/8Pn357n6tBo4ax/fUmjhDKuCF6s8vtuOoNg4J5of8Ll+RzsJEH9is
         P311XEapb2rodYFTG+JdBlDyqhV2eFQ1W0MYUVYPB5+7av7pZz6WsSpNSuFeEDQLtgHb
         YtOhhR7rScH95AOSEFIYqhE/fi+Hr6qMAkCnw21MWtg/FI4S1su5ecqnn9jTvoIMzhwR
         mgSnQZCZTjOW5LvkyUSTaena8lC0QrDYFyM5BG9pdjUBwBIIDEITgTp5B5QtpvKcj+ub
         ZdQsveBmAj6pBDh3V3qdyD1km9v+dhjteGVEthiYm3UtQsQJbQqUz6KM6PVJwk2evpuB
         /Zng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819356; x=1797424156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hi9gEVYpxwdyU0ZpdH8OoDCWTOq8JyFWTTztoha19bE=;
        b=yEhtvMomTA0Eve4Wv+6rQ3qHB0moaR4qn/CMdq8CYrjx+eEfut8Qh7CCJwToIby1of
         jrLJHU7yH2wxdq2M73qGWliIfzs/gyiiAHkARzAZpKtfNyE+Ol2Sfjd9yY32yuf7CWxB
         FzhUfI6mGjGE33rfkSmG4SEluMHhzWogEdDzOLE1s5EVQRwXtQY/L5gVK86631V6fWAp
         TxC8RxziSrrD4SKoSTCYHagKoML+QuUfrTfaZbwU27zOAJ8wniXAWpFAJ/XlVD1mqQjY
         lcepidFK3o63AsXVMnMrMZsT0L1WzVF64TpYGG9BxTLsw23ZOjujVn0PDeJg2+wQru3V
         1aJA==
X-Forwarded-Encrypted: i=1; AL+hErFC34dJHOvt+KJ9yHmP6V/bfHpRU8FGZLw5mRhKZYqk40NZYXvN7s7JtMZMYZOV8PFPx26SP2UqC04=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBKEJqSmBnrX41Otjwct9vQiOyacz/ayg/4wv60VfLm58VQok/
	aASpHrr8K3J/NzwqGfPRU69HIBgS4LMf/htmde1BDSbjsaYGAjwFhmKC
X-Gm-Gg: AZFdTZfFn8qQz3cEpDUs185ZJKZmDkh/NwIoJM+XZ669y+13LFoev6pmt2oURwe2pMV
	02/RuWJJTMNF8/EP2m2JL141U/D2VhcDBfriA7tIsOhknjIAS+q2lNSlNwcOioscwwh2rYUQj8X
	hfeVG7TsowN0J4UdUhb7qr2U0XYXygEvEEPvFa5+V/VCFl3Wrs82zYD6pQ/o3xtvgzr9G1XVRgL
	aO1VkkVEMRsWaFQQ6VAm2s5gSVR51DahUP4bXOWu8VsBzOBm34T802zRXHh9pmTGsgLDxezJ/V0
	oMxGSZVSxJ+ttVpHgK1UQuCKgO7/h9EhFWQioddguazgn2Wp6Xsy9mcfsumWnLdpmgL30p4K0QG
	mmUbFFoONzo/g9Ab9uSLbBQmdvOhM4ygWGdaCizAFtm6YjF2JVd/5xifOFSpsZY4/hG9ZinYMB+
	wLvHA4dYF7ORQgy34dZUTh/LaSDZD2s/+5SfTwDTxBL0yrds43/DYVxntPqomcltGeF0WyoNhA2
	Ihy1IYMsuAA30MNhpC/Vjj4hC64fxJ9NA2moV0SkNqEobn/owWcwTvEPdRvsIbc3/xF4EL5VMFr
	XbU8vUzU8wMVxHfQMrC43TWcCHJ1FFIEgc8zq5iZJmtecJ0q4qbw0lMGDtAEIo4f/IYnBcM=
X-Received: by 2002:a05:693c:42c1:b0:387:2030:3894 with SMTP id 5a478bee46e88-389bc3aaba2mr2917948eec.35.1796819355702;
        Wed, 09 Dec 2026 04:29:15 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:15 -0800 (PST)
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
Subject: [PATCH v3 0/6] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Wed,  9 Dec 2026 17:58:55 +0530
Message-ID: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

Four bug fixes for ad5933, plus two cleanups from Andy's review of v1.

Patch 1 fixes buffer data when only one of the real and imag channels
is enabled. The driver reads the wrong register, so you get the other
value and no error. It's been broken since 2011 and the fix is one
line, so it's tagged for stable.

Patches 2 to 4 fix sysfs attributes that don't match the chip. Patch 2
rejects frequencies that overflow the 24-bit frequency registers, which
can only happen with an external MCLK of 3.2 MHz or less. It also lowers
the probe defaults when they don't fit. Patch 3 makes
out_altvoltage0_settling_cycles report the count the chip actually uses.
Patch 4 keeps the old value in the driver when a write to the chip
fails. These are less severe than patch 1, so no stable tag.

Patches 5 and 6 are cleanups with no functional change.

I don't have AD5933 hardware. I tested in a virtme-ng VM with i2c-stub,
KASAN and lockdep. The stub can't run a real sweep or give real ADC
data, so the tests cover register values and the sysfs and buffer
paths. Each patch has its test results after the --- line.

Each patch builds with W=1 and no new warnings on x86_64 (gcc and
clang) and i386. sparse, coccicheck and checkpatch --strict are clean.
smatch only reports the ERR_PTR(0) line in include/linux/iio/iio.h that
every IIO_DEV_ACQUIRE_DIRECT_MODE() user gets.

I used Opus 5.5 to help me fix bugs.

Thanks Jonathan and Andy for the reviews.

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

v2: https://lore.kernel.org/linux-iio/20261205072727.72026-1-punnaysharma805@gmail.com/
v1: https://lore.kernel.org/linux-iio/20261127123303.144052-1-punnaysharma805@gmail.com/

Punnay Sharma (6):
  staging: iio: impedance-analyzer: ad5933: fix swapped real and imag
    data
  staging: iio: impedance-analyzer: ad5933: reject frequency code
    overflow
  staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
  staging: iio: impedance-analyzer: ad5933: keep old values on failed
    writes
  staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
  staging: iio: impedance-analyzer: ad5933: use masks for settling
    cycles

 .../staging/iio/impedance-analyzer/ad5933.c   | 134 +++++++++++++-----
 1 file changed, 98 insertions(+), 36 deletions(-)


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
-- 
2.56.1

