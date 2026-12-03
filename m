Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318167;
	b=XZriMT+TqPkrYPuHeH00zPiIQBtxFnWWuSY+PM4q1p09bJZs7Xa04YESl2fZdjtW03bj
	 RNhRUBuD/XmK9eFtdwK3z8rJvb821AJOcfaBLB8t/YB6VfBg4mcTqjX5PjhCqh6398ss6
	 8KhcIzdqti2kPThcCAsG5NxmsCoxGUK3Y10lZGXauODwROrRI+HCbhfzN5yXbdV/4ghiZ
	 pkj8ccLnz0yKDmFhXenRKb79H4q2I65HSQv2UAGOpZTTVPkbC5hkwf5iYGxakTVp57whz
	 5KpPTav36xpqLwW/1+cToNyPOXP9ifFeNI2RFE/Pa/8tKqR0TSe2rqOFXRFRFN4auHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Y8huXUC8tfnQpyUnmZNTjrUzgBtPp3DVnaa0E46si9Q=;
	b=Kg1RPzj66n2fmNhDjY2xodHrK4F2H2x+Ej3Pjk4rIXkDvM+iWCu42L+Oekk0GW5AtI7W
	 WZvpcDRs0zLL8oLGNuErEGXfMIq+Jd/cl84o8HisPpNf6CXRDWdpvuEea6DoWZodnu4jc
	 fKjxRMmL566bquFHD+ZwYifvAbO4M7o1/7tQQX2mbUD2v5QZ31Fx5ApGPDag4qwwo5JR/
	 7e6qh6cKzWVC97TSgdkhRnjC4rYKqjlAvOA0IipLxjw8PDFGScnj+NYj/gHRf1wOEKIsG
	 aoHFKPj0bA5PM0Pku27p1A4M1GpcIppz0fxq19T8Pl0Xk7Fy5aah+JSR2j7fX/unAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fK0saJ+3;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0D5606A322;
	Thu,  3 Dec 2026 17:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fK0saJ+3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318167; x=1827854167;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Y8huXUC8tfnQpyUnmZNTjrUzgBtPp3DVnaa0E46si9Q=;
  b=fK0saJ+3dxUqpX3+DNEn7hdJEWWU9Y5364jWs/FuMz1HCpSai/CsPbIU
   FcxfN6r4v6uGZ+H+4+C0dviZ4dEM2PakLM8G/Tp1ZHJUySJkWycfZ7f/g
   4HR4WrxqNrm2POSPZJXH7PAq2ag7Nu2ULSlYqhZlE7MAqNJd9aGjy19Gz
   0SwF9ok3GAdAonDIf3mA5ikjt8vfYmhzXFQ5BG+fgZuaFr8qOfCysHAFZ
   R9q+jQI0cf7W8xe95DfmWrbqPQ9OVYlQfjXVaWgqHPZ6d5JqSmAfa1QXa
   KZhX97yS0YnNqMIDKWgM8I5aSeL6FywSi7CFKWLW6VBsjZ+Lg+1niDxCC
   Q==;
X-CSE-ConnectionGUID: vthwvauQQeubHFrsF132+Q==
X-CSE-MsgGUID: a24/FeX1RH6TwzLXr3YsHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5260124"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5260124"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:16:06 -0800
X-CSE-ConnectionGUID: paSwsfQBQTeM1BYpqLHyDw==
X-CSE-MsgGUID: Uh8E2ppMRhyuJHSYgLVAqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15624084"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:16:02 -0800
Date: Thu, 3 Dec 2026 19:16:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 10/18] iio: adc: ad4170-4: Fix lock order inversion with
 IIO direct mode
Message-ID: <axGj0I9Gx0kFAwSn@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-10-18578ab50524@analog.com>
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
In-Reply-To: <20261203-ad419x-release-v1-10-18578ab50524@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 04:19:50PM +0100, Janani Sunil wrote:
> ad4170_read_raw() and ad4170_set_filter_type() take st->lock before
> claiming direct mode, while ad4170_write_raw() and the IIO core claim
> the mode lock first and then take st->lock. A raw read or filter_type
> write racing with a sampling_frequency, calibbias or calibscale write
> can deadlock, each holding one of the two locks.
> 
> Claim direct mode before taking st->lock in both functions.

...

> +	scoped_guard(mutex, &st->lock) {
>  		if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
>  			setup->filter_fs = clamp(setup->filter_fs,
>  						 AD4170_SINC3_MIN_FS,

>  
>  		ret = ad4170_write_channel_setup(st, chan->address, false);
> -		iio_device_release_direct(indio_dev);

You may return directly from the scoped_guard(). Or rather

		if (ret)
			return ret;

>  	}
> +	iio_device_release_direct(indio_dev);
>  
>  	return ret;

	return 0;

But I haven't looked at the full function to be sure.

...

> -	guard(mutex)(&st->lock);
> -	switch (info) {
> -	case IIO_CHAN_INFO_RAW:
> +	if (info == IIO_CHAN_INFO_RAW) {
>  		if (!iio_device_claim_direct(indio_dev))
>  			return -EBUSY;
>  
> -		ret = ad4170_read_sample(indio_dev, chan, val);
> +		scoped_guard(mutex, &st->lock)
> +			ret = ad4170_read_sample(indio_dev, chan, val);
>  		iio_device_release_direct(indio_dev);
>  		return ret;

Same here.

> +	}
> +
> +	guard(mutex)(&st->lock);

+ blank line.

> +	switch (info) {

-- 
With Best Regards,
Andy Shevchenko


