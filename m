Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525086;
	b=0JflBJZXIN4u0lzgYOfYC8CxhFGi82N6LARBm6FmgGZhd4ZDQLYcPJR7hznF3ZR40Kcd
	 y2CZ55YP2IAWZzdRh+qOLX1YLWCV7r2Qj0+f634E/wzS4CB/ZJzBQ1QDE1BTmwtpP9adF
	 cgR/OvvjccW5+/NlOUXkMpTFsUz3khrMQYudBmYhTB/CqxSN7UFEm8DYogCmBgmR1ql46
	 mLUFmmxSUnglg9PQ8NgX1ogXFEj/IDEU+8zN2TeN4IetyyFH2m4FAp9Y+cn4/vrPNy5/i
	 3DHlI4rw7ZMD3RvA5rJ1tYGCi5Siur2+nw4ioOu4E6+HokawbaGYTQCkGLuYd2wArfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525086;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=cuNcoQ5AFcyVDJquNeIbJzIiAz3Id3UYSOyviI3DIOA=;
	b=O0n/VmrobkLuPGZ4GWhtHZY1zYIN483kfH49A9DLWd+HkALDq3lQQKtXZX7BIbMhD65I
	 Zrztyht8EOCk08l/6bo+4bjIyiW4221DuvA6mRreYuK5SIA5fzPHshcNTOLqogLabjgdC
	 LyBTiZ0Gj723aYbTLnaLw5jBZNUcNknSoNA9SnyM2Xb84B/+XFlYJgKWr0QEYnq4XX7VW
	 vBogWYfYGLKccmbxmkpZdi6Ev+c9n+uiLx5WpMZLxd4MluJsCpXdmK/NCKDfKeUb582kX
	 EnaEl0o3MPkiNCe9ZJ2JsMoFDiSE8XA+9ZwbniDPEplTpgoh2LuvGLy8mxSeaiwh7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fuvjfIpq;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FB3606A31D;
	Thu, 17 Dec 2026 16:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fuvjfIpq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797525086; x=1829061086;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cuNcoQ5AFcyVDJquNeIbJzIiAz3Id3UYSOyviI3DIOA=;
  b=fuvjfIpqTrbdQw1RHz5KXrtUaFtE9J79ugcXluKKPnsB8XtmKg5YL8+m
   5AiIJcEFkMDJ5bMtXhxwnCMmsS7UzWOZq+u7J9PiZ03moyt6cIvefinGY
   ZIFAHKB0aMNPEVbaYfnxBAZVF2qKksaHZTmBVRcYTjNMiHmLoMEN/4IIs
   NqLndxaOrWDLvR/BoGzdkPUwBgJWJwK8mTAY0PVaDYy3Ky1hUcmPzSid9
   FHjT4E5A6Hv5HFUyNzzobFuQWwzFCLo4J+dmuT7WWpdLVRxgcaO3ZkTed
   VTpXygK7yWDCeKvofnxY8G4QVBeGrHD33fjQQF5ub5dkoPqekvBqdIgVg
   A==;
X-CSE-ConnectionGUID: w9qPPHoDQcGNBl/4UAifkQ==
X-CSE-MsgGUID: VWKJZlZcRx2TnuzQ0tenJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6662727"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6662727"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:31:25 -0800
X-CSE-ConnectionGUID: X9RfZgNuQ7+EV9Sb2RQMJg==
X-CSE-MsgGUID: C3X42YtRQQG6t5jmqg/SYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9246846"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:31:22 -0800
Date: Thu, 17 Dec 2026 18:31:19 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nikhil Gautam <nikhilgtr@gmail.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org
Subject: Re: [PATCH v8] iio: chemical: ccs811: Make sampling frequency
 configurable
Message-ID: <ayQOV-xHRBHwEJxD@ashevche-desk.local>
References: <20261217122254.13881-1-nikhilgtr@gmail.com>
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
In-Reply-To: <20261217122254.13881-1-nikhilgtr@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 05:52:54PM +0530, Nikhil Gautam wrote:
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

> Changes in v8:
> - Convert the data-ready polling loop in ccs811_get_measurement() to
>   do {} while (), and drop the + 1 from the tries calculation : Andy

I believe I expected to see this in a separate patch.
But I don't remember if Jonathan expressed his opinion here.

> - Make tries unsigned and declare it on its own line : Andy

This may go to the above mentioned patch.

> - Check i2c_smbus_write_byte_data() results with if (ret) in
>   ccs811_setup() and ccs811_update_sampling_freq(), as it only returns
>   0 or a negative error code : Andy

...

>  static int ccs811_get_measurement(struct ccs811_data *data)
>  {
> -	int ret, tries = 11;
> +	unsigned int period_ms = ccs811_meas_period_ms[data->mode_idx];
> +	unsigned int tries = period_ms / 100;
> +	int ret;

With that, in the first patch you will end up with

	unsigned int tries = 10;
	int ret;

And then update only 'tries' in this patch (+ a new variable).

>  	ccs811_set_wakeup(data, true);
>  
> -	/* Maximum waiting time: 1s, as measurements are made every second */
> -	while (tries-- > 0) {
> +	/* Wait for up to one measurement period of the selected drive mode */
> +	do {
>  		ret = i2c_smbus_read_byte_data(data->client, CCS811_STATUS);
>  		if (ret < 0)
>  			return ret;
> @@ -203,7 +291,8 @@ static int ccs811_get_measurement(struct ccs811_data *data)
>  		if ((ret & CCS811_STATUS_DATA_READY) || tries == 0)
>  			break;
>  		msleep(100);
> -	}
> +	} while (tries--);
> +
>  	if (!(ret & CCS811_STATUS_DATA_READY))
>  		return -EIO;

>  	return ret;
>  }

-- 
With Best Regards,
Andy Shevchenko


