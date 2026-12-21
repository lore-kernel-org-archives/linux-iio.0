Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888658;
	b=d6foNogQN3AHG5zFWmYA6Mm/oC0KXTTj16BGk1DVRh5zvz63n+7DHJxqahZPBXoLg/au
	 GyBqWEMsOSq23lf/H7Hlbol1NBfm6CtYzI9KXONKAJeAzYWr2XsVXw+Ev/4H/Z948f0Cr
	 4UetC7jO/bWrfq+XHuCtEHjLssJXbTOVikNAjRbkVmoM+Qmha1ZEN+eKbPN8LDCNzGIoU
	 MsvGVr2dHEU0ymrGOyz6KVqIeeeFSClUKnD/tbBmJbkLazRxKh0x80fp0llc7vk4Zxznc
	 g1CVzp6NLAjcqRV9Ie3BZkA1/1ppG8HIVOEaCI2N+VDZ7v4svSNdXyr0VXa3gPmyMpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888658;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=R0OhvFv6TYq/C08+j90kYstw8qM9A2uSz56cGZy8D8I=;
	b=ENpVshO5FzUIdvCgINPtH78aHPS+g34uR5mFP2B8rn55bFbKVs4yrTSs7245OE8B3cSj
	 cNrEyJ40qvLk4hNxG7QAbY+KxMJnIJPULRgl7pWAvkj+yNnv231F19m7yREbhQZmZe73b
	 +6SXuwjmWwvCaLXkn8AizBp7SHOGfpD/1d2orzadvteKLvDjcfP2LvTs9bJoh2eqfNZwq
	 gnlX/lwe2p1zDyPsb27FglC3tHeKvTCHeswgEfXz3BVclvEbk4M0hRrpCuFFS9wl4OvXs
	 +O4h2+7wislerzJa+0v7p1HULVmvkboWbHMmtNNbQrI7d7VLe6WAIi4TVA5qpnS2hXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q34Yyl2e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25655606A31A;
	Mon, 21 Dec 2026 21:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q34Yyl2e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888658;
	b=DUQ3VsfIe3qbp4Ncx8PIja9MXgHQk8WYnLX7xAvv6dLy6c/OSilaAlWw1xunUJWg58nF
	 RQEA4mhlrc4BG7jPhTVRyj2vaDscPurlmdmpjw4IGzuZNC9wMjDXr3oXARNIAmsowGARB
	 ycHrcRnpn4LFHYeG/VbWA2aPGhn2Ztdmpj+qMHQPD1G6q/0vDT6YH0ctBH7sX5pApjBRI
	 aTq8wLGyb9Y2Tm3kYrUZJ/KGVC8VThxtUq3FjHQnF2KtYvR2uMCinOvzwYSoPUsNBqvH2
	 CbZiHBqc4TQRlOf81dRMqj6nu9pWoBvftmRbJ2q2BPE/qWE0n+3/kiNeKCT53d2uADA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888658;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R0OhvFv6TYq/C08+j90kYstw8qM9A2uSz56cGZy8D8I=;
	b=lzCcaJl/8M+c5umlm3t4XQS95tkcF5Gh9gfbyo+ywM6xuDgK/OlC8gaZ17dQr4szAv5e
	 FBiBP2IfAO1OvtLbfzWR75rpBW+f0iDh1DbWcgM2EUn1PnFFvIcsGwH2IkcOIkQa91dry
	 O/mTAI4vz9PHRITL+rvnVKpui68Z9PiVAr6HhuMtkFmU5y3UG8lIAK6do1sEv3lKPHfhJ
	 JuGX6XbDRNxcIVvFmJZZ/UsAyJCF7Lgcn4PunwElOl2x6EeqFvuupTd9vQ4s5sw8TxZKQ
	 XhLKYbiaEpxFXNfOD+s4UFyjyZGa884koh/b+B9nTKgdywaio3+fW4kvjnxCDH32akw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 667791F000D9;
	Mon, 21 Dec 2026 21:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888657;
	bh=R0OhvFv6TYq/C08+j90kYstw8qM9A2uSz56cGZy8D8I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q34Yyl2eIWawoPHu1XKNSQE6evUH6i+ULupKgMr95xOZkDWu5fssYJ5W35rWFjy7P
	 G7SkrWN/p7zE1hI2OTdVqqbQvlPt8eZHQSFKMAVqdtvwzmEoR2YvFVsvMaJ7w1FuDb
	 jp1vQMMfIJxnLXQjbxFIlUGPpQO/2vXZMn93o72nazVSh4VrZPY74hUr8CgY8pI/nt
	 su11eJOHCp/lJfLBOwJY55i+zv019bognRgWfLMqq5OijmcW4gyL6CQm903/iHUOPQ
	 y0nazKQvgRFzlJcvNXU1J4Oc4KgoudLXjOSVNFSqgemCV/oLsfwo8Voy6X44YOGxoW
	 QvvQyJXlXjYVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF8F756487;
	Mon, 21 Dec 2026 21:30:56 +0000 (UTC)
