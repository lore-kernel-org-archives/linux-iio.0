Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463858;
	b=wFlw2KK2gD1GFgklla9sCfAanQ4IsawWH7pZ8UEs4e8+MZmp1C5OXLgesFaGfY1mlsB+
	 ZYpsw12xO2fcKTvzyuxPIYsGSpAMgXDG7o+YPjws6Pp5M1ItIjozz0aaEZzDK7xwa3XL4
	 rKLqO6JZHdQzyrZsjouoZoWiDUMhw1GKmntC84lqZKicu3tjCE4/iI83byYp6FzzUZT+8
	 wW3a5tQLiulksdZFWHW6jw9oUb1zhkDk2KD1TjXS+e7qKqQ07btkrjzGdrNhjGDpt/FcF
	 t8YEueVn4IKzr1am/4DlHPFX7lenq+9b7yUTfLSlfU+u1HPEjckVnJyRoTKt/VLAg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463858;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k60uFwToyEiie4KneB/0YPl7uitxwpFoPTUz73Ge3z8=;
	b=M1ti1IQHTLOZ1gE4AP+HZNuFhzeBaPIQMdIg2copFP5jRszfzthFsz3d5lUaF2JXheGY
	 +lpqxlclchYQVc0J+9TGKS9S+1uZcCDuvgg5ts6rl/0RMWcYSpEOR9BaZ3+Z+IgJTo8ox
	 SwvaY6Byt88sfrHzFTVUR1QMZEuFOJ1N2827nnm4LtqREVx7b4zPS27bOriN/QjVZJTvk
	 x+yBL9YgxThMbLKXARv7910XJcsu5THLwJpUmwr+0LxyDpn5F4FCwNPtw65lW9O4Xi2lv
	 mNO5KP30TxuJBG8pxZKWVn78Q3s4+QicGU+Ct9bViLqp25YA/xiTnyQET3Zeg/tKHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7ZoukM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A02606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 13:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7ZoukM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C10D1F000D9;
	Mon, 28 Dec 2026 13:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463857;
	bh=k60uFwToyEiie4KneB/0YPl7uitxwpFoPTUz73Ge3z8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=B7ZoukM6GOeZtiSXlFNZ+diDtWv/KWtFkrQUChTj//fZn7nQuLmI73D/tdavZnMv5
	 g5onCgCBArRt2wADzTxs2iNDsQoG81sPEmmimJBuAQhp0oa1UktrG/VuMcI1/PWOkG
	 V/yPWoqBuV+bcKcDt3Ma623YVZhElmJMcd+nGptapqk4RlC95s+ayn/LTlKf6f0zjw
	 5LWbV3hOFdz2vzxKQgBAT8ImzrCl5KfveFhlG5mIWxpNYjrGgOISjGanXm8rT1SQwz
	 P6vqJ8+ssW+X0tUPDc5ApD2Tfcmm/qPVYA3SFW4tir/HdrwWXJ2wgOCRG7/5WKoLen
	 pvncYASb5iZQg==
Date: Mon, 28 Dec 2026 13:17:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: <crofts@kernel.org>, <andy@kernel.org>, <dlechner@baylibre.com>,
 <linux-iio@vger.kernel.org>, <nuno.sa@analog.com>
Subject: Re: [PATCH v6] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <20261228131729.42ae4528@jic23-hlaptop>
In-Reply-To: <20261226205412.4024633-1-Pavel.Ponomariov@de.bosch.com>
References: <20261226205412.4024633-1-Pavel.Ponomariov@de.bosch.com>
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

On Sat, 26 Dec 2026 21:54:12 +0100
"Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com> wrote:

> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> macro. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.
> 
> Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>

What is this XC-CP/ESD2 and why is it in your sign off?  Note that it doesn't
have to precisely match the from in your email.  That can be covered by
a From in the email.  Git / b4 etc will do this for you if you sign off
with a different address.

I'd have fixed the comments below whilst applying but this needs resolving
first.

