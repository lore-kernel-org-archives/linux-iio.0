Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900180;
	b=ZZCjy1ctMzwfpQ0D5k90TFqRAW0ITKiKhmqWBXR5JWSakKPE9ZqC2I5DMi9cXjpRZxt3
	 i5FUQN0Chs+hL+BmRaZxmBqRZ+NMupyL1qKrTC7ra/76x9D7qCLn2WlBxiO5/vE3YEFNh
	 Kxgm4YaSJcf2zyegCCDzuygHxAnc0G7s8IrJB61vZcVm0f+oAI4ZXoY6+webJbkEx98CS
	 Q8srGIBygau26pkKzDLE5obieY2MWdXP2O9/7vcwEfZgnFDJpHKIdiatmVn0yyTPNKFV4
	 GDOj5g/Sbntn1nRT2Wg6MhPPxuppF0Zt8XsStJmQyDx/h2zy9jMUvGHBd2xj7VI3p0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900180;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PVvJWHEdzS6+vkoGdje2i+ZxAtKfEyon8ehn65CL2gE=;
	b=fWsPsZccYP66rsCzA2+l1z9g5tg/p9cStbjjOgRFEjfDNB1dSVrYP5WBleUPoXpT8hcB
	 c5VtdcWBPEpWwGG6AwO2LUQxfuJvpJAjRTSQqis0oqlEq4y1vBks2TqtzqLI5ZbBX5PYE
	 TkfnvorukZyvvrY7TP/BWAvFjxnGzgE11dN2lMiFyrBxlyaCcD+fWR8j06ZYWCCpDPpog
	 P0ysfPGR27LAvQgTzbWmuRczHSGVjY4xHtQGWMG7uzPFwi2cnbQljJj+xjzObMxg9Ep4g
	 SE4ZsbWV7waYVFJ0zCo5qq3CCfUXmNNtGPPzxn71TOTK80LASOC9q8fvo4mTlNGF6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYH7Ayhl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE2B606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYH7Ayhl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5931F000C4;
	Sat,  2 Jan 2027 14:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900180;
	bh=PVvJWHEdzS6+vkoGdje2i+ZxAtKfEyon8ehn65CL2gE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VYH7Ayhl1vaxBx/6qnGBvGQQUXD1MFGBraB9fTcEInUD6VLrmNB8yHVqOMPdw8ndt
	 UE5aiafxMqNmfrHapFgzNNIDQI2nskNygooalW0m9GN2PoAun4H7GmFyUxASi9bdw1
	 sbpdndZFIQW3I7WSBa33ixAZDBb0Pmsxb5dZRgqnpQoRXPPRomTApw9siweK0qeruN
	 QyxxMAK8mj4KaCyes+HNLaqaA5y8Bfp2FjkWdZL9fKtdkF99/Nckq7w2DWw+5LXtIP
	 75hU4lganorj6KXY8YufHvxzxEr30UXisePtDMFP2rbomCVjHy4hsH+oRBEl13d9Uh
	 pw3LyRo7RUBvw==
Date: Sat, 2 Jan 2027 14:29:35 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, carlos.song@nxp.com, rjones@gateworks.com
Subject: Re: [PATCH 1/4] iio: imu: fxos8700: Preserve the sampling rate on
 scale changes
Message-ID: <20270102142935.5774dcdf@jic23-hlaptop>
In-Reply-To: <20270101141356.66-2-carsonwhite060@gmail.com>
References: <20270101141356.66-1-carsonwhite060@gmail.com>
	<20270101141356.66-2-carsonwhite060@gmail.com>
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

On Fri,  1 Jan 2027 23:13:53 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> Changing the accelerometer range requires switching the device to
> standby. The driver saves CTRL_REG1 but writes only the Boolean
> active state back to it. This clears the data rate field shared by
> the accelerometer and magnetometer.
> 
> For example, a scale change turns CTRL_REG1 from 0x19 into 0x01.
> The selected sampling frequency then reads back as 800 instead of
> 100 even though the user only changed the range.
> 
> Look up the requested range before entering standby. If the device

