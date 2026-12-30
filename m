Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622796;
	b=TsE1l5jjO3Hi9zemo7flpDjHk5Sd+l2ZCqQRRLf1qlhxvrq4thUymy2y47AOCOpyv/Pd
	 o8VMh9kFZM2kZQSERBQ1ozh/ihvqByhpTlbJOTknFu9UZox7ljbx+nyT2+UiJwKcLAsGU
	 lkPzNkDUE9h4ZDcOs/Vo1Atu8aaQvzrqm81s1gA5ociR0oBHxATqQds/ado6RUGLm0P5N
	 zE5JFKhXb4BmdKsLjM5a2Cmq4Uc2ZNSjjare0/dWO+GWcTMo60e2BX304fr8YbFFUEmMV
	 WgOYsH83CH6XMPEjlGzBpKXnMqLKbKMrmzOKpB3eRFXdWKqDBbxlkAskI3Qf++y6cAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7EW6OrTLyfboGBuJXFjf8U79F7mi7UWHMq84WTA0rYw=;
	b=JxKCaDd9EIrc7E7jqYF3g+IQdFsZ/YGNYWAk86D+fqnOj4ACe/s5n+F2jCDszqBycbfT
	 eGBuMXfP62K4vX61shzSRS5wB4kBxwx4aPrNfzC+Jjjbjbmos8gLQU4cdgUpoqxoy/tO9
	 gNEYNfgK8WNz8IxravdNk7pPCMC8OxS3Q06nebeE2QPIpzWTdtWumk4+QV2wiB8E0YBgI
	 7mOTkpVqa0pBVJ/Fre29FO/GILta1mU4YFY3xjEeu1FvWIKH1YWkYsnHtsxiZRxPI8vCB
	 9v3bDsEdJJCq9k/IA3BGYrpoDyT3g4dCn+ufTuI0D9KgFXtIIUl8gh1NW4e7r0aiNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tVXbckY;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76707606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76707606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tVXbckY
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12683025eec.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622795; x=1799227595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7EW6OrTLyfboGBuJXFjf8U79F7mi7UWHMq84WTA0rYw=;
        b=0tVXbckYRS1YtLFDKXvmn3BA2eiWcvkmCLr/mCbs+32hks1XMjaqE/S9sxe41DEkNI
         YSm7vhGO5ZshAlr099Yr2zx45bw/n1EyQvnN7VeWF4a9rk2W/jRb50dAIrPkqOxDtIY7
         94KGxj6zb9Hee/cJr7ppRNF/eTxuhsK5bq/nBs7Prq3AooVPOo6loalA31jXpCeSyfg4
         IboX1CfHaL6PI6nHFv0bCS0QliieUELKa3kU3pvvMf51Cr2oUrQB4BmAWfMML0ZPU5fy
         BnhOCA8vWgqJo6eEqCCE1FgUYifqymbxtpSMdsrpte5icBFGRbdupqfSUp4FPYQWbi8S
         ZpVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622795; x=1799227595;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7EW6OrTLyfboGBuJXFjf8U79F7mi7UWHMq84WTA0rYw=;
        b=eMgXEqMlxUXdpV/HZg5wUMLCeBcFHVBNJw/jYqGpSHYW5UQXeKy8T1Q8kBsgLarukf
         9mxTn4njc/+aQwLnRFviXpYek02f4r2swjuGOCWwi3O1MMigbtqFuDBEIEdupKYe3all
         TBu/G0w3YFyI/qkw3hSzGsgTz9GBsqzAz2RmperCOMbkxznkmLXI2F8UwPGb+gXdVzyy
         Y7/zZ7rVW2KmvQOY1Hfdsa4cjGcjcFCO5ViW5HqA7EM1sVdknqhpSokuEK8h9rlQl73M
         vAB0e5GXuS9DUO/e+PmI/T8zbl44AaHzeU5W7nknmoHq0GvKCvlAI0s0oMaouRk1Sgqc
         6t5w==
