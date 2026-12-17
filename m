Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508404;
	b=TjKxzXrCsAeKo7qb3YKF+0veIUqn6ja3eQnyAsPP44Fgaq3n/1FP0UfXvgqgAfxu6s3I
	 CArV/5T6HXLKvmXtPfmrENJsXoEAPFiVKURBg5jEG0lt+zJILumWPTMc1QF53RwNgMwJj
	 j1BtijXTep9WBsXc+t+K9G92wJcR3FASn7vIqdIBzcr4oXFcSRXVBW7CBWR/JYLxLca/Q
	 OYb/QyEawMz30wFhX+9R4guSciWw8osyH9WtL7NBPtrtbyqI3aRPWkflhV/F4ovAQvOkl
	 Lwis1EVFPPJ05xn7j13Y4FCgtaV6wKKNZD87xslj8ZCyey+9X5ZSz5dphqFp00uYKLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508404;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kF0V1mHbVpawORKt4F8aiNEMghXW0vMr8jQogser3XM=;
	b=R8VpqCFkNQSSgRELE6TRzzRKc00E/D8p6sNMQRBaSeznQPhCY0jKDtB5AfA41xYWUK4s
	 qb2bUNFDfcCWwZMSqhq5EaeAE+qtvj1b1Vm58A+3Yf2vIREmljRrpsmI15dGzMyZfwzJq
	 AFxv6GyRrrGvEngMqUqDVtzx12rKrLNbe+BNm2kSW1WgcuTxua7JZlbvvV1nxVsUQxSMW
	 9Fq80JKIycngr+K3QW8S+a9J5Sq6H2P/C835F7UPNm11eMNQF52CkYCWH50OGmhULNzV1
	 suztkyFsSF9+euHVcDaSx6R037vVGy/9uuLDNs3wtlXbbZEmHTeb2NPUDeiq2nSTvvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLGrL2jf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26247606A31D;
	Thu, 17 Dec 2026 11:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLGrL2jf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797508403;
	b=pjxWp8N2aN6JVrfqLHWCyAPLE9Z8ohzet85Yx9G7rZoWAuoV886KTH52IOPfhqNb26vX
	 U//b2kLUluzm0clr60izsJztQQL6qZIYxevqPlqKfcGUTjnHXmWjX9EU+vtE3KOYUz/P7
	 RdC3ySa7FB4LT5pam9t3G5uad8XQ28yR3UF9aWKSKjuGy+YWGNN2+xLAEDfi2ohAy5jW/
	 FQSyR20lt6rahyQgmqoU2lpTwWiJHO632J584ZoH/CBhMZsV9zGXEhCw2skNOCBda/7i6
	 pBxKRRr5SMdikKNrP4ensbgeDJur/mw4jGjFd3bo//vFH+JqeviillCwmRvLBpOo8cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508403;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kF0V1mHbVpawORKt4F8aiNEMghXW0vMr8jQogser3XM=;
	b=LjemdjcYOreKLLM1n/wUgzLE+UPvlbTsd1AhZjQC5lEsgRacXqp2wePhHIiQjxqhN2Rd
	 i7aKR11WH9QIh1Yi3j/5KoUuIZfLxgI+ZhpasSkctW4zh4h6hNObtxlcu6y/OrMYOQKeJ
	 5Z0+pduOvY/b604Z6vH2sQaDtpu/hNlLyw5VCgSIQJArhfLC30QJ4X5J0LZXyHZmIk141
	 D17aurMBMXwTZE4zZCUpzviVy66wfGmWOD5Tm/TPkiadFkndp6Y2xdNnSwLkFDkhujG47
	 FvLcbaAE56AgwXNY2w50cquW2MkroZeDsdnLCtdeQQYHOWM2MbZC7rEpVwzQ+/pfqMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A3541F00936;
	Thu, 17 Dec 2026 11:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508403;
	bh=kF0V1mHbVpawORKt4F8aiNEMghXW0vMr8jQogser3XM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lLGrL2jfCPhI6Aw5Dp618xg+f8uRyympZZIoAKccZd5+lUsQOGFTOena4bET9xtyx
	 cXBFJMoO5tlYkUj6aD1sTU0ik+TKXv+MirEUH7UHwbpomX/nDI+bRmsRsfofmUhJ+G
	 NDgsRgG+m6mn6Qg0Sk1FRf1dy7XCrwKGFI2gLaqRybBrUEKND155yfX4/HBAUCQzox
	 quUs7UWEDSUlsvCtwG2tOO/S79/fBlrc2OHyjiAlagkCRQNcDe6yXDonMrBGVYau44
	 zQW8AA1ODTgh1blBrCl/JsTMe99T2b8vgUuOA+bHMt3ihktclC5BDRLwlYsz5U+GD2
	 h4TiRbEpAOKrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0B9D549BB;
	Thu, 17 Dec 2026 11:53:22 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] iio: accel: st_accel: Fix the LIS2DS12
