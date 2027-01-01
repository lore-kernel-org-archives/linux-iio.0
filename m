Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790127;
	b=DzY0/vaBl1bqx7yUOS4juYX/Wd1xRDLofA9bGFKfvZwOVB4iW04k0xVYQTOsiIz443Uo
	 Fl37T32uY1fUJMu6HXSSEtem8kqLOSUP8ytCxecRUZzX3ee9VyDjLq9ZOPkZQSX5le6b3
	 PoJtRCkZhGZ4a2k9xN/YAY6QxcDJ8JxpmjpBFi1xkZiLqbJCB4+kKouEE8IRi0ffsn59E
	 2Owi1lPctWJ+GEY/bLzWgsvZC0rp1ijBGTxfgOmva1sCLu7I1NkzI2Ni331PS3/aKRoO3
	 6g7Drnj/MD2AYQSmd86vFUJhMMhGqxqksJoasXCSlm1sX3vAHg+7PhkLlTeVaVdnieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
	b=cpvuIso6IzmFqNaTxqVKQLrYEcUxFklK96Fn5CUc10hA7AQ3K98G+BfIf7as92tqUvpw
	 dCIqFvdIP+CcOTF10HJ/WYuAaGld9jJjtNvWkwA+mTi8TM5iQ0yxOuuchLUjFdI06lSfQ
	 TT8RQepTf14T95embeWsO1yDJ1+CCw9PYK6z4XazneqcyDEBD9PyjgWAPTGAj3kxNtGFE
	 aaUYVBm9AJhmIHW6x0CkBAqWJQyBTHrWi8pGzY1ibzmjj46xzIy9Vb595iJS4TbEPB7rD
	 M/hQK+vmydE4w2nAcvCtWhfC+gW4hZKtPXUTylxn7Lb1m9AlRc2GvDW7x7mXE+kLMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORVLnw0Y;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B3C606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 07:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B3C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORVLnw0Y
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso63315411fa.0
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790125; x=1799394925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
        b=ORVLnw0YJ2NBJArAYEPSwTgJ4xYgsqwL6SFoUYbw0xxg6E+GALLhQRlC6WjB3kAuZZ
         Fd5acLO0jiutctmnrsTJQwao7nrt7RB4l8+J4393Sfokaf5Z+teaJStJEXbmq2+Xe32G
         z+2EB+6rxNDskud7vH/0cCy5N4+O3OoodRePk2muh2qoBDCQjNIu/C2KOWSX8B8+6sQm
         ADn+F+DOP2m3M5ObrTc5UvPhxGJ3ah6G0IEmsO/Y+QO7P3BbkgfRF4If8Kl2N0uHpBqU
         MMjVVYXtu+VZgsUJWggf83v0LHLN6IBcFWS0eCcG+8cqJ6jjDAhTwcFOXcGW1jBc4Ygz
         QQxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790125; x=1799394925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIBukxOebQYAlHh5/x8PRhEIosu5TprHLA9IO5jhZVM=;
        b=2KTt1PUjp6JaP2P2df/WXXezvaHZzfAzzQJ/x2SmpqUunIWYjp7KyD2xOmPX1i7jf2
         81Zobc6Q+EAM89hRC4cwSwhHV25fukPBd56KnpYoQT+DNxfgShIeLLfjI55kq7mltrGt
         w+2LUThoyRqXokL7pysuQ57omIx4Tv5E8Lxth/i+Qx30nC6dx+akaO2RnKzQamzGRUoN
         oFGOU17Z1WQNUUqYqfXL16LRypJvs5IVPbnnfg317yvHxfor4U0R1B+cOjfk7dcXwpdo
         rfuJjLRBkF8OGv4gYk0A/symPkXH1BMBVxAPEvbaOu3EXDTUnuRWEthJid92cO6aunWg
         KziA==
X-Forwarded-Encrypted: i=1; AL+hErE+774BdygXQCHcZtuVLIToB9yE3OfnqSHAWAAcFAd3Tj/9LpU7CFDRUpWHiCisR4391NKPUdZgOSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNbP1YmwSr5coyo4gxk0gTIpmH8h31Ri3xejkA2BE6c7xQr4gq
	rYClGKyq9qifq0dLav4q2oynRHZaKAyrYI3/fc5CkHxz4vk22alvQs8q
X-Gm-Gg: AZFdTZcUE1xqYJrqVmYtdX/D1D3Mc+Zz84rzlM2XHA6HpGxibvmo4ZnG7HBdb+ckUxa
	qLF8btqC/LVSZkPIm/uK4hqjdjOQaeZ9MzoPMeN4zuFXT34aiWguBBjz5DoLY47Cf4MG91LVihQ
	jeyB9qwDrggJHA5czIlBBvmY11LANBYkijmgXwvTjO4AJzr5tI9ihzMNwrXHgIfLPAbbEK0LI+T
	Og3N1nnqAy9xG04L9OQEaSrSuabgZVhbNURSfZFLmWXzr8GZ/rmsrm7sT6+jB3DVYg6x/pOsq92
	K4a4EPEd67C1NrdaNx+R5qRv1qBduGdIDU5bueI0rfL2kMzoDkLmsD4malukqlvja8TJR8Oa6ug
	/UN4veXZ0uNoQBDpTqgCPjD3XPyIdquv2OHVUHFxixYX0rlNSUxUA61hvgOR9xUlpCHx5p3WXV9
	sqf6ZZfow7Xxsb+GM63YU96DChSImm0TNYCjMRTPGvt0PAYYZEHFWHTwyyFnJK+SnT3kqw8uHSd
	mzqLLKOttioRPZI4MAdkzqbw0QSZT7a6OCWKWfj3CilAhLRzTCJYEkgqi0W46fOMrubi3ReNcYs
	GDAkm6tdOo8YHYDP6dOzs5DcRyG3k/pWC/2HNa0TCOdGCr9NZ6MNDCxS8PmVeK7sPGLGwDD40w=
	=
X-Received: by 2002:a2e:bea5:0:b0:3c5:42c0:101a with SMTP id 38308e7fff4ca-3c542c011a6mr58488701fa.12.1798790124827;
        Thu, 31 Dec 2026 23:55:24 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:24 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	Cai Huoqing <cai.huoqing@linux.dev>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 0/2] iio: adc: handle failed runtime resume in NXP ADC drivers
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.110-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

A failed runtime resume can leave the i.MX93 and i.MX8QXP ADC drivers
accessing registers before resume completes. The patches stop those
reads, fix remove cleanup and enable runtime PM before IIO registration.

AI helped review and draft the changes. QEMU injected resume errors and
an IIO registration error at the call boundary; no ADC or SCU/SCMI
firmware was emulated.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