> ---
> Compiled with arm-linux-gnueabihf-gcc 13.3.0 (ARM 32) and gcc 12.4.0 (x86)
> Tested on BBB with an APDS9960 sensor attached.
> 
> The driver compiled, probed, and executed cleanly without any locking
> regressions.
> 
> Changes in v6:
>   - Move locking out of loop scope in apds9960_set_it_time,
>     apds9960_set_pxs_gain and apds9960_set_als_gain.          (Andy)
> 
> Changes in v5:
>   - In apds9960_read_raw return early from IIO_CHAN_INFO_INT_TIME,
>     IIO_CHAN_INFO_SCALE and IIO_CHAN_INFO_CALIBBIAS           (Jonathan)
>   - Move compile and test information to the changelog.       (Joshua)
>   - put 'break' instead of 'goto' in read_gesture_fifo        (Joshua)
> 
> Changes in v4:
>  - Replace scoped_guard() with guard() in appropriate scopes. (Andy)
> 
> Changes in v3:
>   - Replace break-based control flow with early returns in
>     apds9960_set_it_time(), apds9960_set_pxs_gain(),          (Andy)
>     and apds9960_set_als_gain().
>   - Simplify apds9960_set_power_state() by removing redundant ret = 0
>     initialization.                                           (Andy)
> 
>  drivers/iio/light/apds9960.c | 167 +++++++++++++++++++----------------
>  1 file changed, 91 insertions(+), 76 deletions(-)
> 
> diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
> index afe520de60e2..5cd7c293902a 100644
> --- a/drivers/iio/light/apds9960.c
> +++ b/drivers/iio/light/apds9960.c

>  
>  static int apds9960_set_pxs_gain(struct apds9960_data *data, int val)
>  {
> -	int ret = -EINVAL;
> +	int ret;
>  	int idx;
>  
>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_pxs_gain_map); idx++) {
> -		if (apds9960_pxs_gain_map[idx] == val) {
> -			/* pxs + gesture gains are mirrored */
> -			mutex_lock(&data->lock);
> -			ret = regmap_update_bits(data->regmap,
> -				APDS9960_REG_CONTROL,
> -				APDS9960_REG_CONTROL_PGAIN_MASK,
> -				idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
> -			if (ret) {
> -				mutex_unlock(&data->lock);
> -				break;
> -			}
> -
> -			ret = regmap_update_bits(data->regmap,
> -				APDS9960_REG_GCONF_2,
> -				APDS9960_REG_GCONF_2_GGAIN_MASK,
> -				idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);
> -			if (!ret)
> -				data->pxs_gain = idx;
> -			mutex_unlock(&data->lock);
> +		if (apds9960_pxs_gain_map[idx] == val)
>  			break;
> -		}
>  	}
>  
> -	return ret;
> +	if (idx == ARRAY_SIZE(apds9960_pxs_gain_map))
> +		return -EINVAL;
> +
> +	guard(mutex)(&data->lock);
> +
> +	/* pxs + gesture gains are mirrored */
> +	ret = regmap_update_bits(data->regmap,
> +				 APDS9960_REG_CONTROL,
> +				 APDS9960_REG_CONTROL_PGAIN_MASK,
> +				 idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
> +
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_update_bits(data->regmap,
> +				 APDS9960_REG_GCONF_2,
> +				 APDS9960_REG_GCONF_2_GGAIN_MASK,
> +				 idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);

As below, can reduce number of lines by a bit of rewrapping.

> +
> +	if (ret)
> +		return ret;
> +
> +	data->pxs_gain = idx;
> +
> +	return 0;
>  }
>  
>  static int apds9960_set_als_gain(struct apds9960_data *data, int val)
>  {
> -	int ret = -EINVAL;
> +	int ret;
>  	int idx;
>  
>  	for (idx = 0; idx < ARRAY_SIZE(apds9960_als_gain_map); idx++) {
> -		if (apds9960_als_gain_map[idx] == val) {
> -			mutex_lock(&data->lock);
> -			ret = regmap_update_bits(data->regmap,
> -					APDS9960_REG_CONTROL,
> -					APDS9960_REG_CONTROL_AGAIN_MASK, idx);
> -			if (!ret)
> -				data->als_gain = idx;
> -			mutex_unlock(&data->lock);
> +		if (apds9960_als_gain_map[idx] == val)
>  			break;
> -		}
>  	}
>  
> -	return ret;
> +	if (idx == ARRAY_SIZE(apds9960_als_gain_map))
> +		return -EINVAL;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = regmap_update_bits(data->regmap,
> +				 APDS9960_REG_CONTROL,
> +				 APDS9960_REG_CONTROL_AGAIN_MASK, idx);

Wrapping can use fewer lines.  When you reduce indent with a refactor
like this always look for these opportunities.

> +
> +	if (ret)
> +		return ret;
> +
> +	data->als_gain = idx;
> +
> +	return 0;
>  }

