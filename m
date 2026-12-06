Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599260;
	b=0k/9W4LdzaEanjc14tjdKA8ZfWg4wbN2pUrWtkvO9u3jLq4Ywydx2HsVKp0MMEcsSxI7
	 CRpYGjAnPETTgIOZM1Ako7b5BcWwPCtJIRa84bba+iHdSj+jEbZfi3OL8PWLt648vWw6h
	 xqcbY1x+Sitbpn7lAKfAe3i8r7JL18bInWxt76E/vUGYGV1DaMzwmXp4lKDFIQa6Wc01c
	 tW7KEUcgrqthMDVig5ndR8HWpLBbgdCz6E6GRnkPK4uP4PTM2Ixch/ofypDopwVzp7Cdt
	 26tz/5DT/sbq+Pm4ODHrFsF6O2DPIdOtinwODB7wBtRhJBRhbp7UhC5eDnb52J8faFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599260;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yVrpqMG+SOAVro1PSbnnp3MO2hQPSfuVWyDeNsgdXKI=;
	b=qkidP9RiXhVeREL/dG6VltrJVsfWWlCnsFifgI05NYm59y2Qv8zdwrLRRH3gfwXHNYJS
	 KscJiR/AlxRxLNQyifSNga7u+NaROfkyYFHIpscxca4jtWVz7ItikqUXpVPwbRGUTKSzT
	 qkuxfJGLpMePQvlQ5rMD1w1OELWkwHRWO1yO7t7dZWWlTlUCRYSRrDRTLrMRtHgzfjI8a
	 FYJblyXpMfF4DMmeCQG1vGJCkF94z+4WuIJBezCIqQLS5Xc/TKyNRUNLUo2KaugW1e1TV
	 z7HrITGaHgx7ZVFZmRvriqiuJoFu8U0IbFfp0Ni1OgWBO3pUxSCwi3uAOiPhY3C+kJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/wd9bl9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2C4606A32F;
	Sun,  6 Dec 2026 23:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/wd9bl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382E11F0093B;
	Sun,  6 Dec 2026 23:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599260;
	bh=yVrpqMG+SOAVro1PSbnnp3MO2hQPSfuVWyDeNsgdXKI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=U/wd9bl9WKp/Zm3/w/dZGkcC9n4i3Pf9VBU7R8XX2+lXa2aWxOlS3ScZEWwIS3oEm
	 x8jlcxQx6NQtTfCfayZS2Web/JHT78AJOmHXUCucyor7c7ZgGnIrmmSkUS0TkZVoRu
	 X3IycEPhAnSkMhg4FZ6Nu8ZPJPMHWJhVO7h71s/UjnkUea/6iSr8/1SE+3HYvF+Kgo
	 VnbslRdGpsJp00L+YR7BB/ydnvwqXBZcoQDRbEdqYYqm+WYJtzAQrn8+XB1uov1Egw
	 FBJvLg0hTPi0LYVQ2B0H6yYHLMKpnnHmbyc3D8KJiJwuDoWt/VAw6tvWLpVJBg5m4Y
	 FtXChdLaVsq8Q==
Date: Sun, 6 Dec 2026 23:20:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, Gwendal Grignou <gwendal@chromium.org>,
 Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/6] iio: proximity: sx93xx: fix raw reads,
 thresholds, hysteresis and gain
Message-ID: <20261206232055.3ddefffd@jic23-hlaptop>
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri,  4 Dec 2026 21:52:13 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> The remaining sx93xx fixes, grouped by driver.
> 
> 1: sx_common: a raw read can return on a stale completion (left by an
>    interrupted read, or by conversions while another device uses the
>    sensor's trigger), and it then turns off the CONVDONE interrupt the
>    trigger depends on.
> 2, 5: sx9324/sx9360 write_thresh() lowers the threshold by one register
>    value when the value just read from an odd register value is
>    written back, and lets some negative values through.
> 3, 6: sx9324/sx9360 write_hysteresis() turns negative values into the
>    largest hysteresis.
> 4: sx9360 gain encoding, as in Semtech's own SX9360 driver and as
>    sx9324 got in 108e4d4de2b5.

Whilst I'd ideally like more eyes on this, they look fine to me, so
I'm going to queue them up for next merge cycle + mark them for stable
to get backported after that.  Still time for feedback and comments
though!

Thanks,

Jonathan
