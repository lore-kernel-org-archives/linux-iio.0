Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230644;
	b=Hry1Kq7GpQAk/R2DNB3QiqqmmHjZnDshu2A/MtX1oNS2EmKjBSByaMcZ1akjaBfuMh0T
	 3ReuAonhdRFeJOLjY/3XW+BnGMHkOmvrYUlKIR8sbv5d10XCUunaL1pokYz6KfollYuJY
	 FMW+ocK2BWivqQo8k64STHe/gCMObyCRtwdfOvuoy32xYmBErpyD85arcjlCD/6Z2gGql
	 cblO/KUNkf9diRPUd5qJ5QBXT2oh3DxpesDMkH1cu4L9U3ieJohab+En35MeHS33PhyPY
	 FKP3IGWwhLP5BUf6mqmykV+VQHfX4WiK4cLDu7TaYhE8rkRXTs1yVNq8pI3e79JF4cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230644;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SkrEctHYTc5WQGYWSrrnI6py2r20V1QY1LcgoX18y2Q=;
	b=aJEBqG3M15M7zqVXvTvmMxBI7OL97qL47qxjxofs4XOUTty6z3zDscT0dEINmZ4qlx6L
	 GNXmbUyDsXipXnxxcZE6NeQ9wnrh7QbA/7nagPtx+gRWYdWCvPTh5w0VCutaXQaQUbCsG
	 zeOdRXxv40YFv4YXsdmqjWz171SUSrGjyb7yUkwlywlJLFned7qYT7wC/0vYLx38BfbnM
	 6E4Zyk2lWW/B5F8Q4PcpPmWe1qDT4DkTFUPYndYKy0jWm8POqMpLyKJH5x+19XGH19ixQ
	 NYoCHU0XJD/YAvDjML+xUOjWy6lWi/EdmyHu1yEJyB/mTwstiwkIxnzynAzWQVbowcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hH/r81W+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7C0606A334
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hH/r81W+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230644;
	b=ncAi5wVyuXQa1ktbZoq1lH4fmh1pIW79AugTu47tvcHaSK/SHW1qo+cC2dHNLMzDUcEx
	 1WH+sFayK9Ml5e3aIe0NFJHb9KKF0msX7jwbpVqDn+leYSlkPzNJ4IYQNNXB8zVw3mvnn
	 HystNBFeOuT7zfsSqsWWiWFoRs3NnLmvUSrs0iQNI/veTidgJBBfETwWMrjnvVtwAqYoB
	 J3NtzMFnx/j30vicTj+GVd6YnDbV6AwlWQy0wyeLnu3rWssJi+v8mW9IqZDjLQU0idSPg
	 xTeZZiiIv5VzK3+5E52wupxWEEuVM3ab/nnMIz/GroRQi+xrS+B0NKSfOGdnXGyAaaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230644;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SkrEctHYTc5WQGYWSrrnI6py2r20V1QY1LcgoX18y2Q=;
	b=eJD/UhLZ6ovI94asjZW4ERdf/UxD3rwClItG205U+5ILx2FtrjgEaieLS5A1p1swMYHU
	 FRec8r3MuRRHtG6NEtzViFAtZZi0+EOK6Ju5ONhwri+p6MyQ4TMRGl9U6ajjP7EuoEOyj
	 FQYTu8RXpF3lMPEUs4V6q7q+u5rY6jehdOMv6vxm2V08fFD9qQUF3ig0CNv/ayyz6NjAS
	 J73JRttUGkghal1hMqGRC+H73rXhOPnbTsJa+sUNJ4omG80CN0PK8DTwa3Pk5ifdC2+VI
	 K+MudDpKC28/2Ior5zaKD2BIn7kTUispuGhYVbQbgpA4rqe2gjRmBgRtTVUBboUiNBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 502C01F01565;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230644;
	bh=SkrEctHYTc5WQGYWSrrnI6py2r20V1QY1LcgoX18y2Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hH/r81W+1wEIeik0W2opEIXEFT/1i0ZGbmsAAWYJRZUE6vfmbG0g8sjM4KbQ76iXy
	 WB/d64lt3qwbHyj+JhAbzygJSfRcD6ReCmKI2JnY9Z33aKysNd4ChK6cIl1YaLfm2g
	 oR1evsHawYhsSi9TX9gcb/auFkyYGKBtj34/sh1g2M91wE/Um4rxnWEHTJMWi7ITB5
	 ItiVAKXezday6bpzGuH0wu8j8zF/TQueoIMoZu8YXsXN0jvTRMFLj0ZwkzXrPhf6iJ
	 KUnxgyaNkTrZ9ydff1mmjyXkXtKGr0CTN5vY9lQbWgK8CNR4fk6/nYWpzoPRSk7uiF
	 LTL3OiUyYVxbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0C4C539F5;
	Mon, 14 Dec 2026 06:44:02 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:03 +0800
Subject: [PATCH 3/8] iio: temperature: mlx90614: check the IIR code in
 mlx90614_read_raw()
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
Message-Id: <20261214-iio-register-value-checks-v1-3-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
In-Reply-To: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Jagath Jog J <jagathjog1996@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1521;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=MvKcviUEVwvgo6rOihJP00RNKMLC1JlDbfrRovqq0Yo=;
 b=/gc0T9IpXG+9xsGoHIQRZVij+2B3BqIkR/n/tRffTHYSMsXt+uNdE2OGRazoPUTrFMCk+boxq
 h/oD+KX0zqdC8jEYFD9LO56LRlvq5axvT5+Qb/FSoBfEVxt4fm44zol
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

mlx90614_read_raw() reads the IIR code from the EEPROM config register
and subtracts iir_valid_offset to index iir_values[]. On the MLX90615
the offset is 1, since code 0 is forbidden. A code of 0 wraps the u8
index to 255 and reads past the end of iir_values[]. The driver only
writes codes 1 to 7 in mlx90614_iir_search(), so this needs a chip or
bus that returns a value it should not.

Check the code against iir_valid_offset and return -ERANGE.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under UBSan. Not tested on hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/temperature/mlx90614.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/temperature/mlx90614.c b/drivers/iio/temperature/mlx90614.c
index df7dacc59fde..866e2748949d 100644
--- a/drivers/iio/temperature/mlx90614.c
+++ b/drivers/iio/temperature/mlx90614.c
@@ -327,8 +327,10 @@ static int mlx90614_read_raw(struct iio_dev *indio_dev,
 		if (ret < 0)
 			return ret;
 
-		idx = field_get(chip_info->iir_config_mask, ret) -
-		      chip_info->iir_valid_offset;
+		idx = field_get(chip_info->iir_config_mask, ret);
+		if (idx < chip_info->iir_valid_offset)
+			return -ERANGE;
+		idx -= chip_info->iir_valid_offset;
 
 		*val = chip_info->iir_values[idx] / 100;
 		*val2 = (chip_info->iir_values[idx] % 100) * 10000;

-- 
2.34.1


