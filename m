Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317018;
	b=Qdntqa1vBJC/NGOU+SUZQei4+m9XqHUPIg624kKMpSRUsU5TMqIC4w7TImUg5h2GEq8B
	 TzKimZEvTYBqYovEsdVr/J9SPlS9UuazInsEZ6DWgfDM31szopfpO9M2xHARaMama7hXs
	 CI7X/vb9yS0DouDmBBhyCgX5Q0ilM0Kjs8o9mya0w6ppNCfhUFaMiag2/o8M4rwo0DkQF
	 QbgwyKcKBLOlw3PkIeA4ewAgA0VjGd7yVlz1IcURGm8HULxQH2D6YtDBMMcp3o1kYmfao
	 6LhoItaeNpx372C/3QBxozuHBIEfMSf4lX2BADyX73cVMBOkc3LXSdDykvjD9jH/Jbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
	b=5VE/l2xmgn+VOTbJ3Ot3+S73S5ipP32n25T7UjqC+AU5hPCcWGNKF7OGtuOJpDczP+rK
	 ZE6gknl7nWRTkwJjKYA6v/R+2+qwPMsY+ChuFXGioSZqBbFGOaBNKW2NgdbaG8S607Zba
	 dKQcYQTMqVsubl+u5TVSriuQracS9mPriSsTzBOBlSYDz39jpXjcpGTiUHBZ/iUR9s3T9
	 2iXY1JKkgJYAyL+RnAQj+HMIC8VVrZQd7ghQYhW7DW+SEwB8la3wfb9EQYhJhL3NHmPql
	 W5axvp1y6hLiHaqSDGwfXo0WfTRyANSj/XEnwa+AhdKMMIbwH/1r8BwgDzgERARw0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8wh5Rdy;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C91606A333
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C91606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8wh5Rdy
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb61185057so92003145e9.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317016; x=1796921816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
        b=G8wh5Rdy13Y5USvnBohQlkWWLEFGBjQ/9tcbitErUVcomDz4T7sj2P4NqSMWdxMt6W
         mY33jm9L6rvRjiHunla2U3Y4jJ0dH1K9/fTWOpvwMam5qN91BuLBns4g1//3Fj+QDxvu
         ltoeJMptRk9/koUtOQaQ+slZq27ohgCVr9M3TTmEv4G6n00IFoc9+0oiD3C1YgpB344r
         tddoSTBNCg9RgYEg8GphT2srL6UBiMIFLc+dtuTCFrCFEb8x6NjYmB1r8AP+3nvIhz4u
         Jtd7O9I8Q/3wb50UNODWRJmqLE55yIePMw2SXzmBNT5m1iQ/yuCVDnsWvgHJUSPbPvJ1
         az9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317016; x=1796921816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
        b=D/90ZHbAUrds7c5uW+dHGQyQOIAV+XM5Be2Aga09INPoyxbyqTE6nf6IVbwOVGOcuW
         Fjs/mwqwt2meHCCGg03QIxXnIcp6zBzC6G2S2xKh0lxlfz1UQWoi6EH4OhA0CurqNOOs
         r6LHN+Mqf4aCkTpz2RsnH7FRLZTzPtVLTa1EWJ5K3QLRUSjrskhtV/F/pcX1kQskdLDe
         a7fH5mIgWdIp/Bw+wons8x3NeuONnY9hVIaIIFCF1iwJ2jla//dWl3Q+J1Dgi1S3Nm/N
         wY2TMxCcEpi+PBpQKFpW6b/64zlUzFLgU5t1q6PzlzKSzT62wIiJzOmE4DL4wrFRnZ9z
         uEXw==
X-Forwarded-Encrypted: i=1; AL+hErFnhDurIJ9zlnCK41kHf+rF0v24rHfpSldHTx8QlwGXSnnrwE9gJ8PHL/OArnS+kKK+85YBGnr8NCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CEqericGOkPoq/e/DEiTLbCuOsN/bWwoOYDoVD3stgNTmmI9k
	2yaWeacbSdjJaGzkxU+vsFW3rZi2SZd67IhpeJjljnyoSIW9SFCaaDg3Y+GhgPLVLZw=
