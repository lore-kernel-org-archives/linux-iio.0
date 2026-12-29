Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575877;
	b=tJFoJ9B9C0kQAffZuP8o1x+ER0g9acKCXBSmCopIsgAw1CL/icNoEb7ssSZiQXQCm52u
	 EDZC/nxilCiRPBlJ2aqRnhMTgh3e+nAs940s/JnxBVtkDqxWMBHlbt/QWbbuwjkqflJ1u
	 USzsChAjBlRKYqTWXwQXxUgEjz8UuwwxH68amo2vTWyvg+oz7FbCWL3GFty1qS1ZZEAAG
	 yHnZ+s3qHcFy+OtJ4ISrStvIkkF/DgIx86VR8O/xFrMenajLuN+bDLFIX6FlJHfe4v65c
	 GR6Wef+OFsfmKCeNt7b7H5l5YDAUfHqp3kBPf3A8zHQMrHM75JEKrTbJBwsPCrXPZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4p8Q73ijomiYAw++NFykxo00ZGSY8DhW5MA33KewCG4=;
	b=ac5DdeZwBcQjjTf3aTwujf0JGaB/11NS4fCatc0mnn5p75Yb/9mgIubhrBFUID1KzjRe
	 m5Ukt09pjpjDfAlpYh9dNNtRu4oEshm262W18lkbj422GpkyPekspm/13dTQGJaQeiXoU
	 0GA5x6R/wBaeMqX4SUP7/MDRUr+qepFpsZmEA9x2QCQ+TJyhdd1hkOV4ohKgIEe6Wty4x
	 0pKYyNcarqnaUaPoxDC7qWI2PQngwIOvV50YgXzZbC/ZsEh1Jg8bPzS8/a7K299k30q0A
	 lJ3TWr4CRvQmNK6sokivoGkzsd94WCwYGVoiqb4Y/mi+d0vG4a+JJtpgGxXhDPK2XUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asy7pOvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FC8606A31F;
	Tue, 29 Dec 2026 20:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asy7pOvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D921F000DA;
	Tue, 29 Dec 2026 20:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575876;
	bh=4p8Q73ijomiYAw++NFykxo00ZGSY8DhW5MA33KewCG4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=asy7pOvJ+c+pt4AevJ1feJYjnFsBalKQ29WDYEzjXUPiD1XpVhnQncOrC63Vss1pz
	 voD1Wrv0anMvoyxtk/A8GarfSs1/Csi/91r4jPtr1YFtFRKPIOGpFYXcAsvKWuP52R
	 tkswR3FryYZjk3/Sl1cbh28F8AIx97dhgnCjsUUO9x6PFjzvAxikonE3HxidZavLU4
	 CQ930PrEcrGXGBsOtfVL+w6P926CELyocwAZb48SQTfeR346Hhe9G/7LVt26opcQZt
	 4gbijMQCuMk4ytPAgoLnXqjQG9z6P3P1dwwLcW39oZGP4ZvjryeXmbvJjHhh7Wn/Pq
	 RrW1JKhZPAslQ==
Date: Tue, 29 Dec 2026 20:24:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno Sa
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Esteban Blanc <eblanc@baylibre.com>,
 linux@analog.com, linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] iio: adc: ad7768-1: do not divide by a
 zero-rounded PGA gain
Message-ID: <20261229202428.0b03ffd6@jic23-hlaptop>
In-Reply-To: <20261221094625.69396-2-vineet789thakran@gmail.com>
References: <20261221094625.69396-1-vineet789thakran@gmail.com>
	<20261221094625.69396-2-vineet789thakran@gmail.com>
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

On Mon, 21 Dec 2026 09:46:24 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> ad7768_calc_pga_gain() turns the requested gain into a fixed-point
> divisor and divides the reference voltage by it:
> 
> 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
> 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
> 
> gain_nano is only clamped to the range 0..ADAQ776X_GAIN_MAX_NANO, so a
> scale of 0, which userspace can write directly, rounds tmp down to 0,
> and so does a very small non-zero scale. The division is then by zero.
> Architectures that trap an integer division by zero, x86 for one, oops
> on a sysfs write. arm64 silently returns 0, which corrupts gain_nano.
> 
> ad7768_write_raw() also passes the return value of
> ad7768_calc_pga_gain() to ad7768_set_pga_gain() without checking it, so
> a negative errno would end up in the PGA GPIO bitmap computation.
> 
> Return -EINVAL if the divisor rounds to 0, and return the error from
> ad7768_write_raw() instead of using it as a gain mode.
> 
> Fixes: ff085189cb17 ("iio: adc: ad7768-1: add support for ADAQ776x-1 ADC Family")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
Applied to the fixes-togreg branch of iio.git.

thanks,

Jonathan
