Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401699;
	b=ASoNW3LS9gI3Up/RSU7m3GeJpOLLnSoGbJc9VIXzT2kizBhdOSKhK6v/aVdLs2OMUFg8
	 GbCttgEnPaxbK4BEfsZ/M3YdPDVJYh3pmwKmP4yOLh+9QV98IjRDVem0OcnCqV/DXWst2
	 jaeWvLi7RxXPGuSglPpb/NODEOt/jr5o53Iz/O1oPucsLJn85gres4T+MveDENe7yqKsF
	 u0WQNVhw5LdyzGbeFcLi9VFKHfuIgg3BQ9YHJck/1abRQAZOxK8FZyvPS4OPhPnn0IBjR
	 2G/XlxCR/1aIPLIcsJvmFD1P815WCUC+RKcQ6Cr2XoY6tE2IhDM+64V6wQaDYP9Rzqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VUUY+lMXw1vlO0+oRS+U3Ge8bPXP91hpE2bgOxkCczM=;
	b=HxXX9WzKdn4CJy+GFcZnu9tCf+Toye7vGrwKM+Jqt7dG/XS6VhnaLOfrN/TxGgjSat0I
	 k9ocW8mHGUO32rYI8VYZcKhsE7KFMr88E3Q2j8wGm5KoU9U/TEZH8NakTIui4sYlNwZ52
	 8xARtp+ewChpRfn9W97RZpvYOuuclpD0GWPMEa/ZV0YpSObDWEPS6oUZxyhFqin9Cn3hV
	 ttSs9GMGObEHDXUnBvNofdFB9EH+0MwSs/LNNFPQKP04JGScHeHC7tofkB0lHzjX7oE2g
	 y/nf3Z6KSXL7Di0JZg1T4+K4GKc/KxgCgkfuyXHNcUCOGPW6zmTiQTs47yHbMZTKL+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mbu1K2ie;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A03E606A680
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A03E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mbu1K2ie
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so1613049eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401698; x=1797006498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VUUY+lMXw1vlO0+oRS+U3Ge8bPXP91hpE2bgOxkCczM=;
        b=Mbu1K2ievm3wTAkQMrklJtiHZUyCXXbCj0AcgiXx88/Tizxk66jLs39ozjcQtqQ4Yt
         O6N5UCU1DNasOPqjQvaLy5AKcsPMURGhtfSmsZn8ROgAyeIj28PVXwL2kDyqnXj9p2P8
         DhRPxZmcb+7CXCTzW0lrHsyZH1SSkvu2p8TqTX9WLdfVp9tix9pFcGp6jl/x43NA/i2z
         9g+G//m8hLIw3rYu7UBh420iPdeDvjiH1+JFneHNTbFGH2txDnB/YV5jw7HUpoeOtD9q
         9/eqSa/GJRzHROOydxZevzBp08yK4l8oNqmzR4Mk2uGhmevTo27SqLDgB+fb9DW5kWHD
         AQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401698; x=1797006498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUUY+lMXw1vlO0+oRS+U3Ge8bPXP91hpE2bgOxkCczM=;
        b=1cbtHvbRzd2r3ulkiHK3r3vN8GXbN3E02nkrxzToyczYhYVsqs5qdIJMN216p/rsXY
         zdIZIMIT39mJPKa2atwyn4TpC4qt3ProtOlXdZRc2U2DVI/w1xjEH9CIUqZun68RC2/X
         gwAFdtljKzMB/l4bSVXzbCi59mfy47FzY/SAHfPiv1UpB6MfNNtzJ4GFTfq2LJsygxH/
         P3pP3XeC5UvBgWOdlIUXKrVIdSwOWVe28bpV60E/7BIjBvTC2XNMosHGFOY9Ne0m6tGV
         Ld7CmdwFlG+jKOWK/rpKqdH4G+zgg9LKOrrpVowWqRbhKRQI7ev15opKUB5IrlziuRf4
         py+g==
X-Forwarded-Encrypted: i=1; AL+hErEUSy+2QqIiNQI8vLPfs0VT1quo08hzDeCSvvortghSmmKzgrKplxRY1K31ArWP7BUcGk3Sr73e3kU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+dLHH4s3FfBic38kHYhq2oZeKEXYBmIDfriImjZpw2k2JQpuz
	n9a1TvDzERUXmJl59uUnlHbL93rQcFqXsHkz+o5AmoDSjIWC1Cx7sSuy
