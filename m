Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697299;
	b=AvJ3R7Bkr9mxrSc716vUL1VieX96vacYVFVocEq7tsoxhF3QWwISZoLUrLNoXhBf6lVX
	 ZFF3jyJivI+JeeMfxoYHbtlmybAdDbOvxzwoOofK6i8Vmcrht3JEjVKnBKxE56A5Q/sKU
	 mRWfmIQDa0qmYfIcts3ehqJ3JWJU7DpTHKEz5CL/yrAyQ5UIGjgE1H8eKBgYe/5HeM+EL
	 A4K2JrNJP5jTe8gQQILGKDHjMZPTahfVKumYue3hEUG4l+cowyaYG6IQgiEaqgYRF1mXG
	 FgN0cJpxWiS6CsohlwBSTepYLc7BeHn5GqYjLZluHmlWYjXDKMXDfTVCA8oziRm19ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
	b=EDSB2K8g4aH8qk5JONoItvdOHFmrxo11wZ4aNTpj/s8Ac1G6Yk/HoMTjo3BkVGI2byQT
	 A+WAGJtUigwnqO5msBPkOk6lap9gd7Hb1TLxEvv2+okORmiCJKc9tv6g5eV94bvAjBwLt
	 xmfcJNGOe39uCmq58Hm4nx3RG4qYEmq0rvJPt66eGL4l/nYJ8Eq/qv2Yud4k6Mk8vMvmM
	 OU9JarOu9bv6yuNV3NOvSdkNzYsLnAzsbscKO/GSDjK8dguFVbX2lkmdPmttx6h1n78dg
	 EXeEvgaqJ3oofV4EO2OjbhoQ75jhBILytMhblf8YBStmb9iQRZtodQnwEwRZBZZgP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B700606A33E
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B700606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949dcf80821so301806285a.0
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697297; x=1798302097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=QbEHSWRQjIioKTWMOThgH7qIhCyEpBcrm5xWwNT9iO2QFEu/lZN5y/yYP/jnYxt4oD
         eWyW6Oej9I3guofwCwlBK3HFGIWWu4LxQnvtuq2fyECABDBZoRoUBn6TaDb2DZ9WoYPa
         hUAMKxN/GPnIKn0941tjZOc6MpUZ+pypNYEk1wrs+1kg/DFJkl9S403oz2Q+0KME8uPy
         fBut1dU7Wt1Q4CPE2C8CaxQ2A6VB8IW0mvSA90SVwweepksboWdqSVvU2LKB1LiL7ihY
         nGy9E0MkTxFr8T4Obw3719iyOL3JvtR3ZwB7xEv90MDbcA6Hl1o89jnYQ9OKoulI/C73
         A1xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697297; x=1798302097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=o4RMtEHU7yvLrQGIEMdg12WyHD/ChhTsl4J++mxic4YEERny5HCNwd4qqWvgqk4bHg
         Y7rzTx0QFp/juhkb4HzgO73KxcsxOWiVJph1+liJEaImh+z3YFEKS5J3agKsD/VbBPBs
         QO8Ykxz9ifAexjnfJmwkHDG0HYZSvlsW97rkUskqlNIDDDns5Kr9njv8apxhJaIE5p4b
         cclcYLr6O7iAgAgYuws7sxyYyRzk/3GB4fC7Fi43IEp/Apw5wPuDVuCqLLTfs5wixIAJ
         PXw/VNjfnmQAOnJQDChnsRxTG2d7rciWIxDE3quA92QN/L4QxW6q+oIxF7Obk1KEwMJH
         9JXQ==
X-Forwarded-Encrypted: i=1; AL+hErGTk0zyYyUmU+oU3CLgODNkU8DGIax3At6PuGN/HuODkd8Ipnk64PwBB/bA5AM+0RdliYty/Pc5fkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkCAcyxPqIhLm6WGMgjfl8AAZCP0LlOY0dvh49g7JFmKC3Rg6g
	u252CqjT6s27BuqBcatzTOzAbDW/BPlFd+cH575hsaswKDRFrJig/SK6
X-Gm-Gg: AZFdTZcXyAemGj7L/Ulo6RYeyAl+Ha6CPVrTZRwd2kJ1r9BMDSQdLxPZ1uWjIG3B5+D
	yqRTtT8TpVeDbrAlAOsDpq3MOVk6Z24zsxZtsUiGqP14DQ90vIPjwoaBZK0NGU50/PLDQm04ggV
	Rv65v6JhOcZZy7NpmLP1U3nnLHbdwrIQ3ayWPeHGScD85kHqfOCO6J/5ZzNe7popDJIW+yxsXMb
	+AFYoQ79n6n1UClTJD+vPekk3aHgAk4OMJ6phKKnibxFrxauG+cfhLJE717nnImV/qgOOXNhu8Q
	IrbMf82sWwW9X2n9gDnzWWszd8rWu/soqssbadM4CfBvthaN1G3rJfilXYj+Rl9NwsQ9KlxxdpK
	uH2y5hKEHs6mu79RROXYS8rhk1G0C0xtCUD/SsH5EjkjmFjvdOEDSzmVxAtqpWgd8+cjkdQlsuU
	eUfrAYCUbQaYPcok/wTfPE3L0IcXo5dPbFu4Iv4aXWDMIv9RwQ+YC8Osru7Ufsk0uquUJMFUkvs
	3GnqPI2pJvXWwnCjgcxaS71IFLVMoBQp7hfqgaviHpiSKvuDc3p86sJPvA49aG/pN6LuYOhbiAP
	aRRY3xdMROX/ctfCzXYL8i8X4kX4UFlhO73ScUQWbSOSkqM2VJuBLwTF3XtZBogvsH+PGrxbBkl
	5
X-Received: by 2002:a05:620a:7001:b0:949:7dcb:c7af with SMTP id af79cd13be357-951dea60d44mr368850685a.64.1797697297306;
        Sat, 19 Dec 2026 08:21:37 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:36 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:20:59 +0000
Message-ID: <20261219162102.25791-1-pmazzini@gmail.com>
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

As Guenter asked in the HWMON_C_REGISTER_IIO RFC thread, this is a
simpler starting point.

There is no API for kernel drivers to read hwmon sensors, so e-paper
display drivers, which need the panel temperature from their PMIC, look
up a thermal zone by name.

Register the voltage, current, temperature and humidity inputs of a
hwmon device as processed IIO channels when its devicetree node has
#io-channel-cells, so that consumers can use io-channels without driver
changes. Only polled reads are supported: no events, buffers or other
attributes. Then add #io-channel-cells to the SY7636A binding, after
moving it to regulator, where the TPS65185 and FP9931 ones are.

An earlier version, using a driver flag instead of the property, was
tested on a PocketBook Verse (B288), where the e-ink driver reads the
SY7636A temperature through io-channels.

Patches 1 and 3 are for the regulator tree, patch 2 for hwmon. This is
based on regulator for-7.5.

Pablo Mazzini (3):
  dt-bindings: regulator: move silergy,sy7636a from mfd
  hwmon: register inputs as IIO channels
  dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells

 .../{mfd => regulator}/silergy,sy7636a.yaml   |   6 +-
 Documentation/hwmon/hwmon-kernel-api.rst      |   7 +
 drivers/hwmon/Kconfig                         |   9 ++
 drivers/hwmon/hwmon.c                         | 138 ++++++++++++++++++
 4 files changed, 159 insertions(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (92%)


base-commit: e6581ea5f055e3bdbe2d8333c477f8c4f939e49f
-- 
2.53.1

