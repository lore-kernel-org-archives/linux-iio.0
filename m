Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851759;
	b=5AHz7QC8eqMnkXxMrAW5boxKLYuIMKwMmu6xYolIj6Sc5NyHkGNJVQyWsWTsqJaMlo8B
	 6flN+BeIW/K8BlGRIH58JnnA8sftEbcPZqxVv1U9Dph4hdrjbQJ0allf3ZR4sxuua0RP5
	 BnoxgidPZ3avrSiksVpSNapxgbHdn6Wq0+S9B8agupnvjHy6yEvLe0dgLSbYO9mlj8TX8
	 afbA+iKWy4dJPYaY0zIjMNV6/kEvUnAg6J79/LhtbJBnq21p/aAB5Le6HBC7UHwIVe11Y
	 37AHeZ7UgvjvhMVtgYMC4LtkEVpXg35wyzLBf6NlY1h+3TCZ7GbRrg45+cHCesXUZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=xRT05UO/JOrz+qFc0BG6zn5kdpjsU+7PgkNkgOCmkVQ=;
	b=zpNTlJQfxbH2mWDYr+tk7lYMj+jAzi0ZM9/MFl1HTMIREhxJFw4kO/UBsAReF/bE6Cfa
	 rwRpHIGvLVKijNCXPQvg7aLMb8nfzOd01yFbXtyARRaqYkAKgRUNLc2mNzWS1/elt/P+0
	 VMkxjxJpUIVzYsG+RzqrGh3I7RGrh3OxKPhs7Gpa9OIK1DDqjXtHPmWAPX3UO3WOqD0jO
	 mox/zUkLT/VSRpFJp26bRZzMUBV0qZ3BWmooyIg9krAOUuIJZ/eHLFdjnnc3vVeNRjTNl
	 Op3zCvWSe/GKokEO6Q7HLl4R0jHkjFyPDjBFcqhVboUL1aCTOJb+skN3CIxuWmLidTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Q/nDDETm";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FA3606A337
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 11:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FA3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q/nDDETm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797851759; x=1829387759;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xRT05UO/JOrz+qFc0BG6zn5kdpjsU+7PgkNkgOCmkVQ=;
  b=Q/nDDETmouFGXSJSwmVZd5Vr5goKI6UJ++/Z0JZ4xCvwGache7/dAoPy
   VdUkV15sGPZPvuV+byIAlNUeoQ4XhlBQuUDNWfUYQwGnC4E5O/o/EOmCK
   dw1fra9We2CPnDiB7VrwGVwoQED3jcXcs12AHSqim9GQwl64WsYF2fu4d
   jo9WlN4r8Qvl3lWlrD2OsuTSAuuQJz7XZWdyst7JVVaBhd6aqdpU4tSQ2
   bVtHG6dSMMcwIJFr2xOKWKXn589f7FIHzFy9ibBFxn1uiSy4IZ8wHEoOi
   LyXkiu8bjyjqIy7X+FxvWOuxMbkM6T7frAMhfmDi/qvwqJOFAgOtGorcV
   A==;
X-CSE-ConnectionGUID: X13ISDDYRoinvjLo0cFeKw==
X-CSE-MsgGUID: ttllh9+AQi6/ew9DT3i4yw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6939973"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6939973"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 03:15:58 -0800
X-CSE-ConnectionGUID: nwgriAgzQQGGwOY6bbwKuA==
X-CSE-MsgGUID: AMneHjXxTPiLGo6qeq+59Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18614843"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 03:15:56 -0800
Date: Mon, 21 Dec 2026 13:15:54 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Qian Xiao <heyheyco@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andrea Collamati <andrea.collamati@gmail.com>
Subject: Re: [PATCH v3] iio: dac: mcp4728: Update cached channel data only on
 success
Message-ID: <aykKakQ-mQ0Jv0O7@ashevche-desk.local>
References: <20261220192422.4019683-1-heyheyco@gmail.com>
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
In-Reply-To: <20261220192422.4019683-1-heyheyco@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 11:24:22AM -0800, Qian Xiao wrote:
> mcp4728_write_raw() mutates data->chdata[] before
> mcp4728_program_channel_cfg() sends the I2C transfer: IIO_CHAN_INFO_RAW
> assigns dac_value directly, and IIO_CHAN_INFO_SCALE updates ref_mode and
> g_mode via mcp4728_set_scale(). If the I2C transfer fails, the software
> cache retains values that never reached the DAC. Subsequent readbacks
> report the failed value, and powerdown exit, EEPROM store, or a later
> write to the other attribute on the same channel will program that
> uncommitted value into the chip because each Multi-Write frame carries
> all channel fields together.
> 
> Pass the target mcp4728_channel_data into mcp4728_program_channel_cfg()
> so mcp4728_write_raw() can stage updates in a local copy and commit the
> modified fields to data->chdata[] only after the I2C write succeeds.
> Add a mutex to struct mcp4728_data to serialize accesses to
> data->chdata[], data->powerdown, and I2C transfers across callbacks so
> concurrent operations cannot race across the snapshot, transfer, and
> cache update. This matches commit 098a4c37dc88 ("iio: dac: mcp4725:
> Update the cached DAC value only on success").

...

>  	struct mcp4728_data *data = iio_priv(indio_dev);
> +	struct mcp4728_channel_data ch;

Why not making this a pointer?

>  	int ret;
>  
> +	guard(mutex)(&data->lock);
> +
> +	ch = data->chdata[chan->channel];

This makes a full copy of the data. Do we really want it this way? It needs
a good comment.

>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
>  		if (val < 0 || val > GENMASK(MCP4728_RESOLUTION - 1, 0))
>  			return -EINVAL;
> -		data->chdata[chan->channel].dac_value = val;
> -		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
> +
> +		ch.dac_value = val;
> +		ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
> +		if (ret)
> +			return ret;
> +
> +		data->chdata[chan->channel].dac_value = ch.dac_value;
> +		return 0;
>  	case IIO_CHAN_INFO_SCALE:
> -		ret = mcp4728_set_scale(chan->channel, data, val, val2);
> +		ret = mcp4728_set_scale(data, &ch, val, val2);
>  		if (ret)
>  			return ret;
>  
> -		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
> +		ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
> +		if (ret)
> +			return ret;
> +
> +		data->chdata[chan->channel].ref_mode = ch.ref_mode;
> +		data->chdata[chan->channel].g_mode = ch.g_mode;
> +		return 0;
>  	default:
>  		return -EINVAL;
>  	}
> @@ -458,12 +487,14 @@ static int mcp4728_suspend(struct device *dev)
>  	struct iio_dev *indio_dev = dev_get_drvdata(dev);
>  	struct mcp4728_data *data = iio_priv(indio_dev);
>  	unsigned int i;
> +	int err;
> +
> +	guard(mutex)(&data->lock);
>  
>  	data->powerdown = true;
>  
>  	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
> -		int err = mcp4728_program_channel_cfg(i, indio_dev);
> -
> +		err = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
>  		if (err)
>  			return err;
>  	}

-- 
With Best Regards,
Andy Shevchenko


