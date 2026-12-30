Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639335;
	b=YWbtwkUUKcejpiXPRTsFbbUi5L9pXB3IgQ2RHdM+Phq9mA2jk2/qb5sz9JKEkurUA/Kq
	 Pxcp2tRBusRUi5GiTTQKTR9JFo/MDby3ALK3dLKsH4VFoHU/8pnLjVsp+dA6w9ROPv4LL
	 dTg3t1hqAhHwNc+tCwuBbUU192RPlxK4Xgu9ee9+8XfR6q0+8wKqiCd5qpYHPpR/81wtc
	 9I+TW/D2I2Lc8ohFnRXLUozEumrn6J8/XeP9TjMXsG3oohjRqkfYU7Kw51W9rDuf8ZUVf
	 P5rU7ad8PurSQcstj8TIch0szztSNDoMyW3eysWWguMSRMtyGBwQxtwEf00eVOkvwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639335;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nE6jRhZX9l8O/5nAiNxNPRv+2XFwHY7jDNSiT+CtoEI=;
	b=0rk9G+P2mATOG6pf4gwKQuB+BT6RpKCNQVyzCw3aXzpo98IPq231G9MHYiNKyY/pBsw4
	 i2LnET6F14lPRW7FWadEvCuTBKdzlHXcmpdvWA/aXsu037YX/KSEkV7iCqNLyJZk/IePR
	 8pAxhAsN9Y3WL9JjmjEagjfEqEiKDGr7erw32ASCNDZiU/g2VaPWfko0k1mjDI8B3HitW
	 ENShyd4rC54mMFMSJ294d2iWrwh0N2wB6d1dq3iAmWErfQSLXzi8CBWKfsCCffhEprphA
	 hXfods9Z0SflHBGiLQEQhEIRu9DF8bQB33ROexfobQNJurv+PbvrLT+dABq33zlDJzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U273901f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B38F606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 14:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U273901f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A73F1F000D9;
	Wed, 30 Dec 2026 14:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639335;
	bh=nE6jRhZX9l8O/5nAiNxNPRv+2XFwHY7jDNSiT+CtoEI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=U273901fLB5X3NnmKQj83lm72uCs/qreG9cUZ2fAs/A/xjeD03bpGo0+DNAsDwfKP
	 lfxjA1LgDzhCofswKGYrP6C9XfdhtTnZTe00eaRzyzy/y2LcKbABdr2sjBaErtWVyU
	 sdyWJNEMwV2Qw6ihdCSXYaqLTJpJbn2TMbUSjxecy8eXQFFFBvbPv1lB5kJYAroMfK
	 4Zac/lzrVqobJRoRPWsyCL0q6+MnOAfIrU5ejbaMnf/sr769AHW3xq5yeStYZiRf/j
	 rQtYvUt3zMt0VNddzbgh9N6yzISpPzHRhfEpKfyMFykWbdnHocu9WHRBsYut1kU3ar
	 RUv2TqZJ2cISg==
Date: Wed, 30 Dec 2026 14:02:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>,
 Nishant Malpani <nish.malpani25@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Jagath Jog J <jagathjog1996@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 8/8] iio: magnetometer: yamaha-yas530: handle unknown
 YAS530 versions
Message-ID: <20261230140203.47d8fe5c@jic23-hlaptop>
In-Reply-To: <20261214-iio-register-value-checks-v1-8-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
	<20261214-iio-register-value-checks-v1-8-2b1df35ea10b@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 14:44:08 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> yas530_get_calibration_data() takes the YAS530 version from two bits.
> yas5xx_probe() prints version_names[version], and that array has two
> entries. Version 2 or 3 reads past it into other fields of the chip
> info. Version 2 prints a garbage name. On a 64-bit kernel, version 3
> takes two integer fields as the string pointer.
> 
> The measurement code already uses the version B coefficient for any
> version other than A. Warn about an unknown version and keep the
> version B settings.
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Applied thanks.

Jonathan
