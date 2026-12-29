Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545439;
	b=ZG+m0qDiP9wtP7YM2+lj9vgoKn6ZUwZ1Df6z8g+OymDH9MCEW9SvWPDbzuqNwbEWYjJl
	 6NMkIML2m8vUyf4nizBfjtu+cuxe2KERhcsRhKgS3xM0z1BTjVJqKbtjw0gVWJKW+HjFA
	 7GU+6IkNQ47vJygx2j1yZQxf7+btrklqGvIJoENn+M4reVVWc3iAhQixfbPm0DIPpF4/k
	 R6zj3oWSDF4h5NN+a6PyZBZZLLYH7x5qpaQutrsZ+rjvI3YS6OuALPITgCoqMoVxFE2ul
	 wARzuItH9f+pwSeAqG+xMPmoooDTnO7L07LsfCMpPtzDnI5llympGpMELrfjgkEvMJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545439;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CrPnMpxCBIJWv6U9DV7hgRRqBkeTbwXq32qhf+eRCrs=;
	b=jCUkT3W6x14Cxq+bofVPU5cfvv6eQlbY2Rucs6abSDmZVgadBBmFRPGCANt6Wl0ulV1Z
	 jqYYDZXGocOz674PrdHBDRe5uPea/ncDoAe9XXoZc+z8PCQSkhMN0TEY+xgvr9P/o8+0+
	 iYojrcRPZVtCpbP1P5sEsuWzJdfrqCzuE1JD4FlA8QBeWzPrNHKEmjwONJXX6yPxCR6/G
	 VmRiFyv7obbWPhK8P5yyCaAM2hZg/ChQd4atRW411dsbyWqxHb1Pldsx7sLin51+xMoya
	 Hu28ip/+UmRJGnuvVH3gAvqpfgDKUrR/WLS5YeFHoLFrNHP0/ElBk6pn/MCOy/c2MIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MoE7MDY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AB1606A31F;
	Tue, 29 Dec 2026 11:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoE7MDY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E6C1F008B0;
	Tue, 29 Dec 2026 11:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545439;
	bh=CrPnMpxCBIJWv6U9DV7hgRRqBkeTbwXq32qhf+eRCrs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MoE7MDY/7aTYWdohQMqFFV0urCD3vHJh3TPVgaC3+mSZNHn0SXNB5fPFpHqiP/P7F
	 PyXO8/NPQ4AonESm62rAdZIYNp3Vlkh1s+YMKoJkVlY851cnbXwbgNGitUXf4/Yo+v
	 v0N4mouUda3tunCIGeNyfzQBKHqVqZdWMilXcv67HI96RxCd4vVzze2FLRvwnNrJLy
	 3Pt1kK0ML5+FSQLkVczM//2Zy857QYawYDU8vZ5hI4sylrPg53ni52LLCWluLuX/Nc
	 TBxRqfWA3uEyJfuUCeD8Vr3VJo0Qjo6xDk0+av/tAPGgbM5toNtrtucSRYUjwHbf0m
	 Zao/mVgB3wOyg==
Date: Tue, 29 Dec 2026 11:57:11 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Abhash Jha <abhashkumarjha123@gmail.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: vl6180: Add check for sampling frequency
 input
Message-ID: <20261229115711.5587be59@jic23-hlaptop>
In-Reply-To: <20261229-vl6180-samp-freq-v2-1-181962843921@gmail.com>
References: <20261229-vl6180-samp-freq-v2-1-181962843921@gmail.com>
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

On Tue, 29 Dec 2026 16:04:12 +0530
Vaibhav Chahar <vaibhav.chahar26@gmail.com> wrote:

> When sampling_frequency is written with 0 a division by zero occurs
> in vl6180_meas_reg_val_from_mhz(). When it is written with a negative
> value, that function returns 0 when an error is more appropriate.
> 
> Reject the case val <= 0 || val2 < 0 with -EINVAL, val <= 0 prevents both
> divide-by-zero error and converting of negative values to large unsigned
> values. Non negative val2 values are left accepted to avoid breaking
> existing userspace scripts and are not accounted for in rounding to
> hardware supported values.
> 
> Fixes: 5d64ac92c7aa ("iio: light: vl6180: Add configurable inter-measurement period support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Applied to the fixes-togreg branch of iio.git.  That will still be rebased
on rc1 once available though, so it isn't a stable branch yet.

Jonathan

> ---
> Note: Not hardware tested.
> ---
> Changes in v2:
> - Shortened commit message and dropped the IIO_VAL_INT justification.
> - Changed val2 != 0 to val2 < 0 to avoid breaking existing userspace
>   scripts.
> - Added a comment noting val2 is not accounted for in rounding.
> - Link to v1: https://patch.msgid.link/20261227-vl6180-samp-freq-v1-1-9c5b7e9ca946@gmail.com
> ---
>  drivers/iio/light/vl6180.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
> index 249d383b52..24457c175e 100644
> --- a/drivers/iio/light/vl6180.c
> +++ b/drivers/iio/light/vl6180.c
> @@ -495,6 +495,13 @@ static int vl6180_write_raw(struct iio_dev *indio_dev,
>  
>  	case IIO_CHAN_INFO_SAMP_FREQ:
>  	{
> +		/*
> +		 * val2 is not accounted for in rounding to hardware
> +		 * supported values
> +		 */
> +		if (val <= 0 || val2 < 0)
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
> 

