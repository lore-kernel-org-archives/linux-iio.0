Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549670;
	b=kjslL/az2aXHv6BLKayROpNh9GZzBGZWEE4Uqw2ApmAoxBjP5iCTuNfoom075dRSDOGH
	 SAoTacX0cSntwCPMg6px080lDef6ZO7MfLOl23fnANvwKhu/Prv2vpwnAGxA3wkY7ipIq
	 uK14qwZo/PFJa1To0qPkYKpf856Pf7z4kPGSGbdu2Vd4QHTL7kwr2Mzs1BQQriPDZgVtq
	 9Xe2WCwwqKzq7COBZmQTAnIQWca8OgUFVIAfb/IwhU/wwmBDZXMfoksYoj5yo/jVubOde
	 Xu1WE26JPmT81LC1i8Ul1heL+R8xTDSUH9hYYgshyh2PUlnpbYpWnkWKHzHqodDk/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549670;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qor33Kb/M33hGGW3OLsy+fDVPbEVuWSbO11ZXXDYPeY=;
	b=uGppqqdFRfBS3482/u5m5ojnV8Ktn2ybAwXKEcatc0XBeYm/2pAgpY7K8OX/H8Pbfsbm
	 JDbUcC4lARUib5ZuoRPhNUXeEDavP4WYqk4FJ7es2PcJwM/czI2v24OLMQF4jAt4/REyh
	 4vK3w+5rVHK2vMTeYLRRuqck97qbPzoIlkDMvGRYCGf9bmVUGeKVQnvsuqyUtrEiqiXUZ
	 uuLHQW3rE7RRtSyYx9W5cvA6DZdx78WToB+OQfno3QuFsdBbv/wYFaq0oHnJ3lvaBdTlt
	 RYWMZm/dwkNJq4Dck1jiBQEs+EUvFPRKg7xvYgdDKaX9pt3+NZshP/KwUTcKN4RH6Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrdR4mpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B653E606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 13:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrdR4mpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2005A1F000DB;
	Tue, 29 Dec 2026 13:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549670;
	bh=qor33Kb/M33hGGW3OLsy+fDVPbEVuWSbO11ZXXDYPeY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DrdR4mpy0G9RHZB+h08yOHXK6Iujeq8X06ZIQyJDNuyRfeknJMUnJ7aP2idyrmqWJ
	 2qgc+8tSYMuWEE6flO0WDK1vd66Ln8bmhGnObQMxXc4M+rHBH4IbagdMAyFestt72C
	 WUuKg2b3DzBnHBSJzf7suM06NxPaJIgDz/oioA8Ow0py5hQUJw0LpcB5TPLvGjKiLH
	 iwxHEo/Gk4n7J2ymydx7FEyyaGxCm51fPrPJxHYKHRQMnXuIGidSICLohVhMv+zD6E
	 MLs7s4rdWZi1b5N0dwVMS4vGTWEEVEXtAXntdWNMpgDRgM0KwFJH4PjbgQkoVM50ht
	 cNzJy/mBM9B8A==
Date: Tue, 29 Dec 2026 13:07:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, linux-iio@vger.kernel.org,
 linux@analog.com, dlechner@baylibre.com, andy@kernel.org,
 l.rubusch@gmail.com
Subject: Re: [PATCH] iio: accel: adxl345: Restore measurement after event
 write errors
Message-ID: <20261229130741.79520cc1@jic23-hlaptop>
In-Reply-To: <20261228230745.50257-1-istiaqmahbub84@gmail.com>
References: <20261228230745.50257-1-istiaqmahbub84@gmail.com>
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

On Tue, 29 Dec 2026 00:07:45 +0100
"Md. Istiaq" <istiaqmahbub84@gmail.com> wrote:

> adxl345_write_event_value() puts the device in standby before updating
> event settings. If a register write fails, the callback returns without
> re-enabling measurement. For example, an I2C error while writing
> TIME_INACT leaves the accelerometer in standby.
> 
> Reject scale writes before entering standby. Once standby succeeds,
> always attempt to re-enable measurement. Preserve the configuration
> error if both operations fail and report the restore error if the
> configuration succeeded.
> 
> Fixes: 7478933f0361 ("iio: accel: adxl345: add single tap feature")
> Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
That info == IIO_EVENT_INFO_SCALE path is easy to hit from normal userspace
controls so I'll fast track this one + mark it for stable.
Applied to the fixes-togreg branch of iio.git.

Thanks,

Jonathan

> ---
> Tested on arm64 in QEMU using a mock I2C adapter for ADXL345 and
> ADXL375 with injected configuration and measurement-control errors.
> No physical hardware was tested.
> 
>  drivers/iio/accel/adxl345_core.c | 28 +++++++++-------------------
>  1 file changed, 9 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
> index 6c9080d88..7fbb817a1 100644
> --- a/drivers/iio/accel/adxl345_core.c
> +++ b/drivers/iio/accel/adxl345_core.c
> @@ -1408,64 +1408,54 @@ static int adxl345_write_event_value(struct iio_dev *indio_dev,
>  				     int val, int val2)
>  {
>  	struct adxl345_state *st = iio_priv(indio_dev);
> -	int ret;
> +	int ret, ret2;
> +
> +	if (info == IIO_EV_INFO_SCALE)
> +		return -EINVAL;
>  
>  	ret = adxl345_set_measure_en(st, false);
>  	if (ret)
>  		return ret;
>  
> -	if (info == IIO_EV_INFO_SCALE)
> -		return -EINVAL;
> -
>  	switch (type) {
>  	case IIO_EV_TYPE_MAG:
>  		ret = adxl345_write_mag_value(st, dir, info,
>  					      ADXL345_ACTIVITY,
>  					      ADXL345_INACTIVITY,
>  					      val, val2);
> -		if (ret)
> -			return ret;
>  		break;
>  	case IIO_EV_TYPE_MAG_ADAPTIVE:
>  		ret = adxl345_write_mag_value(st, dir, info,
>  					      ADXL345_ACTIVITY_AC,
>  					      ADXL345_INACTIVITY_AC,
>  					      val, val2);
> -		if (ret)
> -			return ret;
>  		break;
>  	case IIO_EV_TYPE_GESTURE:
>  		switch (info) {
>  		case IIO_EV_INFO_VALUE:
>  			ret = regmap_write(st->regmap, ADXL345_REG_THRESH_TAP,
>  					   min(val, 0xFF));
> -			if (ret)
> -				return ret;
>  			break;
>  		case IIO_EV_INFO_TIMEOUT:
>  			ret = adxl345_set_tap_duration(st, val, val2);
> -			if (ret)
> -				return ret;
>  			break;
>  		case IIO_EV_INFO_RESET_TIMEOUT:
>  			ret = adxl345_set_tap_window(st, val, val2);
> -			if (ret)
> -				return ret;
>  			break;
>  		case IIO_EV_INFO_TAP2_MIN_DELAY:
>  			ret = adxl345_set_tap_latent(st, val, val2);
> -			if (ret)
> -				return ret;
>  			break;
>  		default:
> -			return -EINVAL;
> +			ret = -EINVAL;
>  		}
>  		break;
>  	default:
> -		return -EINVAL;
> +		ret = -EINVAL;
>  	}
>  
> -	return adxl345_set_measure_en(st, true);
> +	ret2 = adxl345_set_measure_en(st, true);
> +
> +	return ret ?: ret2;
>  }
>  
>  static int adxl345_reg_access(struct iio_dev *indio_dev, unsigned int reg,
> 
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

