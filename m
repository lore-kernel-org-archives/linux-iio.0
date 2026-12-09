Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813108;
	b=etZBep0m3RujDx5rKKO/EQFt2lXDA6+FgSKEOeALQ4nvz8EJCUkDLskvVtbAYv/lCxRI
	 z32SJpzRu7lpEJNJS8ZLE8RhGIbjnEqGQYH/3ePWclL96QErW6ZpWmvkLmLCO9uUas66Z
	 CPKuyNlm1J2kw7YlYToFsGpGrSb2SMQPczUpw3zwdtmE1Ea8/InUEsRL8GzDfTe4Fuwwz
	 CaVGKUIp9s2jxjL/b8KjTRw0Zwq9POdUSd51CtYC7yEANgiVelD16WiALdAEgk/LOX9W2
	 Kd1XD9vQDMNn5S98/4A3BB65rv6iE3Cw/JZjGoH7Bf5rBtcX/zVBpb+HQ1gKYRM0HNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813108;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Qx/PbqLg+jliKzhik0EYYfdvVcKjxoobNwRqtuswV5c=;
	b=WlJFOs2Eyc/zsksS73OcCcbwdHj+0o3aIlqHYmSrEIfVxxyk3gVh/tKFdZTSpsKDEvnL
	 2Fg5mezYFuPw7giZkShPwJ1QcNCZOUde55Q4/F0say/OUPn07VjIkYL2N/1WYK0SPH09+
	 LUvygMLv9wt38d+DGIM79LxjMADg9RKzK0IfdXW09BXhevsgMNGJ5Nyerin08td3KHN22
	 l1VJT/RQFUaWUxL2by3xwqUVx8UnCU5zhdc7RQX9Y9aGBJLNMMDww/NT9qyyKgdurSIcQ
	 1MCGhO2qZwQLua/WsPL6Eb+1zl4OYnQO+2gA7h1OXldjHUv9tI+Ndc+S1Ok4FQ+8Vdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NK8bVvLD;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C6C606A335
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 10:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C6C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NK8bVvLD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813108; x=1828349108;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Qx/PbqLg+jliKzhik0EYYfdvVcKjxoobNwRqtuswV5c=;
  b=NK8bVvLDkOM3P6MkJHdiGsiWQJvo688t/0mJBAbIoDCLc9ByAeulWqQL
   Efd4mVnd90hhK8iyMOaPl5KPkw3eerx+g08IcBZMX+mvtN7xOD6lbmThR
   8Yx81bnJr3c2IcOyVPrANLjFJl5Nnq+aXxpvfY5jZ40p2UUvAubts3N3x
   MLZ7sKmP321OI8AwH9XxUmTQrWmkijs9UFF9sJcSVnFx2jlp67JzZ2XKh
   9GHjUC2kbGFB0dLpJLShLI49r81IqWILW+qeAPG/OEjDLfzryhx5ISAVR
   YxqcSyE93+sovsEMCQpcQOoj4ijBbwNRgqyrVcyzu36mnCw2Krd8zmT3t
   A==;
X-CSE-ConnectionGUID: 8CNAMVrfSjGctxnFFTIPsw==
X-CSE-MsgGUID: uRxKukqmSqW8PsJp44FsOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5761343"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761343"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:45:07 -0800
X-CSE-ConnectionGUID: 9IR+kPjMQ4C/UHBGE8C79A==
X-CSE-MsgGUID: c5hsjPaQQ8u1ccpzEBmZEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15125791"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:45:05 -0800
Date: Wed, 9 Dec 2026 12:45:03 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: potentiometer: max5481: Use
 spi_get_device_match_data() and guard id
Message-ID: <axkxL0saJp_ReIeA@ashevche-desk.local>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
 <20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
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
In-Reply-To: <20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:45:29AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> When instantiated purely via firmware nodes (such as ACPI PRP0001)
> without matching spi_device_id, spi_get_device_id() may return NULL,
> leading to a NULL pointer dereference when accessing id->driver_data or
> id->name.
> 
> Use spi_get_device_match_data() to look up the variant configuration
> and fall back to dev_name(&spi->dev) if id is NULL.

...

> -	data->cfg = device_get_match_data(&spi->dev);
> +	data->cfg = spi_get_device_match_data(spi);
>  	if (!data->cfg)
> -		data->cfg = &max5481_cfg[id->driver_data];
> +		return -EINVAL;

-ENODATA.

...

> -	indio_dev->name = id->name;
> +	indio_dev->name = id ? id->name : dev_name(&spi->dev);

Nope, this should come from chip_info. We mustn't use device name for it.

-- 
With Best Regards,
Andy Shevchenko


