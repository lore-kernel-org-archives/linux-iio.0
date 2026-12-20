Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783561;
	b=2ZSNbWoewQNTJvUrbVzh7kA3X31yycN73hTD5CJWhNYTZ2ZBSG9tAOYuf81oS67ZvbHR
	 hRsNrzzwpD4zA3wA5t0achwGa05/J3A2JPQV/ly8vPcZzJ/4/ZBRFARjgt2Z4rWJRZ4kx
	 9SLdOMEhweRJg8pt8tPTkBbdzmgwiuhKQBwdmOp8/cLsygy/P4U0qbkC00Yt/iu1AmRq9
	 MHd1f5KDIw53OunSt5EEpr/9puTBq8YnBgU9M8PuuyLzbz5akvyW1Y6wj7s6k9IE1mi/7
	 z/67j0QTW219dImwR800UFUu9z4P6y9OnFIrgSIEQbLTzi7w2Wy53+SXjpqitejlU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783561;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6ESKrDUaRaP20qm+99bOZxsC74u7E5eV4xASG+7SkSY=;
	b=s15PNFHTAI0c5wQc4a3Jk1P1ZU6ZiCkgEj+8wE1pKPAGUPFxAHIkBZP77dV8ajy8BBjq
	 mZ/IUo6usU8Fnc3ErCC7hTU8/o128a0kFeToTIBu6Jf4invD5BgYdYQwjQr5Q9kUCzj+s
	 BnH7XBvBV7jszBEh4c/oN6fFPWV80uWlw2GFIPyDqkIknAUmJTig8R4McGtLOFyFjbuba
	 Cz0mGUyEuPL7N4/zyLbHE20x0ykU+CrYncznEwImeELc+zP4ljk9UntBSCM33xh7hxo7k
	 sRCGqK3SvJDTNNEb8/oET4TClDaH2czYpNxlXV1YycHIqzFNHO1g5gk2T5jx3qQ+lTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mqYdR2i/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B08606A31A;
	Sun, 20 Dec 2026 16:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqYdR2i/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5001F000D9;
	Sun, 20 Dec 2026 16:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783560;
	bh=6ESKrDUaRaP20qm+99bOZxsC74u7E5eV4xASG+7SkSY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mqYdR2i/eKaSwvdPry/j3YxM7dInPyv6tB9oPK6okNC74RCPIoxo1zyQiFG/FMrx3
	 BcSnKx5h7ukqDOyM/Tl6C6afZqBFT60QVZKTLKuZ/po2sMBj3NRx7nRGg0ic+DAxus
	 mOR8X/slnCdSOmW/SCym1z0ivd7yypuVNGwKRTO17DPAgaYke+Qz9fVcbQoZ7Zk4JP
	 egoZzBI1glG/KH8DZuphSrgzSLe0/tBW3YxjME7wc2pWhhxF84xf5IhnlwnnrOuME7
	 WCJs5xNfc2BlXhv5oj7tYf8Evbu/zAiSI2iKkV/sAiA8T65Yp613qv9qTJKTiFHiuh
	 DJ6fMEh0nxyTg==
Date: Sun, 20 Dec 2026 16:19:11 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jean-Baptiste Maneyrol <Jean-Baptiste.Maneyrol@tdk.com>
Cc: Batu Ada Tutkun <batuadatutkun@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, "linux-iio@vger.kernel.org"
 <linux-iio@vger.kernel.org>, "stable@vger.kernel.org"
 <stable@vger.kernel.org>
Subject: Re: [PATCH] iio: imu: inv_icm42600: select IIO_KFIFO_BUF
Message-ID: <20261220161911.45e1bb1f@jic23-hlaptop>
In-Reply-To: <FR2P281MB310319925EB01493D684B770CE5C2@FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM>
References: <20261218101759.13255-1-batuadatutkun@gmail.com>
	<FR2P281MB310319925EB01493D684B770CE5C2@FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM>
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

On Fri, 18 Dec 2026 14:55:40 +0000
Jean-Baptiste Maneyrol <Jean-Baptiste.Maneyrol@tdk.com> wrote:

> >The inv_icm42600 driver uses devm_iio_kfifo_buffer_setup_ext()
> >but does not select IIO_KFIFO_BUF in Kconfig. This results in
> >an undefined reference when IIO_KFIFO_BUF is disabled, or built
> >as a module while the driver is built-in.
> >
> >Select IIO_KFIFO_BUF from the shared INV_ICM42600 symbol to
> >satisfy the dependency for both I2C and SPI.
> >
> >Fixes: 7f85e42a6c54 ("iio: imu: inv_icm42600: add buffer support in iio devices")
> >Cc: stable@vger.kernel.org
> >Signed-off-by: Batu Ada Tutkun <batuadatutkun@gmail.com>
> >---
> >An LLM was used to find the missing select and run the build tests.
> >
> >Build-tested on x86_64, with I2C and SPI, each built-in and as a
> >module. All four builds failed before the fix and pass with it.
> >
> >No runtime or hardware testing was done.
> >
> > drivers/iio/imu/inv_icm42600/Kconfig | 1 +
> > 1 file changed, 1 insertion(+)
> >
> >diff --git a/drivers/iio/imu/inv_icm42600/Kconfig b/drivers/iio/imu/inv_icm42600/Kconfig
> >index f56b0816cc4..c7e4fce939e 100644
> >--- a/drivers/iio/imu/inv_icm42600/Kconfig
> >+++ b/drivers/iio/imu/inv_icm42600/Kconfig
> >@@ -3,6 +3,7 @@
> > config INV_ICM42600
> >        tristate
> >  select IIO_BUFFER
> >+  select IIO_KFIFO_BUF
> >   select IIO_INV_SENSORS_TIMESTAMP
> > 
> > config INV_ICM42600_I2C
> >
> >base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
> >-- 
> >2.43.0  
> 
> Hello Batu,
> 
> good catch, thanks.
> 
> Acked-by: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
> 
> Thanks,
> JB
Applied to the fixes-togreg-for-7.5 branch of iio.git.

Thanks,

Jonathan
