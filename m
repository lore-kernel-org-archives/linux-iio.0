Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815485;
	b=fkIVwQMkfcyODDEHc4yAEBesu4BoR9QWT7fdoVpLHGf++NfiS8VEvuCiZthJld7IOt0D
	 iBqFViG1qyp6J/KHqnOOhDiYhnbEVbEaQl76QxpgIp6z2PXp4rYpJhufVHqX79WZXKVPq
	 TE8zM7/Yzp/8mRmyy2+Oi+L+gKSGhGU/2LafKznZIYn5c3CTRTfSnrE274leyElaP3lsH
	 +4iNfIubxNHKC6RAccZHeVV/doMlYCdSePo1BVfM15Ns8fUo2Z8ccH64KgIeWD9bqHBFh
	 qht/pr4YVPUnY/3Kg4WwpQHdKtkQsRlBYYc0B//XkIkST+HYbbuyN/Jj0jTucwAi9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815485;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=s0/EU/GT6+Ut4wirDKaCjcU1OJH7X4vsaI3/CAWEJoU=;
	b=dFwwodgyIlqG6YRIJY9pOdzHXWfA0oqSSp+2YFp4cz3PY4Nq/VtDmwhnZNVo6EuarBh+
	 DZNN1kt/rnKEHxc45DgShptQrbYPgQZAu+s8PgcAz+J286pQkVf1lL3IeOUf2zEZ4QBpa
	 pjXS6yydU/VVuMJG6H54p3U6Y9bNBswc/SolbtJJowC+5gBb0B5DpiApp6dNiXVidhT2e
	 9Mz6ltjW+1URze/SpAzAEC80ODdEMci3M/Y+FXR8CVazh/kpSYDFSVhtRRQ425jrCPEHd
	 sMBAbYsMVNTAxqX+D9quRZvFsa3fYZjUGVjwpEDVIvh1nQpSV832ki1xiqCH9TIqHAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SfrjhevB;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB117606A32D;
	Wed,  9 Dec 2026 11:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB117606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SfrjhevB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796815486; x=1828351486;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=s0/EU/GT6+Ut4wirDKaCjcU1OJH7X4vsaI3/CAWEJoU=;
  b=SfrjhevBnhKFdc+FyT825L+4OIf/90zOJVHWl1b8YfOETPQ8JO0qG6Vw
   8LJJYw8Grgd54jbI1SiVwWNScPiGI9WmRq5jTwPtsfqChGXqHOiWzKIH0
   UKJpkSvkywyaZMU2nLlLKC8iS88tvkyvzht8Y5ZPtV8P6sqgj6VbfYRqD
   CGxniXdT0hgzncoKDUmmCw/uUsbnm81JKHciRaCck1KJ0L8cmpq2V2AnS
   I74X49rhKL2c57LzK+Ecc2a4qKjQnVMqHd/BkdPh/gFadUX92BdtQnq2Z
   fCaVrdfq0ouxnFEsvDrLiCd+aI4GsEnsfspMAQp6H6ZpryRmUN8He0pgM
   g==;
X-CSE-ConnectionGUID: 6YVPhd76R0mrvSGzJD5qHQ==
X-CSE-MsgGUID: xUwhije8Rw227EWUnr4nzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5888603"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5888603"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:24:45 -0800
X-CSE-ConnectionGUID: ea7m4EuLQxaoq7zPokGXow==
X-CSE-MsgGUID: zP+HqFYlR4WDlCIcbdMqyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15638833"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:20:08 -0800
Date: Wed, 9 Dec 2026 13:20:05 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Sean Anderson <sean.anderson@linux.dev>, linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: inkern: check info in iio_read_channel_label()
Message-ID: <axk5ZUPeSLpiCXFW@ashevche-desk.local>
References: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 06:33:02AM +0000, André Draszik wrote:
> When a provider is unbound while a consumer driver such as iio-hwmon
> still holds an iio_channel, a subsequent label read through
> iio_read_channel_label() triggers a NULL pointer dereference:
> 
>     Unable to handle kernel NULL pointer dereference at virtual address
>     0000000000000030
>     pc : do_iio_read_channel_label+0x18/0x70
>     lr : iio_read_channel_label+0x2c/0x60
>     Call trace:
>      do_iio_read_channel_label+0x18/0x70 (P)
>      iio_read_channel_label+0x2c/0x60
>      iio_hwmon_read_label+0x30/0x48 [iio_hwmon]
>      dev_attr_show+0x28/0x80
>      sysfs_kf_seq_show+0x90/0x128
>      kernfs_seq_show+0x4c/0x68
>      seq_read_iter+0x10c/0x490
>      kernfs_fop_read_iter+0x40/0x60
>      new_sync_read+0xa8/0x1a0
>      vfs_read+0x1b0/0x208

Submitting Patches documentation has a subsection to advice how to handle
backtraces in the commit messages. Please read and act accordingly.

> iio_device_unregister() sets indio_dev->info to NULL under
> info_exist_lock, but iio_read_channel_label() passes chan->indio_dev
> directly to do_iio_read_channel_label(), which dereferences
> indio_dev->info without checking whether the IIO device is still
> registered.
> 
> Lock info_exist_lock and return -ENODEV when indio_dev->info is NULL,
> as iio_read_channel_raw() and the other consumer helpers that call
> into the provider's iio_info callbacks do.

...

>  ssize_t iio_read_channel_label(struct iio_channel *chan, char *buf)
>  {
> +	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(chan->indio_dev);
> +
>  	if (!buf || offset_in_page(buf)) {
>  		pr_err("iio: invalid label read buffer\n");
>  		return -EINVAL;
>  	}
>  
> +	guard(mutex)(&iio_dev_opaque->info_exist_lock);

+ blank line, so we see at a glance that guard()() is used.

> +	if (!chan->indio_dev->info)
> +		return -ENODEV;
> +
>  	return do_iio_read_channel_label(chan->indio_dev, chan->channel, buf);
>  }

-- 
With Best Regards,
Andy Shevchenko


