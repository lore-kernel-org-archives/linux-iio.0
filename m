Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583867;
	b=hJNTkbqaTYjZHVxko2gRXeWNcJouuPgsbkLzv8oCvcTyxjueqRB6HU+layDMoIPi6p46
	 GDimuhjLCMBYVbnPqkgxqmG7GICKQUddUyM5jGYlQ62DK/8R07bGF+JB6a6wmd3OUfP7E
	 ZtMFV77/P96Zvp5MsnsvzT1OHmFDs9hOm60R2Qs01/sYJR6uTYPnaSD+ZLmKqf8D76tjN
	 q+Brijo6YIhsa4tlsIH24wDUpQNXXADXN6+cj2fWZyH+nRrx7O/E5Zo898L/gDmKQJ18l
	 gRW84PTF5GbHwKelwUqicYue/Z/ujaOasPa4ZPEYV7NzrNBxoceg2NUhsgvPzLIDf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583867;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5Di4imH0gCSkQfT9wahYx1ctgUbu8lGJ9Msvzz24Z2M=;
	b=eVHq4SZuotab02AHQzCT9Z82iP1MBIZiRSHylKLZ1xgcvO5+FNbme8kyHvTxiLvIV9kg
	 GSzhFXLPu3JuLZb9N+cChH2Zqy203pNIvVKut/XKQgg2N9pV4VmDBRiPfGfBjmIhMV+VO
	 wGZTs+ta5NL6Zbz4Vkzotv2Ac7vTJle14yxJIdDu26nwkhQGkfSbmJEDULAmXfJUR0RlJ
	 8pYolH/EsyHluhWShytE4b1z4mK2JpqrTxxMT0jWrMuA9ufyHv6asXhM7GPrD5K/h8Lk2
	 O3JVNqucdYCtIz6GM/3ovs9KRq37nNrTM5e20eLr12CAFAkblDuazUEEsvWTBFvhPQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DmL/iXlD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E044F606A32D;
	Fri, 18 Dec 2026 08:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmL/iXlD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEAD1F000D9;
	Fri, 18 Dec 2026 08:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583866;
	bh=5Di4imH0gCSkQfT9wahYx1ctgUbu8lGJ9Msvzz24Z2M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DmL/iXlDz6vnj3vBcQGXDBN6ghRiGicteSlbqt7ZSbQX+bLbFPwWUFZykv89qoz1i
	 2Ru8QkTpavMMvaww9Ju0yoy2ILofMQR332mnHqQS4Osp3eNW5gAcViIznpcdeGNMUN
	 kZgT7DnPDd9x9Vz5Quuh2pZCXHR8OZveTteds/KFl3iNq+xojGHzSyrm5Is2/MwlGK
	 iXP8hTifHMIacxycoHn+DltySDS8urtl5FpB6w6AM5VBKXX6REO8BG86IhZsg1nvrV
	 YSYcAUGTgKTSqtSXv1u3ly3d0u76fCGoKWftgbWMz4Lp7wDBkVOMqpBbgxQL4LBMIp
	 XMMmJ/Vi6YJMQ==
Message-ID: <88475940-1db0-4697-81dd-7c6f3f80456d@kernel.org>
Date: Fri, 18 Dec 2026 09:51:02 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: ad7192: reject sampling frequencies the divider
 cannot represent
To: Vineet Thakran <vineet789thakran@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Alisa-Dariana Roman <alisa.roman@analog.com>, linux@analog.com,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
References: <20261217180020.486449-1-vineet789thakran@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261217180020.486449-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17-Dec-26 19:00, Vineet Thakran wrote:
> __ad7192_write_raw() computes the divider for sampling_frequency as
> 
> 	div = st->fclk / (val * ad7192_get_f_order(st) * 1024);
> 
> with val a user supplied int. The product is an int, so a large val makes
> it wrap. For f_order 1, writing 4194304 wraps it to exactly 0 and the
> division by zero oopses; f_order 4 does the same for 1048576. A wrapped
> product that lands in a valid range makes the driver accept a bogus
> frequency instead, for example 4199104 or -4189504 both select a divider
> of 1. Negative values were never rejected either, only 0 was.
> 
> A divider of at least 1 needs val * f_order * 1024 <= fclk, so any val
> above fclk / 1024 is invalid anyway. Reject val <= 0 and val > fclk / 1024
> before multiplying. f_order is at most 19, so the product then stays far
> below INT_MAX and every value that was accepted before without overflow
> gives the same divider as before.
> 
> Fixes: a13e831fcaa7 ("staging: iio: ad7192: implement IIO_CHAN_INFO_SAMP_FREQ")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---

Makes sense.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