X-Forwarded-Encrypted: i=1; AL+hErFh+3TCJ8lUyYdrZNuZZMo+Po+awJfjd9IcEnJpIa5zNr8jo157eloHiryHNzsRBLydGxXoPBrJB0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4a9kh3SxMJ+yMG35wVaxR0bLJkrwDKNdhG5KRoFyuGwLujRDh
	K781/OwTECzkdRvbHbzbAht97BrWNXTlgXg0HZfXNfa37YhLy6LUxnHs
X-Gm-Gg: AZFdTZfbGdlOjasXyOpJ/FSwqntD6TY1OyFtnCa2Z1e6upnlujPTOqQIRHtWZam90fX
	40i80EKLuNX0jqiF3geDCRxEMUB13oaYNr6FlNxqrUlxJAftKBZc6V4kF+fcTAhtHoBRBTC8hre
	QDSBf7dSAbFrr7x/S4jigLx/Yq+br7UXToDpoAcyhRjhJoTiTBFlvZpxnn/AgPn/9rI58GZPZ3u
	wNUroxS2SdbX/2ESwZ3KR0TCHCj4ZVPhTNJJyo1yUejnPzVT8cwcYDTjQXb186i6PJD9xL5laMZ
	NDHw32LthXH3O5J72ih+ifIg1nwKFVHxou2dD/qoUYAoHc9sTBaeRb5AtXj0xmi1Lfi2330lFNo
	SYxDPosaTU6f49rZCCuRcaIRCDOOc6vOWqAzpM3lV+OL2QlhUJBDM6VTcolFYv+LccCYgDYk88D
	UBo3PEqweWNUPsmHXF41sT25B0NOyChvE8+1zVWhVq7AIFMXdRmrs/G2zdmTvzLinrVdo30oBLl
	6IHa1qDyJMFe/ROTj2cOsjpkEmmdkslmbzeA1x44nqekQorQ22Eoj+vLe50m5taY+OdmZmAtezT
	EKBESbyZkD9vhTZe4AB8GNXVS33vSWhVJpy9CoAHEPu8DPAwBUELtHT1ILLJ67qT4IaGpXyR0W9
	ywkyy68OdU1gH3u+XgresTjXpX2CMIyCvecswYZsv+6sRkggkTj6IM84ZKXSKkrd2Y5DrkllZAf
	NF3FlEmcnfEHUzEiQ=
X-Received: by 2002:a05:7300:8185:b0:38d:8b1:dd7b with SMTP id 5a478bee46e88-38d08b1e2a5mr34985272eec.16.1798622794535;
        Wed, 30 Dec 2026 01:26:34 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:34 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] iio: fix runtime PM leak in kxcjk-1013 and bmg160
Date: Wed, 30 Dec 2026 06:26:13 -0300
Message-ID: <20261230092615.60433-1-grondon@gmail.com>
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

Both drivers lose a runtime PM reference whenever the motion event and the
any-motion trigger have been enabled at the same time. Jonathan suspected
this in kmx61 while reviewing a different fix [1]. kmx61 has the same early
return, but its power state helper also tracks per-sensor state, so I left
it out of this series.

I do not have the hardware. This was reproduced with the real drivers in
QEMU, on top of i2c-stub and a simulated interrupt, reading
power/runtime_usage. The test kernel was v7.4 with the two drivers from
mainline, with the new default_trigger assignment replaced by its v7.4
equivalent.

Usage count after each step, same for both drivers:

                                    before          after
  enable event                      1               1
  enable buffer (any-motion trig)   3               3
  disable event                     3               2
  disable buffer                    1, active       0, suspended

The other enable/disable orders leak one reference as well, and end at 0
with the fix.

[1] https://lore.kernel.org/r/20260512120356.40839-1-m32285159@gmail.com

Gabriel Rondon (2):
  iio: accel: kxcjk-1013: fix runtime PM leak when event and trigger
    overlap
  iio: gyro: bmg160: fix runtime PM leak when event and trigger overlap

 drivers/iio/accel/kxcjk-1013.c | 2 ++
 drivers/iio/gyro/bmg160_core.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.56.1

