Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659764;
	b=lg6V0x+ddMBWSd0Z/Ggns2Exwo6sPEeAQmb7BM1pt/9RZ1Fqy04dVEyAc54CLr/Wi1q/
	 CzcJ3x7g3QsMolQZEHRJZloWCirnKMIOIxXOT265143Vc5VlVTmrlpSjpB/r24Vs1IOwC
	 fgyTfXXm8NrefmsKGdbr6VUh878Njx/AqQS7WwiWP0UEP+hcOrQYXKezhPRHrvGBa0Rso
	 T3wWspnm4sEjj/WoHWI5IR0Rc9aRphySjWVpI+XWDIVoHAFmoJaqTl7nPj3j+brF33by1
	 KdYAkflHRpo/C3p6raJP8lRdMcSnuNhpTYlcDy3jYkZHZ9idalqMzaZdHMT9VR+oKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ZD1zvTMcLOkvUWWQC1ZqF2Z69lE8YoJ6Xry9Nx4LyUA=;
	b=Gq5HYOs9+ZE1oy80d7F9Gj5cPIRPT+/5oZFeIqs4A9VYjTXHp/Z1RIn6M+Xmud7qukVV
	 Nl76Lojwf3ke4Kwa+Fa/jAEJSQ74GWocMxChv6NUb+G3qUuou2S0dxJdr0nTN6NFQWWAh
	 TYnTx3Amx5vF4GaJQSbDWGse5vPzJVGAeqZbAZLBc5uILgV+g7QJLnHtk+eNlHgXs8XvC
	 yTAYvRHwy0i6mWqq7gk5aqAfHT0nyFqlfBXFKo7ysy9G+eyksAZnb5P3YH5hNO13G7IUW
	 Nbzp+xNdgIXWfwrmmQ38SZ4oiWrP9/0yhTti8VwH64CUKPPYzO7Yy1TIUgMXa1eDSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C7a7BTsI;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1439A606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 16:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1439A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C7a7BTsI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796659764; x=1828195764;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5VhywXzw2K3ZDndf0b++enQil1EwZbC6RYb3dKbepTU=;
  b=C7a7BTsIAZ5oRuRFFqFyFc5U+ZMeGYOOLaaegvqUhO5b3+9DznKZUGtt
   4Zv2DzPFcgQ5dEg9J4IUpNTSJF5DVK2Yiy/5GOr+bB1Ap0M+TRrdhrqVO
   sKvzk1JbNbRavnnB/NI5RbNocHbdqerJruL2nWsDsNy9Am1XBRaKbxUYr
   90wTrmI1Oe/TKtCIn5foQ4Vbz7v5VZ1jjKY+d+VhOxZztqNscFbFUZhOQ
   XhjouHlVte9COvkfJATHShvqMneqH2AzLQkWXgATA7jaRZXnmZVOhsVPy
   U5ODapHP4hpu0ka6yp+NsCbh1m+neVtP8u8GXDqwdN7F2EqCCO0Xy0IkO
   w==;
X-CSE-ConnectionGUID: /2vmLEekQqCkJvrbyAJdag==
X-CSE-MsgGUID: sqkvujNGT1u7bOFHPxkZXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="50930"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="50930"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:09:23 -0800
X-CSE-ConnectionGUID: gOVzUuujToa55VIaGdomnw==
X-CSE-MsgGUID: RapA7DkgSBWg27C0Mxq2kA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14625951"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:09:21 -0800
Date: Mon, 7 Dec 2026 18:09:19 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: jic23@kernel.org, linux-iio@vger.kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, Michael.Hennerich@analog.com, andy@kernel.org,
	joshua.crofts1@gmail.com
Subject: Re: [PATCH 1/2] iio: temperature: max30210: drop stale STATUS flags
 before enabling a source
