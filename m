Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585487;
	b=XB+HUEYwK4bdU83tq3xcyDr48CU/vena8XWK/zknsPzqeWLJHmjq647mLMskWTcfoGLw
	 D5HzMUGgF7j2csnMT0xcn2gxasn87WW2gutmICu57165RyAw4vZ9AUNsP5+gyHd48AJb7
	 CoZ2cfs/42vw3xkToUYTx9t7Eu4pM/UME1KklF1jBJ9Lj4w2lYHaqMEnjFLF2zISahIj0
	 gt4ocfRX8EYeVUHLa0rLPsxLMAZEN8t3qeZZvN0QMvI4cNaBq0Fhhpsd1mX+SAJ1NYUYQ
	 8THdk2L63o6BYvuz2t9m+hrCym3br8aSi071wz2K7cwLTSzk19csWrh+awkcozNkVKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585487;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Last-TLS-Session-Version;
	bh=GqeUG+nIrnjOmMWRRBwWK7ghH1TVD8GfdPOvzjJ89aU=;
	b=L+MG3ybGzjmXmgIxDLJ/o10GIf6ovLka8ZNvDKFU5qnVkU1yn0D0Hos378pUwXyP0FAa
	 5eoP2b8ch1MP6QIbF7TVQmj6PdFMggJkQwFGbTGDfvjHvenayZJt11mzTk7qni1ksBgiy
	 IUnwIIlkhc/NbpLC47xhguoozn6NTw9yUbyOp/mKHf/6j9MXRSL6ObyZ3xAQ4joUOWrcV
	 BtNc+xk+2X+C5UlDvFPV+tFzbLAo2TCeiAOMiryNQvzZKJZqDGya/9PtklGe4wW/W1QSF
	 FSrH0pkVnduUTuSIR6Bqo1/2UWTTFoAJuXV++X51yaqxz59og+aYp/tEatQeKFgpvtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EzIhDp6W;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBA3606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBA3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EzIhDp6W
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E53611A1AFB;
	Fri, 18 Dec 2026 09:18:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B36506054E;
	Fri, 18 Dec 2026 09:18:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5EF44103C1032;
	Fri, 18 Dec 2026 10:18:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585485; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=GqeUG+nIrnjOmMWRRBwWK7ghH1TVD8GfdPOvzjJ89aU=;
	b=EzIhDp6WbCaGXM1CnR/5D3ru2FHgh11aecxDb/yX3eacGieYderwZjxr5PKlchM62RKKry
	ql6NH4SrEXRrfuQPCRFCQLnp8joIlSKnQvOtrzq8zQW87Mw4C89IPc8OJW7Qql9qgjZDUw
	rfB8HAhPiAAYKufntw+pkhqCGJFMYLcFcVNY/YIfqcv8gpNVnHsfScnKnGFom7XjSpWVsL
	D8z0Brwsp1WuNxu2YZyUM9B6e7PtBSd9rNb+dS+OtSC9/zf1c87JYFsMCQiSmpbJ5hVLSz
	GVyMKiJJBNYSopDg/AeW9XZ3U9PahYgUufVWEiOgpVQJ+LKMOA+A4rdtXPVjlg==
From: Paul Louvel <paul.louvel@bootlin.com>
Subject: [PATCH 0/3] iio: use devm_get_regulator_enable()
Date: Fri, 18 Dec 2026 10:17:44 +0100
Message-Id: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBAF0Ks0s3YSoUoar2JcAP3FMRUM0Mak6
 d1FXb7N26ggCwpduo0yVimSYoM6dOTvNgawjM2kj9oorQYWSTxifXJGWGZbU+aAyojWzWAzoHc
 nYybnz9SOV8Yk799/vf1dFveAr9+U9v0D71x++4EAAAA=
X-Change-ID: 20261218-iio-devm-regulator-get-enable-68e3b466fbc5
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Kevin Tsai <ktsai@capellamicro.com>
Cc: linux-iio@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585482; l=791;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=XcPZVwzsxK2SZb2fPDQNg5JR40c9bJ1sP2KFihs3Q5o=;
 b=Scw3MivUdW3yiSWgGO4vD3Ud78szxilxhyJ855YN0FBsCqTcjg8eyrBt5V4PM0lYyGwbwf77o
 YiVQ9cCkinTCsYoPxyzMOF9nGRnTl0pBGLqPqil71w17rWk3uu31Cel
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

This series convert driver that still uses the devm_get_regulator() +
regulator_enable() combo.

Thanks,

---
Paul Louvel (3):
      iio: dac: ds4424: use devm_regulator_get_enable()
      iio: light: cm36651: use devm_regulator_get_enable()
      iio: light: gp2ap020a00f: use devm_regulator_get_enable()

 drivers/iio/dac/ds4424.c         | 30 ++++++++----------------------
 drivers/iio/light/cm36651.c      | 20 +++++---------------
 drivers/iio/light/gp2ap020a00f.c | 18 +++++-------------
 3 files changed, 18 insertions(+), 50 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-iio-devm-regulator-get-enable-68e3b466fbc5

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

