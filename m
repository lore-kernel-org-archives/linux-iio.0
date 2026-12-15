Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331765;
	b=hLYx3rS85xu1jq+NU321JrpSKxaZGWwfUk1byDn0AbAz4MxBzhWaXBBB4zw8ZaTMAvu5
	 oMTsWSY21Pwe35mqVVRHnGkDQtVz6ENAOyeVeW8fnzQHf5az9RZZ9eYIVK2+xzvSK3xKY
	 kqMnom8aVWiJHiK8J4yOB/Yeb2eOJg+dCTriFC5TQ3n2K43J/MfO+J7VxAuY/h7wwfJrr
	 PAlsLMaN0Mf+WqRqD7RGdP2ROcAn9M+PZ5yVJT6hCB7bHLJIVyKXBckvVoZNlJ43qUNJL
	 cTk6ejNntPm9rEF2OCcTm90WkGOe9xDjy6mEV0qk0tKhSgkyFVy4I8PkI2HHWe9AvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=568te08WmPsGHLs/tVvFP01O7iiTLN3FuVzL6p182qs=;
	b=dCE00/f+ohNudcdUMsm9qGRtQQpUuJ9h3G6NR2SBXe+TeLxQyCajNwf0AzY89xPI5KvP
	 xywtNFpylie2Luf5RlN0SmUZgIgoTmDTckqJf6hfQs4WYPelPI1WOOUOODVC4E4W3KbO1
	 xSUmLn05I8rbMFHsyCq9xtJ2MOgWKSKG8yXiGCKaYm2BSB1JCupqH1ogOjIsAIS8MMGc0
	 QUrq+3yA7/GtjRyofQdBtXVbFj9ELabbmUW0oHLJ4ZBzIwYAVWIGOsEDzsbnPgxDDDvrK
	 5hv4K87djYLuDRYenlYt8nfl3sbecePEaIwGTBYfPn37Ga10kCKA3lg++UGkiI34rIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q0g6IO3K;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB37606A31D;
	Tue, 15 Dec 2026 10:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q0g6IO3K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797331765; x=1828867765;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=568te08WmPsGHLs/tVvFP01O7iiTLN3FuVzL6p182qs=;
  b=Q0g6IO3KOI6JjuYXystPyBxqeRD+HM8ZS6tJTa4ey16GpjWAvnBDXW+a
   KF7iF4yQTEUfo6qtpBQkYpbuZR4XgDRkH7rKolJ+9kEMhGGYEF7fkOMst
   61ZKDX4gxaOr3JLVimi+Ay2qEO9WRT+x1Ye0R0foKQWTMTIej8R/8OB9s
   TXfrOEhd/Lv4cEhI/QG2Afh3M12432WyF9/s+BbTziyznp7LtB9zZpzsw
   pVSbtVQcjfsoKIShmfZlXDl0O8hvdSO4UtsOxamuBJBfV6ZiKNgbCGwhU
   aIHyC1Gm0e/cG6Kg99xHRFq2RDsNyWpL/mzdFQPZECFfzbqYAYTCGeaDm
   w==;
X-CSE-ConnectionGUID: jZfOjLAkRd+QpJW29vhTQg==
X-CSE-MsgGUID: d667qMnFRX+E97Y2Tb16Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6403802"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6403802"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:49:24 -0800
X-CSE-ConnectionGUID: FQT0Adq9Rre198GERQHNIg==
X-CSE-MsgGUID: Hj1q7zS4RaeTq1qBanGNsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16775081"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:49:22 -0800
Date: Tue, 15 Dec 2026 12:49:19 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ashmit Kumar <work.ashmitkumar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>, Mark Brown <broonie@kernel.org>,
	linux@analog.com, linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 stack buffers in SPI transfers
Message-ID: <ayEbL7YFWf-7Ui_B@ashevche-desk.local>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261214210039.6309-1-work.ashmitkumar@gmail.com>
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
In-Reply-To: <20261214210039.6309-1-work.ashmitkumar@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 09:00:39PM +0000, Ashmit Kumar wrote:
> In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
> buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> controllers may perform DMA directly on spi_write() buffers, passing stack
> memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
> when CONFIG_VMAP_STACK is enabled.
> 
> Add a per-device struct adt7316_spi_state allocated via devm_kzalloc()
> with IIO_DMA_MINALIGN-aligned tx_buf and rx_buf buffers, protect buffer
> accesses with a per-device mutex (devm_mutex_init() and guard(mutex)), and
> use spi_write() and spi_sync_transfer() instead of spi_write_then_read()
> to avoid global lock contention.

> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>

I believe I suggested the idea for only one part of this change. It seems to me
that you need to split it to two or more logically isolated (to some extent)
pieces.

> ---
> Changes in v2:
> - Replace spi_write_then_read() with per-device DMA-aligned tx_buf and
>   rx_buf (IIO_DMA_MINALIGN) in a new struct adt7316_spi_state allocated via
>   devm_kzalloc(), using spi_write() and spi_sync_transfer() instead.
> - Add a per-device mutex (devm_mutex_init() and guard(mutex)) to serialize
>   access to the shared transfer buffers.
> - Add Suggested-by tag for Andy Shevchenko.

...

> +#include <linux/cleanup.h>
>  #include <linux/device.h>
> +#include <linux/iio/iio.h>

> +#include <linux/interrupt.h>
>  #include <linux/kernel.h>
>  #include <linux/module.h>
> -#include <linux/interrupt.h>

This is unrelated to the change. If you want to follow IWYU it has to be
separate patch(es).

> +#include <linux/mutex.h>
>  #include <linux/spi/spi.h>
> +#include <linux/string.h>

...

> +struct adt7316_spi_state {
> +	struct spi_device *spi;
> +	struct mutex lock; /* serialize SPI transfer buffer access */
> +	/*
> +	 * DMA (thus cache coherency maintenance) requires the
> +	 * transfer buffers to live in their own cache lines.
> +	 */
> +	u8 tx_buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
> +	u8 rx_buf[ADT7316_REG_MAX_ADDR] __aligned(IIO_DMA_MINALIGN);

Why do you need an alignment for the second part?

> +};

...

> +	st = devm_kzalloc(&spi_dev->dev, sizeof(*st), GFP_KERNEL);
> +	if (!st)
> +		return -ENOMEM;
> +
> +	st->spi = spi_dev;

+ blank line.

> +	ret = devm_mutex_init(&spi_dev->dev, &st->lock);
> +	if (ret)
> +		return ret;

-- 
With Best Regards,
Andy Shevchenko


