Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341258;
	b=R0xez/x7FlH21w9jvt7GxenktebP1u+Ash+Zq+sEfXuj1T2HXin8KTLNaD/o8Ese0rR6
	 s9EZs7yTFvDjfBBXl824wRMnJmp+eUClQrLr1Z2XhWfKKOUBNOlMvKIRfieEDThsv/GVM
	 blrCBy/BCP68LXSQHWK6eemqBY1moJo1bFuNpejaF7DUOQ89Rv2SoiHI2YJBl59r4BbEb
	 HB9VgPbBj4k5UDzlCJKhIqK/ffOTNQabHqG3xRwxRku9AVHB/gVksAzMCgQd9WI5HixW6
	 Vop+Noal5Y62pYj4TsnGtq74IFfpHWKDxmwW/cMxnFxJG+X3b1Fd8a2x1hR62y0nZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341258;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=AG7jPD4L1RW08Zv3UeHtzFxd7hEVgkDaC5IsXsCscRs=;
	b=JKJAmj+AjRseIlj6BC73cvjwtmtSEKxZ9X0bsjD8hrC5k8tN0O26I70zQ37ob36Pibzl
	 jVX+zPeKI4j8Cdb8geEYh+4Im+O9nam5bVBtu78uIDKxHLGBnMmZ0CWt6DFL+sYCfetsM
	 0Fw7BravbCmmXMOouY/O4dJqoxCmXApJnvmZBnLjpMl6JqugXfQkk3d0PXDGEJOBT0TNl
	 wz8VSQUIediQxBF5iNNJ1g37hGVC1U7f2oxEJOIlaDdYnXXSEQFGxm1NKFPvFDqe4QUUC
	 lghpnd1H134NdY0YeDS8s8VeNig0iTqIxE3NTNBnDQnM0yxBt8BhL60h5EwbqQ4QPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cXyaECtE;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D86D606A31D;
	Tue, 15 Dec 2026 13:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D86D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cXyaECtE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341259; x=1828877259;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LpKeVP+y6exMd4xBCcnoG9+zAiTjKFA3LECRlXhnPsI=;
  b=cXyaECtEEvNs+mUMvzPr+/Q7bRQ44/rsXPT7AcTcg1r7B0CJYMG10EHn
   1Hk5i3io43VGNki/sgVfm268Gx9F+ExPPU0IpxWHBvEHobguiKTP8OW4J
   srIbGaLxK633dES8sDh43KebBAdQoUxEGmhOgJ8ukG1fo/W6wt0KZrw7X
   cTiLFL9nRk5kVlAU0AhX0YNz0tqFZNqc8I2xOr6DBBEBAL8H/ak0X86Hm
   J7bistwhlVK296PDtwazRQWAaQf3m6ucozJXBM0p+h4ry0GmUXkP988ok
   CfxsuqMFJUGp+Hib14UxB6dg/cQVOp1/R/H6THsmagvAHoBDwSNI8BWxX
   A==;
X-CSE-ConnectionGUID: b4Xyk0g8RkWlwHTm6ROB/g==
X-CSE-MsgGUID: a3bsk3UPTrO/zyVa/59wmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="654695"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="654695"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:27:38 -0800
X-CSE-ConnectionGUID: UTMq76DpTSi9CmiZ4UmMKQ==
X-CSE-MsgGUID: BglaUalpTQ+ehxyHOdoi+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16915136"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:27:35 -0800
Date: Tue, 15 Dec 2026 15:27:32 +0200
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
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
Message-ID: <ayFARL0flO3H7UMH@ashevche-desk.local>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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
In-Reply-To: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> adt7316-spi.c and removes the remaining spi_write_then_read() call in
> favor of a per-device DMA-safe buffer.
> 
> Changes in v3:
> - Split the change into two logically isolated patches:
>   1. Fix DMA-unsafe stack buffers in spi_write() using a per-device
>      struct adt7316_spi_state with devm_kzalloc(), IIO_DMA_MINALIGN,
>      and a per-device mutex (keeping Suggested-by: Andy Shevchenko on
>      this patch).
>   2. Replace the remaining spi_write_then_read() call with
>      spi_sync_transfer() and explain why rx_buf is cacheline-aligned.
> - Drop the unrelated #include <linux/interrupt.h> reordering.
> - Add the missing blank line after st->spi = spi_dev in probe.

You ignored at least one of my comments. There is nothing in the above
changelog about that. What's going on?

P.S. I suggest you to limit use of AI.

-- 
With Best Regards,
Andy Shevchenko


