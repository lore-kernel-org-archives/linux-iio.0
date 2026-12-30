Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661416;
	b=z6p9kP15u4la7zY7+dl8moTvKqbwvKr9ppESG3QJOLoABalRo4yf7BgwB/7EvPJD29LL
	 9h7E7Mt/02dxpJxVy0/st63CsnR/klhEBK9ig5kuDN0qRgymD7TlsD3unXorA3uEpUoSX
	 ddz96erIaZcSTXmRtDJOU4j7M17GS05DgD5N5p4AELjSaxBHD5B4VZq1iYTQASUzFeMsB
	 i46yDrva8j+vxvoC1bPIOz27p6AteUqlZJW+FKA54GD1aHOCtqEmCDWrpikt/sxUzwtz6
	 24Qd/fkq5UCgJkDyrw36D2dlIBY0aPwOMU7yxUZx5z+H4+sF1qt+2+pZGjNXPbnkYsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/Ptl1PDlXuBEIhBFuvJzIaxc5j2ure/A5y0U0SsKOEw=;
	b=0gECsmcCZ0kfIc1KujbFOLBEYThpkocGiwwN+CPci6t89WK1QXASCp9YZfNfeZdiqfW/
	 LEKxjYKiNGje3gd/kL+DAq9RDOd21GcPTfghf8uxaSK2Bm94Kv8ykyspRZ3nTehDU4zkH
	 tm7RbVTjkYeBqrFRrO4TbM7NHF59U02yhBlRcBIgueOZ4VpN26eMQ63GIa/7I5fq5VfhV
	 8iobw2OKaspWx3AsMRrOi4x0I9mpvW4yXJX3tdAXbJesyVGNns59zQcRlYa5GML2YtfVC
	 fd/hEd2Zic5/EqPFasD58SdsPb7YOeJez5+22+A+B2WKZgXtzYmoAHvw2OWPVc4Jt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+bohOQn;
	arc=none smtp.remote-ip=74.125.225.74
