Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249279;
	b=Mq7n8++r1zjTQkwVdN5qi9Kxbs9jIl1sWxmwMFHebWZ4ghtx0kQB/KBVua4h5lNFyhW8
	 wwGIVvDDfrSGz5cie1odUHpKM5uoPhyW408hQB47NIkDdpgN8xGSgs8+e36KZfNDCQVmW
	 AFcwMJuodrVYFcxUBq2u38xd0j9rK3u43YcKNKe6WvKvC3dOScZvcUYbgxN7hlp2GH2iM
	 Yb6JS6VFFT7X/VQ7n8GF+WWBoCpYDOtFFp9QNMQadYwDjYLksaaFzC2ML1GGQxI7iC4MR
	 gLQxpW9DwzbuEIkctHC/XqwpqS4vW1rQPtebeXgJqKLBASmUdcwENhG9YSO29rVxVQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249279;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Er2WsWpRJGtyt2DrkzrCLcWtozxs+Kjw9Fe95Vraviw=;
	b=xPpmuvsFTmohDquS1UM+2Ugw4b5FvxGP9rJcnKCSGUfOLvjXrc3zCj3AQFYfqDadKdqO
	 9ILLuRgApQ5SQ07euiJnyhlUkUj/axu4Do5kjAZLBWCTQdK5scZMZQFPaljVB2EsBdm40
	 vlCm6l62c7nyMUnIdURtMrXIvSLlgertfbhvfuhqh2/2AL/WBibL9quj8ccND5bt0bpZB
	 7ImlfBaPyOdTQiveSX2xf+pKas+4XuYgWlJ4TzIHIoF4GfHpseUmeLQRfAx3dbC/ssPdc
	 RRBL+1cXW9Y2sMJH0/nbb+hkoNOXxuxuhJRDzzXxT1Vj8mUK3YldFMAhZVDXRWGxfbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JUN+7jfW;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DA5606A31D;
	Mon, 14 Dec 2026 11:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JUN+7jfW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797249278; x=1828785278;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Er2WsWpRJGtyt2DrkzrCLcWtozxs+Kjw9Fe95Vraviw=;
  b=JUN+7jfWxBSke4qIZz6lU3dhdQ7PdkIPcXJ/TJ4f+JS9ilr3p901DOpG
   XEVFi7ipx6r/Job8U7sOAyxWFIL6c5N5lRW5tVXXYX4JXW5ucK77I1z5+
   LrKJpo0BIes5qkay/hiAUsOw4NvqzmVpeCKuqnCQXw3OD719RGFhd6ZSo
   4hs/TcUgqToMhE6S3wop6bMnJJRMfBqezn9ap3PsiE8RisOQiRdORsZfU
   sLSXLDTg7WHMUHygrP2AXTYxJuK/fihwzWdQ04CcRbMoLNbnozy7Wm21t
   Rc8FYaatn4U28Y6D0v/CtcinqjrAYBqzboP9Ubj9gdWspY+CdGiF2UiP0
   A==;
X-CSE-ConnectionGUID: QJV2CmLPT92M4V1e9G+0lA==
X-CSE-MsgGUID: 5qAGThm4Q0my4PMBLP76+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6262396"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6262396"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:54:37 -0800
X-CSE-ConnectionGUID: nDY6hICbRhWfVKnHeRPI9w==
X-CSE-MsgGUID: YQtRr4TmTTOIXLJzfdiHBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16526465"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:54:36 -0800
Date: Mon, 14 Dec 2026 13:54:33 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nikhil Gautam <nikhilgtr@gmail.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org
Subject: Re: [PATCH v7] iio: chemical: ccs811: Make sampling frequency
 configurable
Message-ID: <ax_Y-ab6ei0-GvbJ@ashevche-desk.local>
References: <20261214113251.15956-1-nikhilgtr@gmail.com>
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
In-Reply-To: <20261214113251.15956-1-nikhilgtr@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 05:02:51PM +0530, Nikhil Gautam wrote:
> Allow userspace to configure the CCS811 IAQ measurement rate through
> the IIO sampling_frequency attribute.
> 
> Support the three IAQ measurement modes with sampling frequencies of
> 1 Hz, 0.1 Hz, and approximately 0.016667 Hz, corresponding to
> measurement intervals of 1, 10, and 60 seconds.
> 
> The drive mode in MEAS_MODE sets the measurement interval of the whole
> device. ALG_RESULT_DATA and RAW_DATA are both updated at that interval,
> so it applies to all four channels, and it also sets the data-ready
> trigger rate. Hence expose it as the device-wide sampling_frequency and
> sampling_frequency_available attributes via info_mask_shared_by_all,
> set on every channel so in-kernel consumers can also query it on any
> of them.
> 
> Preserve unrelated bits in the MEAS_MODE register when updating the
> drive mode, and cache the selected mode after a successful register
> write.
> 
> Scale the time ccs811_get_measurement() waits for new data with the
> selected measurement period instead of the hardcoded 1 second, which
> would otherwise make direct reads fail in the 10 and 60 second modes.

...

> -static int ccs811_setup(struct i2c_client *client)
> +static int ccs811_setup(struct ccs811_data *data)
>  {
>  	int ret;
>  
> -	ret = ccs811_start_sensor_application(client);
> +	ret = ccs811_start_sensor_application(data->client);
>  	if (ret < 0)
>  		return ret;
>  
> -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
> -					 CCS811_MODE_IAQ_1SEC);
> +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
> +					CCS811_MODE_IAQ_1SEC);
> +	if (ret < 0)

Why ' < 0' here?

> +		return ret;
> +
> +	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
> +
> +	return 0;
>  }

...

>  static int ccs811_get_measurement(struct ccs811_data *data)
>  {
> -	int ret, tries = 11;
> +	unsigned int period_ms = ccs811_meas_period_ms[data->mode_idx];
> +	int ret, tries = period_ms / 100 + 1;

Instead of + 1 the correct approach is to use do {} while which will guarantee
a cycle even on tries be 0. Also, why is 'tries' kept signed? And why on the
same line with semantically different variable?

>  	ccs811_set_wakeup(data, true);
>  
> -	/* Maximum waiting time: 1s, as measurements are made every second */
> +	/* Wait for up to one measurement period of the selected drive mode */
>  	while (tries-- > 0) {
>  		ret = i2c_smbus_read_byte_data(data->client, CCS811_STATUS);
>  		if (ret < 0)

>  	return ret;
>  }

I think you wanna first to convert to do {} while () in a separate patch.

-- 
With Best Regards,
Andy Shevchenko