From: Fabio Forni via B4 Relay <devnull+development.redaril.me@kernel.org>
Subject: [PATCH v3 0/2] iio: afe: rescale: Get driver data using
 platform_get_match_data()
Date: Mon, 21 Dec 2026 22:30:52 +0100
Message-Id: <20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NTQqDMBBA4auEWZuSialWV71HKRKSSR3wj0SkR
 bx70U3ppnT7Ft9bIVFkSlCLFSItnHgcoBZ5JsC1dniQZA+1AK10gUpdJPPYRErOdtRMnZ3DGPu
 GfZLKa1t666rSWMgETJECPw/6ds8EtJzmMb6O04J7/QNdUKJUWAV0aIzS+hrJ28jdqSfY1UV/J
 NS/JC2VNC4/ByycCWX5JW3b9gaMlOPzCwEAAA==
X-Change-ID: 20261008-iio_rescale_platform_ids-0d2a7dac974a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Peter Rosin <peda@lysator.liu.se>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-iio@vger.kernel.org, Fabio Forni <development@redaril.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1937;
 i=development@redaril.me; h=from:subject:message-id;
 bh=bnEuXQW+/N5HEtqbGyuAe4oY/NEbKRKslC2A+8dyWYI=;
 b=owGbwMvMwCXWeKho1tqFWemMp9WSGLI1Z/XHO2+8wyPD/WnG1aRpPctrTs1qjK0K8y6+uMUl7
 MOEtl8fOkpZGMS4GGTFFFn+Oxlt6jYzMbrVL1ELM4eVCWQIAxenAEzk32tGht+Cv27PW9vIG7NK
 3ffhzZt7j6t+NaxTODJLyPDfxq5z76oZGXYc0THd+zXdaTX/tQ9S2/8YzY1P29+TENQU+2CbqMn
 xM/wA
X-Developer-Key: i=development@redaril.me; a=openpgp;
 fpr=FF4232B28B363432DA8F187D81C2729AADA16A67
X-Endpoint-Received: by B4 Relay for development@redaril.me/default with
 auth_id=1033
X-Original-From: Fabio Forni <development@redaril.me>
Reply-To: development@redaril.me

Add a new helper to get data when drivers are bound using platform_device
plus swnodes, that typically happens when such drivers are dynamically
instantiated.

As swnodes do not implement device_get_match_data(), a fallback mechanism
is needed to access driver_data inside platform_device_id structs. While
drivers can have such logic locally, Andy Shevchenko suggested to add a
global helper for this situation. See discussion in v1. 

v1 was about adding the logic above in iio-rescale: the same goal applies
to this revision. iio-rescale is modified to call the new
platform_get_match_data() helper.

Signed-off-by: Fabio Forni <development@redaril.me>
---
Changes in v3:
- Name the return variable "match" inside platform_get_match_data()
- Mention similar helpers in the commit that adds platform_get_match_data()
- Make platform_get_match_data() return NULL on error like similar helpers
- Return a probe error in iio-rescale.c if no match data was found
- Minor formatting in iio-rescale.c
- Link to v2: https://lore.kernel.org/r/20261128-iio_rescale_platform_ids-v2-0-4c35f16c4f77@redaril.me

Changes in v2:
- Add platform_get_match_data()
- Use platform_get_match_data() in iio-rescale
- Use imperative mood throughout commits and cover letter
- Link to v1: https://lore.kernel.org/r/20261008-iio_rescale_platform_ids-v1-1-019f1c144022@redaril.me

---
Fabio Forni (2):
      drivers: core: platform: Add platform_get_match_data() helper
      iio: afe: iio-rescale: Add platform IDs

 drivers/base/platform.c         | 28 ++++++++++++++++++++++++++++
 drivers/iio/afe/iio-rescale.c   | 30 +++++++++++++++++++++++++++++-
 include/linux/platform_device.h |  2 ++
 3 files changed, 59 insertions(+), 1 deletion(-)
---
base-commit: af48817af8c20ab2cf3ab5f93a104ed77efbff23
change-id: 20261008-iio_rescale_platform_ids-0d2a7dac974a

Best regards,
-- 
Fabio Forni <development@redaril.me>


