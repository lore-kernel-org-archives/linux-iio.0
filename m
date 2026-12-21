Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884158;
	b=m7yWk753hC5K0CPH4fqE1WweVNTegjv+N3/qj2o9X1cmni/Trf7P3+Z7AC2PtOVZBskU
	 HVNRiBruKKgCNsNK1RC5iKf3D4HLaJOExtqaQ7mJw5/WtkjM3P4mMDvrauQJBJ+xHHP5L
	 sL1LJqF/hbCYj0ErfgvNco48IImF3c/rQeLGfSDMuCHJx4F8/zK7oXqpQqLDmEw08pClQ
	 fXLIePzoNC0wh4rmBfLYjFVpVFn7zt//UT8ZWgNgIl2WHtLIpEPessluQNl69OwJbfZa2
	 +d/a7sEGpHN0/S6hr/lIRzAuUpDmv2Mji3CabMk1a5fPWTnlKXaPlYdHfkNpj+pme9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=eoFsNg1Js7gOg/TpwoIVmjWKZI6zlV7T5uuqfyCw5xI=;
	b=QVeT1M9HGn3DLiAxw860SJC185cOdGulw05BB3vyteINBMx4n1/BX50GP6etHawHiexD
	 LLPYYEuZuf/OLuOd0K1cTma5lg+ItVPrYZfO+jGQwJZNlOaMiCF/L9/Clwk1I6t3IpuIF
	 CqfuS83mY3sxI9jasBuM/VJbiWboomjlZPqbsFiOnfu7JG88y1XNbG6WxTXKqvjBjvPRs
	 1j2rooyEKthDhQiPBmdKNo5PgwspuueXTrgMbuM+KqGFfq5Vczb8V1qRakVSJiW4u4g6H
	 X4OieTYnawrVFjdPKh3MPFJ/RgPdEtGpOjKqlOLygYLgnqmzJ5dfs3nU1rb5uHGqvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYzWA93B;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF24C606A337;
	Mon, 21 Dec 2026 20:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF24C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYzWA93B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797884158; x=1829420158;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eoFsNg1Js7gOg/TpwoIVmjWKZI6zlV7T5uuqfyCw5xI=;
  b=AYzWA93BvBNLfz53l3dndE128+OUka0i3q0fAQOc7bSO94qmEZljPUOy
   5eWb8DYwQF/CxbGJS6o132fKrhS91R59ifv+SoL6GTiVBeuO+FsAjf8bm
   omjhxXUrfUtgSKerw4gE02zdjdCR+ept/fqUBSPBMVDjBDeo72ZGNmJ9A
   qsDRv7wRWHIPDqOPjglZIFFod0bk7hlRBAaLteArzvccgMFGqq/9y1St+
   VHkMlM+l1lIWlNQOvE9UfBq814Qj0C3ZzzsE1/e3Vw9GkvC+08VYmxsDF
   q/+jOZ4oV9rgukzHZnfqJKkHOVbZSI9uGjiZ7s0gZ5gQEnxzzqDcnAweh
   w==;
X-CSE-ConnectionGUID: QOXyF78oSxaYtG0kKvPrtw==
X-CSE-MsgGUID: wHpyTvQvR2KQI/CPhc7Z8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6986163"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6986163"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:15:57 -0800
X-CSE-ConnectionGUID: slP353tBTaGxFCizZRtZnQ==
X-CSE-MsgGUID: iXpN9TPyTYq4NbnMTAcMCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18758855"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:15:55 -0800
Date: Mon, 21 Dec 2026 22:15:52 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Paul Cercueil <paul@crapouillou.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-mips@vger.kernel.org,
	linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ingenic: request IRQ with IRQF_NO_AUTOEN after
 setup
Message-ID: <aymI-KSc8jv_gKx5@ashevche-desk.local>
References: <20261221161034.557248-1-0xbeac@gmail.com>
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
In-Reply-To: <20261221161034.557248-1-0xbeac@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 12:10:34AM +0800, Yuansheng Yang wrote:
> ingenic_adc_probe() calls devm_request_irq() before mapping MMIO
> registers, putting the hardware in a passive state, or enabling the
> IIO buffer. If an interrupt arrives during probe before
> devm_platform_ioremap_resource(), ingenic_adc_irq() accesses an
> unmapped adc->base; if it fires before buffer enable, it dereferences
> a NULL iio_dev->active_scan_mask:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   ingenic_adc_irq
>   __handle_irq_event_percpu
> 
> Save the IRQ number in struct ingenic_adc, request it with
> IRQF_NO_AUTOEN after hardware initialization and IIO device setup, and
> enable/disable it in ingenic_adc_buffer_enable() and
> ingenic_adc_buffer_disable().

...

> +	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
> +			       dev_name(dev), iio_dev);
> +	if (ret < 0) {

> +		dev_err(dev, "Failed to request irq: %d\n", ret);
> +		return ret;
> +	}

We don't need the dup message. Also the ' < 0' part is redundant.

	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
			       dev_name(dev), iio_dev);
	if (ret)
		return ret;

-- 
With Best Regards,
Andy Shevchenko