X-Gm-Gg: AZFdTZdkGyPfTIJi3LA/5VypCGN93UlZKt+XKegpwnfZyHCBJtaO7fwrupMLe87O9sh
	ZutGKwucadptnONlQ2NhfstG3hIhZDi3yLlBSBkx39ASfP3NmlYiAYZgG751NAIT1QgsBIRY6Sx
	RbPgqsMtbRmgOij5Spqp92Kw+ijcK01S/NrqoqzaFlubAx+367Yn7QITaz/NxBrEbO+Sd7YOkRe
	LfVAPtchqXSjoBpR7wJ8BvazlC2EL9KA+0PHiV7HCwYNWxz6JhYfAIgCU28/dIbbk/N70Fe5c8y
	7TOiVdyY6Iwo3Uq7YwD5Rpxd5Cu44pFntfSuK3ETrVtYsgJcCFtiLl//Pjk5tunDyBo5eiFei6r
	L6cEBeaIMkbSI9gmII4pWmzM99ROJOVBgSOi5c9YE/KzCGvq6CC6OT1YIxzbsREL7a6p5imaf54
	77N6JCnhI3kqqJ+H51/0FbnqvRoL2anNXiGWHj6ulIh9HtdL1jYG1BkKAENX3JHpx9xosEUyG5l
	HYRS/C5jo1JCbULPgw9GCS2aoElwOe8/XqLomtDSfHUH0hoGQbm4jfFxf3iHSY8Kw/EmnipIjwU
	0aqOWXqCF4Ai62/XlX0dq8x7IzqiuDbTcgztNcRVa7buP16cTv385RqXIt1gwWpST1XO8YR3VGm
	5P6jVJrtoIfM=
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr911678225e9.3.1796317016398;
        Thu, 03 Dec 2026 08:56:56 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:56 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] iio: magnetometer: mmc5633: Binding, supply and mount matrix
Date: Thu,  3 Dec 2026 17:56:50 +0100
Message-ID: <20261203165654.54866-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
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

The MMC5603 and MMC5633 are listed in trivial-devices.yaml, but boards
need to describe their supply and orientation. Patch 1 gives them a
binding of their own. These bindings are also used by PebbleOS, which
is where the need came from.

Patches 2 to 4 add the matching support to the driver. I have no board
running Linux with these sensors, so they are only compile tested (W=1);
feel free to take only patch 1 if you prefer.

Changes in v6:
- Read the mount matrix before enabling the supply, to fail early on a
  bad one (Andy, Jonathan)
- Add Krzysztof's Reviewed-by to patch 1

Changes in v5:
- List the datasheets under the section in the tSR comment, and give
  tOp the same full reference instead of pointing at tSR's (Andy)
- Add Andy's Reviewed-by to patches 2 and 4

Changes in v4:
- Describe tSR and tOp where they are defined, citing both datasheets
  by revision, page and section, and drop the older tSR comment at its
  use (Andy)

Changes in v3:
- Reference the datasheet timings tOp and tSR in comments, with the
  tSR one in a new patch 2 (Jonathan)

Changes in v2:
- Cover the MMC5633 too, including its I3C connection (Jonathan)
- Add supply and mount matrix support to the driver (Jonathan)
- Drop the mention of the missing I/O supply (Jonathan)

v5: https://lore.kernel.org/all/20261124094632.8879-1-gerard@teslabs.com/
v4: https://lore.kernel.org/all/20261123202616.17334-1-gerard@teslabs.com/
v3: https://lore.kernel.org/all/20261123194943.57601-1-gerard@teslabs.com/
v2: https://lore.kernel.org/all/20261122190836.66111-1-gerard@teslabs.com/
v1: https://lore.kernel.org/all/20261122093412.71604-1-gerard@teslabs.com/

Gerard Marull-Paretas (4):
  dt-bindings: iio: magnetometer: Add MEMSIC MMC5603 and MMC5633
  iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET
    wait
  iio: magnetometer: mmc5633: Enable the VDD supply
  iio: magnetometer: mmc5633: Add mount matrix support

 .../iio/magnetometer/memsic,mmc5633.yaml      | 61 +++++++++++++++++++
 .../devicetree/bindings/trivial-devices.yaml  |  4 --
 drivers/iio/magnetometer/mmc5633.c            | 44 +++++++++++--
 3 files changed, 101 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml


base-commit: c44104f3642da720164042623e4832836aefdd8e
-- 
2.45.2

