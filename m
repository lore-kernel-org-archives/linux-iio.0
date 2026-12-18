Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636675;
	b=P6NU10FqwWjeOK3ZwkiB9C0T/lXJKQxRpvKrTqxHeJKNLo/fQyG+HN5b20s/vq3Y17yU
	 suTTCeZCYzOZzzB20JjLIC45+E7ARpoTI8jINygOu1g4YcwsswJvDQ94jLmEmsMOduBUO
	 ob8sGCejdE8EFhLJhorGTbkDaxJfnh7xXcMLA8kia/NrNNceUIc9ycWGvFm3vtQlHKDxe
	 H/B2t8nPrXqQlyt8CjBzBCDLklwHuU4nlsZtWth2NXmakuDc4MUDpHa1ZoYu8rIYPJozZ
	 2CgYYuEb1VL0oGjaQGE++SMLnzpdYiYmr/47gO2YMxRMnGnnf+E/kLE3Lf/LnfQBvVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=FIBDh5v3ZONs18JLVqOwAUlzQxvJQ1uAf1Q3MGt5Jl4=;
	b=y5iGGomYInGXkgxruaziHRUmZutroxygSGT2/3ey/oRw6MlRLgIOn1CuqP1DaCRu0Why
	 RDVPK+jWTLjbcL3C59wT56mAWAddIIoHHbdJqgcezpk8igeSQ4GFfrgEsGMWDcO9VRTJi
	 8NWR4HPaUQGun0E/X4uBf3IY8f55pIN3dP+ciPJ839+yyh7pyj/3a0fKzvowAvFxBY6gj
	 S23YWcgU6H8FMVblsDBGYDJviGNOBd1f4428Xlb172ltZMEJg6xAqBjVYPHYJFJtyUmor
	 Yxq0EgDaOpKFxJ13AlwwVi2jkAT6d5F5VcYs5FzD1gJJ4hZUeAvTn+7XPM8wADE48lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BX1imEu1;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E080606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E080606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BX1imEu1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797636673; x=1829172673;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FIBDh5v3ZONs18JLVqOwAUlzQxvJQ1uAf1Q3MGt5Jl4=;
  b=BX1imEu1VyFCAnkct4W/v4JJeqQ4cUH9cZ70gmPcmaEvEvVj81LjQauw
   U6/4W9TgC+pBUt0mPWvcTyRbCM0/K4haUCND6HZa19WG1oAaIHP2jMjq5
   +GOKdP7SPi98BMlzGNoHLlaI8N9qFUnP7/184xZMkbFrCIQFovkx1dfAE
   nMoBBihDbJf5jQW5tWrPAwfuVSCBl+lsOfofnkmiobnbT44P8+Fb6gnXN
   /fZzHslK932xsSvTFhfvH/gmbwd4J5QdYJfnwjcJygzuFxce/2m/UWTB1
   PMzvNxUa8JxsPZaHB0Q4KJ46YNEOSFp7rm1EnYl06/UYMjpOmtbmUntOq
   Q==;
X-CSE-ConnectionGUID: ohPHHebPQheweMpsYFMlxw==
X-CSE-MsgGUID: Qvp4YAojQB+qmJMqLDk33Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6729437"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6729437"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:31:12 -0800
X-CSE-ConnectionGUID: /Y+hmRqmSl6bKMaDXvpbyw==
X-CSE-MsgGUID: 8R81OecJQgO8VyqG7pblCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18230069"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:31:11 -0800
Date: Sat, 19 Dec 2026 01:31:08 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <ayXCPKF9z2KroBWf@ashevche-desk.local>
References: <ayMEp6xhZnJxdUs7@ashevche-desk.local>
 <20261217155632.1972665-1-Pavel.Ponomariov@de.bosch.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217155632.1972665-1-Pavel.Ponomariov@de.bosch.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 04:56:32PM +0100, Ponomariov Pavel (XC-CP/ESD2) wrote:
> Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> and scoped_guard() macros. This simplifies the execution pathways, makes
> the code cleaner, and prevents potential resource leaks by ensuring locks
> are automatically released when exiting the scope.

...

> static int apds9960_read_raw(struct iio_dev *indio_dev,

>  	case IIO_CHAN_INFO_INT_TIME:
>  		/* RGB + ALS sensors only have integration time */
> -		mutex_lock(&data->lock);
> -		switch (chan->type) {
> -		case IIO_INTENSITY:
> -			*val = 0;
> -			*val2 = data->als_adc_int_us;
> -			ret = IIO_VAL_INT_PLUS_MICRO;
> -			break;
> -		default:
> -			ret = -EINVAL;
> +		scoped_guard(mutex, &data->lock) {

No, use guard()().

> +			switch (chan->type) {
> +			case IIO_INTENSITY:
> +				*val = 0;
> +				*val2 = data->als_adc_int_us;
> +				ret = IIO_VAL_INT_PLUS_MICRO;
> +				break;
> +			default:
> +				ret = -EINVAL;
> +			}
>  		}
> -		mutex_unlock(&data->lock);
>  		break;
>  	case IIO_CHAN_INFO_SCALE:
> -		mutex_lock(&data->lock);
> -		switch (chan->type) {
> -		case IIO_PROXIMITY:
> -			*val = apds9960_pxs_gain_map[data->pxs_gain];
> -			ret = IIO_VAL_INT;
> -			break;
> -		case IIO_INTENSITY:
> -			*val = apds9960_als_gain_map[data->als_gain];
> -			ret = IIO_VAL_INT;
> -			break;
> -		default:
> -			ret = -EINVAL;
> +		scoped_guard(mutex, &data->lock) {

Ditto.

> +			switch (chan->type) {
> +			case IIO_PROXIMITY:
> +				*val = apds9960_pxs_gain_map[data->pxs_gain];
> +				ret = IIO_VAL_INT;
> +				break;
> +			case IIO_INTENSITY:
> +				*val = apds9960_als_gain_map[data->als_gain];
> +				ret = IIO_VAL_INT;
> +				break;
> +			default:
> +				ret = -EINVAL;
> +			}
>  		}
> -		mutex_unlock(&data->lock);
>  		break;
>  	case IIO_CHAN_INFO_CALIBBIAS:
> -		mutex_lock(&data->lock);
> -		*val = data->calibbias[chan->channel];
> -		ret = IIO_VAL_INT;
> -		mutex_unlock(&data->lock);
> +		scoped_guard(mutex, &data->lock) {
> +			*val = data->calibbias[chan->channel];
> +			ret = IIO_VAL_INT;
> +		}

Ditto.

>  		break;
>  	}

...

>  	int ret, cnt = 0;
>  
> -	mutex_lock(&data->lock);
> +	guard(mutex)(&data->lock);
> +
>  	data->gesture_mode_running = 1;
>  
>  	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
> @@ -829,7 +832,6 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
>  
>  err_read:
>  	data->gesture_mode_running = 0;
> -	mutex_unlock(&data->lock);

Have you compiled this?

-- 
With Best Regards,
Andy Shevchenko


