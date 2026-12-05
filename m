Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514583;
	b=c7vtkgT0t+h6eCxikSNuUO5RIvM+TJHC5tINv15d/0CkYkY3RlbzuuPNBRTo+0NyIGLW
	 ueBxUZl2Mbqtl5iroZBFf0+cWtlbr/ioPTNsphI57guhCBuqyWJS05km/64dzrMlqeq1A
	 AqgUnTMjgjdxdAqP/WBEOOeBRedrharzpxXBEE6Row/U6Jwf2/emQw72bt4F4q9o3aLSp
	 BxeXk3PCzSotmrN4tHvmcAZb1EGd6kQTi0IwRwUCHvaYank22O+WIJcyBknru63cXI8jA
	 AM8mn0L8zIe4ePO4JRtuQNfHpBlN2UR1kYmEyCR3/2qNFYhJ11hKsjv8snHnbJBL+rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6XXfae1thx+TYxYUS0Hwn1adnmFjCVF9BwX1Ki0EarQ=;
	b=ApPDuagzIDD+CHLanjDdrV5H6iAj28B0S2rKbakKIewLMpBgsYoqocAORFk9mp80pLBU
	 EsXUSHBwBegbnvr8rEMZmy6yeD9VjFEHOxIXoj6CylnrPdKBT51jL4IVAp8UDpbPRImg3
	 VWI+dT4ea3+bNkC0/0rsQtXSKl5v4rPZ/KWvOGruZWiCXQKQtofLGVqFL8yTtJMbGRWHs
	 Q6eJoYBLDsrYxnnW2bulS+pUeO3tlMlu4a5GEjD/obV+ndj7pL619dfrUk/1BOJwxpEeg
	 L672zOX+r7pHUUrUaoZ7MyoJ9Nq5yijHN7ZUluf/qDbRho8VsM5cEEQ0f63/xci1B4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9JStenF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B887B606A31F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 23:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9JStenF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3F11F0092B;
	Sat,  5 Dec 2026 23:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514583;
	bh=6XXfae1thx+TYxYUS0Hwn1adnmFjCVF9BwX1Ki0EarQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=I9JStenFtAN/rqzBTNPHLYyLlb04v1C8ZH0cP1PSpckvReEwiL9o3lUBf13wvO8LI
	 h2rXtcWVAqc11BfFUUILneHGivUy9Sr4KTkhGev5uN/2WgmwplQiW+/08K4A9LTCzV
	 2PRH+YbVZ56YShoZ3004jerhQ7QDX3Voq+4PjLYOR2zVYpI6pGqg/YIrVU/x8o2r50
	 qXjGAo66Lx5x2QZUQQElKoLYUElLy839aVFMmBARgBF7Mpfq3xPagCyNknTVZcE5qb
	 y0BE6hiZ0Vd5TvO/5k8tx9UC4op++vTJpLI+rq5fvqsPgexqjDSzlT2COlrTx4TUBT
	 co/EF0aWR4RqQ==
Date: Sat, 5 Dec 2026 23:49:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jakkapong Saksrisuwan <me@jakkapong.dev>, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, rayyan@ansari.sh, crofts@kernel.org,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: accel: kxcjk-1013: Add support for KX022-1020
Message-ID: <20261205234936.3437cdee@jic23-hlaptop>
In-Reply-To: <axLwQffXmUNfUS5V@ashevche-desk.local>
References: <20261204015217.19216-1-me@jakkapong.dev>
	<axLwQffXmUNfUS5V@ashevche-desk.local>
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

On Fri, 4 Dec 2026 18:54:25 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 04, 2026 at 08:52:17AM +0700, Jakkapong Saksrisuwan wrote:
> > The KX022-1020 is documented in the binding and is used by the Microsoft
> > msm8226 devices (qcom-msm8226-microsoft-common.dtsi), but the driver has
> > no entry for it, so the accelerometer is never probed on those boards.
> > 
> > Support was added once before in
> > commit d5cbe1502043 ("iio: accel: kxcjk-1013: Add support for KX022-1020")
> > and reverted in
> > commit b01b559682f3 ("iio: accel: kxcjk-1013: Revert "Add support for KX022-1020"")
> > because adding the chip to enum kx_chipset broke the ODR start-up times
> > of the KX023-1025. The driver now describes each chip with a
> > struct kx_chipset_info, so that problem no longer exists.
> > 
> > The Rev 12.0 datasheets of the KX022-1020 and the KX023-1025 have the
> > same register map, the same CNTL1, ODCNTL (ODR encoding), INC4, WUFC,
> > INT_REL and CNTL3 descriptions, and the same start-up time table. They
> > differ in WHO_AM_I (0x14 vs 0x15), which the driver does not check.
> > So let the KX022-1020 use kx0231025_info, which keeps the INT1 routing
> > in kxcjk1013_chip_init() working.  
> 
> Everything is clear, thanks.
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 

Applied.
Thanks,

J
