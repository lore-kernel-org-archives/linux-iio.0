Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206345;
	b=MMMaf6bO9i3XbkP8PbsdH4KQy1Eu39+GUKHJlLslmV2xygZFvE56ZpfVTpwPmOEpUtJC
	 pPONJwo0AS2rQ4njNn4YESv/KCWutbgTSYAif06Xrxipju7kXCXUYu65EFRWjxHgww2P7
	 z+I7rNOsG5u0qV8CmeruAsSjBnx8vG7ybirl7LtWwIWdCWn3mm+EX9ub7fpKxbsuPKYdO
	 j4vvAUYda4NvEm10hCasQEmwR9AQLsO1VIs0Nqh9sKs4lRyM/4StaTd0EzVudA309WgxH
	 2ISxNW7O2JM7zcYF+l+EKX37gMzwPF95P+a8mlS6MPTWwO/Lp8QsBF01A7jYfFbtyHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UIf7++Guu32GWK6m8ZPsTMTqVONPxyqKbyAq+UWNUo0=;
	b=aEmloGST2oJMxMGNfw2/VQmF6wcLMfwqwTC3D5IRRfYefPQenKkJ0u0dlzNbJMUxoUA+
	 ZyDUfvnka+gldS83dgjcy3Ur+TV+7jGbYiSeHbAPhfS1yLOaWV5jMSBD0oBH+vd/GWFvo
	 AZb/z69kWugCpYuDri5JuUvFv19jI3cERVPixVzqP+F3Gyg0Lk5l/Ulmg4Ttx/mvBRIvX
	 h1DSdN/1rYcRSEc0iRcAfHr57vJicbTM4BPz+0hqV/DNAw30rvSz6GXnVOxP7w6RagO+m
	 xQTh0F8EJNBVHasDwf3PfisgIyqz+YCrs4bV+DiP/aX8TQ30bs+x3OkQtZGkNle37Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkaTxPoA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB897606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkaTxPoA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DC21F00936;
	Sun, 13 Dec 2026 23:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206345;
	bh=UIf7++Guu32GWK6m8ZPsTMTqVONPxyqKbyAq+UWNUo0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KkaTxPoAg2jQFUa+SvTkcS1oLz7I5jErwehRMrYVinx1npxXtO8aizfAazGY7sd7X
	 bAf1KhyDDkSYl//vjmapobddOAVbtbrSb8njmRewATCYjkAO0lHL73lWbg+Frfv91n
	 akYWh5Q6hD6llf7jnmMHWHyuCIIV3dTIg5ysS+1vDinl1s8Xyu0wvKA6/FA0zsv6+d
	 gqicg64JLrFjlNMnVyfrUqaL+1oMEQgwEuBeKW2dtW9kqkhp2V4dKlZm/wfSju9UJL
	 ShoPA7x6mQ1uN78RnEh/emhNyru1Yi3E3zi6Hr4ibuAAX7STOZMuwY25e0vb3N9qkX
	 4y2wrGKgit13g==
Date: Sun, 13 Dec 2026 23:58:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Cc: weidongw@illinois.edu, Crt Mori <cmo@melexis.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: temperature: mlx90635: Reject zero emissivity
Message-ID: <20261213235859.55ced9c8@jic23-hlaptop>
In-Reply-To: <20261213-kbug-l2491b-v1-1-648cc6fcc0c0@illinois.edu>
References: <20261213-kbug-l2491b-v1-1-648cc6fcc0c0@illinois.edu>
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

On Sun, 13 Dec 2026 17:49:44 -0600
Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org> wrote:

> From: Weidong Wang <weidongw@illinois.edu>
> 
> mlx90635_write_raw() accepts emissivity values below 0.001, which are
> stored as 0. The object temperature calculation then divides by a value
> proportional to the emissivity, so the next object temperature read
> triggers a divide by zero and an oops.
> 
> Reject emissivity values that would be stored as 0.
> 
> Found by a static analysis tool.
> 
> Fixes: a1d1ba5e1c28 ("iio: temperature: mlx90635 MLX90635 IR Temperature sensor")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
Same comment as previous.

Given these are two very similar drivers and the fix is for the same bug
they would have been better as a mini series where I could easily have
commented just once.

> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/temperature/mlx90635.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/iio/temperature/mlx90635.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/temperature/mlx90635.c b/drivers/iio/temperature/mlx90635.c
> index 48c760c980f3..1d693bea2cf3 100644
> --- a/drivers/iio/temperature/mlx90635.c
> +++ b/drivers/iio/temperature/mlx90635.c
> @@ -765,9 +765,9 @@ static int mlx90635_write_raw(struct iio_dev *indio_dev,
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBEMISSIVITY:
> -		/* Confirm we are within 0 and 1.0 */
> +		/* Confirm we are within 0.001 and 1.0, zero is used as divisor */
>  		if (val < 0 || val2 < 0 || val > 1 ||
> -		    (val == 1 && val2 != 0))
> +		    (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
>  			return -EINVAL;
>  		data->emissivity = val * 1000 + val2 / 1000;
>  		return 0;
> 
> ---
> base-commit: 440601bacbd62b066707d2ed517be311be9874d0
> change-id: 20261213-kbug-l2491b-fddadd34cdbc
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 

