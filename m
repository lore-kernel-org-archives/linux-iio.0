Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377843;
	b=qKaKJDCvlfaH7E+NUmGPqMSObjXWnCTvsG2Io7E/rRaqNSRRfLC5F7GZ8gDFdVdSeba6
	 Brduy0ygfb9tJJvHskR2cE9TQr5M6kgCTqQyQlmfMLxpiZ06jRkssrxPIWbKXsxidYQhO
	 tfe5eaQKE350zmCYL23wT7IY5R4pHl4opPnbOcVziRR9UhTYrljlEaTZgG954M5nOpdnC
	 AMQo5x6pQmisPUW9lRwowX5Lud4M+/pbEKDDUPIsPI2QXIh/B2xsoY50wG2w0bUIE9NhZ
	 J+oNfLBXkXNFvkhGQzXX+pvXKA9vWyfX66VgqE0+cdeSNSjxWl1kaIiSZ0dCx3d6ucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=qt3aoacxCXsNB+MkSvVlXNAK2HPHr6e/jc9tcx+lsU4=;
	b=bLF0E9VJsUh6pZzkwUVlnKy22MfXUXYoToe8vgXD4g7R1GVjuw/vr7KSBpe/liqZncxM
	 p8tHsQefI+ad3KDyFNxBBJi20SMfug0uo3W7Ab38svM13m/QYXXZNmZlOn1g8whPxKcA4
	 Iv0qbBItpz0vETfrxdZw/d/QbtjnI7wGsRDdD/22wRRBgiLwt9Ve6TdnKrqWVN0+MClJw
	 sLlBQB2mwwSWQ8R+ahqoMCDIgjR6coOcRWuxMio4+qegeoDEInEA5ArmKfbvn8hFB0Bfv
	 S55L7+tzWEyYbwfIWyUFEqsYK3eSO30bZV+7xUFjZyiSdqfaBa1NVrykrIbgqUZlUhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YN5wA4oN;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0080E606A32E;
	Tue, 15 Dec 2026 23:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0080E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YN5wA4oN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797377842; x=1828913842;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=qt3aoacxCXsNB+MkSvVlXNAK2HPHr6e/jc9tcx+lsU4=;
  b=YN5wA4oNq+GR/jj7gDkBSJy83ULU/C7FDc4dZmyOuWPwqBLCidPq9piU
   4lfrUJD3c9yYzbU+nfgvDDCpapafxtrZblvS3mZb6tPxDP9h9+rIaqKTY
   MotE/1srXQXyk1hKatgDFtEXiQXMo8Le0KRdfhCdpPDYdYnNyguJhm3N8
   frNv1XfMTWMKBV7/0kHNObkdCxIGGVNfRlyZ/UIVy5Y0r1RYgtD1p0UJn
   wXD3gLGTrS1z0XD4kY19a4cZIvV5QzHqc0nO7lN/256+EcIryMHcW8Vez
   0fjDhSRL/BVv/Amv/ASYMoZjKZ8OmQ6b6UgR2Bnn8RUxXAcn2mIVWZfgf
   A==;
X-CSE-ConnectionGUID: IwRs4fojSn6CMGzBPuH7Dw==
X-CSE-MsgGUID: hzdbeoO7RrmiGzh9EBQ8sA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6452143"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6452143"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:37:21 -0800
X-CSE-ConnectionGUID: cG4Hz7CXQ3mK58UFBL4YgQ==
X-CSE-MsgGUID: tF+1QKBGQ2ytK+YoWP5VrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17838515"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:37:18 -0800
Date: Wed, 16 Dec 2026 01:37:16 +0200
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
Message-ID: <ayHPLEhiuwPidxwR@ashevche-desk.local>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
 <ayFCjVtUqUwAv2_a@ashevche-desk.local>
 <CAPDQrT_EOyO1YrhV__qQs8Ht0dQBJO+UASe=GRFQeuxNrWX7cA@mail.gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPDQrT_EOyO1YrhV__qQs8Ht0dQBJO+UASe=GRFQeuxNrWX7cA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 07:26:29PM +0530, Ashmit Kumar wrote:
> 
> I checked adt7316-i2c.c, adt7316-spi.c, and all chip->bus callers in
> adt7316.c:
> 
> - adt7316.c only uses single-byte bus.read and bus.write (multi_read
>   and multi_write are never called).
> - I2C uses standard 8-bit reg / 8-bit val SMBus transfers, so
>   regmap_init_i2c() fits cleanly.
> - SPI doesn't fit standard regmap_init_spi() directly because writes
>   prefix 0x90 ([0x90, reg, val]) and reads do a separate [0x90, reg]
>   write before [0x91] + read (plus the 3x probe writes to switch from
>   I2C to SPI mode). So SPI would need a custom regmap_bus with
>   reg_read/reg_write callbacks and a DMA-safe buffer, though regmap's
>   own lock would still replace the mutex and struct adt7316_bus.
> 
> Would you prefer I fix the stack-DMA bug first in v4 and then send
> regmap conversion as a follow-up, or replace this series with a regmap
> conversion?

Since it's a driver in staging, I would prefer conversion first.
Drivers in staging are not obliged to work properly all the way
back to stable kernels, so the fix will naturally come with regmap
conversion I believe.

> On Tue, Dec 15, 2026 at 7:07 PM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> > On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > > favor of a per-device DMA-safe buffer.
> >
> > Can the driver be converted to use regmap APIs (SPI and I2C)?

-- 
With Best Regards,
Andy Shevchenko


