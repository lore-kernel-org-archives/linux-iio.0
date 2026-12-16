Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384322;
	b=I2L5ykJdEIL9Bxb9KHtHWvB0ldz8/FNYi7mMaplxdiEuTnjPe0wWG8nnPXLK/JwSMJTS
	 ex+h+0e+xBv25wQ8Y3zRVSRSNvev1VhXJQmdqXCmgv8sJ+CzvnKfxztkCZJy1FmWbudwZ
	 uIXICOxbyc2LK7Px4wO5QMbh1D77fqWIxrrbWnFyTYd4i86KWeaS6wNKyRNhkBe9W+o4y
	 QnhomZkNZqI/HkEarwafSJcfYCrbAfAjeEcTJUI1rM7LBDxvAhUYdSE/+pdKnnbqxEw41
	 C26DVxvYamj8YMz3sXS5z6lM5VZ5ErIDc7fJgAgy+POdGi1hufe9YRPVMtfHGFMkIkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=kZuhBuqyarjczkQ+DI4PzXYgBIO6z6xYQKjY0ixmr/k=;
	b=dNqDej/HqA6MczJvYZQRY6t5cAc58iyeFXKMVkiGwW19bJSXrIa1mOKsb92TuITtCHe+
	 pSITzeCB35x9aFFMid0U7RIak83vrhSDJZWuBR9MXNGIjOczw7qTfVuAjJNCT5R+8pTWC
	 sVINp72AY8IHOzOvWIwCfM0V+nFv4+Cp+4u2ifICl3HQ/ZycnDn3srA5JmcFG5TZbKEMe
	 fjoSN1w+aOVE4RrrhLYUpSTgF6HaBG6/KT87SAF+rHFZn67DIGKTmRTmBbQTMxQ33UW1a
	 ZBnCpnG39JGwXwZGQeQquct/bkydDI5DBkgDjNwtUEawbfKXV3ZIoigPUlN55O/5z2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAm2smRS;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148A5606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 01:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAm2smRS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797384320; x=1828920320;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rKrqgVLCwQOsbJNPti9qShDbufz58LuJvDK69fkkfXk=;
  b=cAm2smRSi1KMR4qKztpWAP86n7A49s7uWjshsvUHQi+4j/zHeKaHWISP
   L2yPizvStji+EgixkXX61TJZZj8HZQ8MXKPhpOcfrZ9Xy8xlzH7YgLraH
   I8Tl0KG0voU+QsPwdcxSq/bUVX5nrElLxvJbKjbIMz+3KNpSjjKJemYzV
   A826l+RyDNybkvJ3FDeqNA1k2hsz+GhrQf6au41LblPOxM2qKkTZvGiBA
   FKwa2fi3G6c9fJq+7vHHDcKlrIUSzMPfs9T2Kh+6x9eEHS+y4MO2RMoaH
   yt2DN1Dty2QGQT154ePcBIiSZv5RgNKBt2ENsMiPxRg1rNGBPzaBusPXm
   w==;
X-CSE-ConnectionGUID: 97zKGFUYSmW9IewQSNbSCg==
X-CSE-MsgGUID: wUW4KfVGRBuoxZtPzmRcmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="146956"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="146956"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:25:19 -0800
X-CSE-ConnectionGUID: iVoFkohMQ4mDo51XL2rlaw==
X-CSE-MsgGUID: QZPbbelvTVyaeDSEzMAZQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17020354"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:25:17 -0800
Date: Wed, 16 Dec 2026 03:25:15 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH RFC 1/4] iio: core: add mount matrix helpers
Message-ID: <ayHoe5XV6sFd3xJq@ashevche-desk.local>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
 <20261216-rfc-iio-core-mount-matrix-v1-1-6401b319bd8e@linux.dev>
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
In-Reply-To: <20261216-rfc-iio-core-mount-matrix-v1-1-6401b319bd8e@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 04:14:07AM +0600, Siratul Islam wrote:
> - Add helpers to core for mount matrix registration
>   so that drivers don't have to reinvent the same process everytime.
> - Add struct iio_mount_matrix* to iio_dev_opaque and allocate it for
>   the drivers internally, only when needed.

...

> +/**
> + * iio_register_mount_matrix_from_fw() - register firmware provided mount matrix
> + *
> + * @dev:		device the mounting matrix is read from
> + * @indio_dev:		IIO device to associate the mount matrix with
> + * @acpi_method:	ACPI method name

 * @acpi_method:	(Optional) ACPI method name

> + * Fall back to iio_read_mount_matrix() if @acpi_method is NULL
> + * or it fails to provide the matrix.

This should be rephrased as this API should be agnostic, so for Device Tree
case it's not a fallback.

> + * Returns: 0 if success, or a negative error code on failure.
> + */
> +int iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev,
> +				      char *acpi_method)
> +{
> +	struct iio_dev_opaque *dev_opaque = to_iio_dev_opaque(indio_dev);
> +	struct iio_mount_matrix *matrix;
> +	int ret;
> +
> +	if (dev_opaque->mount_matrix)
> +		return -EEXIST;
> +
> +	matrix = kzalloc_obj(*matrix);
> +	if (!matrix)
> +		return -ENOMEM;

> +	if (!acpi_method || !iio_read_acpi_mount_matrix(dev, matrix, acpi_method)) {

NULL-check is embedded in the guts of acpi_get_handle(), so no need to do it
here.

	if (!iio_read_acpi_mount_matrix(dev, matrix, acpi_method)) {

> +		ret = iio_read_mount_matrix(dev, matrix);
> +		if (ret) {
> +			kfree(matrix);
> +			return ret;
> +		}
> +	}
> +
> +	dev_opaque->mount_matrix = matrix;
> +
> +	return 0;
> +}

...

> +EXPORT_SYMBOL_GPL(iio_register_mount_matrix_from_fw);

Is it namespaced? Perhaps it should, if not.

-- 
With Best Regards,
Andy Shevchenko


