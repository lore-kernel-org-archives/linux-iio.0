Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768602;
	b=YOnRQld1UAi9lBeQFFBTRNcLKs5lyIfjewxASjuEkr4lCdbn0C0hXwgp6DTt4UERg85l
	 SOMWzSohUwn/DgghBYTtIpS+og6S3Cg2+b+qTUSw6jDtFfIcgL2p7K+Qz2KxdBTPbRqWu
	 CfLT/M5RZOpECkIdk300/V4OB4ESN7MQtBPkah34qextA1rWpqAtdSZ0vXK3kE/F8GzoZ
	 0isD91cAAYpdiyQlUNYklL4ZYE18xljwnsrrMX7r3csDnQLya5TCUxDGRn+5yzAOYoTgp
	 Xq1XLC37k5jnH2ABPO8rIQ0nxaLLtESoO1nlJey3P/Nq7eb33BOQjWV5crlF+tpow6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6DyLGPCTY2pTF7vdEcUR082g3yKOVVYLs3ZhRYEW9SU=;
	b=rQl+KzRT7iyw1ye4GHwazAh47m1dEQV+cyNYO7YIxOIXATEzbJt2L8rHjJg58vyTpDjp
	 /YpIFPbAPyU1SaMwIay8y+NmMvhZmAsl9XakVC296kgAOG8Ye47063gPGI/pnlbHWVYBG
	 raUDJiv/mm0kWgtXhxf63AdRghahQ1O9AggfHbBUmvkSqicDJ9sr/olX2t5GQdnD5q5pX
	 J9keZ4xhy6VKNtbRNOWly9oQ/YLzhHaebKLrbap5NPBih6miiN5kfbg15KBt34PnQ7BR5
	 8J20UsgGQZ4rKLaa350ga4MWBrbU5mStZSG1+S92CVI8TkGTCHlwxjZulR5eUhogrVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui8T9WzE;
	arc=none smtp.remote-ip=74.125.225.139
