Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132178;
	b=3pcpMCv2Y6SFUJRYIkzf8szAGX29KVbtFPiFi4FiCk5wEW47tpBAZamvoB4w4uU3D3tu
	 sLdqum1EOO+1+ueip8lirEp4rDh7oNpEHc1yTDElMu8f2Y6pTYg0IT7OZS37pe8xs58le
	 fQ60RZjmeWjgWjXescE1M2kj7SgmKBEDgiF8TPql7NlJWnW0Rs+Ydrh8Jwc0FqSyYkvpr
	 ZjT9j3iAkDO50162IbHMyG1ZGKse14P0w15Kb1jkUGykD3gL4gqidZCIQs3HECoc9WIbn
	 6PYBg6ZJgMK3mLp3PRbE1sFADLVbA9m2agQ2MWEMufoeM4dH5oB0J0nk9911c0s1S3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132178;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j7u3aq+244B4OB7I7YUu8jAnMPcsoJde7tjyx3yPkQE=;
	b=ETQhjtJIR/sDpa+nYyfceKgDom0nmL2eJB8OwfzON/g91YEgRHpBdEAgknHt9Vm/Opmp
	 LFkdg0TXu/4XPyCZujlx4lTAAkN2KUX4tTqs5VgrPumws2iuZJft8jSXgtYwpff3IdTU6
	 JpF4MIMWPWqS9KspmGRhJgt9RnOGNBF1MnoXQds83JzMDBtnr4w2KZSRKrE1lyX0Vu+a5
	 h5+R0pez5ktA43HRlR/dQn/XvdCqDH3MdpVXU5lpPws056uaSFoW/7JkBeD/klidNQsIn
	 SL+AMM6qDPpSapGgmYy4q38jHCdqLYCeyLlcIF8WjK+vsuXYvwmNS1nugGJXxE6fnAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DURIhiMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC88606A31D;
	Sun, 13 Dec 2026 03:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DURIhiMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D251F00936;
	Sun, 13 Dec 2026 03:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132177;
	bh=j7u3aq+244B4OB7I7YUu8jAnMPcsoJde7tjyx3yPkQE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DURIhiMaW9XYKh39r03Y2S7HEjRHMl2lLr3EsAOUmfGuyVfgYH2vWB43ahgKjwuqr
	 0dLjj69ifINuanGe02onyzvbdc01OMmDTJG983uDRJxDjxPsRVDZEVMalQ7QMABK6D
	 tczRqyRaze2gwLGQwjoqBtqAOPfFANgFbTpA103+qVCpYzNd4w6Y6oT9zR7ZKYPgyP
	 y8LiEwCSYlq/9mS5oonlc6r75bCUizKrueoxBEtDXK7mxEM9/w/NSG1nFbWxVX0xik
	 GLhmTAOT++wFcD4plQ/KnUsKYxXYvFzOaPa+GeZwGVLahOe3jSq3KJA+hQHzcDZ7EB
	 vnnhi2Lg/EZhw==
Date: Sun, 13 Dec 2026 03:22:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Archit Anant <architanant5@gmail.com>
Cc: dlechner@baylibre.com, andy@kernel.org, nuno.sa@analog.com,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, joshua.crofts1@gmail.com
Subject: Re: [PATCH v7 06/11] iio: adc: ti-ads1015: Remove
 ads1015_set_power_state()
Message-ID: <20261213032253.12b02f82@jic23-hlaptop>
In-Reply-To: <20261211060715.22557-7-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
	<20261211060715.22557-7-architanant5@gmail.com>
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

On Fri, 11 Dec 2026 11:37:10 +0530
Archit Anant <architanant5@gmail.com> wrote:

> Remove the unnecessary ads1015_set_power_state() helper and
> use runtime PM helpers directly at the call sites.
> 
> Use PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND() to manage the
> runtime PM reference in __ads1015_read_info_raw(), ensuring
> it is automatically released on function exit, including
> error paths.

Why is the IF_ENABLED variant appropriate rather than
the more commonly used one without that?

If runtime PM is turned off we normally want to carry on
anyway as the power is normally turned on under those
circumstances.  It is a subtle corner case so needs a 'why'
in the cover letter.

Also wrap closer to 75 chars.

> 
> For event configuration and buffer operations, retain
> explicit reference management as the runtime PM reference
> must remain held beyond the lifetime of the respective
> function.
> 
> Mark the device as last busy before putting it into
> autosuspend.
> 
> Suggested-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Archit Anant <architanant5@gmail.com>
> ---
>  drivers/iio/adc/ti-ads1015.c | 56 ++++++++++++++----------------------
>  1 file changed, 21 insertions(+), 35 deletions(-)
> 
> diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
> index 9fd07ee21ede8..2190a2cbf027c 100644
> --- a/drivers/iio/adc/ti-ads1015.c
> +++ b/drivers/iio/adc/ti-ads1015.c
> @@ -366,30 +366,6 @@ static const struct iio_chan_spec tla2024_channels[] = {
>  	IIO_CHAN_SOFT_TIMESTAMP(ADS1015_TIMESTAMP),
>  };
>  
> -
> -#ifdef CONFIG_PM
> -static int ads1015_set_power_state(struct ads1015_data *data, bool on)
> -{
> -	int ret;
> -	struct device *dev = regmap_get_device(data->regmap);
> -
> -	if (on)
> -		ret = pm_runtime_resume_and_get(dev);
> -	else
> -		ret = pm_runtime_put_autosuspend(dev);
> -
> -	return ret < 0 ? ret : 0;
> -}
> -
> -#else /* !CONFIG_PM */
> -
> -static int ads1015_set_power_state(struct ads1015_data *data, bool on)
> -{
> -	return 0;
> -}
> -
> -#endif /* !CONFIG_PM */
> -
>  static
>  int ads1015_get_adc_result(struct ads1015_data *data, int chan, int *val)
>  {
> @@ -532,26 +508,26 @@ static int ads1015_read_avail(struct iio_dev *indio_dev,
>  static int __ads1015_read_info_raw(struct ads1015_data *data,
>  				   struct iio_chan_spec const *chan, int *val)
>  {
> +	struct device *dev = regmap_get_device(data->regmap);
>  	int ret;
>  
>  	if (ads1015_event_channel_enabled(data) &&
>  	    data->event_channel != chan->address)
>  		return -EBUSY;
>  
> -	ret = ads1015_set_power_state(data, true);
> -	if (ret < 0)
> +	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev, guard);
> +	ret = PM_RUNTIME_ACQUIRE_ERR(&guard);
> +	if (ret)
>  		return ret;
>  
>  	ret = ads1015_get_adc_result(data, chan->address, val);
> -	if (ret < 0) {
> -		ads1015_set_power_state(data, false);
> +	if (ret < 0)
>  		return ret;
> -	}
>  
>  	*val = sign_extend32(*val >> chan->scan_type.shift,
>  			     chan->scan_type.realbits - 1);
>  
> -	return ads1015_set_power_state(data, false);
> +	return 0;
>  }
>  
>  static int ads1015_read_raw(struct iio_dev *indio_dev,
> @@ -709,6 +685,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
>  {
>  	int low_thresh = data->thresh_data[chan->address].low_thresh;
>  	int high_thresh = data->thresh_data[chan->address].high_thresh;
> +	struct device *dev = regmap_get_device(data->regmap);
>  	int ret;
>  	unsigned int val;
>  
> @@ -735,7 +712,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
>  	if (ret)
>  		return ret;
>  
> -	ret = ads1015_set_power_state(data, true);
> +	ret = pm_runtime_resume_and_get(dev);
>  	if (ret < 0)
>  		return ret;
>  
> @@ -744,7 +721,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
>  	ret = ads1015_get_adc_result(data, chan->address, &val);
>  	if (ret) {
>  		ads1015_event_channel_disable(data, chan->address);
> -		ads1015_set_power_state(data, false);
> +		pm_runtime_put_autosuspend(dev);
>  	}
>  
>  	return ret;
> @@ -753,6 +730,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
>  static int ads1015_disable_event_config(struct ads1015_data *data,
>  	const struct iio_chan_spec *chan, int comp_mode)
>  {
> +	struct device *dev = regmap_get_device(data->regmap);
>  	int ret;
>  
>  	if (!ads1015_event_channel_enabled(data))
> @@ -774,7 +752,9 @@ static int ads1015_disable_event_config(struct ads1015_data *data,
>  
>  	ads1015_event_channel_disable(data, chan->address);
>  
> -	return ads1015_set_power_state(data, false);
> +	pm_runtime_put_autosuspend(dev);
> +
> +	return 0;
>  }
>  
>  static int ads1015_write_event_config(struct iio_dev *indio_dev,
> @@ -830,17 +810,23 @@ static irqreturn_t ads1015_event_handler(int irq, void *priv)
>  static int ads1015_buffer_preenable(struct iio_dev *indio_dev)
>  {
>  	struct ads1015_data *data = iio_priv(indio_dev);
> +	struct device *dev = regmap_get_device(data->regmap);
>  
>  	/* Prevent from enabling both buffer and event at a time */
>  	if (ads1015_event_channel_enabled(data))
>  		return -EBUSY;
>  
> -	return ads1015_set_power_state(iio_priv(indio_dev), true);
> +	return pm_runtime_resume_and_get(dev);
>  }
>  
>  static int ads1015_buffer_postdisable(struct iio_dev *indio_dev)
>  {
> -	return ads1015_set_power_state(iio_priv(indio_dev), false);
> +	struct ads1015_data *data = iio_priv(indio_dev);
> +	struct device *dev = regmap_get_device(data->regmap);
> +
> +	pm_runtime_put_autosuspend(dev);
> +
> +	return 0;
>  }
>  
>  static const struct iio_buffer_setup_ops ads1015_buffer_setup_ops = {

