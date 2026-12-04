Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367528;
	b=PbmhDKazX1O0sdLcrRJah5trPjcO4eelVr4PJAga6uhmFHOgF4aLVIQCcp5dOw/M0QBH
	 TNUp5sg8FesI68n2KzJZhUmRwoB9z88VhB/ddzN7EVxHqXQyKgTaG7hl/I2ITu1A5LGvx
	 l/vIM1KE8ty+F6lV3K6MOna2HVc1NJhyI8GYoYM76ykyN/kkueXSwC2anayViB1kwYMxb
	 AwwjP6yDNLUTCVgZUjyFn3NtO9V/tvdPMAgaVEQEigAX8wyMUJpHI78SxPk2SnkPEgiXj
	 0PbGh2w3KkCuSa4ydEG2w9VFLmcf0uW/y3eNpR4vUHbhMR/FOgo5kxPKV+wQLEGJ7VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367528;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b7/Zkg8XipspoAWjY6rzWk2ds7hZT2ieAL5ma9NicfQ=;
	b=bozYoeEhiAND+IgFcd7ulJSS5pqUtFxRjxPVbiwlCmTEbs/46Ni9ueR1YnCAbNs85+qQ
	 VaSMG5Erw9EqFqxOoxhCaWJKhgD8lT84fXjRAeoDqDC2dGMX27I4QSwbOlJddZR0ZcFzp
	 wHoxKiFutMpm0OrXbtXwLOrH+TNtKrVsEAsp2b1gViBwbqwmL/y/0nWK3UY7lrwIAEb9/
	 4zNDM9bNdGSXxwG/jeYlNbrpWOzKKtXOSy6EHJ+nawYiCXqkfgSFPABCYi/z2524yL6z8
	 8zI+vKoqu9ymlsu5hkZYpUJCd40jJLK+Bu5oP7RkE8wrSaLVKP5jM2GU53cKbg4KxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MF/+QXS+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36780606A322;
	Fri,  4 Dec 2026 06:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MF/+QXS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357A21F000CE;
	Fri,  4 Dec 2026 06:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367527;
	bh=b7/Zkg8XipspoAWjY6rzWk2ds7hZT2ieAL5ma9NicfQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MF/+QXS+YddJ0EAoy+4U1zX+TKKgvlRh6cjoIt+ycDt7gge4hWjH9JDF0ACW6k8vK
	 n3A7SGGLVmIRWKVIe87otojEvmTudUPmiA65wK2hNFi/Tj0mCpAX6THXuVZyINayJp
	 pVvma1EXaOuJAiUj/azLWECtvqubFqh7QoxgcA+D7us13+uOB3w/U3SkNzZM06NqeZ
	 eChIbIlmxi6L/t+ek1G9iIkSOhROVSJ16FAskFZAxsfmqRsTVszQvGveEhea6j4bW6
	 r4hbmcPOgHOvXjj++RupqQVcYCeY7nE1qo082ix8LYQsPoivyBWBlcxr+/dPCwXz7k
	 9idGLdDRRZleA==
Message-ID: <cbdad6fb-499c-4fda-a369-ab623f6b0249@kernel.org>
Date: Fri, 4 Dec 2026 07:58:42 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] iio: light: cm3232: reject invalid calibscale values
To: Vineet Thakran <vineet789thakran@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, Kevin Tsai <ktsai@capellamicro.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 stable@vger.kernel.org
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
 <20261203165254.135545-4-vineet789thakran@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261203165254.135545-4-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 03-Dec-26 17:52, Vineet Thakran wrote:

...

>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBSCALE:
> +		if (val <= 0 || val2)
> +			return -EINVAL;

-ERANGE is better.

-- 
Kind regards,
Joshua Crofts

