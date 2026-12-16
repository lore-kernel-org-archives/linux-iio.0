Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442667;
	b=J4HY+kGCGCbSR4Z8IW4bTMRs3TJeTJ5RCO5/BLWpwxOLSsvQpOMsNGv26IjbSVRA38QV
	 ukn7Fzef631+FHe94Y28kjdGLZgrmQ4t/JXGSCUTjoXo53lQoShMw6nNj0c6Igf395RDq
	 8xlE/pvdyXwXKaCUF9KTn9l+CUD8YeY4OqoOho/68S9pYG7DnrxurkspZgQcwDlwqac8z
	 GQHjxkGALVXTQHvC/apXctqcNNhibtT6cLUqc26CI1UnLFZPj7hZD77xZSyhzRJ8STq4N
	 djA466SBBawwJOjB+La+5SjlPUoSppui8kU9ZdEORXSB/Ro+6+pzL+kCrcM2a23uZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Nai/Vv/DZ4VtES8Ljzx4qqYqxAFDL/qWPkPt1AGx3DQ=;
	b=EheRe5xOHZK0MpgHMH+2skqB+4jTSfzmWh5vs6o0hhIWLT21tpOigjruuB+VOZU8hWtc
	 N0uk18xk/Wv7PWdZvtU80BL1U+r3ov9HA41vCGHFA+9LFcX60pYSb2piuL206A1pq3h68
	 yT/r38+AMrXse4bdMKpwrochZqxxLwuTY3W3RRqJhA9vcNN9nz7uY9rrxgtZo3MKnKuI6
	 zT+lLKk1ZbC9cquhQ8tt+JguGuG94pafkh7iU5w3Nph8lI+ODAL4RbAkHUcjhrpP6KPos
	 jOWs8iSVQkPHsPetAKi9VzQ9tmNHMpt2OliGJSSOkIGCIYmSjE+Kbmz1X3AlCLT91PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QWJwMuYr;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3059C606A329;
	Wed, 16 Dec 2026 17:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3059C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QWJwMuYr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442666; x=1828978666;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Nai/Vv/DZ4VtES8Ljzx4qqYqxAFDL/qWPkPt1AGx3DQ=;
  b=QWJwMuYr0yir3J3ERHbJWWEJN8UDexBY+z/luyNElREDvq4wWquCgbhc
   TIDXdTnxLtcyZfA8nPmrBMcRWm3VnAHt3VQhhniaE52WddI0WVgOQlClG
   HyG4u7yg0B4Do/dFihgsiE6LUoVOnLFvDVEXdY8YcnVufE8DPkGmRzkjn
   q7nDTJrKwDCoUI5umZH94C609AGY4nQc9bqLEuauYkDpLasytmYsyPEu/
   l/xgTP5z7LEPl1FbQ9xeOAcFZ5YXLidCfnvjnKs2bF/B24isxH5ktm2tq
   HDKO/FOoZCm+gm+LSA52YgqrtWYYhwRVrO5CkFTQtFRAU129u6ntL7c2X
   w==;
X-CSE-ConnectionGUID: n1NbQrPLTuehfszZkLAVjw==
X-CSE-MsgGUID: 9RrHh9ApQYShbhl6GK9ZMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6544939"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6544939"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:37:40 -0800
X-CSE-ConnectionGUID: OUmNf9GIQu+3kIxVr4izqA==
X-CSE-MsgGUID: YzFcyoY4RSCed/pXKAbh/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19036577"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:37:38 -0800
Date: Wed, 16 Dec 2026 19:37:35 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Adrian Fluturel <fluturel.adrian@gmail.com>,
	Carlos Song <carlos.song@nxp.com>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] iio: magnetometer: mmc5633: Use DMA-safe buffers
 for I3C transfers
Message-ID: <ayLMX5GdLgII3oSj@ashevche-desk.local>
References: <20261216170556.2647145-1-lee@kernel.org>
 <20261216170556.2647145-2-lee@kernel.org>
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
In-Reply-To: <20261216170556.2647145-2-lee@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 05:05:34PM +0000, Lee Jones wrote:
> mmc5633_read_measurement() and mmc5633_read_raw() pass stack-allocated
> buffers (data_cmd, status, and buf) to i3c_device_do_xfers(), which
> violates DMA mapping requirements for I3C controllers that use DMA.
> 
> Move all three transfer buffers to the end of struct mmc5633_data with
> __aligned(IIO_DMA_MINALIGN) on the first buffer (since all three I3C
> transfers are strictly sequential under data->mutex), and read the
> measurement result out of data->buf while still holding data->mutex.

...

> -		data_cmd[0] = 0;
> -		data_cmd[1] = (address == MMC5633_TEMPERATURE) ?
> -			      MMC5633_HDR_CTRL0_MEAS_T : MMC5633_HDR_CTRL0_MEAS_M;
> +		data->data_cmd[0] = 0;

> +		data->data_cmd[1] = (address == MMC5633_TEMPERATURE) ?
> +				    MMC5633_HDR_CTRL0_MEAS_T :
> +				    MMC5633_HDR_CTRL0_MEAS_M;

While at it, I would slightly reformat it

		data->data_cmd[1] = (address == MMC5633_TEMPERATURE) ?
			MMC5633_HDR_CTRL0_MEAS_T : MMC5633_HDR_CTRL0_MEAS_M;

...

>  		ready = (address == MMC5633_TEMPERATURE) ?
>  			MMC5633_STATUS1_MEAS_T_DONE_BIT : MMC5633_STATUS1_MEAS_M_DONE_BIT;

(here is the example of the used style that I proposed above)

>  		ret = read_poll_timeout(i3c_device_do_xfers, val,
> -					val || (status[0] & ready),
> +					val || (data->status[0] & ready),
>  					10 * USEC_PER_MSEC,
>  					100 * 10 * USEC_PER_MSEC, 0,
>  					data->i3cdev, xfers_rd_sta_cmd,

While at it, I would slightly reformat and fix 0 to be false
(as the parameter is boolean).

		ret = read_poll_timeout(i3c_device_do_xfers,
					val, val || (data->status[0] & ready),
					10 * USEC_PER_MSEC, 100 * 10 * USEC_PER_MSEC,
					false, data->i3cdev, xfers_rd_sta_cmd,

-- 
With Best Regards,
Andy Shevchenko


