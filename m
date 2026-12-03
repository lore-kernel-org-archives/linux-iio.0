Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316854;
	b=WxrWXWyBiogkiPFh9et2qcsP5Pjkh0dqfsqcBviz+U5E3IDZKVUjWDMP2eJL8xEiSArY
	 zP7NvIk2+2Cz+8QM6h9TWQoypyvU+AbCgUpYSVwcjLcoy+rBGQIz8pKegiZa+ogHh1+qq
	 RUDXQcNp2VhO8mWowTCropy+4FFSV6ciZvOxs1+9roWIh5B83GKUmf3cAKzCXOdSDxTvs
	 uhF1Vq9kgMUcQ1OgCbi0736ioAkuBefgiigqbQotPNTaOnJeRqgUZXWvcWOJrGyXmSYbM
	 JA66+oDErDFA55DusPLh/NOm4b8dkw0QAyh2tKoGRfenQmoaYM8WYndzL5iD7BjjChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Wlcf+tlY2/A7X22h7Itb3QSJUgrGZ/+b+3h1Gz/Y1+Y=;
	b=qpZPTCObzJVqYomSltdUc5hpoAyHijJyVUFD7agQzvm6YMlS2WwzwabX1XzNKh+ONsBi
	 s2+aGjrTB+PZS1drDRRLHE7Rjkz36KF9b8VkGyVixBTLjbwDNYseqscuXNNqdSm8C5VyP
	 X2G9JByq+zEPQ1OabnN1feXjBnkej82UD8Gb2pgGG2WlE2aGPlAi2scawzdpmHmDw21oz
	 GYc7jvCcDCbKt6iDeqRxiTk/iPDBvKm4a1NWJUfD9bcZn99aLrTk5y5X7AmdiINLZXBKq
	 s3lz3As+Nr8rMkIJezQ6sSTAOa/sD4KTSaM5xW7Q6HRRamhUh8msKBZvnxdKyg4zKaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Us6P7l7f;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836A5606A32F
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Us6P7l7f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796316854; x=1827852854;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Wlcf+tlY2/A7X22h7Itb3QSJUgrGZ/+b+3h1Gz/Y1+Y=;
  b=Us6P7l7fJiw97Cl1k5vFCLh/z/Wg/g0t5Qn4bwGsbpL7+fOuWcANvPy3
   +O4oREdJElM4j5hMpvuBc4yWu7jUJAEsZAstvEqOlWl3imF59oH5hHVSV
   TABFyRPy3TIdkttsTchNrFpyEjNHd67DjgnmcMbNLx4g4pYNsUcTD3zFu
   jtlJR0nKVx/Me4nvuLJSC+DGn/qyxRC0BGDpWgabUj9aCTrgrZ5owg3nw
   370aXM9i71dv9Ng0hXfDerIO/dYELpMrdTcJ1G6I6LLyVuEJyiNxoZYF8
   jjdY90a9lxiXF1Adjg1FI8sakhRUaQUX+dX0XIjDK/URqIoZqiNOI+VrG
   g==;
X-CSE-ConnectionGUID: kgS3TFtLSHOAEE8x2kCE7g==
X-CSE-MsgGUID: is1ewra/RDyfb1u/PbCmFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5257822"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5257822"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:54:13 -0800
X-CSE-ConnectionGUID: do8flm6qSGOfWsZNi6VkNw==
X-CSE-MsgGUID: Fa9+jc34S1eCIRmp0fIAwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14246398"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:54:09 -0800
Date: Thu, 3 Dec 2026 18:54:06 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rupesh Majhi <zoone.rupert@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>, linux@analog.com,
	linux-iio@vger.kernel.org, crofts@kernel.org
Subject: Re: [PATCH v2 1/6] iio: core: add iio_debugfs_reg_access_regmap()
Message-ID: <axGerljlChGmc5J9@ashevche-desk.local>
References: <20261128184025.87548-1-zoone.rupert@gmail.com>
 <20261128184025.87548-2-zoone.rupert@gmail.com>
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
In-Reply-To: <20261128184025.87548-2-zoone.rupert@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Nov 28, 2026 at 08:40:20PM +0200, Rupesh Majhi wrote:
> More than 25 drivers implement debugfs_reg_access with only a

.debugfs_reg_access() ? (Is it callback? Then use the suggested form.)

> regmap_read() or regmap_write() on the regmap of the parent device.
> Add a helper that looks that regmap up with dev_get_regmap(), so these
> drivers can drop their own copy.
> 
> Without CONFIG_DEBUG_FS the helper is defined as NULL, like
> adis_debugfs_reg_access, so drivers can use it without ifdefs.

Looks much better now!

...

> +/**
> + * iio_debugfs_reg_access_regmap() - debugfs register access through regmap
> + * @indio_dev: IIO device
> + * @reg: register address
> + * @writeval: value to write when @readval is NULL
> + * @readval: where to store the value read, or NULL for a write
> + *
> + * For &iio_info.debugfs_reg_access when the parent device has one regmap.
> + *
> + * Returns: 0 on success, -ENODEV if the parent has no regmap, or the error
> + * from regmap.
> + */
> +int iio_debugfs_reg_access_regmap(struct iio_dev *indio_dev, unsigned int reg,
> +				  unsigned int writeval, unsigned int *readval)
> +{
> +	struct regmap *map = dev_get_regmap(indio_dev->dev.parent, NULL);
> +
> +	if (!map)
> +		return -ENODEV;
> +
> +	if (readval)
> +		return regmap_read(map, reg, readval);
> +
> +	return regmap_write(map, reg, writeval);
> +}
> +EXPORT_SYMBOL_GPL(iio_debugfs_reg_access_regmap);

...

> +++ b/include/linux/iio/iio.h

>  #if defined(CONFIG_DEBUG_FS)
>  struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev);
> +int iio_debugfs_reg_access_regmap(struct iio_dev *indio_dev, unsigned int reg,
> +				  unsigned int writeval, unsigned int *readval);

It's located in a wrong place. This whole ifdeffery is for a single call.
If you move a comment inside the ifdeffery it might still work. Check the
kernel-doc rendering.

Also I would name it in a way, similar to the above
iio_access_debugfs_regmap_reg().

>  #else
>  static inline struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev)
>  {
>  	return NULL;
>  }
> +
> +#define iio_debugfs_reg_access_regmap NULL
>  #endif

-- 
With Best Regards,
Andy Shevchenko


