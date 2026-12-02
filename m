Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242876;
	b=g5V5/K8QS8E9y6FXbuDI5wW6jYdwo8JHQ6w+LFlWsIYpB3ucPypSvnoL1dV5PFveq29V
	 xigWeVVaAD9Xy6ugAIMwdN7J8fCDMjXtJOZJgYcYCfJbyfFg+oMlGNSzwqd33ElCTyYRy
	 52bFakFticbfGYe79etpMr1yETP5TvkZohToz+snGmjdUa3enCOYiMJLwW6TCQdUy3M//
	 gPny0CZLqo79Oqe3nDMAFSn+rqTmsN9DTQRxa9HmdLoMQQ7ic2Hxp2od1gZsWvjBbPKic
	 dXMRVZAn1+R4Y0IeCt/yCIHajqNbRF5pFRFmVvmpaIW3YJb5AFAFBpQE3l7/dHrSk2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eutu3NEsiXfRtLWIpkTQj7ZxDH7roumDhZW/6cCu+Ws=;
	b=Iwe79WC1O61r+NV2o6IiAughpwaGwmtny+45l3yWcJ1y8jPJb1zulLLYOrXePrCtRZIk
	 GYQ7lb5ppSQGg38F/Hr9u5kSIZUjsWQ/8Qn5R0bzTguuXqhAD1YpoALaVl7QGohpKnA0o
	 IkoS5Qb/s3lqRCjNAooXI6eihbkEpVxAdSOiyE/6eU5XWCb/DaovSqStF4ZAr1jNxhHCK
	 RUUDejz+YEFWb+eLzsKMcOWS7e0D6DlfHSMWsXlD0sxRjy6xO+Y6mKMx5/xYJs6CtAFTD
	 zwWr0IjnrzTVig4x6P9kBI/d2bjaac3ixg+gDNIc53MTrf/Ek/F2dXrL1bJRHDiVGGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CGp/oA7g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9378606A322;
	Wed,  2 Dec 2026 20:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGp/oA7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D467A1F00893;
	Wed,  2 Dec 2026 20:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242876;
	bh=eutu3NEsiXfRtLWIpkTQj7ZxDH7roumDhZW/6cCu+Ws=;
	h=From:To:Cc:Subject:Date;
	b=CGp/oA7g1z9mrqIGZpZ2fJvbGGoUU9pAodFAhOMB2RxTM3+IakadPfDo7N+wUy59f
	 uu9KDp3hYOASct0sd2NzeHJe1XxCEIitGo7aJfQN60bKMmQ9UvEahTvXrF2D2JfLaI
	 XJLXS08bM8Yfff9Zx3+0ekfSCZIS3tgEUhQkQSp5hxXAE3RQizRwCIIxhURBLrtjmr
	 AiG5TleWBRvnZLjnfhVixTYtwhsYQSXkY9ZmYqL3rLAvJWkUKRC/hBZrsY/3HkZ0Ny
	 5XUrbH8LYeYPnBM8bKNqRdE/Q8oLr8gtusrPCPGqZ+nNwJrSahIAF+BpK4HwRxNn29
	 R9uoxSYlhz7pg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Mathieu Othacehe <othacehe@gnu.org>
Subject: [PATCH v3 0/3] iio: Fix Critical and High issues reported by Sashiko
Date: Wed,  2 Dec 2026 20:21:09 +0000
Message-ID: <cover.1796242847.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

This v3 series carries the remaining 3 IIO fixes from the original
Sashiko batch after the first 4 patches (adis, adxl313, pac1934) were
applied, rebased onto fixes-togreg with review feedback folded in.

These issues were reported by Sashiko.

v2 => v3:
 - Drop the 4 patches already applied to fixes-togreg and testing
 - Rebase onto fixes-togreg (resolving devm_kzalloc_obj() conversion in
   qcom-spmi-adc5-gen3)
 - isl29501: Fold frequency range validation into a single upfront guard
   and switch to MICROHZ_PER_HZ (Andy)

v1 => v2:
 - Drop patches already addressed or rejected in v1 review
 - qcom-spmi-adc5-gen3: Move auxiliary_device_init() earlier, free
   tm_props and OF node reference in release callback, and use
   auxiliary_device_destroy() devm action (Jonathan, Andy)
 - qcom-spmi-adc5-gen3: Return -ENOENT for empty reg property (Andy)
 - isl29501: Use reverse Christmas tree ordering, grouped checks, and
   units.h macros (Andy)

Cc: "Nuno Sá" <nuno.sa@analog.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-iio@vger.kernel.org
Cc: Mathieu Othacehe <othacehe@gnu.org>

Lee Jones (3):
  iio: adc: qcom-spmi-adc5-gen3: Free TM auxiliary device wrapper in
    release callback
  iio: adc: qcom-spmi-adc5-gen3: Reject empty reg property in probe
  iio: proximity: isl29501: Fix division by zero and overflow in
    isl29501_set_freq()

 drivers/iio/adc/qcom-spmi-adc5-gen3.c | 59 +++++++++++++--------------
 drivers/iio/proximity/isl29501.c      | 11 +++--
 2 files changed, 37 insertions(+), 33 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

