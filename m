Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464785;
	b=LaleEoOC0nPRS4w2ApwoF/t4tWK0YceRxvWttlrOYK52IElHdRmYrCKz9NmI/U1Lg39P
	 5sep7dSgQjwL1JqXIz1cScxj61Gs3lrdwWLixS+sTlTwGr4/acFjfM63DwtpOIuSmgrqN
	 05Ibi8RC3IqE/perQ004Lo9jKRB5rKe4JWy04JLNpCIL2bBqycXN+nwDTBa44tQB0qW2i
	 sO7Pbm9F3VkPXj5oXOgrxPlfKcY45H7bG1pUMNTADTvpzRzlrqRTB6NOnm0hGhBUzTOQS
	 x9AE3NHNdkgxgN20UGp5rdcLZIZBrkgRdFUGo8tmcVdtPAl41CPn62ZDVXRjD4nfBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UBeNmBYlw94wXM7ZbSQf1frjw4/D83jQ+9upGijgV2U=;
	b=JFXsBEBCFzt9KDXAqoXJe8UFfHo3npExS7HIn8tET6z6J9iNB2hREZKHtHPX+9Rwde0u
	 LDGrdfUlmC8jlcU7n1cW07MmjBcUrtGK30RzIBNROAclVoNoM3lkkf+ykTiyJgoWMVr7l
	 +DvfrQ3JxmFTSXcyqTVZ9W8CmLhc4vtNY5TmSIwJjrrrniU5lqAbEFmgFnm5R0NFt/puq
	 md3ir3DtO5jCdyxaIY5ZowQqet+SllLxHkSA/SJS7BOoIiwfS62z3GLqyqGAGZ0IQ7b5W
	 wCzuyjWWiUNmPeE6yCW7vgrkcSQsoF3tYPp0R278rIQszPA75gTbGhTqQwyGx/mC/RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO+ZH9so;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95F4606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 09:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO+ZH9so
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so4176119eec.1
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 01:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464783; x=1797069583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UBeNmBYlw94wXM7ZbSQf1frjw4/D83jQ+9upGijgV2U=;
        b=WO+ZH9sowAcIhQarB41gG2gnKaKlb9b1VyoGjUyZ0NTXNlabx/3C+4fg2UtCWI7R10
         obnOChwVJKXn25XmC9LeOLCQ9rpHK9VSX7O7e6ig5YmIWi2tZwsf0RLVP8YtadDJaO46
         nZhFAcwMMzCRsM7/Y6KKI2TBIb4I/NsfWacaKafeEKfZqe0YygdkzUOE1Lh5Bj1kCamj
         7j+12R2BJkk+kA5LcmXeNrhT5wtnEaSPvW3EgE7Kkyhv3el+paMOFRcK0J5+SkwEBNVC
         PN2vX5MnIDVGKrKaSHhjaCft3ao1MnMF+U7x7m7iv9/XxPqTg3E5jDv2DHiKF6IaNkvY
         hZrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464783; x=1797069583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBeNmBYlw94wXM7ZbSQf1frjw4/D83jQ+9upGijgV2U=;
        b=khHqCWPc44Tu5hd7spM5fcvAxEF4ZkPTw82l3iE75rnYtAlJ80HhyPxTXGSYM7TQuE
         MyAcHeJlSgmRy/mE2KmJXBHCD9sziUri13hqkTVxhyaOPrer4Fuxh+e8MRo5ue2OH9lo
         kB/odMuj0TEIA8r4kxdR5LG6miVUG/4iqB6uSaT7KOwnuIXZEMarEe4IxUGvrlgdOTRl
         p7Or1Iafry9KsMk+M6KZhUe8IdVJmVLoNHmCicSSt6KZe3DdrIzyCk5/gjtd0Bko4aMp
         M7jwo1sZIc3QNBMVeKnwO1zlpABWd6UOEbSZqmXddobyj1M50VvZmX99ygy2uHi6GCtO
         GqtA==
X-Gm-Message-State: APuU4Z9vh1vXwB5wKUDMScvf1GATPxskf/s9McloUzUypBm97c/vns5Q
	CYJERdpFPLaU3R/zijCR2cuqYskK8nhGn4Jp0Z+j9wvhWZCQUW3PRX0R
X-Gm-Gg: AZFdTZfEXWVZ6sNZ/F9FMOb4ULCwIgy6Zun7K3FmThJFmgaxuK8nGytftxeszNduwiK
	TJnYJwTx6hv6RrbdH1Mpxpw0AhbZEmxMnVX3MMtvi6DTg4YzH6WepQoYyOjtBMeDw3MmCi0Fuym
	arnrKY3xHedO5JDM8i8E+Pqo1cLcxo5V154widq/5Z8bM0UwUrU1uIBK+mPDx6t8uj2XqKXZI2X
	diK5CVVJHQPR/Wrh6XwyA4bYDLWpn3WpzpBzPBDMspP7sZjFYtDTOWIjq7jOBrzwOP6TueE5JQI
	ACE+ljC5I7hfhMjK1+NzE1nG9njyMgKF3gdjIzz77e0jEXKqbBQT9u6GL5NXulOTlZ+40LLpSp4
	JBTQ5wI//ozPEUusKQ5FWU/VbcFO/rDG2siLIJu4hsI/0KLU/UrDYngfKKzl8LyIIWQcH382xVJ
	pLSWGJyYbM6X7j73Yk8f6+QWsH3FNVDdY1Y2w70B97aKG1xzUuaIP1YAMnvcTS8oakowOrDPsIc
	2ynhnj8DA7MuKPF5Jp7oyEnS7xe8XHvGuVguvvFKR0FoUoG26eusYxU+OQa5QcCrhcgbYU98+Oq
	C22XQwvvF5fLBZLg3lJf/XJi+iSZsT0KnDLPqeJWGUximSPzHUPi7RKdYqXj/w==
X-Received: by 2002:a05:7301:10c7:b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-387521691dcmr6390445eec.10.1796464783459;
        Sat, 05 Dec 2026 01:59:43 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm16860064eec.15.2026.12.05.01.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:59:42 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2 0/3] iio: light: cm3232: fix remove ordering, locking and calibscale validation
Date: Sat,  5 Dec 2026 09:59:06 +0000
Message-ID: <20261205095909.47225-1-vineet789thakran@gmail.com>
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

This series fixes three bugs in the cm3232 ambient light sensor driver,
all present since the driver was added:

1. cm3232_remove() shuts the sensor down before unregistering the IIO
   device, so sysfs accesses in between can read a shut-down sensor or
   turn it back on.
2. Nothing serializes the read-modify-write of the cached command
   register (and calibscale) between read_raw(), write_raw(), suspend
   and resume.
3. in_illuminance_calibscale accepts zero, negative and fractional
   values, which give meaningless lux readings.

Patch 2 uses guard() and devm_mutex_init(), so older stable trees will
need a manual backport of it.

The series is compile-tested only (W=1, sparse, checkpatch --strict);
I don't have CM3232 hardware to test on.

Changes in v2:
- Patch 1: add Joshua's Reviewed-by
- Patch 3: use explicit comparisons in the calibscale check (Andy)
- Patch 3: return -ERANGE instead of -EINVAL (Joshua)
- Link to v1: https://lore.kernel.org/linux-iio/20261203165254.135545-1-vineet789thakran@gmail.com/

Vineet Thakran (3):
  iio: light: cm3232: unregister the device before powering it down
  iio: light: cm3232: serialize access to the cached command register
  iio: light: cm3232: reject invalid calibscale values

 drivers/iio/light/cm3232.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.43.0

