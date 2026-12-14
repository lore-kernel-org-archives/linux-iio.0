Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217461;
	b=3OYfNgoKUl+s+n7Wgd4zHj6JtcLA6E8f1Fz3DdIKxVZW6DBGrKqNZEkKFUuAMDT0orQB
	 4XF3Yb9k1enQ8L+aDgrLpL9DQ+bGKXEWyD7p2ZpnzcRewk4lM8WyKuILRigdowE4lLg1x
	 Jn9QQmAC/EwlWYoEAKLZOhOw05SAAMF3Gtj3fgC1kaasy8NfQ3W+dq43bR7h9aa6fzxPl
	 Se8xTwBMuuCW7BJjF4BYRFOImiIh4oVCNSaaMZd1DLb1lswd/MHmMqM41POvwfjtv3gQ7
	 5WfBHvJ+4o1AXPlS+GWDesrjP95ywRwV8TxgUt94sVd/XFFw7l7Zta9nK9ZQGkTi0GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XlNEfpmNNXTA8ITJGJmar0jQ0ugQz6RcVdPGWFcoMzI=;
	b=dAGskz0w6tN2UgPjCH2s9/q4O9Aqv/xaR96km8GANNQxA7itITspCJKtGRmYKrfJAFqe
	 EBYvllGqc9whyRko7g5NS7CRTyWwE1d+I8BRVKOeNlLyuwaA20CuvYfvIm1ox9RmgKHc5
	 73sz0Om8pwLpErYdcSsYH2zz/UrrRaTLMrfMjb+fGTs9CvG6gsA1Ivnas5gPJWjAyT3ri
	 A++PbTQlnjjvpzNWlmNR61UPtHf/Nqf79j0qn4PmLhPVbACKaAFuGVlom/sp524OkTZfG
	 LQk2+n6DeiRCWjLIm+8dv1gXxr5cV/xrnrqaDy5wqWaRGddpbaE6EArgfrW4RjsYIfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ygnh+y5f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B363E606A31D;
	Mon, 14 Dec 2026 03:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ygnh+y5f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4C91F00936;
	Mon, 14 Dec 2026 03:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217461;
	bh=XlNEfpmNNXTA8ITJGJmar0jQ0ugQz6RcVdPGWFcoMzI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ygnh+y5fnX6QfNPfN/LpCuwP7bXLrBS4uG6lpjYRrYQIeS4fE9GsoWz4m7fSZMk9L
	 4XY5fJSqLX/zgfIu0XC/dBv22m5D6MBCf4tUmMHtNWKUnRjHt84ZyZG1iYU8tYMxYX
	 28tGyk/XVHciH2ukpKpqh1pbMBCha3ufjVBCKXiq0DrGUHKm6J/rQo1E86jgz6MB2i
	 X+m2Fnt/mf8otkqlDPuoDXV7jFc9sjd2JlPbg8aUrru4B8+/9xOBZMoc4qcqtawtgO
	 GbWOjybCbGQJbTBFL4cFLG6Dfkx36kv+EeOo4YrS/l8PmW6j5yrS3KVlel5cbel5iI
	 EteiBl9a3U6Rg==
Date: Mon, 14 Dec 2026 03:04:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, "David Lechner" <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, <linux@analog.com>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 3/3] Documentation: ABI: Document AD7768 modulator
 frequency
Message-ID: <20261214030415.6171b8af@jic23-hlaptop>
In-Reply-To: <20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
References: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
	<20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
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

On Wed, 9 Dec 2026 14:45:51 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> Document the device-wide modulator-frequency controls, their
> relationship to power mode and per-channel sampling frequency, and the
> decimation-preserving update behavior.
> 
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>

https://sashiko.dev/#/patchset/20261209-ad7768-power-mode-v1-0-0489ab11896d%40analog.com

Has various feedback on the series.  Make sure you take a look.

This description is useful because it makes me wonder if
the existing oversampling_ratio ABI can be used here.

If not I don't mind adding new ABI but I would like to understand why it
isn't appropriate.  Oversampling and decimation are pretty much different
ways of looking at the same thing.

Jonathan


> ---
>  Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 | 22 ++++++++
>  Documentation/iio/ad7768.rst                       | 59 +++++++++++++++-------
>  MAINTAINERS                                        |  1 +
>  3 files changed, 64 insertions(+), 18 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
> new file mode 100644
> index 000000000000..272cd4f56d7b
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
> @@ -0,0 +1,22 @@
> +What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency
> +KernelVersion:	7.4
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Sets the requested device-wide ADC modulator frequency in Hz. The
> +		selected frequency and corresponding power mode are applied when
> +		buffered capture starts. The available frequencies are derived from
> +		the input master clock and the MCLK divider settings supported by the
> +		device.
> +
> +		The output sampling frequency of each channel is the modulator
> +		frequency divided by that channel mode's digital filter decimation
> +		ratio. Changing the modulator frequency preserves each channel's
> +		decimation setting and updates its requested sampling frequency. It
> +		also changes the set of available per-channel sampling frequencies.

It is a bit messy because the filter type is non trivial but in some sense
decimation rates here correspond to oversampling ratio for which we have
existing ABI.  Might be worth considering if we can make that fit rather than
introducing this new rather harder to understand extra frequency.

> +
> +What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency_available
> +KernelVersion:	7.4
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Reading returns the list of device-wide ADC modulator frequencies
> +		available with the current input master clock, in Hz.
> diff --git a/Documentation/iio/ad7768.rst b/Documentation/iio/ad7768.rst
> index 9f5fbcae7173..0c88b6399ddd 100644
> --- a/Documentation/iio/ad7768.rst
> +++ b/Documentation/iio/ad7768.rst

