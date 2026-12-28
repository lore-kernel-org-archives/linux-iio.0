Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455683;
	b=1SsvrnJgKszciWTzHhqv2lt/IGr5WDB0IsRnrcIELXb4KOgkXGji6xmnWMqaELEMbvki
	 YBERKXId1hRGcHDCEzA7jQi4M9mRsGgVkDCrDUJ96YDFHXcuOXQG5gw4fKnHMHOGrFZuS
	 XGn0eLJha/51qNiroQFoqNUU/LPbG+JrbUOWIyrIVdJ0oEgSGVAgfSYwwfhYqdo/y4wCE
	 dkqXEsg6Y5pWL1RBCn/LUAvbO2VMm9bq3PdF/ipvvlVkAhs7+yydNtxwRAgcksijojv0g
	 tchY8VG5pesNbiIY+P/qvxv5Rugi1bhxITpw1cH6pgqTqk1DUlKUexKxoGYW3dTG1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455683;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qdOOoOSlHzqB8B4j32RLDEkS7sClSQh8Vfo2N2n0f6U=;
	b=0QDLmyyOZIBtuihw6nqbY3qFcBswae0PxkquUhMkj6a8qzaHL24rC6cSr3mgRfgP/83G
	 vJh8CA1e07enGpTu6FdlCyST6n52aiJRletgDc+ieqzVevVRR8MRIEjhGFTmbM24AP2Qc
	 XAbMFn/HkqfNkPv+q8BifiSNWyk+2sbwD18VGG4WhxMq4XiuPeLtC/HkmhTegde4dWCyV
	 xTHTLm06iQB2QlFnEi+O996p/Fr2ulvm/72gD5pR4f/qt6BlCIDZE0sdTuWD/uWBzhOaL
	 tEN1aYQPQO2AqNUp5MfW2FRqQIB7/OvDFYgZXHG3p+HYj7gS36JjLZD1cm9+i2xip8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSuVixOy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E00D606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 11:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSuVixOy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FC101F000D9;
	Mon, 28 Dec 2026 11:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455683;
	bh=qdOOoOSlHzqB8B4j32RLDEkS7sClSQh8Vfo2N2n0f6U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hSuVixOykkIVp0r9mL7rGpL87jJeFAvTXHuBwx7Z1e9+slkbReMHW/Nm9/soN1ePy
	 OR5bIEMgDrb5fUW/qbz75PoEG15yJ3ySaGpaIAiuKeIf6kudUBkxr3rp0BiedbmjI2
	 e/eJn0D68kdvm92MbvHSFn79OL9N2mCuWe9EX2NO3AGdFrX1/f1Irt/PaY+xV0TyqD
	 sk/k87La+65LnBtzFbN+jV6L5rN8FvY6MnoN4mky5INkhkClovbgXESSGKN4WaGjz1
	 Eu6pVJJGXpIHCXp2hxMbZYesx4hf5WJ4eKetwXvKTtFxIhp0ERiiU2m0a3KPf3Luyq
	 fqV0rEoEnaIgA==
Date: Mon, 28 Dec 2026 11:01:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, David Lechner <dlechner@baylibre.com>, Abhash Jha
 <abhashkumarjha123@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: vl6180: Add check for sampling frequency
 input
Message-ID: <20261228110115.52ebf120@jic23-hlaptop>
In-Reply-To: <20261227-vl6180-samp-freq-v1-1-9c5b7e9ca946@gmail.com>
References: <20261227-vl6180-samp-freq-v1-1-9c5b7e9ca946@gmail.com>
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

On Sun, 27 Dec 2026 17:57:35 +0530
Vaibhav Chahar <vaibhav.chahar26@gmail.com> wrote:

> In vl6180_write_raw() case IIO_CHAN_INFO_SAMP_FREQ passes val to
> vl6180_meas_reg_val_from_mhz() and return value is passed to
> vl6180_write_byte(..., reg_val) in cases IIO_DISTANCE and IIO_LIGHT. The
> value of val is being passed without checking, which converts it to
> unsigned value, in case of val == 0 it will cause divide-by-zero error in
> DIV_ROUND_CLOSEST() while in case val < 0 the value will be converted to
> unsigned value making DIV_ROUND_CLOSEST() return 0 for period so reg_val
> is set to 0 instead of returning error.
That's a lot of descriptive text and if anything makes it hard to get to the
core of what is going on.  How about something that focuses on userspace
input -> result.

When sampling_frequency is written with 0 a division by zero occurs
in vl6180_meas_reg_val_from_mhz(). When it is written with a negative
that function returns 0 when an error is more appropriate.

> 
> Reject the case val <= 0 || val2 != 0 with -EINVAL, val <= 0 prevents both
> divide-by-zero error and converting of negative values to large unsigned
> values, while val2 != 0 prevents the passing of unsupported fractional
> values as sampling frequency is IIO_VAL_INT.

Drop that last bit about IIO_VAL_INT. That's on the readback side.
It is acceptable to either reject with error or round to nearest value for
these. Sometimes it makes sense to always round up or down depending on what
element it is.  Given the driver doesn't provide a available attr to tell
userspace that it takes only integers for sampling frequency and considerable
rounding is already going on I'm not sure it makes much sense to reject val2 >= 0

val2 < 0 should be rejected. That's for small negative values so consistent with
control on val.

This is one of those cases where I'd probably not have cared if the original driver
had rejected val2 != 0 but now we may have users that are relying on a script that
doesn't force integer values before writing them to this attribute and breaking
that would be a regression. 

So I'd just reject val2 < 0 and add a small comment to say that val2 is not accounted
for in rounding to hardware supported values.

Jonathan


> 
> Fixes: 5d64ac92c7aa ("iio: light: vl6180: Add configurable inter-measurement period support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
> ---
> Note: Not hardware tested.
> ---
>  drivers/iio/light/vl6180.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
> index 249d383b52..cef5a87ed9 100644
> --- a/drivers/iio/light/vl6180.c
> +++ b/drivers/iio/light/vl6180.c
> @@ -495,6 +495,9 @@ static int vl6180_write_raw(struct iio_dev *indio_dev,
>  
>  	case IIO_CHAN_INFO_SAMP_FREQ:
>  	{
> +		if (val <= 0 || val2 != 0)
> +			return -EINVAL;
> +
>  		guard(mutex)(&data->lock);
>  		switch (chan->type) {
>  		case IIO_DISTANCE:
> 
> ---
> base-commit: 7ef6c02e7230f47fc912cb0c86b7720814ae44b4
> change-id: 20261227-vl6180-samp-freq-481ab2da168d
> 
> Best regards,
> --  
> Vaibhav Chahar <vaibhav.chahar26@gmail.com>
> 

