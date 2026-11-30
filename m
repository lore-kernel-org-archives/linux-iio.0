Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038417;
	b=UpszDxIvXIdjbjE5iPlD8iyT8ArLkTducogi4gxPxyd2IujYsrZumCYrtC/dIASG5hFT
	 P8w7AHAdMnRG5zgRsqBURx7SZD8PFKA7cU+wUmx1gM8wL+lIpAVYGSXdUFBLsu4WJR10N
	 j0EXlWEA/tFXkJ+YetzTSJzczWIJDE113WybSoyfYv+12Fwy+56Oc0CAbQQwrvY+0NLSf
	 rC8NHLLZSJ8UYFmo9S6bILMupg8DHq+Nfg93gBiJ/PSbnZqAiTPOsqc09i5SMMmR7qkEC
	 FaAfLQ4/e/0OG1CZUChVkeB31+IaZ5FlzVKFMLKgXMDRKXJrNP1dVJoxjuRHBfe0XIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=IX9iQho3ljQbWTJqvbApfm3ODrObt7DSyvUznZJjc5Y=;
	b=TwP7XQXkF/2oeJGKy0Rf1sYj6GGIv72iUXkrpCJOKWYieTw3vK29p0w9PJfaarOKbQRN
	 VN1sJ9qW4tGdqROOaxkJ7vk6yg3G2e4wgMRM0rgsORVFzQyLSFHDotIXxmB735bh2k3Be
	 nr6GW0pCaIkN/ZJ1A6LB/gBYO6fGzojnAJtcDp/hAsuIXSlam+uxYEPTDN9YmFOqGz7iQ
	 JJT7ksodeiKZQifdUWd6/cA0MKLbP8HemQ9gvP1mBZ/osfKHYlBDf6JXU9nNy2Dev4tHR
	 Xxj4INmWJP8UQRr7NmYHioQ2sNfMuDEvXR9vC1/nTFWjlD5u54XNIbd9mZgtYIY67TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncqsOm3b;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9D0606A31C;
	Mon, 30 Nov 2026 11:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9D0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncqsOm3b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038417; x=1827574417;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IX9iQho3ljQbWTJqvbApfm3ODrObt7DSyvUznZJjc5Y=;
  b=ncqsOm3b/UjsiSAZiJv4Cev/1A6Y5hxaCp1rb/x+upUoaylnHf+BiPU3
   G/xk77jm3KK1usGXh1McqYbpIJMoe0oN3y7fTtgasmpAIKVYmpm1mwAp1
   J5tB+WEViK8tf5E9DHzVq39bajjeF57AcOMBLG0dzs3Rmlch/NT87/Abn
   mJ12jc/3XV9lq4LGTiF6p7+Y6YA4kZAlT+kwCwQHbf8Lyyd3Yn8iknTc/
   Q/8ycKC1wY6NzzHwwT8tdHFAO3Z5E6wV0QJnrCW2gBUnKh1BgnxKXTaM0
   mNqmGCZzdLe1sFUgG6kW7lCQGbKDdHwM4T79bT4XvumIfN1bk8XpzmNcu
   w==;
X-CSE-ConnectionGUID: PD4ctSS+ReaYsUm8puwa+w==
X-CSE-MsgGUID: 0v37CVCFRP2hZQDYKopDDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4960936"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4960936"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:33:36 -0800
X-CSE-ConnectionGUID: boyD4rL/TK+HKfgLZtpjfg==
X-CSE-MsgGUID: mQUk0YrGTwu3w7r4mQSceA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13287534"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:33:34 -0800
Date: Mon, 30 Nov 2026 13:33:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: development@redaril.me
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 1/2] drivers: core: platform: Add
 platform_get_match_data() helper
Message-ID: <aw1fC8hOnCISCeLX@ashevche-desk.local>
References: <20261128-iio_rescale_platform_ids-v2-0-4c35f16c4f77@redaril.me>
 <20261128-iio_rescale_platform_ids-v2-1-4c35f16c4f77@redaril.me>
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
In-Reply-To: <20261128-iio_rescale_platform_ids-v2-1-4c35f16c4f77@redaril.me>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Nov 28, 2026 at 12:22:09AM +0100, Fabio Forni via B4 Relay wrote:
> 
> device_get_match_data() retrieves driver data through the device's
> fwnode. However, software nodes don't implement
> fwnode->device_get_match_data(), so for a platform device that is
> dynamically instantiated, device_get_match_data() is of no use.
> platform_get_device_id() can be used instead, but this doesn't make the
> driver code abstract enough.
> 
> Add the platform_get_match_data() helper, so that driver data can be
> retrieved from platform_device's fwnode *or* device_id as a fallback.

> +/**
> + * platform_get_match_data - get match data from fwnode or device ID
> + * @pdev: platform device to get data of
> + *
> + * Get match data from fwnode if available, otherwise get match data
> + * from pdev's platform_device_id->driver_data. driver_data is
> + * cast into a void* pointer.
> + *
> + * Return: -ENODATA if no match data is available.

And otherwise?

> + */
> +const void *platform_get_match_data(const struct platform_device *pdev)
> +{
> +	const struct platform_device_id *id;

	struct device *dev = &pdev->dev;

> +	const void *ret;
> +
> +	ret = device_get_match_data(&pdev->dev);

	ret = device_get_match_data(dev);

> +	if (ret)
> +		return ret;
> +
> +	id = platform_get_device_id(pdev);
> +	if (id && id->driver_data)
> +		return (const void *)id->driver_data;
> +
> +	return ERR_PTR(dev_err_probe(&pdev->dev, -ENODATA,
> +				     "no match data available"));

	return ERR_PTR(dev_err_probe(dev, -ENODATA, "no match data available"));

> +}

-- 
With Best Regards,
Andy Shevchenko


