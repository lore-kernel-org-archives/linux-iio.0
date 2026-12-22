Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974067;
	b=UGkQaKBN7MxVXjtqt09p8NDtT3IVehNwqJ9xASikAzb61JShBCXQyVt/tDXQU5Z9y6MT
	 L62RBj9qXvpbWr89VAYqooFzd0/VVRxJwUjb2sBeV5SnmRlSAP4VX98oyJXZ61dvGdBjg
	 GOvQqDblBJPsbE2ORP3uxFm8gddNorioOEU4zzzsILRjt4bRVtTXbucsd4Lt+y6jDVHja
	 G5hdK0gtdroRfqwXWOQijpFQyeZsJ8GFZvL11OyxivUP8djO+YG/Rn5rrCO1Xy5ajLb7c
	 nVngkEy2mVvb8fHi+29DCSguR4SGPmgyLtRlPoiyoWDoIHm/FyqJ8hTedDBvNnocR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974067;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TtTjLnxOWTeriTrMKVIs7443wjFSd5FyXzUZNx3knfE=;
	b=URPyq6l+wvIT9aZZ0rdZKtOJgQM7/MJZlCR0IU1PR96USHmQCY4MHNMW8KdPufIQ4y+0
	 vc8GWglA61HZ6qQY3f3zCTE+WVSbB8qD7/M3msArrTc04yV2IPdpNHr9pX8C6woanTU+p
	 l47tT9/PmO1fmiPyO6caRQtlVT0vHZugQ8oiQV7ifPPx7KiJ1YqGFaARRAzDvM1FwmMD6
	 ukVej3y99dgvYl8KCBbRQ3MzQXNElaFywHp5g/cs8HGFuVZQaMewFEFkN5H6uvdNi6w1+
	 EQClONgLhQfG85Z1ROhyVmulyIlEBakiHYXn6Xlq7kLuxv7A91PQ/rtIh0NuqU56qXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WbZq3P9O;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92066606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 21:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92066606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WbZq3P9O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797974065; x=1829510065;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TtTjLnxOWTeriTrMKVIs7443wjFSd5FyXzUZNx3knfE=;
  b=WbZq3P9OTuu9OAlfmha7StHb6Pie3JPbIT+QUCUXRgYYp4iyajdaPUpK
   fe7eg5r4EZhX4HvQ1Kmb4Saizble4S8vSnVfVPPZpemWbRe1/6bAyCLe5
   5iAXgUD26O2jcYtKkzJv826OGI42HYWhLBXNuEc6yWPxc95CmbR+j2lNn
   H0mvZzjtbj2SHT239BU+3RDlBmXs+8Yz37mlnDr9KVnLDYbivjTrQxwMJ
   23dVKBx3tB0iaHt5BFLAxUND8Db37jITmSjzEUfelExTXhfqCn9MwgBlj
   IRRlkasilsnTg1PgV5epOrLgjTDXkhjmY3tuevFIQZQ16YdE2oCwmPBGS
   Q==;
X-CSE-ConnectionGUID: IuQ2NrsGQqiHyPjh3BWrug==
X-CSE-MsgGUID: 3EGoftuKTLm4Z0aLu9GZFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7096379"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7096379"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:14:24 -0800
X-CSE-ConnectionGUID: 2mQONcImQpm4v+F1h3d6Fg==
X-CSE-MsgGUID: bb/T1hG1TqeqKCD+mAWLqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19446024"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.118])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:14:23 -0800
Date: Tue, 22 Dec 2026 23:14:20 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Cc: Roan van Dijk <roan@protonic.nl>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: chemical: scd4x: cache measurements to improve
 performance
Message-ID: <ayroLKyhUtuQJ_mq@ashevche-desk.local>
References: <20261221203137.5924-1-vadim.fedorenko@linux.dev>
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
In-Reply-To: <20261221203137.5924-1-vadim.fedorenko@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 08:31:36PM +0000, Vadim Fedorenko wrote:
> SCD4x sensors cannot update measurement values immediately, and it takes
> up to 15 seconds to sequentially read all 3 values. Actually, the sensor
> returns all values in one command, but only 1 value is consumed at once.
> 
> Cache all values for 15 seconds to avoid extensive readings. The basic
> usecase is to report last measurements to sequential reads of channels.

...

>  static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
>  {
> +	unsigned long readings_jfs;
>  	int ret;
>  
> +	readings_jfs = state->readings_jfs;

> +

No need in this blank line.

> +	if (time_before(readings_jfs + secs_to_jiffies(15))) {
> +		memcpy(buf, state->buf, sizeof(state->buf));
> +		return 0;
> +	}
> +
>  	ret = scd4x_wait_meas_poll(state);
>  	if (ret)
>  		return ret;
>  
> -	return scd4x_read_meas(state, buf);
> +	ret = scd4x_read_meas(state, state->buf);
> +	if (ret)
> +		return ret;
> +
> +	state->readings_jfs = jiffies;
> +	memcpy(buf, state->buf, sizeof(state->buf));
> +
> +	return 0;
> +
>  }

...

>  	mutex_init(&state->lock);
>  	state->client = client;
>  	crc8_populate_msb(scd4x_crc8_table, SCD4X_CRC8_POLYNOMIAL);

> +	state->readings_jfs = 0;
> +	memset(state->buf, 0, sizeof(state->buf));

Why? Aren't they already zeroed?

-- 
With Best Regards,
Andy Shevchenko


