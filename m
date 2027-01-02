Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900400;
	b=nPM1mcKsKA5JVpotTuDpIKmHTg650v0lELF8MKJXHd+qm+pB+20mxfP/f5DBZm68FCZH
	 657zSx/hQ0h5ZeQ2QnyHUrH91LXIoyqur3sB6g1LSbSpeLPxXYpNeWikp8rL6N3/8Gezo
	 fBpCQOESvICt6mC1eZ0JfbxOvBECOjRvA0U2RyZ1BhHzSR5WgeKabfWzh/CZCyLyEliZQ
	 yL6BV8XW/GffKsXAA1fbmh3909WK68R+GSzDKzCzJPHMeRP9R5f+XMFOoqtrvtXYPxxeK
	 b0BpMKlEZjSWyR/MLhYdccpadffl4UWmbvtQ2n4jKyPSp7Z/V3OnD/Otkxas7pt5EDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900400;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zlKAESUwIu/seHtb+gX9//ZuXtl21Osv99iiC1VrPRM=;
	b=2opacU5gMfHkNmtZ9e/Bk3qfeWO7kt8bqSnoc3aU1ExWAE9+2WOgVHk5YmLnVCBBJrdD
	 9ygrVytOChom2o9JAAQm3PUm9gzY8cReTOxootv/h8TXeDy9ZA1qnRp8kUT5GQpa0cDsa
	 jCiTgWe1Jn5T9npNMWtmtey6CBzIDdaV5l3QdxwpMo5XBi1uP4k0cvWO53HirailQMzeC
	 YXYW6GOCn4B/4KoD7YkttxTiUhehKh5PYOGwefY7wWZgjvkCtIOyg3di8HKbUZD1Xh/oo
	 BjAZO4AkdN+L3PIY/LPCrl3pQlGmFFO1ygA8dCxdZTsvTdiZgLqXK4opwQ6FbfoPxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAoKGkSf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2BF606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAoKGkSf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8251F000C4;
	Sat,  2 Jan 2027 14:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900400;
	bh=zlKAESUwIu/seHtb+gX9//ZuXtl21Osv99iiC1VrPRM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mAoKGkSfUKa615aPnVdYXYDVaBkuxPMCmppQTw13eOHRsi+jyVijkblyODTEPsFfC
	 02FP+JeM9Mf/yKwC2wXhSxEXOXXR5kx5RCcvY4BaA+/m8c7BGHOrKFh3a9OLkhtcua
	 WXX49QC1GB99q7bMReLDyJJRZXbPv2F7Wf8MlkqySgv9fi6gzSA+VuiqY9AeWgga3M
	 n/XzrPICdlqD9rHcBmmGwJxgu4u1FcTA9ldaJu0327kETSa0Gj95vwH+wysZX1Yeqp
	 Px/eQWeDLTj/oUAjijGuP6t6k5ETGABkkCHp1gG82Ep+WgjRiuMbnIetQabJMKwCgN
	 ITlwU6vtcxjmA==
Date: Sat, 2 Jan 2027 14:33:11 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, carlos.song@nxp.com, rjones@gateworks.com
Subject: Re: [PATCH 2/4] iio: imu: fxos8700: Validate the sampling rate
 before standby
Message-ID: <20270102143311.3165ccaa@jic23-hlaptop>
In-Reply-To: <20270101141356.66-3-carsonwhite060@gmail.com>
References: <20270101141356.66-1-carsonwhite060@gmail.com>
	<20270101141356.66-3-carsonwhite060@gmail.com>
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

On Fri,  1 Jan 2027 23:13:54 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> The driver clears ACTIVE before looking up the requested sampling
> rate. If the lookup fails, it returns -EINVAL without switching
> the device back on. A failed write of the new rate can also leave
> the device in standby.
> 
> Validate the rate before touching CTRL_REG1. Keep the original
> register value so that a failed update can attempt to restore it
> when the device was active. Return the original write error.
> 
> Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>

Naming thing from previous patch will carry through to here.
One other minor tweak inline that I think would help readability.

> ---
> With CTRL_REG1 set to 0x19, a request for 75 now returns -EINVAL
> without a register write. A simulated failure writing a supported
> rate returns -EIO and the recovery write restores 0x19.
> 
> Coevon helped trace the driver callbacks. Codex assisted with the
> analysis, changes, local tests and write-up. No hardware test.
> 
>  drivers/iio/imu/fxos8700_core.c | 34 +++++++++++++++++----------------
>  1 file changed, 18 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
> index cd9e0f221..a3d505e94 100644
> --- a/drivers/iio/imu/fxos8700_core.c
> +++ b/drivers/iio/imu/fxos8700_core.c
> @@ -479,37 +479,39 @@ static int fxos8700_get_data(struct fxos8700_data *data, int chan_type,
>  static int fxos8700_set_odr(struct fxos8700_data *data, enum fxos8700_sensor t,
>  			    int odr, int uodr)
>  {
> -	int i, ret, val;
> -	bool active_mode;
> +	unsigned int ctrl, val;
> +	int i, ret;
>  	static const int odr_num = ARRAY_SIZE(fxos8700_odr);
>  
> -	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &val);
> +	for (i = 0; i < odr_num; i++)
> +		if (fxos8700_odr[i].odr == odr && fxos8700_odr[i].uodr == uodr)
> +			break;
> +
> +	if (i == odr_num)
> +		return -EINVAL;
> +
> +	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &ctrl);
>  	if (ret)
>  		return ret;
>  
> -	active_mode = val & FXOS8700_ACTIVE;
> -
> -	if (active_mode) {
> +	if (ctrl & FXOS8700_ACTIVE) {
>  		/*
>  		 * The device must be in standby mode to change any of the
>  		 * other fields within CTRL_REG1
>  		 */
>  		ret = regmap_write(data->regmap, FXOS8700_CTRL_REG1,
> -				   val & ~FXOS8700_ACTIVE);
> +				   ctrl & ~FXOS8700_ACTIVE);
>  		if (ret)
>  			return ret;
>  	}
>  
> -	for (i = 0; i < odr_num; i++)
> -		if (fxos8700_odr[i].odr == odr && fxos8700_odr[i].uodr == uodr)
> -			break;
> -
> -	if (i >= odr_num)
> -		return -EINVAL;
> +	val = (ctrl & ~FXOS8700_CTRL_ODR_MSK) | FXOS8700_ACTIVE |
> +	      FIELD_PREP(FXOS8700_CTRL_ODR_MSK, fxos8700_odr[i].bits);
> +	ret = regmap_write(data->regmap, FXOS8700_CTRL_REG1, val);
> +	if (ret && (ctrl & FXOS8700_ACTIVE))
> +		regmap_write(data->regmap, FXOS8700_CTRL_REG1, ctrl);
Hmm. this is a little subtle to read.  Perhaps burn a few lines and take the
error path clearly out of line.
	if (ret) {
		if (ctrl & FXOS8700_ACTIVE) //renamed
			regmap_write(...);

		return ret;
	}

	return 0;
>  
> -	val &= ~FXOS8700_CTRL_ODR_MSK;
> -	val |= FIELD_PREP(FXOS8700_CTRL_ODR_MSK, fxos8700_odr[i].bits) | FXOS8700_ACTIVE;
> -	return regmap_write(data->regmap, FXOS8700_CTRL_REG1, val);
> +	return ret;
>  }
>  
>  static int fxos8700_get_odr(struct fxos8700_data *data, enum fxos8700_sensor t,

