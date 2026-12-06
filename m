Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593307;
	b=damcnAbdIfsgF/E43aLTCPorm3+af4GwVvT5mQkAWAAwPMn9v48ox8EMVM4Qmt69QX3Z
	 kXYO0RuPTDjmyAvx6/+bu0TY6mNIDhy33dRGvF+0mboqWWkkUdhjLT2svKU0oROQQKvPl
	 oYWLkHvhxoGbWN9Egpis+DfIRQBcdWSVv4Z0v73DMFf/QFCzE+CkDMsgwhV3UTAD/OcjN
	 i/06Xm8puSk98bCMx++zkrsUN57jTHhN6I562JiPf/7394EQJvMTav3d0HkMjmRNs3zy3
	 g3n1LWa7UEH/zKIEh48dIBRaqeW2wm78+ZfFbE7YQFziN4Ijh9rGMFTgnIR6El9gNCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2ZtwwrN8OdkqpkVX3VMUx5Sw8gSqCSzNFvc5qkKS9Ms=;
	b=VBxuZjvQ8d/A7NHfjr4Xxg1HPvGP2RUuQNlKFCYB6IAHLE4z8Gmm7oMtXXlRPUtUWEdB
	 CFYvAm3og4gCDFWeItBlzS41m7hCC59Ew3GXUsnb1mha8P/0vFsQiG23aHR/GruCjxmcR
	 kZgGa58TmsLNYQS3Gk+dOeJEWWMi/Up5KIGNzQa5y+7iaEyln7S16AcwMTnDCrVeJlTcW
	 CdOwXMPzZWNOw1ahEYvfoMvzzi2MO6ypcQIPw5f8hyKyP/q18UNvKvrQOFoS2IvkogKVk
	 fcEsmLBVi60GqvK+sQJA/0lk+H/j2BTmM6M2M3MEeX7r/I/gxxLOrVlp/D2NMYnyB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8AuQNCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C340606A31F;
	Sun,  6 Dec 2026 21:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8AuQNCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834B01F0093B;
	Sun,  6 Dec 2026 21:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593307;
	bh=2ZtwwrN8OdkqpkVX3VMUx5Sw8gSqCSzNFvc5qkKS9Ms=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=f8AuQNCnsEzKKsiYXfelqn5xdaUIVIdPIjPvoo2m+eAZOmxau0kjoy+o4V5wp/U8J
	 kMKBQdxzIU7FJTpPXv//Tu/KLNTwEa6HNUoTcRBsVvSwwdAj6IuwcNzbFkUm3Pnbgu
	 96XoMcR6xIz3z+Tt/8p3Eh517JPF/+VYkAAXO4BUT6LyiSSAuE0czPDQRenYBSMU5i
	 WeSDOJBUrCB6FPixbtv0cVcbV1oiWZSLfb/g9fCvJpIthNwiWalvxu8goXkmsuReVS
	 2FTkF4U2joHxvHxBV2MIGfKTiAMVM8hK9wiPJBXrx5fZfIQxnKHVxz1zOy/8FugiL5
	 CZqwqjCxbsi9g==
Date: Sun, 6 Dec 2026 21:41:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-iio@vger.kernel.org, Kevin Tsai <ktsai@capellamicro.com>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Joshua Crofts
 <crofts@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] iio: light: cm3232: reject invalid calibscale
 values
Message-ID: <20261206214141.0b4d6361@jic23-hlaptop>
In-Reply-To: <20261205095909.47225-4-vineet789thakran@gmail.com>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
	<20261205095909.47225-4-vineet789thakran@gmail.com>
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

On Sat,  5 Dec 2026 09:59:09 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> cm3232_write_raw() stores any value written to in_illuminance_calibscale
> and ignores the fractional part. A value of zero makes every lux reading
> zero. A negative value is converted to a large u64 when cm3232_get_lux()
> multiplies by it, so every non-zero reading is clamped to 0xffff. A
> fractional value such as 1.5 is silently truncated.
> 
> Accept only positive integers and return -ERANGE for anything else. No
> upper bound is needed: the largest product in cm3232_get_lux(), with the
> shortest integration time, a full-scale ALS count and INT_MAX as
> calibscale, still fits in a u64.
> 
> Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
>  drivers/iio/light/cm3232.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
> index 6f0ec4ce6207..0b07c9522131 100644
> --- a/drivers/iio/light/cm3232.c
> +++ b/drivers/iio/light/cm3232.c
> @@ -270,6 +270,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBSCALE:
> +		if (val < 0 || val == 0 || val2 > 0)
See v1 discussion.  val2 != 0

> +			return -ERANGE;
>  		chip->calibscale = val;
>  		return 0;
>  	case IIO_CHAN_INFO_INT_TIME:

