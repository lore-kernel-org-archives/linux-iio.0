Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132284;
	b=fOWVsuGKJ5XPIdSR0xoyMtHtjUJ1itAj+XNBjinqJ4dOxpDBR1Fdto9CPzhPWfqWqg/g
	 IcinyVFPFsOLUAnfr4p+dS91UGiLm6MToDh/0EatVO6foJhTCmccomO3qD7qSpiVGKwBQ
	 FRghQje+C+6G7kHpXhpm0BJDPoCUVq6/3at4rIPnyQmHis4R9NDYbg25tPmF4rSdcKHA+
	 7SEsOPoHoca5dFM7+u8rzkEyxGeRREpxqvJ4X18yiSzX+bUKxpXQExthwtKcgC7YqoSK1
	 hQuRazKS26LJ0qrazKSVou/BFy0e8aZpMzJS23lbV822r6RkaUssA3vEMbLNBonOVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p3rhRs/1K9Hktjr87fXYuCkaJMk4wBrOmwfKB4v1Le0=;
	b=tkzD0C7F+GAgku22Ooap746najPqxNC2+FUeM6N+EtO4vakEM/6+3Y+05gbCSrdqj9et
	 A8qU68ZjgPPtSVUnHqqMuExYI9hjALzB78Onr2tV/oQzAsq8I4IPt5Ih3TS8nQc08/XZY
	 aD2eMt9P+xoDCS4ho/ILP2I8VhWwqKPtEJebVAJ9kQBgfb5dCTHa/l067kv4dNz0Zzd3A
	 g6Dj3VIr2jE0j133V05RzMuByPqGDRH7EVOAC2hKE+TDWG51rtI7x7DfApzVqaPMNhlBS
	 Gpvo1mEksCKP29m7Yg03rJDIi/DaBw9pi93gYxAFCsf70+mBEIyoB9fbdX04JiNpW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6SCF29R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43921606A31D;
	Sun, 13 Dec 2026 03:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6SCF29R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60061F00936;
	Sun, 13 Dec 2026 03:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132284;
	bh=p3rhRs/1K9Hktjr87fXYuCkaJMk4wBrOmwfKB4v1Le0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P6SCF29Rk7atkmzGf47r8W3SJ41FpWgrjXy/lleZb0DgdEUOz32EOogunjBmYrOuu
	 cC7PUoO5hePRG2ObhPcpEUhbYCs6i1YshFu32iG+T+dkVhQBsCDvihSX4dQ7mH6cnx
	 R8PU7PZW9vpGxWUhzd+fcS7tSLAO/MVA6k5xb75AI7UvCUSdI9I7aiQYmc3XmMO4VG
	 yKy4w59FEFaaed86DPNr1effCN/KiZjX8Od2n06d78vzma1EE3Wu2K4uYjpdp09kgp
	 YhGg2soCfrv1aj0ZXiqlkmDDHB/0z14aIL2+c9NxRSkZskyll3+1crb8NbK4gduGZl
	 ILqgZXA25kINQ==
Date: Sun, 13 Dec 2026 03:24:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Archit Anant <architanant5@gmail.com>
Cc: dlechner@baylibre.com, andy@kernel.org, nuno.sa@analog.com,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, joshua.crofts1@gmail.com
Subject: Re: [PATCH v7 10/11] iio: adc: ti-ads1015: inline
 ads1015_set_conv_mode()
Message-ID: <20261213032440.0d66ec2f@jic23-hlaptop>
In-Reply-To: <20261211060715.22557-11-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
	<20261211060715.22557-11-architanant5@gmail.com>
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

On Fri, 11 Dec 2026 11:37:14 +0530
Archit Anant <architanant5@gmail.com> wrote:

> The ads1015_set_conv_mode() helper function is a single-line wrapper
> around regmap_update_bits().
> 
> Since the function is simple and only called during initialization and
> power management state transitions, the wrapper is unnecessary. Remove
> it and inline the regmap_update_bits() logic directly at the call sites
> to improve code readability and traceabilty.
Rather than churn these lines I'd have been tempted to use FIELD_PREP()
directly for the things changed in this patch.  Doing that with small
note that remainder will be converted separately is fine.

> 
> Where applicable, introduce a local 'map' pointer to keep the
> inlined function calls concise.
> 
> Suggested-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Archit Anant <architanant5@gmail.com>
> ---
>  drivers/iio/adc/ti-ads1015.c | 39 +++++++++++++++++++-----------------
>  1 file changed, 21 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
> index ba5593887a445..fd9897d81da10 100644
> --- a/drivers/iio/adc/ti-ads1015.c
> +++ b/drivers/iio/adc/ti-ads1015.c
> @@ -929,21 +929,16 @@ static void ads1015_get_channels_config(struct i2c_client *client)
>  	}
>  }
>  
> -static int ads1015_set_conv_mode(struct ads1015_data *data, int mode)
> -{
> -	return regmap_update_bits(data->regmap, ADS1015_CFG_REG,
> -				  ADS1015_CFG_MOD_MASK,
> -				  mode << ADS1015_CFG_MOD_SHIFT);
> -}
> -
>  static void ads1015_power_down(void *p)
>  {
>  	struct ads1015_data *data = p;
> +	struct regmap *map = data->regmap;
>  	int ret;
>  
> -	ret = ads1015_set_conv_mode(data, ADS1015_SINGLESHOT);
> +	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
> +				 ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
>  	if (ret)
> -		dev_warn(regmap_get_device(data->regmap),
> +		dev_warn(regmap_get_device(map),
>  			 "Failed to power down (%pe)\n", ERR_PTR(ret));
>  }
>  
> @@ -953,6 +948,7 @@ static int ads1015_probe(struct i2c_client *client)
>  	struct device *dev = &client->dev;
>  	struct iio_dev *indio_dev;
>  	struct ads1015_data *data;
> +	struct regmap *map;
>  	int ret;
>  	int i;
>  
> @@ -1001,13 +997,15 @@ static int ads1015_probe(struct i2c_client *client)
>  				indio_dev->channels[i].datasheet_name;
>  	}
>  
> -	data->regmap = devm_regmap_init_i2c(client, chip->has_comparator ?
> -					    &ads1015_regmap_config :
> -					    &tla2024_regmap_config);
> -	if (IS_ERR(data->regmap))
> -		return dev_err_probe(dev, PTR_ERR(data->regmap),
> +	map = devm_regmap_init_i2c(client, chip->has_comparator ?
> +				   &ads1015_regmap_config :
> +				   &tla2024_regmap_config);
> +	if (IS_ERR(map))
> +		return dev_err_probe(dev, PTR_ERR(map),
>  				     "Failed to allocate register map\n");
>  
> +	data->regmap = map;
> +
>  	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
>  					      ads1015_trigger_handler,
>  					      &ads1015_buffer_setup_ops);
> @@ -1038,7 +1036,7 @@ static int ads1015_probe(struct i2c_client *client)
>  			return -EINVAL;
>  		}
>  
> -		ret = regmap_update_bits(data->regmap, ADS1015_CFG_REG,
> +		ret = regmap_update_bits(map, ADS1015_CFG_REG,
>  					cfg_comp_mask, cfg_comp);
>  		if (ret)
>  			return ret;
> @@ -1051,7 +1049,8 @@ static int ads1015_probe(struct i2c_client *client)
>  			return ret;
>  	}
>  
> -	ret = ads1015_set_conv_mode(data, ADS1015_CONTINUOUS);
> +	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
> +				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
>  	if (ret)
>  		return ret;
>  
> @@ -1074,17 +1073,21 @@ static int ads1015_runtime_suspend(struct device *dev)
>  {
>  	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
>  	struct ads1015_data *data = iio_priv(indio_dev);
> +	struct regmap *map = data->regmap;
>  
> -	return ads1015_set_conv_mode(data, ADS1015_SINGLESHOT);
> +	return regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
> +				  ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
>  }
>  
>  static int ads1015_runtime_resume(struct device *dev)
>  {
>  	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
>  	struct ads1015_data *data = iio_priv(indio_dev);
> +	struct regmap *map = data->regmap;
>  	int ret;
>  
> -	ret = ads1015_set_conv_mode(data, ADS1015_CONTINUOUS);
> +	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
> +				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
>  	if (!ret)
>  		data->conv_invalid = true;
>  