Say why you look it up earlier. We can see easily that you do, so justify
the move.

Other that a passing comment inline, looks good to me.

However, can we also fix the naming. The reason this bug wasn't obvious is
that FXOS8700_ACTIVE has no association with the register.
#define FXOS8700_CTRL_ACTIVE BIT(0)
and moving it up to where the other bits are defined would make things
more obvious.




> was active, restore the full register even if writing the new range
> fails. Preserve the first error and leave an idle device in standby.
> 
> Fixes: 9d61c1820598 ("iio: imu: fxos8700: fix ACCEL measurement range selection")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>
> ---
> The local KUnit test checked all 48 rate/scale combinations, a
> standby device and failed register writes with a simulated regmap.
> 
> Coevon helped trace the driver callbacks. Codex assisted with the
> analysis, changes, local tests and write-up. No hardware test.
> 
>  drivers/iio/imu/fxos8700_core.c | 34 ++++++++++++++++-----------------
>  1 file changed, 17 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
> index 9d2eb6fba..cd9e0f221 100644
> --- a/drivers/iio/imu/fxos8700_core.c
> +++ b/drivers/iio/imu/fxos8700_core.c
> @@ -344,8 +344,8 @@ static int fxos8700_set_active_mode(struct fxos8700_data *data,
>  static int fxos8700_set_scale(struct fxos8700_data *data,
>  			      enum fxos8700_sensor t, int uscale)
>  {
> -	int i, ret, val;
> -	bool active_mode;
> +	unsigned int ctrl;
> +	int i, ret, restore;
>  	static const int scale_num = ARRAY_SIZE(fxos8700_accel_scale);
>  	struct device *dev = regmap_get_device(data->regmap);
>  
> @@ -354,6 +354,13 @@ static int fxos8700_set_scale(struct fxos8700_data *data,
>  		return -EINVAL;
>  	}
>  
> +	for (i = 0; i < scale_num; i++)
> +		if (fxos8700_accel_scale[i].uscale == uscale)
> +			break;
> +
> +	if (i == scale_num)
> +		return -EINVAL;
> +
>  	/*
>  	 * When device is in active mode, it failed to set an ACCEL
>  	 * full-scale range(2g/4g/8g) in FXOS8700_XYZ_DATA_CFG.
> @@ -361,31 +368,24 @@ static int fxos8700_set_scale(struct fxos8700_data *data,
>  	 * chip behavier. Set the device in standby mode before setting
>  	 * an ACCEL full-scale range.
>  	 */
> -	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &val);
> +	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &ctrl);
>  	if (ret)
>  		return ret;
>  
> -	active_mode = val & FXOS8700_ACTIVE;
> -	if (active_mode) {
> +	if (ctrl & FXOS8700_ACTIVE) {
>  		ret = regmap_write(data->regmap, FXOS8700_CTRL_REG1,
> -				   val & ~FXOS8700_ACTIVE);
> +				   ctrl & ~FXOS8700_ACTIVE);
>  		if (ret)
>  			return ret;
>  	}
>  
> -	for (i = 0; i < scale_num; i++)
> -		if (fxos8700_accel_scale[i].uscale == uscale)
> -			break;
> -
> -	if (i == scale_num)
> -		return -EINVAL;
> -
>  	ret = regmap_write(data->regmap, FXOS8700_XYZ_DATA_CFG,
> -			    fxos8700_accel_scale[i].bits);
> -	if (ret)
> +			   fxos8700_accel_scale[i].bits);

Hmm. If there are other white space errors in the file, yank fixing
those up into a separate patch.  If not I guess it's fine to sneak that
in here even though it briefly confused me.


> +	if (!(ctrl & FXOS8700_ACTIVE))
>  		return ret;
> -	return regmap_write(data->regmap, FXOS8700_CTRL_REG1,
> -				  active_mode);
> +
> +	restore = regmap_write(data->regmap, FXOS8700_CTRL_REG1, ctrl);
> +	return ret ?: restore;
>  }
>  
>  static int fxos8700_get_scale(struct fxos8700_data *data,
> 