Received: from mail-wr2-f10.google.com (mail-wr2-f10.google.com [74.125.225.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7826A606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 20:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7826A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+bohOQn
Received: by mail-wr2-f10.google.com with SMTP id ffacd0b85a97d-4f17e96aa1fso249782f8f.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661415; x=1799266215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Ptl1PDlXuBEIhBFuvJzIaxc5j2ure/A5y0U0SsKOEw=;
        b=t+bohOQn73623oWUwCwNDF8DusR4gbxOGBRS91qHV5a9dLYFV2Jkcr011N6RW85ZlC
         koM9GuVeUf2rnMWnjeh92bcrTYM6Lu+Z4HlIyYXPZZe7ij317fs9bYlJxUXImvilMSKY
         UBasYeSc4e8po7txQBj6vjdTCtktAihH2mwRfX6MKFFsquP+AYIH0wVtDl8nAzh0v+oS
         8o7q6uMkv0lzwv/dAduifcMdqzWJg6setYCP6mQpxN1hmlYOSqYWByGdHCaVkPzteXmk
         joZ4+XnbO22HSWXWLbHAHMVLn5eCzgrvSvZTuBpEslh29IgASYVccIRWezIveAyuTqDc
         EILg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661415; x=1799266215;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/Ptl1PDlXuBEIhBFuvJzIaxc5j2ure/A5y0U0SsKOEw=;
        b=o9f0HeG4or7Ibs8BSpmoibJFVjvYluh/eDg9xySjhNtSjEUPxmfPcSmHbkI1zISgKC
         /ZLoiBhl0+LcEBQS/TQnZ52lUB3n4mUWBLhN/Gpl4gNFKGg1lAk67cPcm3xrdqx4ohws
         XAQZkNE8Hg2AyUbVWxykevm9tR28oR1/xrptK5EIDNYinnCDfYsiBPZfBf/ITGh3J+TJ
         LMp744FYp6q+E322DmI9OfZcVqsvvWFlnnAE57NmQXfJYx6eGkor1w+rbATBYgdC2sd5
         6LupLAIMjkKfhaT5of7n1TMPPfbPYEx0gkkSpwtH+aF+b1CVJRkxxiI5q60MJTlA0uon
         hEMQ==
X-Forwarded-Encrypted: i=1; AL+hErEadZIFEc7JFm+f85SUXeD3k1b4M2aLMiBJIUQ7Of5rIw96N8ojCmSzAhdDfPLhCB8yV3GmW+/DGC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbyKCLJVeRo+UP6i3mWEtaG5UbBwip+fpai4M22WKL3rDx3//t
	N/FN8+YJFJH9Zz3/F9KDiXUP9XRoswBoJ0kb1PbM6r0miW0RTGBtecETFhGJlAR3XAPysFav
X-Gm-Gg: AZFdTZfpMahKvkVC+Z9z7XiozA7XXbkJlGNZ5wxG0pXVi3nPE2SPpnkpbQZrdG1coWs
	p93i513AdFBWoeAGaeqaIgPizi/2qceRY2yeVyqBwWDmFbeKLp218kDs0NnTu86k+XeCaR6XomA
	77BRJmyG+VWDVRJM46WvLEijM9uGzSVFalw/Mtqo83ulzd5UDq3SiqQdPs0VEiwxzoxEujcOmdB
	l/SqwGsNZBKZqXmQBC8MDvIQan1eKFXy1WfWFWWEYZFZ7q1aUwAsgO57y374hLU5ODROh3xJk/X
	YS2MbYNTO5BTs6aJIqz9q//dQV+lvAZ83pPjJAHn8F3eqd1r1eNikV9fvMuty7/YlaRf/w2++in
	yS0+zqUhBnVCAE0j8BXuYM8quHYbbjomzcW6+fqvcYY2/7jIqKj+dnTWWcEeTfjF3X2AqK7ubIL
	KPL33TNOGNtfRPxYQOYqybE/7BJX6tnrVgQgl4xdOBbCUrH5YqrKvIVKPz062nyciLioMiL7ZUs
	twhMJWK94ziFMFzltcP1YBnkTBe3+Q7hNH+3miIDgIQ13UAIKyP7Or4zXs2TlzUPMywmARgyq1D
	H0nFF9/e1GFQ/Gr6uc30LyvlAd1vfALxyExeTW+08YxZsbQ=
X-Received: by 2002:a05:6000:29d1:b0:4f1:3e05:48f3 with SMTP id ffacd0b85a97d-4f13e054a86mr26751203f8f.12.1798661414706;
        Wed, 30 Dec 2026 12:10:14 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55476317f8f.8.2026.12.30.12.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:14 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH 0/6] iio: Report motion sensor scales in the documented units
Date: Wed, 30 Dec 2026 23:10:05 +0300
Message-ID: <20261230201012.1070-1-bayramgokdev@gmail.com>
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
If you prefer to handle this differently for some of the drivers, please
tell me.

I do not have the hardware. The sensitivities were checked against the
data sheets (for the SMI240, against the vendor's product page), the
range selection was tested in a small user space program, and the
drivers were build tested.

The problems were found, the patches written and these checks done with
the assistance of the AI coding assistant Claude Opus 5.6 (Anthropic,
model claude-opus-5-6), operating as Claude Code under developer
supervision and review. I reviewed the changes and I am responsible for
them.

Bayram Gök (6):
  iio: gyro: fxas21002c: Fix selection of the full-scale range
  iio: gyro: fxas21002c: Report the scale in rad/s
  iio: imu: fxos8700: Report the accelerometer scale in m/s^2
  iio: accel: sca3300: Report the acceleration scale in m/s^2
  iio: imu: smi240: Report the scales in m/s^2 and rad/s
  iio: imu: smi330: Report the scales in m/s^2 and rad/s

 drivers/iio/accel/sca3300.c          |  5 +-
 drivers/iio/gyro/fxas21002c_core.c   | 74 +++++++++++++++++++++-------
 drivers/iio/imu/fxos8700_core.c      |  9 ++--
 drivers/iio/imu/smi240.c             |  8 +--
 drivers/iio/imu/smi330/smi330_core.c |  6 ++-
 5 files changed, 71 insertions(+), 31 deletions(-)


base-commit: a999f037d999464714494a93d3c784a0b8014c43
-- 
2.43.0

