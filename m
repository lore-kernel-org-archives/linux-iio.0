Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288668;
	b=vlPPR/wFSf4pWyHpMFxvX/IaSwM2+KuZoCG3vKGGPqsoqmU289B00uz69LwPV+LkXuoP
	 6lAid3SCO0lV3lspHwal0BpDw3kHQDBXfEYVMCXiS2IXnlckMa9+57xhmoRqk0Q00SFHE
	 n8n4udBLeH/XSBGy8cwl7XmuAHWY7KIcEhbqgjsQSexlmOahkMS+ENQXIiTC2uRr2DThi
	 9W7SuKvX196qoCgbgpM/mNPdGZUKsQYjIkogk9YWts7rjgGrLuOjCoWoPsATCIizTS+sl
	 AJMURxyIn2YItup4wskRsGgmTrhOgB93SP3PSAaucvHyQluGPcb/HmQ+iU2fQYuLNNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288668;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=35daDXXrqaXs9RoLM6GkezEPPhsOPeNT5cchE2FQlEA=;
	b=wMbhONYlvqHMnQPniu38B/3QecO4Nh9nAG4nzf+5aRL+jSEf2xpyuQi95SxQz/J+CC4R
	 O6IGZgxOfB0ru82d5rR8NLgR59d6djhiaWt41HB0iQNvnpDoB1Q+02y/8jKpPw8tF+dbl
	 XmPWiUibZEdCWc95c5lxn0ZCLwLFrXTA3MZmMPdyaWvRR5Pp7GYTBKSpPXa6WjB7xf9F7
	 FYbgSW9S0f9sKn9fcwpk3l0ibpJ9f/sSSKCK0OlKbafAhpGznJguy2+Kx/3sW87ieWpyy
	 +Evjlik37PQv4dFaZ1h1Y4xt+lPRsrAnHtCx3ZASYu1zRV4THXbYE85i9k/3n25Wo+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eenmNJEz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DFF606A31D;
	Mon, 14 Dec 2026 22:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eenmNJEz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797288668;
	b=rU24E1L2T1Jcr//wyFH1oCL+dGPs3JTboupTzCz/G/IbFAFhFXOzPOPiU9Enm7GKb+GC
	 Y0ddRhzybI7MU9mlbSibCUcPidh7sIZviIoDevgM7IAvtZ50cNX6NLbcQxtabPkStOiWv
	 76LVCC0ydv4EiSBZC1FiB461ihsnM/tzQ0OerdiFbpQE7nvVEKyBIJb9upWdHT5qTWnU/
	 B4QjrNNCIKwDBXZTLNDqv+QXgo9lP1njStvPFjAqubViiy05o1eK7dU9Al7xNIqn1Znwt
	 ILioi9PFl8zewj0GIJAzmWQTOzAESKRfDMxsW4PKKwXuhCgSXzpPzT9OxSWSEkyvAAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797288668;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=35daDXXrqaXs9RoLM6GkezEPPhsOPeNT5cchE2FQlEA=;
	b=mQKSJO24kzZudW9QUmsnaA9wmnkOAN7YoPgrV0wyS/447cqsuGMjgOErTphn55SqYL2K
	 U553Bwr/qdT6qYASTMwD2xBuCKajpfiiQoIDgKgSYQOH7NeR0wuzgX7+ennnf+y/3L5yG
	 FAGnm/UI89I8c0SzxDTsm2qwmv6BN9vQptCYDlwZZ8Hnai8Avq9FOHA+GLIDyvrsInvrR
	 fXfOBJZsuGbmwbO9PdZmXe4ZKP/QuvXMOcS5p9b5EbWyZFXiDJXDomhHuQHHDBAYRiBjw
	 RDaTKbOtHfcN2pfCIAX61OrpgaIXNdG9RX8uA7mKOgE7jgfPTt7DP3fcP/HarGbWjbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF2E91F00936;
	Mon, 14 Dec 2026 22:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288668;
	bh=35daDXXrqaXs9RoLM6GkezEPPhsOPeNT5cchE2FQlEA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eenmNJEzHiKAbXWczYI4C7oB8gAk4v985Zl9Na2qQUykyINrODoMiIL1tDENw5Tl3
	 IVEcaH2bmxy0pTEb5bgcmiDQegnzIDEVkAfpntCj1kydNEba4aizSmYNrR853jUll2
	 45Fj3EhEj3GwgbFREw4tM5auy0XSNEYLLPE/rI3hVrnl7SFTc4pFUqfOhgzqiJ0G2l
	 F/vg7/ZocCHTDXTof7UCs0Y4o3ZXMnfb201DEtrZOK0WvUzDAINUM8ZovV7yWQSAED
	 +PocqHOJdsxYK81WaAtLKUhGXgeDrvjnvRRxqj7JIVtrJzXHgcDjL8WcZGscFSRoVz
	 gu6t1Vh6zASTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21EA953D92;
	Mon, 14 Dec 2026 22:51:07 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Subject: [PATCH 0/2] iio: accel: st_accel: Fix the LIS2DS12
Date: Tue, 15 Dec 2026 01:50:58 +0300
Message-Id: <20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g2YFB3oVaQLzaQ1IlYmKgXx7
 o7t8i3+38E1mTo8ih2Sbub2mTLoVoD07fRWtJgNXHJNTBX6gq2Ijjiac3RijPdAzCFUIgy5m5O
 +7Pt7Ns+/fe0GleUawXGcSDq2ynUAAAA=
X-Change-ID: 20261215-st-accel-lis2ds12-d37122775cc2
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Kaustabh Chakraborty <kauschluss@disroot.org>, 
 linux-iio@vger.kernel.org, stable@vger.kernel.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797288666; l=2438;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=pSpYImQPey/38bntUwxK9HnUbKysLQ9wzs+NeCWPiHI=;
 b=GUb1yPj1mxf9etSTMm0849wn57zAGn4OSg2sIB+pMlp5y5jurHNbwMr2nH9xK3TbtZ3Z87LpB
 ws52y+wApzLDFwYLHtn6bnvLIvzbwyvI4MYdFajVSrz/HI1R87dU/+o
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

Tested over SPI only. Over I2C the first patch changes nothing: the
datasheet takes only the 7 low bits of the I2C sub-address as the
register address, and auto-increment comes from IF_ADD_INC on both
buses.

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
Karp Arabachyan (2):
      iio: accel: st_accel: Fix register reads over SPI on the LIS2DS12
      iio: accel: st_accel: Don't write axis enable bits on the LIS2DS12

 drivers/iio/accel/st_accel_core.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-st-accel-lis2ds12-d37122775cc2

Best regards,
--  
Karp Arabachyan <karpacho8@gmail.com>