Date: Thu, 17 Dec 2026 14:53:21 +0300
Message-Id: <20261217-st-accel-lis2ds12-v2-0-ec9e5383b73c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CQAxFf4V0bc20EyBx5X8YFjAUqOFhpkg0h
 H8XdO/yJOeeu4JJVDG4JCtEWdR0GnfgUwKhK8dWUOudgR1nxJSizViGID32alwbMdY+J+Y8T0N
 g2HePKI2+vs1b8WN7VncJ8xE6jE5tnuL7e7rQ4f3rL4QOyfkqdZJ539C1HUrtz2EaoNi27QMw7
 5XCxAAAAA==
X-Change-ID: 20261215-st-accel-lis2ds12-d37122775cc2
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Kaustabh Chakraborty <kauschluss@disroot.org>, 
 Joshua Crofts <crofts@kernel.org>, linux-iio@vger.kernel.org, 
 stable@vger.kernel.org, Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797508402; l=2869;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=7aiaoNIQ/fJS3b8ro2uO+FCLHQjkHMn9jkuzVZNtil8=;
 b=4HHdQCHQ966BI9o+1IBmetndwv4ezZZJa0vRRNf4U+JE/WVmg+Jyas8InQ0UNpmgsgkRnIT+W
 CTamTZ1fGEpCM6hwDsA8Dgi6171zRA09dyfCLT5KBZWZQMC5fvYrqU5
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com

The LIS2DS12 support added in v6.11 does not work over SPI and reports
a wrong scale over any bus. Found on a Samsung Galaxy A13 (SM-A137F),
which has the LIS2DS12 on a bit-banged SPI bus (spi-gpio, mode 3):

1. The entry sets multi_read_bit, which this chip does not have, so
   every SPI read addresses the wrong register: "WhoAmI mismatch
   (0xff)" at probe, and every channel reads -1.

2. The entry writes the default axis enable bits, which on this chip
   are FS0, HF_ODR and BDU in CTRL1: the range becomes +-16 g while
   the driver reports the +-2 g scale.

With both, CTRL1 keeps FS = 00 and the phone lying flat reads z =
16424 counts, 9.82 m/s^2 at the reported scale of 0.000598 (before
the second patch: 1960 counts, 1.17 m/s^2, with CTRL1 = 0x07).

On spi-gpio the very first transfer was also lost, for a reason in
spi-gpio itself (SCK is not at its idle level when CS first goes
active); that fix will be sent separately to the SPI list.

Tested over SPI only, in 4-wire mode. Over I2C the first patch changes
nothing: the datasheet takes only the 7 low bits of the I2C sub-address
as the register address, and auto-increment comes from IF_ADD_INC on
both buses.

Datasheet: https://www.st.com/resource/en/datasheet/lis2ds12.pdf
(SPI protocol in 6.2, I2C sub-address in 6.1.1, CTRL1 in 8.9)

These were tested on v7.3 with our tree for the phone; the series is
rebased onto next-20261214, where it builds without new warnings with
W=1 (arm64) and passes checkpatch --strict.

How these patches were made: the fixes come from my port of Linux to
this phone, whose code Claude (an AI coding assistant by Anthropic)
and I write together. I decided what to fix and how, and tested the
fixes on the phone. The versions posted here are Claude's work: Claude
brought them to upstream standards, rebased them onto linux-next,
checked the facts against the LIS2DS12 datasheet and wrote these
messages. I have read the code and I am responsible for them.

---
Changes in v2:
- 1/2: keep CTRL2.IF_ADD_INC set in the 3-wire mode write to CTRL2,
  which replaced the whole register (Sashiko, forwarded by Joshua
  Crofts). On the phone CTRL2 reads 0x04 after reset; the 3-wire mode
  itself is not tested, the phone's bus is 4-wire.
- 2/2: add Joshua's Reviewed-by.
- Link to v1: https://patch.msgid.link/20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com

---
Karp Arabachyan (2):
      iio: accel: st_accel: Fix register reads over SPI on the LIS2DS12
      iio: accel: st_accel: Don't write axis enable bits on the LIS2DS12

 drivers/iio/accel/st_accel_core.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-st-accel-lis2ds12-d37122775cc2

Best regards,
--  
Karp Arabachyan <karpacho8@gmail.com>