Message-ID: <axbaL7pdM96QPrG9@ashevche-desk.local>
References: <20261207072449.840-1-johnerasmusmari.geronimo@analog.com>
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
In-Reply-To: <20261207072449.840-1-johnerasmusmari.geronimo@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:24:48PM +0800, John Erasmus Mari Geronimo wrote:
> STATUS latches the A_FULL, TEMP_HI and TEMP_LO flags whether or not the
> matching source is enabled in INT_EN, and is cleared on read. A flag
> that was latched while its source was masked stays set, a stale A_FULL
> even survives a FIFO flush, and is then serviced together with the next
> real interrupt. That can push a spurious threshold event right after a
> threshold event is enabled, or make max30210_fifo_read() read a full
> watermark from an almost empty FIFO.
> 
> Read STATUS through a common helper that drops the flags of sources
> which are not enabled and services the others. Use it in the interrupt
> handler, in postenable() before the autonomous conversion is started and
> in write_event_config() before a threshold event is enabled.
> 
> postenable() used to skip the STATUS read when a threshold event was
> already armed, so that it could not swallow a pending TEMP_HI/TEMP_LO
> flag. The helper pushes those events instead, so the read is now always
> done.
> 
> Take st->lock in the interrupt handler so that the STATUS handling of
> the handler, postenable() and write_event_config() cannot interleave.

> Reported by sashiko.

We have Reported-by tag for that.

...

> +static int max30210_service_status(struct iio_dev *indio_dev)
>  {
> -	struct iio_dev *indio_dev = dev_id;
>  	struct max30210_state *st = iio_priv(indio_dev);
>  	unsigned int status, enabled;
> -	int ret;
> +	int ret, handled = 0;

Why is 'handled' signed? Even if it should how does it semantically related to
what 'ret' holds?

> +	lockdep_assert_held(&st->lock);

Also __must_hold() annotation?

>  	ret = regmap_read(st->regmap, MAX30210_STATUS_REG, &status);
>  	if (ret) {
>  		dev_err_ratelimited(&indio_dev->dev, "Status read failed\n");
> -		return IRQ_NONE;
> +		return ret;
>  	}
>  
> -	/* STATUS flags are set whether or not they are enabled in INT_EN. */
>  	ret = regmap_read(st->regmap, MAX30210_INT_EN_REG, &enabled);
>  	if (ret) {
>  		dev_err_ratelimited(&indio_dev->dev, "Interrupt enable read failed\n");
> -		return IRQ_NONE;
> +		return ret;
>  	}
>  
>  	status &= enabled;
> -	if (!(status & (MAX30210_STATUS_A_FULL_MASK |
> -			MAX30210_STATUS_TEMP_HI_MASK |
> -			MAX30210_STATUS_TEMP_LO_MASK)))
> -		return IRQ_NONE;

>  
> -	if (status & MAX30210_STATUS_A_FULL_MASK)
> +	if (status & MAX30210_STATUS_A_FULL_MASK) {
>  		max30210_fifo_read(indio_dev);
> +		handled++;
> +	}
>  
> -	if (status & MAX30210_STATUS_TEMP_HI_MASK)
> +	if (status & MAX30210_STATUS_TEMP_HI_MASK) {
>  		iio_push_event(indio_dev,
>  			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
>  						    IIO_EV_TYPE_THRESH,
>  						    IIO_EV_DIR_RISING),
>  			       iio_get_time_ns(indio_dev));
> +		handled++;
> +	}
>  
> -	if (status & MAX30210_STATUS_TEMP_LO_MASK)
> +	if (status & MAX30210_STATUS_TEMP_LO_MASK) {
>  		iio_push_event(indio_dev,
>  			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
>  						    IIO_EV_TYPE_THRESH,
>  						    IIO_EV_DIR_FALLING),
>  			       iio_get_time_ns(indio_dev));
> +		handled++;
> +	}
> +
> +	return handled;

You actually don't need this, you can simply return the status against all
three masks and for the record it was done in the original code.

> +}

...

> +static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
> +{
> +	struct iio_dev *indio_dev = dev_id;
> +	struct max30210_state *st = iio_priv(indio_dev);
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	ret = max30210_service_status(indio_dev);
>  
> -	return IRQ_HANDLED;
> +	return ret > 0 ? IRQ_HANDLED : IRQ_NONE;

So, what's wrong with returning as before the irqreturn_t value from a helper?
With that, this becomes as simple as

	return max30210_service_status(indio_dev);

and overall the diff will be less convoluted.

>  }

...

Okay, it seems that you want to use the same helper in the other code.
That's why you have changed the return type. In such a case perhaps
returning some error code instead of IRQ_NONE when no status bits set
might be better, dunno. I assume in the below code the status bits
are never should give a 0 (equivalent to IRQ_NONE case).

-- 
With Best Regards,
Andy Shevchenko


