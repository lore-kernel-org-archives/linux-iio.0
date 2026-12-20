Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780506;
	b=cWVeOerZS1MDt4rPtiPhDIzIvpJYpzK+bABmaM8E02t3agNS6ddfc+6HMUfdV+/3lJs4
	 X/nPhAq3zw5Wn522Q2kasN8MWwYsAKQHSeWqPXKHnoSoxV2K8BKPYDiBsdgNb7DInbsZE
	 fJdATBP/aQsVMtNKNnhLcbSaWmHeuH+U0fvJlGv2pskjElMh6eZKkOGMKO5c8Guz0x+Fg
	 fzPfNbfjNpqIDMurSFwyxQMuB10nO9HSBZjkc3qgeQFnFlrldoxySepWoIL3Vq7nauzC6
	 ZKBFW7EiRZ/OKHHC+3Go4MmM1997aHi5kdmwnT/k2XiOZDUxwpb86qiKBhjBdd86x8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CKgzwhyTAeuA0uSbZan/s0xXu4OygwOigrwrf0MX9u8=;
	b=WbquhmvDQOo4RGMewHvcb9+RD2C58y2EZQ0HigKDqUy9tHdbpN6ywU8BVpN0siixAPdy
	 pB0eOHE0cWGHvLrYuYUjQtU7kdhAZKF9v/FUau6Of4+70Xt43WgkLgy7w9CcmqGipBC5E
	 ZVZY0R4PsT0FidP0/FNfYOxTqy5/H6sDjHTB6XaIBHEpm/A8VSL+UEtFCsJm+rjnjk2Ui
	 p7WCxLFytx1Pm+jK+IGJnhq4GMX7CGyJWI2j2XcQPjYcc3e7Pxg2o4bPbGuOZ42fojK9T
	 d8IcriYiPIH/y90gJyv92cdhmQPUtV6oQ53ciu8ioT5gLlvcG/Lu95k4Q7Zi6/+1jYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STd88Z1F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D644F606A332
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 15:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STd88Z1F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B3C1F000DA;
	Sun, 20 Dec 2026 15:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780506;
	bh=CKgzwhyTAeuA0uSbZan/s0xXu4OygwOigrwrf0MX9u8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=STd88Z1Fhw99f6OtnEDW4bwQNfjg8bPNiX30gjjuPvfeh1CbwTeKfc1AqKUTDLX0W
	 Le+rgGLXo0R1XAbgdOe1qsLV7bJ340Y2PrLTgntJ9IHW5bKwXrAJIgfFl/F9WPwQ2V
	 UYZ6vl22TsDiQmmTWEJ8lx5xQwhyLa7aBTuR/QZ9wbdnVyqDIg+Hc1kgLuOllbJpM7
	 ybcF7t3hUMRj3RVzJ70ooZyx+J+rSpuDYlNFcGa9OkvY32N5b6DOdKjXmp9ZSDkt/j
	 aJorsmRpyg1dyCbUNxkiGujspcLGwlI53WIoaRTrrPmI2L3CSGVI1Kz3LGhvdCXMfM
	 +yBbIvoB4gg5g==
Date: Sun, 20 Dec 2026 15:28:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jakkapong Saksrisuwan <me@jakkapong.dev>, linux-iio@vger.kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 josua@solid-run.com, architanant5@gmail.com
Subject: Re: [PATCH v2 0/2] iio: adc: ti-ads1015: Add TLA2021 support
Message-ID: <20261220152819.3947dcac@jic23-hlaptop>
In-Reply-To: <ayeh23Nsh3hJMQHf@ashevche-desk.local>
References: <20261219073839.8387-1-me@jakkapong.dev>
	<ayeh23Nsh3hJMQHf@ashevche-desk.local>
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

On Sun, 20 Dec 2026 11:37:31 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sat, Dec 19, 2026 at 02:38:37PM +0700, Jakkapong Saksrisuwan wrote:
> > ti,tla2021 is in the ti,ads1015 binding and used by cn9132-clearfog.dts,
> > but the driver does not know it, so the ADC is never probed.
> > 
> > The TLA2021 has a single channel and a fixed full-scale range. Patch 1
> > makes the driver use the chip's channel count and patch 2 adds the chip.
> > 
> > Build-tested only; not tested on hardware.
> > 
> > Archit Anant's ti-ads1015 cleanup series (v7) overlaps in one place, the
> > "ti,gain" check in patch 2. The conflict is trivial and I can rebase if
> > that series goes in first.  
> 
> Now both LGTM,
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 
Applied to the testing branch of iio.git.  Ideally we'd get a tested-by
from someone with that board that has one of these on it, but if not
it is simple enough to be pretty sure it is correct.

Thanks,

Jonathan