Received: from mail-wm2-f11.google.com (mail-wm2-f11.google.com [74.125.225.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791B5606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui8T9WzE
Received: by mail-wm2-f11.google.com with SMTP id 5b1f17b1804b1-4bf309e4aa6so25449125e9.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768601; x=1799373401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6DyLGPCTY2pTF7vdEcUR082g3yKOVVYLs3ZhRYEW9SU=;
        b=Ui8T9WzE0FyPxhJPzgqZnvmkOuoqz2UOYcAzmd5wV6MXqEPSMeqvtP+n0753PKJDDl
         dpYSIK1hdfcCrVBs0etrEM8LWD7gAC2ErM/7f0GpG8lH5Vz3h6KXlIIFcysflJfVj7Ja
         kxaUAaW2I2+b1G1JJF7uLKLYWxUvjB36QCenhucAznkEKduhmAAwNaoVK0Fsf8Uy/+w1
         IQpKRzV31zbVTVFwi+o/dTMoKj9BRbeB/bmJWdbZcOIgA4pnw6mLlSP+dAqhFsQyCfj6
         Eu3FmJ9Bv3su6N5layY//GYwzY026K1bShzec2Cb0E/GIEnc+mO3yYz2UAltci4He3JS
         xA5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768601; x=1799373401;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6DyLGPCTY2pTF7vdEcUR082g3yKOVVYLs3ZhRYEW9SU=;
        b=QHJLnmgVuhkMLglPtmjimyrBlc8fV2cvVwuj0SXBVRizNyNlFmacAQX972LrypdEu0
         yUD3kBLExi7ZdL/kF3ZXo/qRuaKQkDtDwiSs7bAyaihHlvg1HR0xk3C2MTJ/MnH9xfVg
         ykD6Gjny5oMDhaffJ2vQYCveNib1oVeRTrePaA7vFKjooMfRb5MAST/BGU4cjjHwg0pm
         cTmEj91DfzsA6NulTK+J5w2RdQWFG4M/ob33tuuy2VsGt8KLB6q12o5JKJ4Ol+r1jLKC
         sWf+ZTCI4QvIiJBNHPkwUgUmePyzdBLTf2QWH0hnHGRwYb8TX6BYoibhDbWPSe6f8Z5n
         Y1Kw==
X-Forwarded-Encrypted: i=1; AL+hErGQcSO7Wyl05sCSuU6wpVH9ilNR5Gnw6RiyVEao1I9e5vGofrbAakXAZN215Gv60qbQP2IUe9L9pqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgnnygOeqrSSPwth5KVTtA9FD1Iq0kVcQ9pTyhvBElxY8/4sVy
	sv5D0+f7IoHIQIF19eresuPSFmrn5FJIAws3rQ71dmJoecB4113cA0S0
X-Gm-Gg: AZFdTZcBlJYl+DcyguVN2dYwcnCjK9Y7TOze9wWePmfB/ClOj3DORe8nUlqfNTnf6Qm
	ItbWULw6QggGwz4rLf4fvqIhSnCBiJMpj8uVwPm3GW/Kh8Gmx6l6fJcxW/c8R7Z+PaWJ4SxeNcZ
	dO4C7yjs7rboNTM8AnWQPMdhID/1Dw7gqlmkYOe9Nsg4k4MnSAY87ExrYo7Tt83E9UrUlH4zfNz
	RNfeNoZKtvrfB2d5ETDU1uYONxMAmSlGC51qGqLakH7QXitzRaWWWjOGy7uTA0LCQucHV7w6B22
	emyF9ORsPtJYDd6+vgRt3ZD1oIrajWivuaqjQ9Z1FjxJsnl2+QphXQzlrdWK2ozVqFIRb2hOFIq
	Asn/cCyDVzoW0Pz75JZMQ5CU9m7ZXbnpFyDGPbvYsGK9TR9+a+Vtd1ULziJ1Mhh5e0mxevehvos
	/PtDt1SjILLhU0oLLTYJcEZ9G13z6S/JnfBJP1cFv/Hp9HeOFDvIT6qk5imdDbC9CuvfqJIvWW2
	Uurety+ufB+pchfkfxQcG0w4HEhRmhlswaTNJJFc3mE8tyOC5UVeY0bLGyyKzGpivSVsgU3LPkL
	rUEfNdl8AoSw4ebTu9DasKhJolrkbi8KIMQpoGAS3mYmJaI=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr451513625e9.11.1798768600704;
        Thu, 31 Dec 2026 17:56:40 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1005195435e9.6.2026.12.31.17.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:56:40 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Jianping Shen <Jianping.Shen@de.bosch.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2 0/6] iio: Report motion sensor scales in the documented units
Date: Fri,  1 Jan 2027 04:56:26 +0300
Message-ID: <20270101015632.1437-1-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The IIO ABI says that acceleration is in m/s^2 and angular velocity in
rad/s once the scale is applied. The FXOS8700, SCA3300/SCL3300, SMI240,
SMI330 and FXAS21002C drivers report g, degrees per second or
millidegrees per second instead.

Patch 1 fixes a separate problem in the FXAS21002C driver: asking for
one full-scale range selects another one. Patches 2 to 6 correct the
scales, one driver per patch.

The corrected values change what user space reads and writes. A program
that already compensates for the wrong unit will need to drop that step.

I do not have the hardware. All scales were recalculated from the
sensitivities in the data sheets, the FXAS21002C conversions were run in
a small user space program, and the drivers were build tested. A test on
a real device would be very welcome.

The problems were found, the patches written and these checks done with
the assistance of the AI coding assistant Claude Opus 5.6 (Anthropic,
model claude-opus-5-6), operating as Claude Code under developer
supervision and review. I reviewed the changes and I am responsible for
them.

Changes in v2:
- Patch 2: replace the range table with the scale table, which removes
  the extra lookups (Jonathan)
- Patch 1: name the read path function in the commit message (Jonathan)
- Patch 3: give the sensitivities in LSB/g, the code values are the same
- All: add data sheet references and move the notes on tools and testing
  out of the commit messages (Jonathan)
- Cc Carlos Song and Jianping Shen

v1: https://lore.kernel.org/linux-iio/20261230201012.1070-1-bayramgokdev@gmail.com/

Bayram Gök (6):
  iio: gyro: fxas21002c: Fix selection of the full-scale range
  iio: gyro: fxas21002c: Report the scale in rad/s
  iio: imu: fxos8700: Report the accelerometer scale in m/s^2
  iio: accel: sca3300: Report the acceleration scale in m/s^2
  iio: imu: smi240: Report the scales in m/s^2 and rad/s
  iio: imu: smi330: Report the scales in m/s^2 and rad/s

 drivers/iio/accel/sca3300.c          |  5 ++-
 drivers/iio/gyro/fxas21002c_core.c   | 56 +++++++++++++++++-----------
 drivers/iio/imu/fxos8700_core.c      |  9 +++--
 drivers/iio/imu/smi240.c             |  8 ++--
 drivers/iio/imu/smi330/smi330_core.c |  6 ++-
 5 files changed, 50 insertions(+), 34 deletions(-)


base-commit: a999f037d999464714494a93d3c784a0b8014c43
-- 
2.43.0