X-Gm-Gg: AZFdTZehQWbE8UXtmf4E4RlGnLeUNl1yD74yM9mI63dqbxWWm5zRHp2DtPDhFzSyLMa
	o0sigSufPDl6EFoM5/v/XrJDqfkTWZW+R2JyAhC+H+OVmyzQhcgbcMvtEaX96kQ/9Ny2KYR1c4k
	f/w5zXkB1Bb4J51LuEn0dUvN9wA4T/7qKkCRPWa8q7MKqM6Ln4iyC7z+V+sB8APEdZdFFswEZEL
	GHjXoCy5b8k1BYbpu/8zeplSmp0IibavjImRo2+qNS/j5wREHUFtb75MyfK6otZ3jy2DiV33Os+
	zOn836A/t8lZ+tGKemhiVBAjmoR5vYBUJkII4SKS5YkfIcd6ZR2VUBJgwxKXbuhZ0cvAQjzUgGk
	6Gw0fL2EDGToxGTcq6DG99Kmn30ejx3Ibbo87VURPHpZE/zvkWcYCjt3g35uHPzrF0bUiirwtUD
	/qgzRenq95EdA5Vb4TCMYYwX1+yyK/uDmcD4Rd03tcw9kLYM7/70ie/T0Dp7HxkB1OB8tp9S8CG
	KmrkbOemJzTgOcVx5KhDly9w8/jrKKkQH/AWAGlRTpD0sIJNMdvo9NzloFFm1eMviMXlQPRe3Th
	ykh2Vw8wSyxvN2PGrZLLdEQ7rXSk6yL/8qPYzBYCdPre3fz3A5dCad6UfJB4qX5rtN08enzrovl
	YF5v8HaLDGBuYRHZdG3caXOydKMGsUuy35GpNbXNOAfrmgkonb9+2zyHX2mCVOqTO5YYAPzfzXK
	DIar+LLHxqXvflP247nywVQgCUfN8UBWODUWz1k0MlhQ==
X-Received: by 2002:a05:7300:cf0f:b0:387:44ca:2d6 with SMTP id 5a478bee46e88-387520af3bbmr2456157eec.8.1796401697284;
        Fri, 04 Dec 2026 08:28:17 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:16 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 0/6] iio: proximity: hx9023s: fix sampling frequency, resume and event value handling
Date: Fri,  4 Dec 2026 21:57:57 +0530
Message-ID: <20261204162808.923774-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Five fixes for the HX9023S capacitive proximity driver, and one cleanup.

1: writing 67108864 (or any value for which val * 10^6 + val2 is a
   multiple of 2^32) to sampling_frequency divides by zero: div_u64()
   takes a u32 divisor. The check added in a318cfc08537 only catches 0.
2: reading sampling_frequency indexes the 32-entry period table with
   the PRF_CFG register value unchecked; the configuration file loaded
   by hx9023s_bin_load() can put any 8-bit value there.
3: resume re-enables the chip interrupts only when the trigger is
   enabled, so threshold events stop after the first suspend.
4: out-of-range threshold values are masked into the 10-bit field
   instead of being rejected (-32 becomes the largest threshold).
5: same for the 4-bit debounce fields (16 becomes 0).
6: cleanup, no functional change: get_samp_freq() doesn't need a
   64-bit division either.

Changes in v3:
- 1: compare with 1 * HZ_PER_KHZ, and write the division with named
  constants, MSEC_PER_SEC * MICRO / (val * MICRO + val2), with a
  comment on the units: val2 is in micro-units, so the frequency is
  counted in uHz (Andy). Same values as v2 for every input.
- 4: reverse xmas tree order for the locals, and the comment moved to
  the line it describes (Andy)
- Rebase on the current fixes-togreg

v2: https://lore.kernel.org/all/20261126213710.1047676-1-kapoorarnav43@gmail.com/
v1: https://lore.kernel.org/all/20261123165255.239490-1-kapoorarnav43@gmail.com/

Yasin, if you could test these on hardware, Jonathan would like that
before taking them; I don't have an HX9023S.

Patch 2 assumes the whole PRF_CFG register is the period index, as the
driver already does; I don't have the datasheet to check whether it has
other fields.

Applies to both fixes-togreg and testing.
Compile-tested only (W=1 for every patch, checkpatch --strict clean).
The checks in 1 and 4 were tested with a userspace copy on 32-bit and
64-bit: all 32 table periods are still accepted, and the threshold
check matches the v1 one for every value.

Arnav Kapoor (6):
  iio: proximity: hx9023s: fix division by zero in set_samp_freq
  iio: proximity: hx9023s: check the sampling frequency index
  iio: proximity: hx9023s: re-enable interrupts on resume for events
  iio: proximity: hx9023s: reject out-of-range threshold values
  iio: proximity: hx9023s: reject out-of-range debounce values
  iio: proximity: hx9023s: use plain division in get_samp_freq

 drivers/iio/proximity/hx9023s.c | 55 ++++++++++++++++++++++++++-------
 1 file changed, 44 insertions(+), 11 deletions(-)


base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
-- 
2.53.0

