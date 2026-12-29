Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567911;
	b=T1J8MsPrRKBNBP7tq4zlI6vSRnwyHO5PjGEdjEYp//jo0U2dwgyGAbZlKal20OhAbeLt
	 f9dbM6kqpTnNEyXytD8hVfsxVpXMBsewNV4Mui0grs8U36iuJKafF56wqdpUn8xL0WZFj
	 m/VI4VAGNoUNBsHuYkN9PacFpHX7wZFynFBk3duZTA2F/NNRHNlJ8QPXqup8WCTxWzG2S
	 qpPx8Cs8uy0Y+C9qqCGEkL76BXNghyCSxBQMhpt0VE+Y+RXh3R6Syv7TPYnc4cSBoCA/p
	 xRvB+13/miGoH2WLLjhDxMLhqstzbrkhwOGy3vpagcwLmmqToRObuY7RO4VK+7MdJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567911;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GOWaMiWmjMH1XCZo6I+ZEbICSBJNMNtSW3ajOJs29rI=;
	b=mAIqRd3Sz9GuwYPCeb1nAj/avGYn8YbKZ4RljW+fItZwpU376fxWbnesw8djgG5lVoVG
	 w8F0mZNTIpBO5zKA4Hk/g8JzHD1b021CAVBD11Fc6O5a0aNDFhj9exmBwhOmwmrfJTDNB
	 proUvWKNyssiPX8JQ77LkER6mlIYeMPPinlG65q8bNGClYcYZD64ojpQC1oArUcJZCKc6
	 +gk2NI9sjfDTl2B8iH/Zg/UCEM0yGsQ+Iyqb9T1jjDHgiuDe7Oj5zcIwvyP9FPSqJ760H
	 yIkJ9s+e97iPuF+1ei04njeU7zffFBnLl27QENv1RTTNeiD32y5IP+tKQHKZzjMav0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOp2Q2dA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EAB606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 18:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOp2Q2dA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721F91F000D9;
	Tue, 29 Dec 2026 18:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567911;
	bh=GOWaMiWmjMH1XCZo6I+ZEbICSBJNMNtSW3ajOJs29rI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LOp2Q2dAIQcNCxe6+nhyMWBAgHw07ksIPgLoHcvolju5RtgC4NlXR2DENHHk8CJSK
	 puDTMr7kTe2Sj4GouZ3LrZxNaibS2cpmKI59ZBeXhtOy3JDX3k0QYhxd9Zc0WUO9fI
	 tefE+ZRH94nCC6PovRVpqzmjyfANrwEnk6qmwAeuJkFzRPmEhelFzafKeJ1H7BTa4i
	 KVs3atMZmO8wau7s+WE+teAkRpqVVwkHIGX88GkYNDWj1o+rWdLZa3PAplqEaJSuzI
	 y5SQSU9JYzguuAlJxctbWQCkeXFGz1Uv5rZr0H3fmK3AVe16O5VD14jb3FXidQSyn7
	 Icz4gAsE6qlXA==
Date: Tue, 29 Dec 2026 18:11:43 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
Cc: <andy@kernel.org>, <dlechner@baylibre.com>, <crofts@kernel.org>,
 <linux-iio@vger.kernel.org>, <nuno.sa@analog.com>
Subject: Re: [PATCH v7] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <20261229181143.244b4124@jic23-hlaptop>
In-Reply-To: <20261229153150.1069325-1-Pavel.Ponomariov@de.bosch.com>
References: <20261229153150.1069325-1-Pavel.Ponomariov@de.bosch.com>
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

On Tue, 29 Dec 2026 16:31:50 +0100
Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com> wrote:

> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> macro. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.
> 
> Signed-off-by: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
Unfortunately this doesn't apply :(

It clashed with some of the rework to drop return values from
pm_runtime_put_autosuspend that went in last cycle and are now upstream.

Please rebase on my current testing tree.

Thanks,

Jonathan

>  drivers/iio/light/apds9960.c | 164 +++++++++++++++++++----------------
>  1 file changed, 88 insertions(+), 76 deletions(-)
> 
> diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
> index afe520de60e2..ace0477bb798 100644
> --- a/drivers/iio/light/apds9960.c
> +++ b/drivers/iio/light/apds9960.c
>  #ifdef CONFIG_PM
>  static int apds9960_set_power_state(struct apds9960_data *data, bool on)
>  {

This function no longer exists.

>  	struct device *dev = &data->client->dev;
> -	int ret = 0;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
>  
>  	if (on) {
> -		int suspended;
> +		bool suspended;
> +		int ret;
>  
>  		suspended = pm_runtime_suspended(dev);
>  		ret = pm_runtime_get_sync(dev);
> @@ -494,13 +509,10 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
>  		if (suspended)
>  			usleep_range(data->als_adc_int_us,
>  				     APDS9960_MAX_INT_TIME_IN_US);
> -	} else {
> -		ret = pm_runtime_put_autosuspend(dev);
> +		return ret;
>  	}
>  
> -	mutex_unlock(&data->lock);
> -
> -	return ret;
> +	return pm_runtime_put_autosuspend(dev);

I missed that this was still here or alarm bells would have rung earlier.
The refactors were take advantage of not checking that return value as
it is pretty useless and so is about to be removed.


