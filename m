Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980823;
	b=4P8ByOyZVAwB0AmH6fluTCBT3uh/7IReAkGUg2Kxx+V0zFluwEsC8ZZ39CC+dApqemcN
	 JSSIQinxVcqzH+ffi/PDmQuCnSqkiyX4rc2vNXMHNh6oE4y2ALUZoLMUrj0ZOFiZQjOmT
	 DQbZ+PYayIgY1a944p+upQrU9VGYaeldtX6QEizglyWr0BSxR/MvgK3eIcMlVlEv311fS
	 hc9N1blKjCZN28FSOO+TyPTRneXr59c0WwekjhiPdmhmPyv3nDzsAOrUMUd4D7Rks/piU
	 7Oipw1Y1J25L3aU6pWA1O5AKQo8sLj792mqgXaMplmmjer20qU0kXUFuzpz/HihWBSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980823;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6GF2CkmL4qExdNe/f3P/JghK6nSR5bwiUpIvJOdJy7o=;
	b=EOiX6kMjnzajr66VpLWDCouZcMA618kwWGeQ/MuGgJhhmfKf1tee9uIkTq68vs37e1Hv
	 SE+oJiqfVKJ7aghLTywXortg3Hmo2/6QWiHYylOAq2bcMuu0Qoxs5yi7v3Q5b9l9lCkvt
	 hy5O1WYmAvfi9DFzXyLFTXbuJYWxPIuc9YWw9/cxf3y1Iij3ffWUrDOmBG+aMoSb8Af7F
	 4RoBgOrCgoilGL6OWt424DKlLKivuliWSBXfOskMBddKuRl7HIfAJQREnZTwZC2u/iZqH
	 6M1DOBimmDOAnoiiuWT/xdTf1W922fFXqOP2MaiJ/eb/31fufVtfJzm873KUaktF77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYFdqqCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD222606A32C;
	Sun, 29 Nov 2026 19:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYFdqqCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8E01F00896;
	Sun, 29 Nov 2026 19:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980823;
	bh=6GF2CkmL4qExdNe/f3P/JghK6nSR5bwiUpIvJOdJy7o=;
	h=From:Subject:Date:To:Cc;
	b=fYFdqqCEuKvSDxsPj2nAfz+DGqcV9zxpLQV4LJyVf0+x4+KceMlX3ZNyetscpOywq
	 B8DOyyq6Q2K89vqYH2QFeyC1tCzsFF88gSaLw8U2Vfwr1A280rzW0iE4W731Cb+gTX
	 jQ/FauuQ9BpqD7upFs5ibULggQjH5UC8/0mz+e9+sqZELiHeY0RQ2uxSqj3ocuXrDq
	 zpBk0lUl068w7sGu5BmXgupJlyxeHgxf+Z4YV5fEMk/rvlaAFBP3lJOGUh1M9n0GJ4
	 noSnSXNnGf63YANienhIDBB4wJfma/qjlUimGmfbI4UIz/lQrSgSRoF0HJhMqzpzuS
	 k+/9vK0XCVTGw==
From: Joshua Crofts <crofts@kernel.org>
Subject: [PATCH v2 0/2] iio: gyro: header cleanups
Date: Sun, 29 Nov 2026 20:33:35 +0100
Message-Id: <20261129-gyro-kernel-header-removal-v2-0-f5e25f2b64c4@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTQ6CMBCG4auQWTumLekArryHYcHPCI1IzdQ0E
 sLdrRi3Lt8vk2dWCCyOA5yyFYSjC87PKcwhg25s5oHR9anBKENaG4XDIh5vLDNPOHLTs6Dw3cd
 mwoKLjsuWFFmCBDyEr+6145c69ejC08uy/4r6s/5Y+4+NGhVWVLU5E5V9bs/fu6OXAept2969L
 464xQAAAA==
X-Change-ID: 20261120-gyro-kernel-header-removal-7e7ce8b60656
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795980820; l=788;
 i=crofts@kernel.org; s=20261015; h=from:subject:message-id;
 bh=v8ZjlgZLs9hRmh1OKX7TQsOf6TyJVJ6J9I4CHWc+P4k=;
 b=XYs9bAKMwiK8YoK/YeGeOV7m3UID7NQiRWRoZxfTrHmhnnVjk2QzcLyr6vNavka8uokdg3LME
 RW8B7iqevpnB18Rn54EFSaEmsYjEsX+EkzmeMyZ1W+8cvzxT3Lc/2lk
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=RTDOoVwgeL4oFdASj9U+cxJuIjXuXk73zkjnGOJKbEo=

Remove any kernel.h occurences in gyro/ and update the headers in
accordance with IWYU (at least loosely).

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
Changes in v2:
- Address Sashiko review: a few missing and unused includes.
- Link to v1: https://lore.kernel.org/r/20261125-gyro-kernel-header-removal-v1-0-969b3e668d35@kernel.org

---
Joshua Crofts (2):
      iio: gyro: adis16080: apply iwyu principle
      iio: gyro: adis16136: apply iwyu principle

 drivers/iio/gyro/adis16080.c | 13 ++++++++-----
 drivers/iio/gyro/adis16136.c | 12 +++++++++---
 2 files changed, 17 insertions(+), 8 deletions(-)
---
base-commit: a6d01d696125566b722cde7293fb1735b7866be1
change-id: 20261120-gyro-kernel-header-removal-7e7ce8b60656

Best regards,
-- 
Joshua Crofts

